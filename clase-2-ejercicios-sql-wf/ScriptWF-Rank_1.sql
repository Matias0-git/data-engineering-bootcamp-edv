SELECT
    T1.customer_id,
    T1.company_name,
    SUM(T3.unit_price * T3.quantity) AS "Total Sales",
    RANK() OVER (ORDER BY SUM(T3.unit_price * T3.quantity) DESC) AS "Rank"
FROM
    customers AS T1
JOIN
    orders AS T2 ON T1.customer_id = T2.customer_id
JOIN
    order_details AS T3 ON T2.order_id = T3.order_id
GROUP BY
    T1.customer_id,
    T1.company_name
ORDER BY
    "Rank" ASC;