{{ config(materialized='table') }}

-- mart_skip_rates
-- Calculates skip rates per product season and region.
-- A subscription is considered 'skipped' if it was active for a season but did not receive an invoice.
-- Assumes upstream models correctly identify active subscriptions and assign 'skipped' status.

with subscription_activity as (
    select * from {{ ref('fact_subscription_activity') }}
),
final as (
    select
        product_season,
        region,
        count(subscription_id) as total_active_subscriptions, -- All subscriptions active for the season
        count(case when status_for_season = 'skipped' then 1 end) as skipped_subscriptions, -- Subscriptions that skipped
        round(
            (count(case when status_for_season = 'skipped' then 1 end) * 1.0 / count(subscription_id)) * 100, 2
        ) as skip_rate_pct
    from subscription_activity
    group by product_season, region
)

select * from final order by product_season, region