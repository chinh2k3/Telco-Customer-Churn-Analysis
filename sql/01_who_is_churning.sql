/*
- Analysis: Customer Demographic Churn Profile
- Business Question: What types of customers are more likely to churn?*/

select 
	gender,
    count(*) as total_customer,
    sum(case when churn = 'Yes' then 1 else 0 end) as churned_customer,
    round(sum(case when churn = 'Yes' then 1 else 0 end) * 100.0 / count(*),2) as churn_rate
from customer_churn.telco_churn
group by gender;

-- Insight:
-- Customer churn rate between male and female customers is nearly identical (26.92% vs 26.16%)
-- indicating that gender is not a significant factor influencing churn behavior.

select 
	SeniorCitizen,
	count(*) as total_customer,
    sum(case when churn = 'Yes' then 1 else 0 end) as churned_customer,
    round(sum(case when churn = 'Yes' then 1 else 0 end) * 100.0 / count(*),2) as churn_rate
from customer_churn.telco_churn
group by SeniorCitizen;

-- Insight:
-- Although senior customers represent a smaller portion of the customer base, 
-- their churn rate is nearly 1.8x higher than non-senior customers, making them a high-risk customer segment.

-- Recommendation:
-- The company should provide simplified service plans, dedicated customer support, and targeted retention programs for senior customers to reduce churn risk.

select 
	Partner,
	count(*) as total_customer,
    sum(case when churn = 'Yes' then 1 else 0 end) as churned_customer,
    round(sum(case when churn = 'Yes' then 1 else 0 end) * 100.0 / count(*),2) as churn_rate
from customer_churn.telco_churn
group by Partner;

-- Insight:
-- Customers without partners are significantly more likely to churn compared to those with partners
-- suggesting that household stability is associated with higher customer retention.

select 
	Dependents,
	count(*) as total_customer,
    sum(case when churn = 'Yes' then 1 else 0 end) as churned_customer,
    round(sum(case when churn = 'Yes' then 1 else 0 end) * 100.0 / count(*),2) as churn_rate
from customer_churn.telco_churn
group by Dependents

-- Insight:
-- Customers without dependents show nearly double the churn rate compared to those with dependents
-- indicating that family customers tend to be more loyal.

/*
Summary:
Churn behavior is strongly influenced by customer lifestyle characteristics.
Senior customers exhibit higher churn risk due to usability challenges,
while family-based customers demonstrate stronger loyalty driven by stability needs.
Single customers show higher switching behavior, highlighting the importance of
personalized experience and service attractiveness in retention strategies.
*/

