CREATE INDEX idx_sim_client ON sim_cards(client_no);
CREATE INDEX idx_contract_plan ON subscriptions(plan_no);
CREATE INDEX idx_calls_period ON calls(contract_no,used_on);
CREATE INDEX idx_data_period ON internet_usage(contract_no,used_on);
CREATE INDEX idx_sms_period ON sms_usage(contract_no,used_on);
CREATE INDEX idx_receipt_bill ON payments(bill_no);
CREATE INDEX idx_ticket_state ON complaints(state);
