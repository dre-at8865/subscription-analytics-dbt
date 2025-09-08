with subscription_seasons as (
    select * from {{ ref('int_subscription_seasons') }}
),

invoices_with_refunds as (
    select * from {{ ref('int_invoices_with_refunds') }}
)

select
    ss.subscription_id,
    ss.product_season,
    ss.customer_id,
    ss.country_code,
    ss.country_code as region,

    -- Flags
    iwr.invoice_id is not null as had_invoice_for_season,
    iwr.payment_status = 'paid_kept' as is_paid_and_kept_for_season,
    iwr.payment_status = 'paid_returned' as is_paid_and_returned_for_season,

    -- Status for the season
    case
        when iwr.payment_status = 'paid_kept' then 'paid_kept'
        when iwr.payment_status = 'paid_returned' then 'paid_returned'
        when iwr.invoice_id is null then 'skipped'
        else 'other' -- e.g., 'failed' invoices
    end as status_for_season,

    -- Add a sequence number for each subscription's seasons
    row_number() over (partition by ss.subscription_id order by ss.season_release_date) as subscription_season_sequence

from subscription_seasons as ss
left join invoices_with_refunds as iwr
    on ss.subscription_id = iwr.subscription_id
    and ss.product_season = iwr.product_season