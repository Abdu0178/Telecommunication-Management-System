-- 1. Subscribers with their current tariff.
SELECT s.subscriber_id, s.first_name, s.last_name, t.tariff_name, t.monthly_fee
FROM subscribers s
JOIN subscriptions sub ON sub.subscriber_id = s.subscriber_id
JOIN tariffs t ON t.tariff_id = sub.tariff_id
WHERE sub.status = 'active';

-- 2. SIM card inventory with subscriber name.
SELECT sc.phone_number, sc.status AS sim_status,
       s.first_name || ' ' || s.last_name AS subscriber_name
FROM sim_cards sc
JOIN subscribers s ON s.subscriber_id = sc.subscriber_id
ORDER BY s.subscriber_id;

-- 3. Payments with invoice details.
SELECT p.payment_id, p.payment_date, p.amount, p.payment_method,
       i.invoice_id, i.billing_month
FROM payments p
LEFT JOIN invoices i ON i.invoice_id = p.invoice_id
ORDER BY p.payment_date;

-- 4. Complaints with assigned employee and branch.
SELECT c.complaint_id, c.category, c.status,
       b.branch_name,
       e.first_name || ' ' || e.last_name AS assigned_employee
FROM complaints c
LEFT JOIN branches b ON b.branch_id = c.branch_id
LEFT JOIN employees e ON e.employee_id = c.employee_id
ORDER BY c.created_at;

-- 5. Subscriber add-on packages.
SELECT s.subscriber_id, s.first_name, s.last_name,
       sp.package_name, sp.price, sbp.activated_at, sbp.deactivated_at
FROM subscriber_packages sbp
JOIN subscribers s ON s.subscriber_id = sbp.subscriber_id
JOIN service_packages sp ON sp.package_id = sbp.package_id
ORDER BY s.subscriber_id;
