SELECT
    T1.category_name,
    T2.product_name,
    T3.unit_price,
    T3.quantity,
    SUM(T3.unit_price * T3.quantity) AS totalsales
FROM
    categories AS T1
JOIN
    products AS T2 ON T1.category_id = T2.category_id
JOIN
    order_details AS T3 ON T2.product_id = T3.product_id
GROUP BY
    T1.category_name,
    T2.product_name,
    T3.unit_price,
    T3.quantity
ORDER BY
    T1.category_name,
    T2.product_name;