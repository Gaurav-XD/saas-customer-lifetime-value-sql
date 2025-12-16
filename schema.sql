-- ================================================================
-- CREATE TABLE: customers
-- ================================================================
-- This table stores basic customer information
-- ================================================================

CREATE TABLE customers (
    customer_id VARCHAR(20) PRIMARY KEY,
    company_name VARCHAR(100),
    industry VARCHAR(50),
    company_size VARCHAR(20),
    signup_date DATE NOT NULL,
    signup_channel VARCHAR(50),
    initial_tier VARCHAR(20),
    sales_rep_id VARCHAR(20),
    country VARCHAR(50),
    is_active BOOLEAN DEFAULT TRUE,
    churn_date DATE,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

-- Verify the table was created
DESCRIBE customers;

-- ---------------------------------------------------------------------------------------------

-- ================================================================
-- CREATE TABLE: subscriptions
-- ================================================================
-- Stores subscription history (upgrades, downgrades, renewals)
-- ================================================================

CREATE TABLE subscriptions (
    subscription_id VARCHAR(20) PRIMARY KEY,
    customer_id VARCHAR(20) NOT NULL,
    tier VARCHAR(20) NOT NULL,
    start_date DATE NOT NULL,
    end_date DATE,
    mrr DECIMAL(10, 2) NOT NULL,
    billing_frequency VARCHAR(20),
    seats INT DEFAULT 1,
    discount_percent DECIMAL(5, 2) DEFAULT 0,
    is_trial BOOLEAN DEFAULT FALSE,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    FOREIGN KEY (customer_id) REFERENCES customers(customer_id)
);

-- Verify
DESCRIBE subscriptions;

-- ----------------------------------------------------------------------------------------


-- ================================================================
-- CREATE TABLE: invoices
-- ================================================================
-- Stores all invoice/payment records
-- ================================================================

CREATE TABLE invoices (
    invoice_id VARCHAR(20) PRIMARY KEY,
    customer_id VARCHAR(20) NOT NULL,
    subscription_id VARCHAR(20) NOT NULL,
    invoice_date DATE NOT NULL,
    amount DECIMAL(10, 2) NOT NULL,
    invoice_type VARCHAR(20),
    payment_status VARCHAR(20),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    FOREIGN KEY (customer_id) REFERENCES customers(customer_id),
    FOREIGN KEY (subscription_id) REFERENCES subscriptions(subscription_id)
);

-- Verify
DESCRIBE invoices;

-- ---------------------------------------------------------------------------------

-- ================================================================
-- CREATE TABLE: usage_data
-- ================================================================
-- Stores monthly usage metrics
-- ================================================================

CREATE TABLE usage_data (
    usage_id VARCHAR(20) PRIMARY KEY,
    customer_id VARCHAR(20) NOT NULL,
    usage_month DATE NOT NULL,
    compute_units INT DEFAULT 0,
    api_calls INT DEFAULT 0,
    storage_gb DECIMAL(10, 2) DEFAULT 0,
    active_users INT DEFAULT 0,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    FOREIGN KEY (customer_id) REFERENCES customers(customer_id)
);

-- Verify
DESCRIBE usage_data;

-- -----------------------------------------------------------------------------------------


-- ================================================================
-- CREATE INDEXES FOR BETTER QUERY PERFORMANCE
-- ================================================================

CREATE INDEX idx_customers_signup_date ON customers(signup_date);
CREATE INDEX idx_customers_churn_date ON customers(churn_date);
CREATE INDEX idx_subscriptions_customer_id ON subscriptions(customer_id);
CREATE INDEX idx_subscriptions_start_date ON subscriptions(start_date);
CREATE INDEX idx_invoices_customer_id ON invoices(customer_id);
CREATE INDEX idx_invoices_invoice_date ON invoices(invoice_date);
CREATE INDEX idx_usage_customer_id ON usage_data(customer_id);
CREATE INDEX idx_usage_month ON usage_data(usage_month);

-- Verify indexes were created
SHOW INDEXES FROM customers;
SHOW INDEXES FROM subscriptions;
SHOW INDEXES FROM invoices;
SHOW INDEXES FROM usage_data;

-- -----------------------------------------------------------------------------------------



