
USE favorita_retail_analytics;

-- 1. Sales table
CREATE TABLE sales (
    id BIGINT PRIMARY KEY,
    date DATE NOT NULL,
    store_nbr INT NOT NULL,
    family VARCHAR(100) NOT NULL,
    sales DECIMAL(15,4) NOT NULL,
    onpromotion INT NOT NULL,
    INDEX idx_sales_date (date),
    INDEX idx_sales_store (store_nbr),
    INDEX idx_sales_family (family)
);

-- 2. Stores table
CREATE TABLE stores (
    store_nbr INT PRIMARY KEY,
    city VARCHAR(100),
    state VARCHAR(100),
    type VARCHAR(20),
    cluster INT
);

-- 3. Transactions table
CREATE TABLE transactions (
    date DATE NOT NULL,
    store_nbr INT NOT NULL,
    transactions INT,
    PRIMARY KEY (date, store_nbr)
);

-- 4. Holidays table
CREATE TABLE holidays (
    holiday_id INT AUTO_INCREMENT PRIMARY KEY,
    date DATE NOT NULL,
    type VARCHAR(100),
    locale VARCHAR(100),
    locale_name VARCHAR(150),
    description VARCHAR(255),
    transferred TINYINT(1),
    INDEX idx_holiday_date (date)
);

-- 5. Oil table
CREATE TABLE oil (
    date DATE PRIMARY KEY,
    dcoilwtico DECIMAL(10,3),
    oil_price_missing TINYINT(1)
);



USE favorita_retail_analytics;

SHOW TABLES;









