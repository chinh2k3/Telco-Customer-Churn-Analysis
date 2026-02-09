select 
	Contract,
    count(*) total_customer,
    sum(case when churn = 'Yes' then 1 else 0 end) churn_customer,
	round(sum(case when churn = 'Yes' then 1 else 0 end) * 100.0 / count(*), 2) churn_rate
from customer_churn.telco_churn
group by Contract;
-- Insight:
-- Month-to-month customers exhibit significantly higher churn rates compared to long-term contract customers.

select 
	PaperlessBilling,
    PaymentMethod,
    count(*) total_customer,
    sum(case when churn = 'Yes' then 1 else 0 end) churn_customer,
	round(sum(case when churn = 'Yes' then 1 else 0 end) * 100.0 / count(*), 2) churn_rate
from customer_churn.telco_churn
group by PaperlessBilling, PaymentMethod
order by churn_rate desc;
-- Insight:
-- Customers enrolled in automatic payment methods exhibit significantly lower churn rates,
-- indicating stronger retention and lower friction in recurring payments

select 
  churn,
  round(avg(TotalCharges),2) avg_total,
  round(avg(MonthlyCharges), 2) avg_month
from customer_churn.telco_churn
group by churn;

-- Insight:
-- Churned customers tend to pay higher monthly fees but have lower total lifetime charges, indicating that customers who leave are typically high-paying but short-tenure users. 
-- This suggests dissatisfaction or price sensitivity during early usage periods.

select 
	Contract,
    round(avg(MonthlyCharges), 2) avg_month,
    round(sum(case when churn = 'Yes' then 1 else 0 end) * 100.0 / count(*), 2) churn_rate
from customer_churn.telco_churn
group by Contract;
-- Insight:
-- Customers with month-to-month contracts not only experience the highest churn but also the highest monthly costs. 
-- Meanwhile, customers with longer-term contracts pay lower fees and experience significantly lower churn.




