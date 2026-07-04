CREATE TABLE users (
    id INT PRIMARY KEY,
    current_age INT,
    retirement_age INT,
    birth_year INT,
    birth_month INT,
    gender TEXT,
    address TEXT,
    latitude NUMERIC(9,6),
    longitude NUMERIC(9,6),
    per_capita_income NUMERIC(10,2),
    yearly_income NUMERIC(10,2),
    total_debt NUMERIC(12,2),
    credit_score INT,
    num_credit_cards INT
);

INSERT INTO users
SELECT
    id,
    current_age,
    retirement_age,
    birth_year,
    birth_month,
    gender,
    address,
    latitude,
    longitude,
    REPLACE(per_capita_income,'$','')::NUMERIC,
    REPLACE(yearly_income,'$','')::NUMERIC,
    REPLACE(total_debt,'$','')::NUMERIC,
    credit_score,
    num_credit_cards
FROM raw_users;




CREATE TABLE cards (
    id INT PRIMARY KEY,
    client_id INT NOT NULL,
    card_brand TEXT,
    card_type TEXT,
    card_number BIGINT,
    expires DATE,
    cvv INT,
    has_chip BOOLEAN,
    num_cards_issued INT,
    credit_limit NUMERIC(12,2),
    acct_open_date DATE,
    year_pin_last_changed INT,
    card_on_dark_web BOOLEAN
);

INSERT INTO cards
SELECT
    id,
    client_id,
    card_brand,
    card_type,
    card_number::BIGINT,
    TO_DATE(expires, 'MM/YYYY'),
    cvv,
    (UPPER(has_chip) = 'YES'),
    num_cards_issued,
    REPLACE(credit_limit, '$', '')::NUMERIC,
    TO_DATE(acct_open_date, 'MM/YYYY'),
    year_pin_last_changed,
    (UPPER(card_on_dark_web) = 'YES')
FROM raw_cards;





CREATE TABLE transactions (
    id BIGINT PRIMARY KEY,
    transaction_date TIMESTAMP NOT NULL,
    client_id INT NOT NULL,
    card_id INT NOT NULL,
    amount NUMERIC(12,2),
    use_chip TEXT,
    merchant_id INT,
    merchant_city TEXT,
    merchant_state TEXT,
    zip TEXT,
    mcc INT,
    errors TEXT
);

INSERT INTO transactions
SELECT
    id,
    transaction_date,
    client_id,
    card_id,
    REPLACE(amount, '$', '')::NUMERIC,
    use_chip,
    merchant_id,
    merchant_city,
    merchant_state,
    zip,
    mcc,
    NULLIF(errors, '')
FROM raw_transactions;