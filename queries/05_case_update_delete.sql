-- CASE examples
SELECT invoice_id, total_amount,
       CASE
         WHEN status = 'paid' THEN 'Settled'
         WHEN status = 'partial' THEN 'Partially settled'
         WHEN due_date < CURRENT_DATE AND status <> 'paid' THEN 'Overdue'
         ELSE 'Payment pending'
       END AS payment_label
FROM invoices;

SELECT subscriber_id, status,
       CASE status
         WHEN 'active' THEN 'Service available'
         WHEN 'suspended' THEN 'Temporarily restricted'
         ELSE 'Service closed'
       END AS status_description
FROM subscribers;

-- UPDATE example: change one subscriber's contact address.
-- This is a demonstration statement; execute only if the change is intended.
-- UPDATE subscribers
-- SET address = 'Almaty, updated address'
-- WHERE subscriber_id = 1;

-- UPDATE example: mark an invoice as paid after confirming full payment.
-- UPDATE invoices
-- SET status = 'paid'
-- WHERE invoice_id = 3
--   AND (SELECT COALESCE(SUM(amount),0) FROM payments WHERE invoice_id = 3) >= total_amount;

-- DELETE example: remove a test complaint only.
-- DELETE FROM complaints WHERE complaint_id = 9999;
