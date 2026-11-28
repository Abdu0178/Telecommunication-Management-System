SELECT contract_no,SUM(minutes_used) AS total_minutes FROM calls GROUP BY contract_no ORDER BY total_minutes DESC;

SELECT channel,SUM(amount) AS collected FROM payments GROUP BY channel;
