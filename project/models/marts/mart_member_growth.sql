with monthly_active_members as (

    select
        date_month,
        count(distinct member_id) as active_member_count
    from {{ ref('int_active_members_monthly') }}
    group by 1

),

monthly_growth as (

    select
        date_month,
        active_member_count,
        lag(active_member_count, 1, 0) over (order by date_month) as previous_month_active_members,
        active_member_count - lag(active_member_count, 1, 0) over (order by date_month) as net_member_change
    from monthly_active_members

),

final as (

    select
        date_month,
        active_member_count,
        -- For simplicity, we'll show net change. Calculating exact new vs. churned requires a more complex model.
        greatest(0, net_member_change) as new_members_approximated,
        greatest(0, -net_member_change) as churned_members_approximated,
        net_member_change,
        case
            when previous_month_active_members > 0
            then round((net_member_change * 1.0 / previous_month_active_members) * 100, 2)
            else null
        end as growth_rate_pct
    from monthly_growth

)

select * from final order by date_month