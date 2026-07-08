
/*==============================================================
  Revenue Analysis
==============================================================*/

--Оборот по годам
select 
	extract(year from transaction_date) as year,
	sum(amount) as yearly_total_amount
from transactions
group by year
order by year;

--Оборот по месяцам
select 
	date_trunc('month', transaction_date) as month,
	sum(amount) as monthly_total_amount
from transactions
group by month 
order by month;

--Рост оборота MoM
with monthly_cte as(
select 
date_trunc('month',transaction_date) as month,
sum(amount) as amount
from transactions
group by month
order by month
)
select 
	month,
	amount,
	lag(amount,1) over (order by month) as prev_amount,
	ROUND((amount-lag(amount,1) over (order by month))/lag(amount,1) over (order by month)*100,1) as MoM
from monthly_cte;

--Рост оборота YoY
with monthly_cte as(
select 
date_trunc('month',transaction_date) as month,
sum(amount) as amount
from transactions
group by month
order by month
)
select 
	month,
	amount,
	lag(amount,12) over (order by month) as prev_amount,
	ROUND((amount-lag(amount,12) over (order by month))/lag(amount,12) over (order by month)*100,1) as YoY
from monthly_cte;

--Средний чек по месяцам
select 
date_trunc('month',transaction_date) as month,
ROUND(avg(amount),1) as avg_amount
from transactions
group by month;

/*==============================================================
  Customer Analysis
==============================================================*/

--ТОП-10 клиентов по расходам
with top_cte as(
	select 
	client_id, 
	sum(amount) as total_amount,
	row_number() over(order by sum(amount) desc,client_id) as top 
	--Доп. сортировка по client_id на случай, если есть одинаковые суммы, чтобы результат (порядок) не менялся
	--можно использовать rank или dense_rank, если нам не нужно ровно 10 строк (могут выдать больше строк при одинаковых значениях)
	from transactions
	group by client_id
	)
select * from top_cte
where top<=10;

--ТОП-10 клиентов по количеству покупок
--Клиенты с самым высоким средним чеком
--Клиенты с самым большим количеством карт
--Клиенты с самым высоким доходом
--Доход vs расходы клиента
--Debt-to-Income Ratio
--Клиенты с высоким долгом и низким Credit Score

/*==============================================================
  Merchant Analysis
==============================================================*/

--Самые прибыльные MCC
--Самые популярные MCC
--Доля каждой категории MCC
--Средний чек по MCC
--ТОП Merchant
--Merchant с самым высоким Fraud Rate
--Regional Analysis
--Анализ по штатам
--Анализ по городам
--Средний чек по штатам
--Fraud Rate по штатам

/*==============================================================
  Card Analysis
==============================================================*/

--Debit vs Credit
--Visa vs Mastercard vs Discover vs Amex
--Chip vs Swipe
--Fraud по брендам карт
--Fraud по типу карты

/*==============================================================
  Customer Segmentation
==============================================================*/

--RFM-анализ клиентов
--ABC-анализ клиентов по обороту