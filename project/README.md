# Ffern Analytics Engineering Data Challenge

## Project Overview
This dbt project is designed to model and analyse Ffern's membership, subscription, invoice, refund, and season data. The goal is to provide clear, business-ready tables that answer key stakeholder questions and support analytics in a data warehouse environment.

## Structure & Approach
- **Staging models (`stg_`)**: Clean and standardise raw CSV data.
- **Intermediate models (`int_`)**: Break down complex logic into manageable steps, joining and transforming data as needed.
- **Mart models (`mart_`, `dim_`, `fact_`)**: Final tables for reporting and analytics, answering business questions and supporting BI tools.

## Key Business Questions Addressed
- **Skip rate per season, per region**: See `mart_skip_rates`.
- **Retention analysis (keep/return first bottle)**: See `mart_retention_analysis`.
- **Active members and growth over time**: See `mart_member_growth` and `int_active_members_monthly`.

## Reasoning Behind Choices
- Modular structure (staging → intermediate → marts) improves clarity, maintainability, and scalability.
- Intermediate models allow for easier debugging and reusability.
- Final marts are materialised for fast BI tool access.
- Documentation and tests are included to ensure data quality and transparency.

## Data Accessibility
- Final tables are materialised and ready for connection to BI tools.
- Analysts and stakeholders can easily query marts and dimensions for self-service analytics.

## Testing & Quality
- dbt tests validate key fields for uniqueness, not null, and referential integrity.
- The pipeline can be scheduled for regular runs to ensure data freshness.

## Example Queries
Example SQL queries for stakeholder questions are provided in the `query_*.sql` files.

