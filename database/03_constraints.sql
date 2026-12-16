-- Additional domain constraints and performance indexes.
ALTER TABLE subscribers
    ADD CONSTRAINT chk_subscriber_status
    CHECK (status IN ('active','suspended','closed'));

ALTER TABLE sim_cards
    ADD CONSTRAINT chk_sim_status
    CHECK (status IN ('active','blocked','inactive'));

ALTER TABLE tariffs
    ADD CONSTRAINT chk_tariff_fee CHECK (monthly_fee >= 0),
    ADD CONSTRAINT chk_tariff_minutes CHECK (included_minutes >= 0),
    ADD CONSTRAINT chk_tariff_sms CHECK (included_sms >= 0),
    ADD CONSTRAINT chk_tariff_data CHECK (included_data_mb >= 0);

ALTER TABLE subscriptions
    ADD CONSTRAINT chk_subscription_status CHECK (status IN ('active','suspended','cancelled')),
    ADD CONSTRAINT chk_subscription_dates CHECK (end_date IS NULL OR end_date >= start_date);

ALTER TABLE calls
    ADD CONSTRAINT chk_call_duration CHECK (duration_seconds >= 0),
    ADD CONSTRAINT chk_call_charge CHECK (charge >= 0);

ALTER TABLE sms_usage
    ADD CONSTRAINT chk_sms_quantity CHECK (quantity > 0),
    ADD CONSTRAINT chk_sms_charge CHECK (charge >= 0);

ALTER TABLE internet_usage
    ADD CONSTRAINT chk_internet_volume CHECK (volume_mb >= 0),
    ADD CONSTRAINT chk_internet_charge CHECK (charge >= 0);

ALTER TABLE service_packages
    ADD CONSTRAINT chk_package_price CHECK (price >= 0),
    ADD CONSTRAINT chk_package_type CHECK (package_type IN ('internet','roaming','entertainment','voice','other'));

ALTER TABLE subscriber_packages
    ADD CONSTRAINT chk_package_dates CHECK (deactivated_at IS NULL OR deactivated_at >= activated_at);

ALTER TABLE invoices
    ADD CONSTRAINT chk_invoice_amount CHECK (total_amount >= 0),
    ADD CONSTRAINT chk_invoice_dates CHECK (due_date >= issue_date),
    ADD CONSTRAINT chk_invoice_status CHECK (status IN ('paid','unpaid','partial','overdue'));

ALTER TABLE payments
    ADD CONSTRAINT chk_payment_amount CHECK (amount > 0),
    ADD CONSTRAINT chk_payment_method CHECK (payment_method IN ('card','cash','bank_transfer','mobile_wallet'));

ALTER TABLE complaints
    ADD CONSTRAINT chk_complaint_status CHECK (status IN ('open','in_progress','resolved','rejected'));

-- Useful indexes for common joins and time-period reports.
CREATE INDEX idx_sim_cards_subscriber ON sim_cards(subscriber_id);
CREATE INDEX idx_subscriptions_subscriber ON subscriptions(subscriber_id);
CREATE INDEX idx_subscriptions_tariff ON subscriptions(tariff_id);
CREATE INDEX idx_calls_subscriber_time ON calls(subscriber_id, call_time);
CREATE INDEX idx_sms_subscriber_time ON sms_usage(subscriber_id, sent_at);
CREATE INDEX idx_internet_subscriber_time ON internet_usage(subscriber_id, session_start);
CREATE INDEX idx_invoices_month_status ON invoices(billing_month, status);
CREATE INDEX idx_payments_subscriber_date ON payments(subscriber_id, payment_date);
CREATE INDEX idx_complaints_status_created ON complaints(status, created_at);

-- A subscriber may have many historical SIM/subscription records. Active status is managed by the application.
