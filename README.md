# Telecommunication Management System

**Case 15 — Telecommunications operator database project**

A PostgreSQL database project for a mobile and internet provider. It covers subscriber registration, SIM cards, tariffs, subscriptions, usage, service packages, billing, payments, complaints, branches and employees.

## Project structure

```text
Telecommunication-Management-System/
├── README.md
├── docs/
│   ├── project_brief.md
│   ├── database_documentation.md
│   ├── erd.png
│   └── final_report.pdf
├── database/
│   ├── 01_create_tables.sql
│   ├── 02_insert_data.sql
│   └── 03_constraints.sql
├── queries/
│   ├── 01_basic_queries.sql
│   ├── 02_filtering.sql
│   ├── 03_aggregation.sql
│   ├── 04_joins.sql
│   ├── 05_case_update_delete.sql
│   └── 06_business_analysis.sql
├── results/
│   ├── query_results/
│   └── analysis_summary.md
└── presentation/
    └── final_presentation.pdf
```

## Requirements

- PostgreSQL 14+ (recommended)
- pgAdmin 4, DBeaver or `psql`

## Setup

Run the scripts in this order:

1. `database/01_create_tables.sql`
2. `database/02_insert_data.sql`
3. `database/03_constraints.sql`
4. Execute query files in `queries/` as needed.

Example using `psql`:

```bash
createdb telecom_management
psql -d telecom_management -f database/01_create_tables.sql
psql -d telecom_management -f database/02_insert_data.sql
psql -d telecom_management -f database/03_constraints.sql
```

> Run the schema scripts in an empty database. The sample data is fictional and intended for learning and demonstration.

## Core business processes

- Register a subscriber and assign a SIM card.
- Activate or change a tariff through a subscription record.
- Record calls, SMS and mobile internet consumption.
- Attach optional service packages.
- Generate monthly invoices and record payments.
- Register and process customer complaints.

## Business analytics

The project includes SQL for ARPU, popular tariffs, high-volume internet users, monthly revenue, unpaid invoices, usage patterns and complaint monitoring.

## Database conventions

- SQL dialect: PostgreSQL.
- Monetary values: `NUMERIC(12,2)` in KZT.
- Data/time values: `TIMESTAMP` / `DATE`.
- Usage volumes: MB in storage; reports convert to GB where appropriate.
- All names, phone numbers and transactions in the seed data are fictional.
