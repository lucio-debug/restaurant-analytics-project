--=============================================================
-- : Restaurant AI Analytics
-- : 07_review_analysis.sql
-- : Ihuoma Ebere Lucio
-- : Restaurant Customer Satisfaction
--============================================================
--=============================================================
-- : Business Question 1    
-- : What is the Rating distribution?
--=============================================================
SELECT
    rating,
    COUNT(*) review_count
    FROM restaurant_reviews
    GROUP BY rating
    ORDER BY rating;
--=============================================================
-- : Business Question 2    
-- : What is the Positive VS negative reviews?
--=============================================================
SELECT
CASE 
    WHEN rating >= 4 THEN 'Positive'
    WHEN rating = 3 THEN 'Neutral'
    ELSE 'Negative'
END AS sentiment,
COUNT(*) AS review_count
FROM restaurant_reviews
GROUP BY sentiment;
--=============================================================
-- : Business Question 3 
-- : What is the Five-star percentage?
--=============================================================
SELECT 
    ROUND(COUNT(*) * 100.0 /
    (SELECT COUNT(*) FROM restaurant_reviews
    ), 2) AS five_star_percent
FROM restaurant_reviews
WHERE rating = 5;
--=============================================================
-- : Business Question 4
-- : What is the One-star percentage?
--=============================================================
SELECT 
    ROUND(COUNT(*) * 100.0 /
    (SELECT COUNT(*) FROM restaurant_reviews
    ), 2) AS one_star_percent
FROM restaurant_reviews
WHERE rating = 1;
--=============================================================
-- : Business Question 5
-- : average meal rating
--=============================================================
SELECT 
    meal_type,
    ROUND(AVG(rating), 2) AS avg_rating
FROM restaurant_reviews
GROUP BY meal_type
ORDER BY avg_rating DESC;
--=============================================================
-- : Business Question 6
-- : What is the Average rating by location?
--=============================================================
SELECT
    restaurant_location,
     ROUND(AVG(rating), 2) AS avg_rating
FROM restaurant_reviews
GROUP BY restaurant_location
ORDER BY avg_rating DESC;