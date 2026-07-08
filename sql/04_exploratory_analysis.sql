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

--Дубликаты пользователей
select 
id, count(*) as users_duplicate_count
from users
group by id
having count(*)>1;

--Дубликаты карт
select
id, count(*) as cards_duplicate_count
from cards  
group by id 
having count(*)>1;

--Дубликаты транзакций
select
id, count(*) as transaction_duplicate_count
from transactions  
group by id 
having count(*)>1;

--Проверка отрицательных сумма
select
count(*)
from transactions
where amount <0;

--Проверка клиентов без карт
select 
u.id as user_id 
from users u
left join cards c on u.id=c.client_id 
where c.id is null;

--Проверка карт без клиентов
select
c.id as card_id
from cards c 
left join users u on u.id=c.client_id 
where u.id is null;

--Проверка транзакций без карт
select 
t.id as transaction_id
from transactions t 
left join cards c on c.id=t.card_id 
where c.id is null;

--Проверка транзакций без пользователей
select 
t.id as transaction_id
from transactions t 
left join users u on u.id=t.client_id 
where u.id is null;

--Проверка MCC без описания
select 
mcc 
from mcc_codes
where description is null;


/*==============================================================
  SECTION 3. Users Analysis
==============================================================*/


--Распределение по полу
select 
gender, count(*) as count, (count(*)/SUM(count(*)) over ())*100 as percentage
from users
group by gender;

--Средний возраст
select 
ROUND(avg(current_age)) as avg_age
from users;

--Минимальный возраст
select 
min(current_age) as min_age
from users;

--Максимальный возраст
select 
max(current_age) as max_age
from users;

--Возрастные группы
select 
case 
	when current_age<25 then '18-24'
	when current_age between 25 and 34 then '25-34'
	when current_age between 35 and 44 then '35-44'
	when current_age between 45 and 54 then '45-54'
	when current_age between 55 and 64 then '55-64'
	else '65+'
end as age_group,
count(*) as users_count,
count(*)/sum(count(*)) over()*100 as percentage
from users
group by 1
order by 1;


--Средний Credit Score
select
ROUND(avg(credit_score)) as avg_credit_score
from users;

--Распределение Credit Score 480 850
select 
case 
	when credit_score <= 600 then '480-600'
	when credit_score between 601 and 700 then '601-700'
	when credit_score between 701 and 800 then '701-800'
	when credit_score >=801 then '801+'
end as credit_score_group,
count(*) as count,
count(*)/sum(count(*)) over()*100 as percentage
from users
group by 1
order by 1;

--Средний доход
select 
round(avg(yearly_income)) as avg_yearly_income
from users;

--Максимальный доход
select 
max(yearly_income) as max_early_income
from users;

--Средний долг
select 
round(avg(total_debt)) as avg_total_debt
from users;

--Среднее количество карт
select 
count(*)/count(distinct client_id) as avg_cards_per_user
from cards;

--Средний доход по полу
select 
gender, ROUND(avg(yearly_income),1) as avg_yearly_income
from users 
group by gender;

--Средний Credit Score по полу
select 
gender, ROUND(avg(credit_score),1) as avg_credit_score
from users 
group by gender;


/*==============================================================
  SECTION 4. Cards Analysis
==============================================================*/

--Количество карт каждого бренда
--Debit vs Credit
--Карты с Chip
--Карты без Chip
--Средний кредитный лимит
--Максимальный лимит
--Минимальный лимит
--Карты на Dark Web
--Среднее количество выпущенных карт
--Средний лимит по бренду
--Средний лимит Debit/Credit









/*SECTION 5. Transactions Analysis
Транзакции по годам
Транзакции по месяцам
Транзакции по дням недели
Транзакции по часам
ТОП-20 городов
ТОП-20 штатов
ТОП-20 MCC
Средний чек по MCC
Самые большие покупки
Самые маленькие покупки
Количество возвратов
Средний возврат
Chip vs Swipe
Средний чек Chip/Swipe
ТОП Merchant
SECTION 6. Fraud Analysis
Количество Fraud
Fraud Rate
Fraud по годам
Fraud по месяцам
Fraud по дням недели
Fraud по часам
Fraud по MCC
Fraud по Card Brand
Fraud по Card Type
Fraud по Gender
Fraud по Age Group
Fraud по State
Fraud по Merchant
Самые опасные MCC
Самые опасные города
Самые опасные штаты
SECTION 7. Summary Statistics
COUNT
MIN
MAX
AVG
STDDEV
VARIANCE
Квартили
Percentile 95
Percentile 99
Распределение размеров покупок
📁 05_business_analysis.sql
Revenue Analysis
Оборот по годам
Оборот по месяцам
Рост оборота MoM
Рост оборота YoY
Средний чек по месяцам
Customer Analysis
ТОП-10 клиентов по расходам
ТОП-10 клиентов по количеству покупок
Клиенты с самым высоким средним чеком
Клиенты с самым большим количеством карт
Клиенты с самым высоким доходом
Доход vs расходы клиента
Debt-to-Income Ratio
Клиенты с высоким долгом и низким Credit Score
Merchant Analysis
Самые прибыльные MCC
Самые популярные MCC
Доля каждой категории MCC
Средний чек по MCC
ТОП Merchant
Merchant с самым высоким Fraud Rate
Regional Analysis
Анализ по штатам
Анализ по городам
Средний чек по штатам
Fraud Rate по штатам
Card Analysis
Debit vs Credit
Visa vs Mastercard vs Discover vs Amex
Chip vs Swipe
Fraud по брендам карт
Fraud по типу карты
Customer Segmentation
RFM-анализ клиентов
ABC-анализ клиентов по обороту
📁 06_window_functions.sql
Ranking
ROW_NUMBER()
RANK()
DENSE_RANK()
Navigation
LAG()
LEAD()
Разница между транзакциями
Время между покупками
Running Aggregates
Running Total
Running Count
Running Average
Running Max
Running Min
Window Aggregates
MAX OVER()
MIN OVER()
AVG OVER()
SUM OVER()
COUNT OVER()
Distribution
NTILE(4)
NTILE(10)
PERCENT_RANK()
CUME_DIST()
Value Functions
FIRST_VALUE()
LAST_VALUE()
NTH_VALUE()
Business Cases
Первая покупка клиента
Последняя покупка клиента
Самая дорогая покупка клиента
Доля покупки от всех расходов клиента
Клиенты с растущими расходами
Подозрительные серии транзакций*/

