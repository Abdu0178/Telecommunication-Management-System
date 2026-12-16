# Analysis Summary

## Dataset
The sample database contains 8 subscribers, 8 SIM cards, 5 tariff plans, 8 subscriptions, 9 internet sessions, 8 voice calls, 7 SMS usage records, 4 add-on packages, 8 invoices, 6 payments and 4 complaints. All records are fictional.

## Demonstration findings (July 2024 sample)
- Total invoiced amount: **57,400 KZT**.
- Number of billed subscribers: **8**.
- ARPU based on invoiced amount: **7,175 KZT**.
- The most expensive tariff in the catalog is **Unlimited Max** at 9,990 KZT/month.
- The highest data consumer in the sample is subscriber **8**, with approximately **70.31 GB**.
- The next highest data consumer is subscriber **5**, with approximately **49.80 GB**.
- Six payment transactions are represented in the seed data.
- Four customer complaints are represented: two resolved, one in progress and one open.

## Interpretation
The dataset is intentionally small and transparent so that joins and aggregations can be checked manually. Unlimited Max and Smart 30 represent higher-value plans. Data-consumption reporting can help the operator identify heavy users and assess whether their tariff allowances match actual usage. Unpaid and partially paid invoices can be used by the billing team for collection follow-up.

## Limitations
- The sample covers a single billing month and is not suitable for forecasting.
- ARPU is calculated from invoice totals, not cash receipts; this is a billing-based ARPU definition.
- The dataset does not implement real-time balance deduction, network charging, tax calculation, discounts or payment reconciliation.
- The SQL files provide a relational database foundation rather than a production telecom charging platform.
