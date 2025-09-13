{{ config(materialized='view') }}

with date_spine as (
    {{ generate_date_spine(
        date_part='month',
        start_date="cast('2019-01-01' as date)",
        end_date="date_trunc('month', current_date)"
    ) }}
),

spined_seasons as (
    select
        ds.date_month,
        se.product_season,
        se.release_date
    from date_spine ds
    left join {{ ref('stg_seasons') }} se
        on ds.date_month = se.release_date
)

select * from spined_seasons
