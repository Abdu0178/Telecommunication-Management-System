-- 1. Subscriber count by status.
SELECT status, COUNT(*) AS subscriber_count
FROM subscribers
GROUP BY status
ORDER BY subscriber_count DESC;

-- 2. Average monthly tariff fee.
SELECT ROUND(AVG(monthly_fee), 2) AS average_tariff_fee
FROM tariffs;

-- 3. Total voice minutes by subscriber for July 2024.
SELECT subscriber_id,
       ROUND(SUM(duration_seconds) / 60.0, 2) AS total_minutes
FROM calls
WHERE call_time >= TIMESTAMP '2024-07-01'
  AND call_time <  TIMESTAMP '2024-08-01'
GROUP BY subscriber_id
ORDER BY total_minutes DESC;

-- 4. Total data consumption by subscriber in GB.
SELECT subscriber_id,
       ROUND(SUM(volume_mb) / 1024.0, 2) AS total_gb
FROM internet_usage
GROUP BY subscriber_id
ORDER BY total_gb DESC;

-- 5. Revenue by billing status.
SELECT status, COUNT(*) AS invoice_count, SUM(total_amount) AS invoiced_kzt
FROM invoices
GROUP BY status
ORDER BY invoiced_kzt DESC;
