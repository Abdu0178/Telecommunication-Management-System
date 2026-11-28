-- Учебный учет: один текущий расчетный месяц, без перерасчета по дням.
CREATE OR REPLACE FUNCTION register_sim(p_sim integer,p_client integer,p_number varchar,p_contract integer,p_plan integer,p_month date) RETURNS void LANGUAGE plpgsql AS $$
BEGIN
 IF EXTRACT(DAY FROM p_month) <> 1 THEN RAISE EXCEPTION 'Укажите первый день месяца'; END IF;
 INSERT INTO sim_cards VALUES(p_sim,p_client,p_number,p_month,'active');
 INSERT INTO subscriptions SELECT p_contract,p_sim,plan_no,p_month,minute_limit,data_mb_limit,sms_limit FROM tariffs WHERE plan_no=p_plan;
 IF NOT FOUND THEN RAISE EXCEPTION 'Тариф отсутствует'; END IF;
END; $$;
CREATE OR REPLACE FUNCTION switch_plan(p_contract integer,p_plan integer,p_date date) RETURNS void LANGUAGE plpgsql AS $$
DECLARE old_plan integer; old_month date;
BEGIN
 SELECT plan_no,period_start INTO STRICT old_plan,old_month FROM subscriptions WHERE contract_no=p_contract FOR UPDATE;
 IF p_plan=old_plan THEN RETURN; END IF;
 IF p_date <> old_month OR EXISTS(SELECT 1 FROM calls WHERE contract_no=p_contract AND used_on>=old_month) OR EXISTS(SELECT 1 FROM internet_usage WHERE contract_no=p_contract AND used_on>=old_month) OR EXISTS(SELECT 1 FROM sms_usage WHERE contract_no=p_contract AND used_on>=old_month) OR EXISTS(SELECT 1 FROM subscriber_packages WHERE contract_no=p_contract AND purchased_on>=old_month) OR EXISTS(SELECT 1 FROM invoices WHERE contract_no=p_contract AND billing_month=old_month) THEN RAISE EXCEPTION 'Смена только в начале периода до потребления и выставления счета'; END IF;
 UPDATE subscriptions SET plan_no=t.plan_no,minutes_left=t.minute_limit,mb_left=t.data_mb_limit,sms_left=t.sms_limit FROM tariffs t WHERE contract_no=p_contract AND t.plan_no=p_plan;
 IF NOT FOUND THEN RAISE EXCEPTION 'Тариф отсутствует'; END IF;
 INSERT INTO tariff_history SELECT COALESCE(MAX(change_no),0)+1,p_contract,old_plan,p_plan,p_date FROM tariff_history;
END; $$;
CREATE OR REPLACE FUNCTION debit_usage(p_event integer,p_contract integer,p_kind text,p_units integer,p_date date) RETURNS void LANGUAGE plpgsql AS $$
BEGIN
 IF p_units<=0 THEN RAISE EXCEPTION 'Объем должен быть положительным'; END IF;
 UPDATE subscriptions SET minutes_left=minutes_left-CASE WHEN p_kind='call' THEN p_units ELSE 0 END, mb_left=mb_left-CASE WHEN p_kind='data' THEN p_units ELSE 0 END,sms_left=sms_left-CASE WHEN p_kind='sms' THEN p_units ELSE 0 END WHERE contract_no=p_contract AND p_date>=period_start AND p_date<period_start+INTERVAL '1 month' AND EXISTS(SELECT 1 FROM sim_cards sc WHERE sc.sim_no=subscriptions.sim_no AND sc.state='active');
 IF NOT FOUND THEN RAISE EXCEPTION 'Договор, период или SIM недоступны'; END IF;
 CASE p_kind WHEN 'call' THEN INSERT INTO calls VALUES(p_event,p_contract,p_date,p_units); WHEN 'data' THEN INSERT INTO internet_usage VALUES(p_event,p_contract,p_date,p_units); WHEN 'sms' THEN INSERT INTO sms_usage VALUES(p_event,p_contract,p_date,p_units); ELSE RAISE EXCEPTION 'Неизвестный вид услуги'; END CASE;
END; $$;
CREATE OR REPLACE FUNCTION buy_package(p_purchase integer,p_contract integer,p_package integer,p_date date) RETURNS void LANGUAGE plpgsql AS $$
BEGIN
 UPDATE subscriptions SET mb_left=mb_left+sp.extra_mb FROM service_packages sp WHERE contract_no=p_contract AND sp.package_no=p_package AND p_date>=period_start AND p_date<period_start+INTERVAL '1 month' AND NOT EXISTS(SELECT 1 FROM invoices i WHERE i.contract_no=p_contract AND i.billing_month=period_start);
 IF NOT FOUND THEN RAISE EXCEPTION 'Пакет или период недоступен'; END IF;
 INSERT INTO subscriber_packages SELECT p_purchase,p_contract,package_no,p_date,price FROM service_packages WHERE package_no=p_package;
END; $$;
CREATE OR REPLACE FUNCTION issue_bill(p_bill integer,p_contract integer) RETURNS void LANGUAGE plpgsql AS $$
BEGIN
 PERFORM 1 FROM subscriptions WHERE contract_no=p_contract FOR UPDATE;
 INSERT INTO invoices SELECT p_bill,s.contract_no,s.period_start,t.monthly_fee+COALESCE((SELECT SUM(charged_price) FROM subscriber_packages x WHERE x.contract_no=s.contract_no AND x.purchased_on>=s.period_start AND x.purchased_on<s.period_start+INTERVAL '1 month'),0) FROM subscriptions s JOIN tariffs t ON t.plan_no=s.plan_no WHERE s.contract_no=p_contract;
 IF NOT FOUND THEN RAISE EXCEPTION 'Договор отсутствует'; END IF;
END; $$;
