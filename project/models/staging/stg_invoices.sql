select
    INVOICE_ID,
    SUBSCRIPTION_ID,
    INVOICE_LINE_ID,
    INVOICE_LINE_TYPE,
    to_timestamp(CREATED_AT) as CREATED_AT,
    to_timestamp(PAID_AT) as PAID_AT,
    INVOICE_STATUS,
    RECURRING
from {{ source('raw', 'invoices') }}