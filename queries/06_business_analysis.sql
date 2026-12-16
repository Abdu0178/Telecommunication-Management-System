-- 1. ARPU for July 2024: invoiced revenue / distinct billed subscribers.
SELECT DATE '2024-07-01' AS billing_month,
       ROUND(SUM(total_amount) / NULLIF(COUNT(DISTINCT subscriber_id),0), 2) AS arpu_kzt
FROM invoices
WHERE billing_month = DATE '2024-07-01';

-- 2. Most popular tariffs by active subscription count.
SELECT t.tariff_name, COUNT(*) AS active_subscribers
FROM subscriptions sub
JOIN tariffs t ON t.tariff_id = sub.tariff_id
WHERE sub.status = 'active'
GROUP BY t.tariff_id, t.tariff_name
ORDER BY active_subscribers DESC, t.tariff_name;

-- 3. Subscribers consuming the most mobile data.
SELECT s.subscriber_id, s.first_name, s.last_name,
       ROUND(SUM(iu.volume_mb) / 1024.0, 2) AS consumed_gb
FROM subscribers s
JOIN internet_usage iu ON iu.subscriber_id = s.subscriber_id
GROUP BY s.subscriber_id, s.first_name, s.last_name
ORDER BY consumed_gb DESC
LIMIT 10;

-- 4. Monthly billed revenue and payment collection.
SELECT i.billing_month,
       SUM(i.total_amount) AS billed_kzt,
       COALESCE(SUM(p.amount),0) AS collected_kzt,
       ROUND(100.0 * COALESCE(SUM(p.amount),0) / NULLIF(SUM(i.total_amount),0), 2) AS collection_rate_pct
FROM invoices i
LEFT JOIN payments p ON p.invoice_id = i.invoice_id
GROUP BY i.billing_month
ORDER BY i.billing_month;

-- 5. Outstanding invoice balances.
SELECT i.invoice_id, i.subscriber_id, i.total_amount,
       COALESCE(SUM(p.amount),0) AS paid_amount,
       i.total_amount - COALESCE(SUM(p.amount),0) AS outstanding_kzt
FROM invoices i
LEFT JOIN payments p ON p.invoice_id = i.invoice_id
GROUP BY i.invoice_id, i.subscriber_id, i.total_amount
HAVING i.total_amount - COALESCE(SUM(p.amount),0) > 0
ORDER BY outstanding_kzt DESC;

-- 6. Complaint workload by status.
SELECT status, COUNT(*) AS complaints_count
FROM complaints
GROUP BY status
ORDER BY complaints_count DESC;

-- 7. Average data consumption by active tariff.
SELECT t.tariff_name,
       ROUND(AVG(data_by_subscriber.total_mb) / 1024.0, 2) AS avg_consumption_gb
FROM subscriptions sub
JOIN tariffs t ON t.tariff_id = sub.tariff_id
JOIN (
    SELECT subscriber_id, SUM(volume_mb) AS total_mb
    FROM internet_usage
    GROUP BY subscriber_id
) data_by_subscriber ON data_by_subscriber.subscriber_id = sub.subscriber_id
WHERE sub.status = 'active'
GROUP BY t.tariff_name
ORDER BY avg_consumption_gb DESC;
