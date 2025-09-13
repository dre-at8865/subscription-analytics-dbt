{{ config(materialized='table') }}

select
    product_season as season_name,
    release_date,
    extract(year from release_date) as season_year,
    extract(quarter from release_date) as season_quarter
from {{ ref('stg_seasons') }}