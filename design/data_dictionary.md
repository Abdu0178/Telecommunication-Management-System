# Справочник таблиц

### branches
- branch_no : integer PK
- city : varchar(60)
- office_name : varchar(100)

### employees
- staff_no : integer PK
- branch_no : integer FK
- full_name : varchar(100)
- job_title : varchar(60)

### subscribers
- client_no : integer PK
- branch_no : integer FK
- customer_name : varchar(100)
- joined_on : date

### sim_cards
- sim_no : integer PK
- client_no : integer FK
- msisdn : varchar(20)
- activated_on : date
- state : varchar(15)

### tariffs
- plan_no : integer PK
- plan_title : varchar(60)
- monthly_fee : numeric(12,2)
- minute_limit : integer
- data_mb_limit : integer
- sms_limit : integer

### subscriptions
- contract_no : integer PK
- sim_no : integer FK
- plan_no : integer FK
- period_start : date
- minutes_left : integer
- mb_left : integer
- sms_left : integer

### tariff_history
- change_no : integer PK
- contract_no : integer FK
- previous_plan : integer FK
- next_plan : integer FK
- changed_on : date

### calls
- call_no : integer PK
- contract_no : integer FK
- used_on : date
- minutes_used : integer

### sms_usage
- sms_no : integer PK
- contract_no : integer FK
- used_on : date
- messages : integer

### internet_usage
- session_no : integer PK
- contract_no : integer FK
- used_on : date
- consumed_mb : integer

### service_packages
- package_no : integer PK
- package_title : varchar(60)
- extra_mb : integer
- price : numeric(12,2)

### subscriber_packages
- purchase_no : integer PK
- contract_no : integer FK
- package_no : integer FK
- purchased_on : date
- charged_price : numeric(12,2)

### invoices
- bill_no : integer PK
- contract_no : integer FK
- billing_month : date
- total_due : numeric(12,2)

### payments
- receipt_no : integer PK
- bill_no : integer FK
- paid_on : date
- amount : numeric(12,2)
- channel : varchar(20)

### complaints
- ticket_no : integer PK
- client_no : integer FK
- staff_no : integer FK
- opened_on : date
- issue_text : varchar(200)
- state : varchar(20)
