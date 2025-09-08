with invoices as (
    select * from {{ ref('stg_invoices') }}
),

refunds as (
    select * from {{ ref('stg_refunds') }}
),

seasons as (
    select * from {{ ref('stg_seasons') }}
)

select
    i.subscription_id,
    s.product_season,
    max(i.invoice_id) as invoice_id, -- Take one invoice_id as representative

    -- Aggregate payment status. Prioritize 'paid_kept' if it exists for a given season.
    -- This handles cases where a member might have multiple invoice lines for one season.
    max(
        case
            when i.invoice_status = 'paid' and r.refunded_at is null then 'paid_kept'
        end
    ) as payment_status

from 
    invoices as i
left join 
    refunds as r on i.invoice_line_id = r.invoice_line_id
left join 
    seasons as s on i.created_at >= s.release_date 
    and i.created_at < {{ dbt.dateadd('month', 3, 's.release_date') }}
where 
    i.recurring is true
    and s.product_season is not null
group by 
    subscription_id, product_season