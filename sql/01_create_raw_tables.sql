CREATE TABLE raw_transactions (
    id BIGINT PRIMARY KEY,
    transaction_date TIMESTAMP,
    client_id INT,
    card_id INT,
    amount TEXT,
    use_chip TEXT,
    merchant_id INT,
    merchant_city TEXT,
    merchant_state TEXT,
    zip TEXT,
    mcc INT,
    errors TEXT
);

CREATE TABLE raw_users (
    id INT PRIMARY KEY,
    current_age INT,
    retirement_age INT,
    birth_year INT,
    birth_month INT,
    gender TEXT,
    address TEXT,
    latitude NUMERIC(9,6),
    longitude NUMERIC(9,6),
    per_capita_income TEXT,
    yearly_income TEXT,
    total_debt TEXT,
    credit_score INT,
    num_credit_cards INT
);

CREATE TABLE raw_cards (
    id INT PRIMARY KEY,
    client_id INT,
    card_brand TEXT,
    card_type TEXT,
    card_number TEXT,
    expires TEXT,
    cvv INT,
    has_chip TEXT,
    num_cards_issued INT,
    credit_limit TEXT,
    acct_open_date TEXT,
    year_pin_last_changed INT,
    card_on_dark_web TEXT
);