{{ config(materialized='view') }}

select
    s.subscription_id,
    se.product_season,
    s.customer_id,
    s.country_code,
    s.region,
    s.created_at as subscription_created_at,
    s.cancelled_at as subscription_cancelled_at,
    se.release_date as season_release_date
from {{ ref('stg_subscriptions') }} as s
cross join {{ ref('stg_seasons') }} as se
where
    s.created_at < se.release_date
    and (s.cancelled_at is null or s.cancelled_at > se.release_date)