select * from campaigns;
SELECT COUNT(DISTINCT customer_id) AS total_customers
FROM customers;
select * from customers;
SELECT COUNT(DISTINCT customer_id) AS new_customers FROM (SELECT customer_id,MIN(order_date) AS first_order
    FROM orders GROUP BY customer_id) t WHERE YEAR(first_order)=2023;
    
SELECT concat(round((SUM(amount_spent_inr)/1000000),2),"M") AS marketing_spend
FROM campaigns;

SELECT concat(round((SUM(Revenue_Generated_INR)/1000000),3),"M") AS campaign_revenue
FROM campaigns;
SELECT ROUND(SUM(revenue_generated_inr) /SUM(amount_spent_inr),2) AS ROAS
FROM campaigns;

SELECT
ROUND(COUNT(order_id)  /COUNT(DISTINCT customer_id),3) AS avg_purchase_frequency
FROM orders;