with subscriptions as (

    select * from {{ ref('stg_subscriptions') }}

),

date_spine as (

    {{ generate_date_spine(
        date_part="month",
        start_date="cast('2021-01-01' as date)",
        end_date="date_trunc('month', current_date)"
    ) }} as d

),

active_members as (

    select
        -- A member is active in a month if they have at least one active subscription.
        distinct d.date_month,
        s.customer_id as member_id
    from date_spine as d
    inner join subscriptions as s
        on s.created_at <= d.date_month
        and (s.cancelled_at is null or s.cancelled_at > d.date_month)
)

select * from active_members