{{ config(materialized='view') }}

select
	invoice_line_id,
	refunded_at
from {{ source('raw', 'refunds') }}