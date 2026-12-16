# Database Documentation

## 1. DBMS and design
The database is designed for PostgreSQL. The schema separates subscriber identity, SIM inventory, tariff catalog, active/historical subscriptions, usage events, add-on packages, billing and support operations.

## 2. Tables and purpose

| Table | Purpose | Main relationships |
|---|---|---|
| subscribers | Subscriber profile and contact details | Parent of SIMs, subscriptions, usage, invoices, payments, complaints |
| sim_cards | SIM number, ICCID and status | Belongs to a subscriber |
| tariffs | Available tariff plans and included allowances | Referenced by subscriptions and tariff history |
| subscriptions | Subscriber's tariff activation periods | References subscriber, SIM and tariff |
| tariff_history | Audit trail of tariff changes | References subscription and old/new tariffs |
| calls | Voice call usage and charge | References subscriber and SIM |
| sms_usage | SMS usage and charge | References subscriber and SIM |
| internet_usage | Data session volume and charge | References subscriber and SIM |
| service_packages | Optional add-on services | Parent of subscriber_packages |
| subscriber_packages | Package activation/deactivation | Junction between subscriber and package |
| payments | Incoming payment transactions | References subscriber and optionally invoice |
| invoices | Monthly billing documents | References subscriber and subscription |
| complaints | Customer support cases | References subscriber and optionally branch/employee |
| branches | Operator offices | Parent of employees and complaints |
| employees | Staff directory | References branch |

## 3. Key business rules
1. A phone number and SIM ICCID must be unique.
2. A subscriber's status and SIM status are restricted to defined values.
3. A subscription has a valid start date and an optional end date not earlier than its start date.
4. Usage duration and data volume cannot be negative.
5. Invoice and payment amounts cannot be negative.
6. A subscriber-package assignment cannot be duplicated for the same activation.
7. Referential integrity prevents deleting parent records that are still referenced.

## 4. Billing model
The example schema stores itemized usage charges and monthly invoices. In a production billing engine, the monthly invoice total would be calculated from tariff recurring fees, out-of-bundle usage, package fees, discounts, taxes and adjustments. This educational dataset stores invoice totals as generated billing snapshots.

## 5. Analytical definitions
- **ARPU:** total recognized invoice amount for a period divided by the number of distinct billed subscribers in that period. The query file also includes a revenue-per-active-subscriber variant.
- **Most popular tariffs:** number of current subscriptions grouped by tariff.
- **Highest data consumption:** total internet usage in MB converted to GB and grouped by subscriber.
- **Collection rate:** paid invoice amount divided by total invoiced amount for a selected period.

## 6. Implementation order
Run `01_create_tables.sql`, then `02_insert_data.sql`, then `03_constraints.sql`. The remaining SQL files are read/execute examples and can be run independently.
