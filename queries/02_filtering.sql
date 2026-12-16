-- 1. Subscribers with active status.
SELECT * FROM subscribers WHERE status = 'active';

-- 2. Tariffs costing between 4,000 and 8,000 KZT.
SELECT tariff_name, monthly_fee
FROM tariffs
WHERE monthly_fee BETWEEN 4000 AND 8000
ORDER BY monthly_fee;

-- 3. Internet sessions above 10 GB.
SELECT usage_id, subscriber_id, ROUND(volume_mb / 1024.0, 2) AS volume_gb
FROM internet_usage
WHERE volume_mb > 10240
ORDER BY volume_mb DESC;

-- 4. Open or in-progress complaints.
SELECT complaint_id, subscriber_id, category, status, created_at
FROM complaints
WHERE status IN ('open','in_progress')
ORDER BY created_at;

-- 5. Invoices that are not fully paid.
SELECT invoice_id, subscriber_id, total_amount, status
FROM invoices
WHERE status <> 'paid'
ORDER BY total_amount DESC;
