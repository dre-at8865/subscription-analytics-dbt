SELECT
    strftime(date_month, '%Y-%m') as month,
    active_member_count,
    net_member_change,
    growth_rate_pct
FROM main_marts.mart_member_growth
ORDER BY date_month;
