--=============================================================
-- : Restaurant AI Analytics
-- : 06_delivery_analysis.sql
-- : Ihuoma Ebere Lucio
-- : Restaurant Delivery Insights
--============================================================
--=============================================================
-- : Business Question 1    
-- : What is the delivery vs Dine-in revenue?
--=============================================================
SELECT
    delivery_type,
    SUM(meal_amount) AS Revenue
FROM restaurant_reviews
WHERE delivery_type IN ('Delivery', 'Dine-in')
GROUP BY delivery_type;
--=============================================================
-- : Business Question 2    
-- : What is the delivery vs Dine-in rating?
--=============================================================
SELECT
    delivery_type,
    ROUND(AVG(rating), 2) AS Ratings
FROM restaurant_reviews
WHERE delivery_type IN ('Delivery', 'Dine-in')
GROUP BY delivery_type;
--=============================================================
-- : Business Question 3   
-- : What is the delivery order percentage?
--=============================================================
SELECT
    delivery_type,
   ROUND(SUM(number_ordered) * 100.0/
   (SELECT SUM(number_ordered)
   FROM restaurant_reviews), 2) AS order_percentage
FROM restaurant_reviews
WHERE delivery_type IN ('Delivery')
GROUP BY delivery_type;
--=============================================================
-- : Business Question 4  
-- : What is the most popular delivery meal?
--=============================================================
SELECT
    meal_type,
   SUM(number_ordered) AS total_ordered
FROM restaurant_reviews
WHERE delivery_type IN ('Delivery')
GROUP BY meal_type
ORDER BY total_ordered DESC
LIMIT 1;
--=============================================================
-- : Business Question 5  
-- : What is the most popular dine-in meal?
--=============================================================
SELECT
    meal_type,
   SUM(number_ordered) AS total_ordered
FROM restaurant_reviews
WHERE delivery_type IN ('Dine-in')
GROUP BY meal_type
ORDER BY total_ordered DESC
LIMIT 1;
