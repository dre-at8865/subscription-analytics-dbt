{{ config(materialized='table') }}

-- mart_retention_analysis
-- Calculates retention after the first bottle for paid/kept members.
-- Logic:
-- 1. Identify subscriptions that paid and kept their first bottle (first_bottle_outcome = 'paid_kept').
-- 2. For these, check if they paid and kept the next season's bottle (next_season_status = 'paid_kept').
-- 3. Calculate the retention rate: next_season_successful_payments / total_members.
-- Assumes upstream models correctly assign status and sequence.

with subscription_activity as (
    select * from {{ ref('fact_subscription_activity') }}
),
first_bottle_outcomes as (
    select
        subscription_id,
        status_for_season as first_bottle_outcome
    from subscription_activity
    where subscription_season_sequence = 1
      and status_for_season in ('paid_kept', 'paid_returned')
),
cohort_next_season_outcomes as (
    select
        fbo.subscription_id,
        fbo.first_bottle_outcome,
        sa.status_for_season as next_season_status,
        -- Success: paid and kept next season's bottle
        (sa.status_for_season = 'paid_kept') as is_next_season_successful
    from first_bottle_outcomes as fbo
    left join subscription_activity as sa
        on fbo.subscription_id = sa.subscription_id
        and sa.subscription_season_sequence = 2
),
retention_summary as (
    select
        first_bottle_outcome,
        count(subscription_id) as total_members, -- Members who paid and kept their first bottle
        sum(case when is_next_season_successful then 1 else 0 end) as next_season_successful_payments, -- Members who paid and kept next season's bottle
        sum(case when is_next_season_successful then 1 else 0 end) * 1.0 / nullif(count(subscription_id), 0) as next_season_payment_success_rate -- Retention rate
    from cohort_next_season_outcomes
    group by 1
)
select
    rs.first_bottle_outcome,
    rs.total_members,
    rs.next_season_successful_payments,
    round(rs.next_season_payment_success_rate * 100, 2) as next_season_payment_success_rate_pct
from retention_summary as rs