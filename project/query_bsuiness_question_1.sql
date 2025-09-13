SELECT
    product_season,
    region,
    total_active_subscriptions,
    skipped_subscriptions,
    skip_rate_pct
FROM main_marts.mart_skip_rates
ORDER BY product_season, region;
