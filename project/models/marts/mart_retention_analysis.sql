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
        -- Per requirements, success is defined as paying for and keeping the next season's bottle.
        (sa.status_for_season = 'paid_kept') as is_next_season_successful
    from first_bottle_outcomes as fbo
    left join subscription_activity as sa
        on fbo.subscription_id = sa.subscription_id
        and sa.subscription_season_sequence = 2

),

retention_summary as (

    select
        first_bottle_outcome,
        count(subscription_id) as total_members,
        sum(case when is_next_season_successful then 1 else 0 end) as next_season_successful_payments,
        -- More explicit rate calculation
        sum(case when is_next_season_successful then 1 else 0 end) * 1.0 / nullif(count(subscription_id), 0) as next_season_payment_success_rate
    from cohort_next_season_outcomes
    group by 1

)

select
    rs.first_bottle_outcome,
    rs.total_members,
    rs.next_season_successful_payments,
    round(rs.next_season_payment_success_rate * 100, 2) as next_season_payment_success_rate_pct
from retention_summary as rs