-- This model creates a row for every season a subscription was active for.
-- This allows us to easily check if a subscription had an invoice for a given season.

select
    s.subscription_id,
    se.product_season,
    s.customer_id,
    s.country_code,
    s.created_at as subscription_created_at,
    s.cancelled_at as subscription_cancelled_at,
    se.release_date as season_release_date
from {{ ref('stg_subscriptions') }} as s
cross join {{ ref('stg_seasons') }} as se
where
    -- The subscription must be created before the season is released
    s.created_at < se.release_date
    -- The subscription must not be cancelled before the season is released
    and (s.cancelled_at is null or s.cancelled_at > se.release_date)