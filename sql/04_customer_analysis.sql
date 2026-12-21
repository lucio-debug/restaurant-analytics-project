--=============================================================
-- : Restaurant AI Analytics
-- : 04_customer_analysis.sql
-- : Ihuoma Ebere Lucio
-- : Customer Analysis And Behaviour
--============================================================
--=============================================================
-- : Business Question 1    
-- : Who are the top 10 spenders?
--=============================================================
SELECT 
    customer_name,
    SUM(meal_amount) AS meal_amount
FROM restaurant_reviews
GROUP BY customer_name
ORDER BY meal_amount DESC
LIMIT 10;
--=============================================================
-- : Business Question 2  
-- : What does an average customer spend?
--=============================================================
SELECT 
    ROUND(AVG(total_spent), 2) AS average_customer_spend
FROM (SELECT customer_name, SUM(meal_amount) AS total_spent
    FROM restaurant_reviews
    GROUP BY customer_name)
AS customer_totals;
--=============================================================
-- : Business Question 3  
-- : What is the highest single purchase by a customer?
--=============================================================
SELECT
    customer_name,
   meal_amount
FROM restaurant_reviews
ORDER BY meal_amount DESC
LIMIT 1;
--=============================================================
-- : Business Question 4 
-- : What is the customer ranking?
--=============================================================
SELECT
    customer_name,
    SUM(meal_amount) AS total_spent,
    RANK() OVER (ORDER BY SUM(meal_amount) DESC) 
    AS customer_rank
FROM restaurant_reviews
GROUP BY customer_name
ORDER BY customer_rank;
--=============================================================
-- : Business Question 5
-- : Who are the repeat customers?
--=============================================================
SELECT
    customer_name,
    COUNT(*) AS visits 
FROM restaurant_reviews
GROUP BY customer_name
HAVING COUNT(*) > 1
ORDER BY visits DESC;
--=============================================================
-- : Business Question 6
-- : What is the customer lifetime value (simulated)
--=============================================================
SELECT
    customer_name,
    ROUND(AVG(meal_amount), 2) AS avg_order_value,
    COUNT(*) AS visits_per_year,
    ROUND(SUM(meal_amount) * 3, 2) AS simulated_lifetime_value
FROM restaurant_reviews
GROUP BY customer_name
ORDER BY simulated_lifetime_value;
 