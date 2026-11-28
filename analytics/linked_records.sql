SELECT u.customer_name,c.msisdn,t.plan_title,s.mb_left FROM subscribers u JOIN sim_cards c ON c.client_no=u.client_no JOIN subscriptions s ON s.sim_no=c.sim_no JOIN tariffs t ON t.plan_no=s.plan_no ORDER BY u.client_no;

SELECT b.office_name,COUNT(u.client_no) AS customers FROM branches b LEFT JOIN subscribers u ON u.branch_no=b.branch_no GROUP BY b.office_name ORDER BY b.office_name;
