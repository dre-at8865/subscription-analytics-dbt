{{ config(materialized='view') }}

with source as (
    select * from {{ source('raw', 'subscriptions') }}
),
renamed as (
    select
        lower("SUBSCRIPTION_ID") as subscription_id,
        lower("CUSTOMER_ID") as customer_id,
        coalesce(lower("COUNTRY_CODE"), 'unknown') as country_code,
        case
            when lower("COUNTRY_CODE") in ('us', 'ca') then 'North America'
            when lower("COUNTRY_CODE") in ('es', 'se', 'nl', 'dk', 'de', 'be', 'ie', 'at', 'lu') then 'Europe'
            when lower("COUNTRY_CODE") = 'gb' then 'UK'
            else 'Unknown'
        end as region,
        cast("CREATED_AT" as timestamp) as created_at,
        cast("CANCELLED_AT" as timestamp) as cancelled_at
    from source
)
select * from renamed