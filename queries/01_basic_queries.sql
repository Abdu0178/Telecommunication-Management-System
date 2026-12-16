-- 1. List all subscribers.
SELECT subscriber_id, first_name, last_name, email, status
FROM subscribers
ORDER BY subscriber_id;

-- 2. Display available tariff plans.
SELECT tariff_name, monthly_fee, included_minutes, included_sms,
       ROUND(included_data_mb / 1024.0, 2) AS included_data_gb
FROM tariffs
ORDER BY monthly_fee;

-- 3. List active SIM cards.
SELECT phone_number, iccid, activation_date
FROM sim_cards
WHERE status = 'active'
ORDER BY activation_date;

-- 4. Show all service packages.
SELECT package_name, package_type, price
FROM service_packages
ORDER BY package_name;

-- 5. Show invoices issued in July 2024.
SELECT invoice_id, subscriber_id, billing_month, total_amount, status
FROM invoices
WHERE billing_month = DATE '2024-07-01'
ORDER BY invoice_id;
