{% macro generate_date_spine(date_part, start_date, end_date) %}

-- This macro is adapted from the dbt-utils date_spine macro.
-- It generates a series of dates between a start and end date.

with raw_dates as (
    {{ dbt.date_spine(
        datepart=date_part,
        start_date=start_date,
        end_date=end_date
    )
    }}
),

dates as (
    select cast(date_{{ date_part }} as date) as date_{{ date_part }}
    from raw_dates
)

select * from dates

{% endmacro %}