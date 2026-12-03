

-- Q1.Revenue split between male and female
SELECT gender,SUM(purchase_amount) FROM retail_user
GROUP BY gender

-- Q2.Which Customer used a discount and still spend more 
SELECT customer_id,purchase_amount FROM retail_user
WHERE discount_applied = 'Yes' 
GROUP by customer_id,purchase_amount
HAVING purchase_amount >= (SELECT AVG(purchase_amount) FROM retail_user)
ORDER by customer_id

-- Top 5 Product with highest avg review Rating
SELECT item_purchased
FROM 
retail_user,
AVG(review_rating) a
GROUP BY item_purchased
