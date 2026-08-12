#KPI1_________________________________
SELECT 
CASE 
WHEN DAYOFWEEK(STR_TO_DATE(o.order_purchase_timestamp,'%d-%m-%Y %H:%i')) IN (1,7)
THEN 'Weekend'
ELSE 'Weekday'
END AS day_type,

COUNT(DISTINCT o.order_id) AS total_orders,
ROUND(SUM(p.payment_value),2) AS total_payment,
ROUND(AVG(p.payment_value),2) AS avg_payment

FROM olist_orders_dataset o
JOIN olist_order_payments_dataset p
ON o.order_id = p.order_id

GROUP BY day_type;

##KPI2_____________________________________________________
SELECT 
COUNT(DISTINCT o.order_id) AS orders_with_review5_creditcard
FROM olist_orders_dataset o
JOIN olist_order_reviews_dataset r
ON o.order_id = r.order_id
JOIN olist_order_payments_dataset p
ON o.order_id = p.order_id
WHERE r.review_score = 5
AND p.payment_type = 'creditcard';


#KPI3________________________
SELECT 
AVG(
DATEDIFF(
STR_TO_DATE(o.order_delivered_customer_date,'%d-%m-%Y %H:%i'),
STR_TO_DATE(o.order_purchase_timestamp,'%d-%m-%Y %H:%i')
)
) AS avg_delivery_days
FROM olist_orders_dataset o
JOIN olist_order_items_dataset i
ON o.order_id = i.order_id
JOIN olist_products_dataset p
ON i.product_id = p.product_id
WHERE p.product_category_name = 'PETSHOP'
AND o.order_delivered_customer_date IS NOT NULL;


# KPI 5_________________________
SELECT 
r.review_score,
AVG(
DATEDIFF(
STR_TO_DATE(o.order_delivered_customer_date,'%d-%m-%Y %H:%i'),
STR_TO_DATE(o.order_purchase_timestamp,'%d-%m-%Y %H:%i')
)
) AS avg_shipping_days
FROM olist_orders_dataset o
JOIN olist_order_reviews_dataset r
ON o.order_id = r.order_id
WHERE o.order_delivered_customer_date IS NOT NULL
GROUP BY r.review_score
ORDER BY r.review_score;

#KPI4
SELECT ROUND(AVG(p.payment_value),2)
FROM olist_orders_dataset o
JOIN olist_customers_dataset c
ON o.customer_id = c.customer_id
JOIN olist_order_payments_dataset p
ON o.order_id = p.order_id
WHERE LOWER(c.customer_city) = 'sao paulo';

SELECT ROUND(AVG(i.price),2)
FROM olist_orders_dataset o
JOIN olist_customers_dataset c
ON o.customer_id = c.customer_id
JOIN olist_order_items_dataset i
ON o.order_id = i.order_id
WHERE LOWER(c.customer_city) = 'sao paulo';

