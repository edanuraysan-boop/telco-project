CREATE TABLE tariffs (
    tariff_id NUMBER PRIMARY KEY,
    name VARCHAR2(100) NOT NULL,
    monthly_fee NUMBER NOT NULL,
    data_limit NUMBER NOT NULL,
    minute_limit NUMBER NOT NULL,
    sms_limit NUMBER NOT NULL
);

CREATE TABLE customers (
    customer_id NUMBER PRIMARY KEY,
    name VARCHAR2(100) NOT NULL,
    city VARCHAR2(100),
    signup_date DATE,
    tariff_id NUMBER,
    CONSTRAINT fk_customers_tariffs
        FOREIGN KEY (tariff_id)
        REFERENCES tariffs(tariff_id)
);

CREATE TABLE monthly_stats (
    id NUMBER PRIMARY KEY,
    customer_id NUMBER NOT NULL,
    data_usage NUMBER,
    minute_usage NUMBER,
    sms_usage NUMBER,
    payment_status VARCHAR2(20),
    CONSTRAINT fk_monthly_customers
        FOREIGN KEY (customer_id)
        REFERENCES customers(customer_id)
);

CREATE INDEX idx_customers_tariff_id ON customers(tariff_id);
CREATE INDEX idx_monthly_customer_id ON monthly_stats(customer_id);
CREATE INDEX idx_monthly_payment_status ON monthly_stats(payment_status);