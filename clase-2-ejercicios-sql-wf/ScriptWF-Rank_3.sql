SELECT
    product_id,
    product_name,
    unit_price,
    RANK() OVER (ORDER BY unit_price DESC) AS Rank
FROM
    products
ORDER BY
    Rank ASC;