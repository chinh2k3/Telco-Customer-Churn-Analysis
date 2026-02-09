select
	case
	  when tenure <= 6 then '0-6'
	  when tenure <= 12 then '7-12'
	  when tenure <= 24 then '13-24'
	  else '24+'
	end as tenure_group,
	count(*) total,
	round(sum(case when churn='Yes' then 1 else 0 end)*100/count(*),2) churn_rate

from customer_churn.telco_churn
group by tenure_group
order by churn_rate asc;
-- Insight:
-- Customer churn is heavily concentrated in early lifecycle stages. 
-- Customers in their first 6 months show extremely high churn rate (52.94%), 
-- which decreases steadily as tenure increases, dropping to only 14.04% for customers staying longer than 24 months.


select
	PhoneService,
    InternetService,
	count(*) total_customer,
    sum(case when churn = 'Yes' then 1 else 0 end) churn_customer,
    round(sum(case when churn = 'Yes' then 1 else 0 end) * 100.0 / count(*), 2) churn_rate
from customer_churn.telco_churn
group by PhoneService, InternetService
order by churn_rate asc;
-- Insight:
-- Customers who use phone service only (without internet) show the lowest churn rate (7.4%), indicating highly stable low-complexity service usage.
-- Customers using both PhoneService and Fiber optic internet have extremely high churn rate (41.89%), making this group the highest churn risk segment.


select
	PhoneService,
    MultipleLines,
	count(*) total_customer,
    sum(case when churn = 'Yes' then 1 else 0 end) churn_customer,
    round(sum(case when churn = 'Yes' then 1 else 0 end) * 100.0 / count(*), 2) churn_rate
from customer_churn.telco_churn
group by PhoneService, MultipleLines
order by churn_rate asc;
-- The number of phone lines (single vs multiple) has minimal impact on customer churn, with churn rates remaining relatively similar across segments (~25–29%).

select
	OnlineBackup, 
    OnlineSecurity,
	count(*) total_customer,
    sum(case when churn = 'Yes' then 1 else 0 end) churn_customer,
    round(sum(case when churn = 'Yes' then 1 else 0 end) * 100.0 / count(*), 2) churn_rate
from customer_churn.telco_churn
group by OnlineBackup, OnlineSecurity
order by churn_rate asc;
-- Insight:
-- Churn risk is highest among partially engaged internet users who have not adopted protective services,
--  while both low-engagement (no internet) and highly engaged (full service) customers remain significantly more stable.

select
	DeviceProtection, 
    TechSupport,
	count(*) total_customer,
    sum(case when churn = 'Yes' then 1 else 0 end) churn_customer,
    round(sum(case when churn = 'Yes' then 1 else 0 end) * 100.0 / count(*), 2) churn_rate
from customer_churn.telco_churn
group by DeviceProtection, TechSupport
order by churn_rate asc;
-- Insight:
-- Across multiple service dimensions (security, backup, device protection, and tech support), customers without protective or support services consistently show the highest churn rates (up to 46%),
-- while customers with full service coverage demonstrate significantly lower churn risk.

select
	StreamingTV,
    StreamingMovies,
	count(*) total_customer,
    sum(case when churn = 'Yes' then 1 else 0 end) churn_customer,
    round(sum(case when churn = 'Yes' then 1 else 0 end) * 100.0 / count(*), 2) churn_rate
from customer_churn.telco_churn
group by StreamingTV, StreamingMovies
order by churn_rate asc;

-- Summary:
-- Churn risk follows a non-linear pattern. Low-usage customers remain stable due to low service dependency, 
-- while highly engaged customers exhibit low churn driven by strong ecosystem adoption. 
-- The highest churn risk occurs among moderately engaged customers who seek better service experience without fully committing to premium or bundled services.

