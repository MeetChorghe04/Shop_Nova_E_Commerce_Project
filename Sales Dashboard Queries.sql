select * from orders;
SELECT CONCAT(ROUND(SUM(final_amount_inr)/1000000,2),'M') AS Total_Revenue,

 CONCAT(ROUND(COUNT(DISTINCT order_id)/1000,2),'K') AS Total_Orders,

 CONCAT(ROUND(SUM(final_amount_inr)/COUNT(DISTINCT order_id)/1000,2),'K') AS AOV,

CONCAT(ROUND(SUM(quantity)/1000,2),'K') AS Total_Quantity,

 ROUND(AVG(shipping_days),2) AS Avg_Shipping_Days
FROM orders;

SELECT concat(ROUND((COUNT(DISTINCT order_id) * 100.0) /
(SELECT COUNT(DISTINCT order_id) FROM orders),2),"%") AS Return_Rate
FROM returns;