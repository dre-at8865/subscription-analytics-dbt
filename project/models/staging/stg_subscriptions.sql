with source as (
    select * from {{ source('raw', 'subscriptions') }}
),
renamed as (
    select
        "SUBSCRIPTION_ID" as subscription_id,
        "CUSTOMER_ID" as customer_id,
        coalesce("COUNTRY_CODE", 'Unknown') as country_code,
        cast("CREATED_AT" as timestamp) as created_at,
        cast("CANCELLED_AT" as timestamp) as cancelled_at
    from source
)
select * from renamed