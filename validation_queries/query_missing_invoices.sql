-- Find subscriptions and seasons with no invoice
SELECT
    ss.subscription_id,
    ss.product_season,
    ss.region,
    ss.season_release_date,
    fsa.had_invoice_for_season
FROM main_intermediate.int_subscription_seasons ss
LEFT JOIN main_marts.fact_subscription_activity fsa
    ON ss.subscription_id = fsa.subscription_id
    AND ss.product_season = fsa.product_season
WHERE fsa.had_invoice_for_season IS NULL OR fsa.had_invoice_for_season = FALSE
ORDER BY ss.product_season, ss.region
limit 10;