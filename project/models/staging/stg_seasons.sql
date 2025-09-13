{{ config(materialized='view') }}

with source as (
    select * from {{ source('raw', 'seasons') }}
),
renamed as (
    select
        lower("PRODUCT_SEASON") as product_season,
        cast("RELEASE_DATE" as date) as release_date
    from source
)
select * from renamed