with subscriptions as (
    select * from {{ ref('stg_subscriptions') }}
),

member_first_subscription as (
    select
        customer_id,
        country_code,
        created_at,
        row_number() over (partition by customer_id order by created_at asc) as subscription_rank
    from subscriptions
)

select
    mfs.customer_id as member_id,
    mfs.country_code as first_region, -- The region associated with their very first subscription
    mfs.created_at as first_subscription_at,
    -- To get the latest subscription, we need to join back to the base
    max(s.created_at) as latest_subscription_at
from member_first_subscription as mfs
join subscriptions as s on mfs.customer_id = s.customer_id
where mfs.subscription_rank = 1
group by member_id, first_region, first_subscription_at