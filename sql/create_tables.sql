-- Retail Data Quality System
-- MySQL 8.0+
-- Creates a raw analytical database aligned exactly with the frozen CSV contract.
--
-- Important design decision:
-- The CSV files intentionally contain controlled data-quality defects, including
-- duplicate transaction business keys and invalid references. Therefore, the raw
-- transaction table uses a surrogate row_id and the model deliberately avoids
-- foreign-key constraints that would reject those test cases. Business keys and
-- relationship columns are indexed so integrity can be measured through queries.

DROP DATABASE IF EXISTS retail_data_quality_system;
CREATE DATABASE retail_data_quality_system
    CHARACTER SET utf8mb4
    COLLATE utf8mb4_0900_ai_ci;

USE retail_data_quality_system;

CREATE TABLE regions (
    region_id VARCHAR(6) NOT NULL,
    region_name VARCHAR(50) NOT NULL,
    macro_region VARCHAR(30) NOT NULL,
    iso_code VARCHAR(5) NOT NULL,
    population INT UNSIGNED NOT NULL,
    PRIMARY KEY (region_id),
    KEY idx_regions_macro_region (macro_region)
) ENGINE = InnoDB;

CREATE TABLE categories (
    category_id VARCHAR(6) NOT NULL,
    category_name VARCHAR(50) NOT NULL,
    category_group VARCHAR(30) NOT NULL,
    vat_rate DECIMAL(7,4) NOT NULL,
    target_margin_pct DECIMAL(7,4) NOT NULL,
    PRIMARY KEY (category_id),
    KEY idx_categories_group (category_group)
) ENGINE = InnoDB;

CREATE TABLE payment_methods (
    payment_method_id VARCHAR(5) NOT NULL,
    payment_method VARCHAR(50) NOT NULL,
    payment_group VARCHAR(30) NOT NULL,
    active_flag TINYINT UNSIGNED NOT NULL,
    fee_rate DECIMAL(7,4) NOT NULL,
    PRIMARY KEY (payment_method_id),
    KEY idx_payment_methods_group (payment_group)
) ENGINE = InnoDB;

CREATE TABLE sales_channels (
    channel_id VARCHAR(5) NOT NULL,
    channel_name VARCHAR(50) NOT NULL,
    channel_group VARCHAR(30) NOT NULL,
    active_flag TINYINT UNSIGNED NOT NULL,
    PRIMARY KEY (channel_id),
    KEY idx_sales_channels_group (channel_group)
) ENGINE = InnoDB;

CREATE TABLE error_codes (
    error_code VARCHAR(5) NOT NULL,
    error_name VARCHAR(100) NOT NULL,
    dimension VARCHAR(30) NOT NULL,
    severity VARCHAR(10) NOT NULL,
    remediation VARCHAR(255) NOT NULL,
    PRIMARY KEY (error_code),
    KEY idx_error_codes_dimension (dimension),
    KEY idx_error_codes_severity (severity)
) ENGINE = InnoDB;

CREATE TABLE validation_rules (
    rule_id VARCHAR(6) NOT NULL,
    table_name VARCHAR(64) NOT NULL,
    column_name VARCHAR(64) NOT NULL,
    rule_type VARCHAR(40) NOT NULL,
    rule_parameter VARCHAR(255) NULL,
    error_code VARCHAR(5) NOT NULL,
    severity VARCHAR(10) NOT NULL,
    active_flag TINYINT UNSIGNED NOT NULL,
    PRIMARY KEY (rule_id),
    KEY idx_validation_rules_table_column (table_name, column_name),
    KEY idx_validation_rules_error_code (error_code),
    KEY idx_validation_rules_severity (severity)
) ENGINE = InnoDB;

CREATE TABLE calendar (
    `date` DATE NOT NULL,
    date_key INT UNSIGNED NOT NULL,
    `year` SMALLINT UNSIGNED NOT NULL,
    `quarter` CHAR(2) NOT NULL,
    month_number TINYINT UNSIGNED NOT NULL,
    month_name VARCHAR(12) NOT NULL,
    year_month CHAR(7) NOT NULL,
    week_number TINYINT UNSIGNED NOT NULL,
    day_of_month TINYINT UNSIGNED NOT NULL,
    day_name VARCHAR(12) NOT NULL,
    is_weekend TINYINT UNSIGNED NOT NULL,
    is_holiday TINYINT UNSIGNED NOT NULL,
    holiday_name VARCHAR(100) NULL,
    PRIMARY KEY (`date`),
    UNIQUE KEY uk_calendar_date_key (date_key),
    KEY idx_calendar_year_month (`year`, month_number),
    KEY idx_calendar_year_month_text (year_month)
) ENGINE = InnoDB;

CREATE TABLE suppliers (
    supplier_id VARCHAR(7) NOT NULL,
    supplier_name VARCHAR(100) NOT NULL,
    country_code CHAR(2) NOT NULL,
    city VARCHAR(100) NOT NULL,
    region_id VARCHAR(6) NOT NULL,
    contact_email VARCHAR(254) NOT NULL,
    lead_time_days SMALLINT NOT NULL,
    on_time_delivery_pct DECIMAL(7,4) NOT NULL,
    defect_rate_pct DECIMAL(7,4) NOT NULL,
    last_review_date DATE NOT NULL,
    active_flag TINYINT UNSIGNED NOT NULL,
    PRIMARY KEY (supplier_id),
    KEY idx_suppliers_region_id (region_id),
    KEY idx_suppliers_country_code (country_code),
    KEY idx_suppliers_active_flag (active_flag)
) ENGINE = InnoDB;

CREATE TABLE stores (
    store_id VARCHAR(7) NOT NULL,
    store_name VARCHAR(100) NOT NULL,
    city VARCHAR(100) NOT NULL,
    region_id VARCHAR(6) NOT NULL,
    store_format VARCHAR(30) NOT NULL,
    opening_date DATE NOT NULL,
    floor_area_sqm INT UNSIGNED NOT NULL,
    manager_employee_id VARCHAR(8) NOT NULL,
    status VARCHAR(20) NOT NULL,
    PRIMARY KEY (store_id),
    KEY idx_stores_region_id (region_id),
    KEY idx_stores_manager_employee_id (manager_employee_id),
    KEY idx_stores_status (status)
) ENGINE = InnoDB;

CREATE TABLE employees (
    employee_id VARCHAR(8) NOT NULL,
    first_name VARCHAR(100) NOT NULL,
    last_name VARCHAR(100) NOT NULL,
    store_id VARCHAR(7) NOT NULL,
    department VARCHAR(50) NOT NULL,
    job_title VARCHAR(100) NOT NULL,
    hire_date DATE NOT NULL,
    employment_type VARCHAR(30) NOT NULL,
    monthly_salary_ron DECIMAL(12,2) NOT NULL,
    performance_rating DECIMAL(4,2) NOT NULL,
    active_flag TINYINT UNSIGNED NOT NULL,
    PRIMARY KEY (employee_id),
    KEY idx_employees_store_id (store_id),
    KEY idx_employees_department (department),
    KEY idx_employees_active_flag (active_flag)
) ENGINE = InnoDB;

CREATE TABLE products (
    product_id VARCHAR(9) NOT NULL,
    sku VARCHAR(20) NOT NULL,
    product_name VARCHAR(150) NOT NULL,
    category_id VARCHAR(6) NOT NULL,
    brand VARCHAR(100) NOT NULL,
    supplier_id VARCHAR(7) NULL,
    unit_cost_ron DECIMAL(12,2) NOT NULL,
    unit_price_ron DECIMAL(12,2) NOT NULL,
    vat_rate DECIMAL(7,4) NOT NULL,
    launch_date DATE NOT NULL,
    status VARCHAR(20) NOT NULL,
    PRIMARY KEY (product_id),
    KEY idx_products_sku (sku),
    KEY idx_products_category_id (category_id),
    KEY idx_products_supplier_id (supplier_id),
    KEY idx_products_status (status)
) ENGINE = InnoDB;

CREATE TABLE customers (
    customer_id VARCHAR(10) NOT NULL,
    first_name VARCHAR(100) NOT NULL,
    last_name VARCHAR(100) NOT NULL,
    gender VARCHAR(20) NOT NULL,
    birth_date DATE NOT NULL,
    email VARCHAR(254) NULL,
    city VARCHAR(100) NOT NULL,
    region_id VARCHAR(6) NOT NULL,
    registration_date DATE NOT NULL,
    loyalty_tier VARCHAR(20) NULL,
    marketing_consent TINYINT UNSIGNED NOT NULL,
    active_flag TINYINT UNSIGNED NOT NULL,
    PRIMARY KEY (customer_id),
    KEY idx_customers_region_id (region_id),
    KEY idx_customers_loyalty_tier (loyalty_tier),
    KEY idx_customers_registration_date (registration_date),
    KEY idx_customers_active_flag (active_flag)
) ENGINE = InnoDB;

CREATE TABLE targets (
    target_id VARCHAR(14) NOT NULL,
    `year` SMALLINT UNSIGNED NOT NULL,
    month_number TINYINT UNSIGNED NOT NULL,
    year_month CHAR(7) NOT NULL,
    store_id VARCHAR(7) NOT NULL,
    sales_target_ron DECIMAL(14,2) NOT NULL,
    gross_margin_target_pct DECIMAL(7,4) NOT NULL,
    transaction_target INT UNSIGNED NOT NULL,
    basket_value_target_ron DECIMAL(12,2) NOT NULL,
    return_rate_target_pct DECIMAL(7,4) NOT NULL,
    data_quality_score_target_pct DECIMAL(7,4) NOT NULL,
    PRIMARY KEY (target_id),
    UNIQUE KEY uk_targets_store_month (store_id, year_month),
    KEY idx_targets_year_month (`year`, month_number),
    KEY idx_targets_year_month_text (year_month)
) ENGINE = InnoDB;

CREATE TABLE exchange_rates (
    rate_date DATE NOT NULL,
    currency_code CHAR(3) NOT NULL,
    base_currency CHAR(3) NOT NULL,
    exchange_rate DECIMAL(12,6) NOT NULL,
    source VARCHAR(100) NOT NULL,
    PRIMARY KEY (rate_date, currency_code),
    KEY idx_exchange_rates_currency (currency_code),
    KEY idx_exchange_rates_base_currency (base_currency)
) ENGINE = InnoDB;

CREATE TABLE inventory (
    row_id BIGINT UNSIGNED NOT NULL AUTO_INCREMENT,
    inventory_id VARCHAR(20) NOT NULL,
    snapshot_date DATE NOT NULL,
    store_id VARCHAR(7) NOT NULL,
    product_id VARCHAR(9) NOT NULL,
    opening_stock INT NOT NULL,
    received_units INT NOT NULL,
    sold_units INT NOT NULL,
    adjustment_units INT NOT NULL,
    closing_stock INT NOT NULL,
    reorder_level INT NOT NULL,
    stockout_flag TINYINT UNSIGNED NOT NULL,
    inventory_value_ron DECIMAL(14,2) NOT NULL,
    PRIMARY KEY (row_id),
    KEY idx_inventory_id (inventory_id),
    KEY idx_inventory_snapshot_date (snapshot_date),
    KEY idx_inventory_store_product_date (store_id, product_id, snapshot_date),
    KEY idx_inventory_product_id (product_id),
    KEY idx_inventory_stockout_flag (stockout_flag)
) ENGINE = InnoDB;

CREATE TABLE transactions (
    row_id BIGINT UNSIGNED NOT NULL AUTO_INCREMENT,
    transaction_id VARCHAR(16) NOT NULL,
    transaction_date DATE NOT NULL,
    transaction_time TIME NOT NULL,
    store_id VARCHAR(7) NOT NULL,
    product_id VARCHAR(9) NOT NULL,
    customer_id VARCHAR(10) NOT NULL,
    employee_id VARCHAR(8) NOT NULL,
    channel_id VARCHAR(5) NOT NULL,
    payment_method_id VARCHAR(5) NULL,
    quantity INT NOT NULL,
    unit_price_ron DECIMAL(12,2) NOT NULL,
    discount_pct DECIMAL(7,4) NOT NULL,
    gross_sales_ron DECIMAL(14,2) NOT NULL,
    net_sales_ron DECIMAL(14,2) NOT NULL,
    vat_amount_ron DECIMAL(14,2) NOT NULL,
    cost_amount_ron DECIMAL(14,2) NOT NULL,
    returned_flag TINYINT UNSIGNED NOT NULL,
    order_status VARCHAR(20) NOT NULL,
    PRIMARY KEY (row_id),
    KEY idx_transactions_business_key (transaction_id),
    KEY idx_transactions_date (transaction_date),
    KEY idx_transactions_store_date (store_id, transaction_date),
    KEY idx_transactions_product_date (product_id, transaction_date),
    KEY idx_transactions_customer_date (customer_id, transaction_date),
    KEY idx_transactions_employee_id (employee_id),
    KEY idx_transactions_channel_id (channel_id),
    KEY idx_transactions_payment_method_id (payment_method_id),
    KEY idx_transactions_returned_flag (returned_flag)
) ENGINE = InnoDB;

