SELECT ROUND(COALESCE((SELECT SUM(total_due) FROM invoices WHERE billing_month='2026-11-01'),0)*1.0/NULLIF((SELECT COUNT(DISTINCT c.client_no) FROM invoices i JOIN subscriptions s ON s.contract_no=i.contract_no JOIN sim_cards c ON c.sim_no=s.sim_no WHERE i.billing_month='2026-11-01'),0),2) AS billed_arpu_kzt;

SELECT t.plan_title,COUNT(DISTINCT c.client_no) AS clients FROM tariffs t LEFT JOIN subscriptions s ON s.plan_no=t.plan_no LEFT JOIN sim_cards c ON c.sim_no=s.sim_no AND c.state='active' GROUP BY t.plan_title ORDER BY clients DESC,t.plan_title;

SELECT u.customer_name,ROUND(SUM(n.consumed_mb)/1024.0,2) AS total_gb FROM internet_usage n JOIN subscriptions s ON s.contract_no=n.contract_no JOIN sim_cards c ON c.sim_no=s.sim_no JOIN subscribers u ON u.client_no=c.client_no WHERE n.used_on>='2026-11-01' AND n.used_on<'2026-12-01' GROUP BY u.client_no,u.customer_name ORDER BY total_gb DESC LIMIT 5;

SELECT i.bill_no,i.total_due,COALESCE(SUM(p.amount),0) AS paid,i.total_due-COALESCE(SUM(p.amount),0) AS debt FROM invoices i LEFT JOIN payments p ON p.bill_no=i.bill_no GROUP BY i.bill_no,i.total_due ORDER BY debt DESC;
