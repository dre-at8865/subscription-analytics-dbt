-- A singular data test to ensure the skip_rate_pct is always between 0 and 100.
-- This test will fail if it returns any rows.

select
    product_season,
    region,
    skip_rate_pct
from {{ ref('mart_skip_rates') }}
where skip_rate_pct < 0 or skip_rate_pct > 100