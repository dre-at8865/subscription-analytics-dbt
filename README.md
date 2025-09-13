# Subscription Analytics dbt Project

## Project Overview
This dbt project models and analyzes membership, subscription, invoice, refund, and season data for a subscription-based business. The goal is to provide clear, business-ready tables that answer key stakeholder questions and support analytics in a data warehouse environment.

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
Example SQL queries for stakeholder questions are provided in the `query_*.sql` files in the validation_queries directory.

## Getting Started
- Create a dbt profile from the example file:
	- Copy `profiles.example.yml` to `profiles.yml` and adjust paths as needed.
- Install dependencies and run:
	- `dbt deps`; `dbt seed`; `dbt run`; `dbt test`

## Running with Docker
To build the DuckDB database and run all dbt models and tests using Docker Compose you need to cd into project and then run:

```powershell
docker compose build
docker compose run --rm dev dbt build
```

This will:
- Build the Docker image for dbt/DuckDB.
- Run all dbt models, seeds, and tests inside the container.

You can also run other dbt commands (e.g., `dbt test`, `dbt run`, etc.) by replacing `dbt build` in the command above.


