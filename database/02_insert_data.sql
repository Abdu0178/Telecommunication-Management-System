-- Fictional demonstration data. Insert after 01_create_tables.sql.
INSERT INTO branches (branch_id, branch_name, city, address, phone) VALUES
(1,'Almaty Central','Almaty','12 Abay Avenue','+77270000001'),
(2,'Astana Office','Astana','25 Mangilik El Avenue','+77170000002'),
(3,'Shymkent Service Center','Shymkent','8 Tauke Khan Avenue','+77250000003');

INSERT INTO employees (employee_id,branch_id,first_name,last_name,job_title,hire_date,email) VALUES
(1,1,'Aruzhan','Sadykova','Customer Support Specialist','2022-04-12','aruzhan.s@telecom.example'),
(2,1,'Dias','Nurlanov','Branch Manager','2020-01-15','dias.n@telecom.example'),
(3,2,'Madina','Orazova','Billing Specialist','2021-09-01','madina.o@telecom.example'),
(4,3,'Timur','Bekov','Customer Support Specialist','2023-02-20','timur.b@telecom.example');

INSERT INTO subscribers (subscriber_id,first_name,last_name,birth_date,email,address,registration_date,status) VALUES
(1,'Aigerim','Kassymova','1998-03-14','aigerim.k@example.com','Almaty, Bostandyk district','2024-01-10','active'),
(2,'Nursultan','Akhmetov','1995-07-22','nursultan.a@example.com','Astana, Yesil district','2024-02-18','active'),
(3,'Dana','Iskakova','2001-11-05','dana.i@example.com','Almaty, Medeu district','2024-03-03','active'),
(4,'Arman','Tulegenov','1989-05-30','arman.t@example.com','Shymkent, Abay district','2023-11-21','active'),
(5,'Aliya','Serik','1999-09-17','aliya.s@example.com','Astana, Saryarka district','2024-05-12','active'),
(6,'Miras','Zhaksylyk','1993-01-08','miras.z@example.com','Almaty, Auezov district','2023-08-09','suspended'),
(7,'Kamila','Nurpeisova','2000-12-02','kamila.n@example.com','Shymkent, Enbekshi district','2024-06-15','active'),
(8,'Erlan','Omarov','1987-04-19','erlan.o@example.com','Almaty, Almaly district','2022-12-01','active');

INSERT INTO sim_cards (sim_id,subscriber_id,phone_number,iccid,activation_date,status) VALUES
(1,1,'+77010000001','8997701000000000001','2024-01-10','active'),
(2,2,'+77010000002','8997701000000000002','2024-02-18','active'),
(3,3,'+77010000003','8997701000000000003','2024-03-03','active'),
(4,4,'+77010000004','8997701000000000004','2023-11-21','active'),
(5,5,'+77010000005','8997701000000000005','2024-05-12','active'),
(6,6,'+77010000006','8997701000000000006','2023-08-09','blocked'),
(7,7,'+77010000007','8997701000000000007','2024-06-15','active'),
(8,8,'+77010000008','8997701000000000008','2022-12-01','active');

INSERT INTO tariffs (tariff_id,tariff_name,monthly_fee,included_minutes,included_sms,included_data_mb,description) VALUES
(1,'Start 10',2990,300,100,10240,'Entry-level voice and data plan'),
(2,'Comfort 20',4990,700,300,20480,'Balanced plan for everyday use'),
(3,'Smart 30',6990,1000,500,51200,'Large data allowance'),
(4,'Unlimited Max',9990,2000,1000,102400,'High-usage plan with large data allowance'),
(5,'Family Share',7990,1500,700,76800,'Shared family-oriented allowance');

INSERT INTO subscriptions (subscription_id,subscriber_id,sim_id,tariff_id,start_date,end_date,status) VALUES
(1,1,1,3,'2024-01-10',NULL,'active'),
(2,2,2,2,'2024-02-18',NULL,'active'),
(3,3,3,4,'2024-03-03',NULL,'active'),
(4,4,4,1,'2023-11-21',NULL,'active'),
(5,5,5,5,'2024-05-12',NULL,'active'),
(6,6,6,2,'2023-08-09',NULL,'suspended'),
(7,7,7,3,'2024-06-15',NULL,'active'),
(8,8,8,4,'2022-12-01',NULL,'active');

INSERT INTO tariff_history (history_id,subscription_id,old_tariff_id,new_tariff_id,changed_at,change_reason) VALUES
(1,1,2,3,'2024-04-01 10:00:00','Upgraded data allowance'),
(2,2,1,2,'2024-03-01 11:30:00','Changed to a balanced plan'),
(3,5,2,5,'2024-06-01 09:15:00','Moved to family plan');

INSERT INTO calls (call_id,subscriber_id,sim_id,called_number,call_time,duration_seconds,charge) VALUES
(1,1,1,'+77025550101','2024-07-02 10:15:00',240,0),
(2,1,1,'+77025550102','2024-07-03 18:20:00',520,35),
(3,2,2,'+77025550103','2024-07-04 09:05:00',180,0),
(4,3,3,'+77025550104','2024-07-05 14:45:00',900,60),
(5,4,4,'+77025550105','2024-07-06 12:10:00',120,0),
(6,5,5,'+77025550106','2024-07-07 20:00:00',660,45),
(7,7,7,'+77025550107','2024-07-08 08:30:00',300,0),
(8,8,8,'+77025550108','2024-07-09 16:55:00',1100,75);

INSERT INTO sms_usage (sms_id,subscriber_id,sim_id,sent_to,sent_at,quantity,charge) VALUES
(1,1,1,'+77025550111','2024-07-02 10:20:00',2,0),
(2,2,2,'+77025550112','2024-07-03 11:00:00',5,0),
(3,3,3,'+77025550113','2024-07-04 12:00:00',10,0),
(4,4,4,'+77025550114','2024-07-05 13:00:00',3,0),
(5,5,5,'+77025550115','2024-07-06 14:00:00',8,0),
(6,7,7,'+77025550116','2024-07-07 15:00:00',4,0),
(7,8,8,'+77025550117','2024-07-08 16:00:00',12,0);

INSERT INTO internet_usage (usage_id,subscriber_id,sim_id,session_start,volume_mb,charge) VALUES
(1,1,1,'2024-07-01 08:00:00',8200,0),
(2,1,1,'2024-07-10 20:00:00',6400,0),
(3,2,2,'2024-07-02 09:00:00',12500,0),
(4,3,3,'2024-07-03 10:00:00',38500,0),
(5,4,4,'2024-07-04 11:00:00',4200,0),
(6,5,5,'2024-07-05 12:00:00',51000,0),
(7,6,6,'2024-07-06 13:00:00',1800,0),
(8,7,7,'2024-07-07 14:00:00',26500,0),
(9,8,8,'2024-07-08 15:00:00',72000,0);

INSERT INTO service_packages (package_id,package_name,package_type,price,description) VALUES
(1,'Social Plus','internet',990,'Extra data for social applications'),
(2,'Roaming Light','roaming',1990,'Discounted roaming add-on'),
(3,'Music Unlimited','entertainment',1290,'Music streaming add-on'),
(4,'Extra 500 Minutes','voice',1490,'Additional voice minutes');

INSERT INTO subscriber_packages (subscriber_package_id,subscriber_id,package_id,activated_at,deactivated_at) VALUES
(1,1,1,'2024-04-01',NULL),
(2,2,3,'2024-04-15',NULL),
(3,3,2,'2024-05-01','2024-06-01'),
(4,5,4,'2024-06-10',NULL),
(5,8,1,'2024-02-01',NULL);

INSERT INTO invoices (invoice_id,subscriber_id,subscription_id,billing_month,issue_date,due_date,total_amount,status) VALUES
(1,1,1,'2024-07-01','2024-07-01','2024-07-15',7980,'paid'),
(2,2,2,'2024-07-01','2024-07-01','2024-07-15',4990,'paid'),
(3,3,3,'2024-07-01','2024-07-01','2024-07-15',9990,'unpaid'),
(4,4,4,'2024-07-01','2024-07-01','2024-07-15',2990,'paid'),
(5,5,5,'2024-07-01','2024-07-01','2024-07-15',9480,'partial'),
(6,6,6,'2024-07-01','2024-07-01','2024-07-15',4990,'unpaid'),
(7,7,7,'2024-07-01','2024-07-01','2024-07-15',6990,'paid'),
(8,8,8,'2024-07-01','2024-07-01','2024-07-15',9990,'paid');

INSERT INTO payments (payment_id,subscriber_id,invoice_id,payment_date,amount,payment_method,transaction_ref) VALUES
(1,1,1,'2024-07-05 10:00:00',7980,'card','TXN-202407-001'),
(2,2,2,'2024-07-06 11:00:00',4990,'bank_transfer','TXN-202407-002'),
(3,4,4,'2024-07-07 12:00:00',2990,'cash','TXN-202407-003'),
(4,5,5,'2024-07-08 13:00:00',5000,'card','TXN-202407-004'),
(5,7,7,'2024-07-09 14:00:00',6990,'mobile_wallet','TXN-202407-005'),
(6,8,8,'2024-07-10 15:00:00',9990,'card','TXN-202407-006');

INSERT INTO complaints (complaint_id,subscriber_id,branch_id,employee_id,created_at,category,description,status,resolved_at) VALUES
(1,1,1,1,'2024-07-03 09:00:00','Billing','Question about monthly invoice','resolved','2024-07-03 12:00:00'),
(2,3,1,2,'2024-07-04 10:30:00','Internet','Mobile data speed is lower than expected','in_progress',NULL),
(3,5,2,3,'2024-07-05 11:15:00','Payment','Payment has not appeared in account','open',NULL),
(4,7,3,4,'2024-07-06 14:20:00','SIM card','Request to replace a damaged SIM','resolved','2024-07-07 10:00:00');

-- Synchronize identity sequences after explicit IDs were inserted.
SELECT setval(pg_get_serial_sequence('branches','branch_id'), (SELECT MAX(branch_id) FROM branches));
SELECT setval(pg_get_serial_sequence('employees','employee_id'), (SELECT MAX(employee_id) FROM employees));
SELECT setval(pg_get_serial_sequence('subscribers','subscriber_id'), (SELECT MAX(subscriber_id) FROM subscribers));
SELECT setval(pg_get_serial_sequence('sim_cards','sim_id'), (SELECT MAX(sim_id) FROM sim_cards));
SELECT setval(pg_get_serial_sequence('tariffs','tariff_id'), (SELECT MAX(tariff_id) FROM tariffs));
SELECT setval(pg_get_serial_sequence('subscriptions','subscription_id'), (SELECT MAX(subscription_id) FROM subscriptions));
SELECT setval(pg_get_serial_sequence('tariff_history','history_id'), (SELECT MAX(history_id) FROM tariff_history));
SELECT setval(pg_get_serial_sequence('calls','call_id'), (SELECT MAX(call_id) FROM calls));
SELECT setval(pg_get_serial_sequence('sms_usage','sms_id'), (SELECT MAX(sms_id) FROM sms_usage));
SELECT setval(pg_get_serial_sequence('internet_usage','usage_id'), (SELECT MAX(usage_id) FROM internet_usage));
SELECT setval(pg_get_serial_sequence('service_packages','package_id'), (SELECT MAX(package_id) FROM service_packages));
SELECT setval(pg_get_serial_sequence('subscriber_packages','subscriber_package_id'), (SELECT MAX(subscriber_package_id) FROM subscriber_packages));
SELECT setval(pg_get_serial_sequence('invoices','invoice_id'), (SELECT MAX(invoice_id) FROM invoices));
SELECT setval(pg_get_serial_sequence('payments','payment_id'), (SELECT MAX(payment_id) FROM payments));
SELECT setval(pg_get_serial_sequence('complaints','complaint_id'), (SELECT MAX(complaint_id) FROM complaints));
