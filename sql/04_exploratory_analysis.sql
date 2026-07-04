/*==============================================================
  PROJECT: Credit Card Fraud Detection
  FILE: 04_exploratory_analysis.sql

  PURPOSE:
  Exploratory Data Analysis (EDA)

  AUTHOR: Raukhat Rozakhunov
==============================================================*/

/*==============================================================
  SECTION 1. DATASET OVERVIEW
==============================================================*/

--Количество пользователей
select 
count(*) as users_count
from users;

--Количество карт
select 
count(*) as cards_count
from cards;

--Количество транзакций
select 
count(*) as transactions_count
from transactions;

--Количество MCC
select 
count(*) as mcc_codes_count
from mcc_codes;

--Количество Fraud Labels
select 
count(*) as fraud_labels_count
from fraud_labels;

--Общая сумма операций
select 
sum(amount) as total_amount
from transactions; 

--Средний чек
select 
avg(amount) as avg_amount
from transactions;

--Максимальный платеж
select 
max(amount) as max_amount
from transactions;

--Минимальный платеж
select 
min(amount) as min_amount
from transactions;

--Медианный платеж
select 
PERCENTILE_CONT(0.5) within group (order by amount) as median_amount
from transactions;

--дата первой и последней транзакции
select
    MIN(transaction_date) AS first_transaction,
    MAX(transaction_date) AS last_transaction
FROM transactions;


/*==============================================================
  SECTION 2. DATA QUALITY CHECK
==============================================================*/

--Проверка NULL в users
select 

SUM(case when id is null then 1 else 0 end) as id_nulls,
SUM(case when current_age is null then 1 else 0 end) as current_age_nulls,
SUM(case when retirement_age is null then 1 else 0 end) as retirement_age_nulls,
SUM(case when birth_year is null then 1 else 0 end) as birth_year_nulls,
SUM(case when birth_month is null then 1 else 0 end) as birth_month_nulls,
SUM(case when gender is null then 1 else 0 end) as gender_nulls,
SUM(case when address is null then 1 else 0 end) as address_nulls,
SUM(case when latitude is null then 1 else 0 end) as latitude_nulls,
SUM(case when longitude is null then 1 else 0 end) as longitude_nulls,
SUM(case when per_capita_income is null then 1 else 0 end) as per_capita_income_nulls,
SUM(case when yearly_income is null then 1 else 0 end) as yearly_income_nulls,
SUM(case when total_debt is null then 1 else 0 end) as total_debt_nulls,
SUM(case when credit_score is null then 1 else 0 end) as credit_score_nulls,
SUM(case when num_credit_cards is null then 1 else 0 end) as num_credit_cards_nulls

FROM users;

--Проверка NULL в cards
select 

SUM(case when id is null then 1 else 0 end) as id_nulls,
SUM(case when client_id is null then 1 else 0 end) as client_id_nulls,
SUM(case when card_brand is null then 1 else 0 end) as card_brand_nulls,
SUM(case when card_type is null then 1 else 0 end) as card_type_nulls,
SUM(case when card_number is null then 1 else 0 end) as card_number_nulls,
SUM(case when expires is null then 1 else 0 end) as expires_nulls,
SUM(case when cvv is null then 1 else 0 end) as cvv_null,
SUM(case when has_chip is null then 1 else 0 end) as has_chip_nulls,
SUM(case when num_cards_issued is null then 1 else 0 end) as num_cards_issued_nulls,
SUM(case when credit_limit is null then 1 else 0 end) as credit_limit_nulls,
SUM(case when acct_open_date is null then 1 else 0 end) as acct_open_date_nulls,
SUM(case when year_pin_last_changed is null then 1 else 0 end) as year_pin_last_changed_nulls,
SUM(case when card_on_dark_web is null then 1 else 0 end) as card_on_dark_web_nulls

from cards;


--Проверка NULL в transactions
select

SUM(case when id is null then 1 else 0 end) as id_nulls,
SUM(case when transaction_date is null then 1 else 0 end) as transaction_date_nulls,
SUM(case when client_id is null then 1 else 0 end) as client_id_nulls,
SUM(case when card_id is null then 1 else 0 end) as card_id_nulls,
SUM(case when amount is null then 1 else 0 end) as amount_nulls,
SUM(case when use_chip is null then 1 else 0 end) as use_chip_nulls,
SUM(case when merchant_id is null then 1 else 0 end) as merchant_id_nulls,
SUM(case when merchant_city is null then 1 else 0 end) as merchant_city_nulls,
SUM(case when merchant_state is null then 1 else 0 end) as merchant_state_nulls,
SUM(case when zip is null then 1 else 0 end) as zip_nulls,
SUM(case when mcc is null then 1 else 0 end) as mcc_nulls,
SUM(case when errors is null then 1 else 0 end) as errors_nulls

from transactions;

--Проверка NULL в fraud_labels
select 
SUM(case when transaction_id is null then 1 else 0 end) as transaction_id_nulls,
SUM(case when is_fraud is null then 1 else 0 end) as is_fraud_nulls
from fraud_labels;

--Проверка NULL в mcc_codes
select 
SUM(case when mcc is null then 1 else 0 end) as mcc_nulls,
SUM(case when description is null then 1 else 0 end) as description_nulls
from mcc_codes;


