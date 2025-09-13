{{ config(materialized='view') }}

select
    invoice_id,
    subscription_id,
    invoice_line_id,
    invoice_line_type,
    to_timestamp(created_at) as created_at,
    to_timestamp(paid_at) as paid_at,
    invoice_status,
    recurring
from {{ source('raw', 'invoices') }}