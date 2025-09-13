SELECT
    T1.customer_id,
    T1.order_id,
    T1.employee_id,
    T1.order_date,
    T1.required_date,
    SUM(T2.unit_price * T2.quantity) AS sumorderamount
FROM
    orders AS T1
JOIN
    order_details AS T2 ON T1.order_id = T2.order_id
GROUP BY
    T1.customer_id,
    T1.order_id,
    T1.employee_id,
    T1.order_date,
    T1.required_date
ORDER BY
    T1.customer_id,
    T1.order_id;