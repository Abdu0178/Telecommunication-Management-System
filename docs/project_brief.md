# Project Brief — Telecommunication Management System

## 1. Project overview
The project models the operational database of a telecommunications operator providing mobile communication and internet services. The database centralizes subscriber information, SIM cards, tariff plans, service usage, billing and customer support.

## 2. Case requirements
The supplied Case 15 specifies the following mandatory tables:

`subscribers`, `sim_cards`, `tariffs`, `subscriptions`, `tariff_history`, `calls`, `sms_usage`, `internet_usage`, `service_packages`, `subscriber_packages`, `payments`, `invoices`, `complaints`, `branches`, `employees`.

The required business functions are SIM-card registration, tariff changes, deduction/tracking of traffic and minutes, and monthly bill generation (billing).

The required analytical reports are ARPU (average revenue per subscriber), most popular tariffs, and subscribers who consume the most gigabytes.

## 3. Objectives
- Design a relational schema for the operator's key processes.
- Enforce data integrity with primary keys, foreign keys, unique and check constraints.
- Populate the schema with realistic fictional sample data.
- Demonstrate CRUD operations, joins, aggregation and business analytics.
- Document the schema and provide an ER diagram.

## 4. Scope and assumptions
- One subscriber can own multiple SIM cards over time.
- A SIM card belongs to one subscriber; its phone number is unique.
- A subscriber can have multiple subscription records, including historical tariff periods.
- Usage records are linked to the subscriber and SIM card.
- Monthly invoices summarize charges for a billing period; payments are recorded separately.
- A complaint may optionally be assigned to a branch and an employee.
- Monetary amounts are stored in Kazakhstani tenge (KZT).
- Sample records are fictional and are not connected to a real operator.

## 5. Expected outcomes
A normalized PostgreSQL database, executable SQL scripts, example analytical result files, an ERD image, a written report and a presentation.
