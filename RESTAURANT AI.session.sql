
SELECT
COUNT(*) AS total_reviews,
ROUND(AVG(rating), 2) AS average_rating,
MIN(rating) AS minimum_rating,
MAX(rating) AS maximum_rating
FROM restaurant_reviews;