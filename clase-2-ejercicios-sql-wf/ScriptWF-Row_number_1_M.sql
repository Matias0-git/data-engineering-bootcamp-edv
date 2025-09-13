SELECT
    ROW_NUMBER() OVER (ORDER BY SUM(T2.quantity) DESC) AS ranking,
    T1.product_name,
    SUM(T2.quantity) AS totalquantity
FROM
    products AS T1
JOIN
    order_details AS T2 ON T1.product_id = T2.product_id
GROUP BY
    T1.product_name
ORDER BY
    totalquantity DESC;