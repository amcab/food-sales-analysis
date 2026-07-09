-- Los 10 productos más caros
SELECT categoria, producto, precio
FROM food_sales_clean
WHERE precio IS NOT NULL
ORDER BY precio DESC
LIMIT 10;

-- El producto más caro de cada categoría
SELECT categoria, producto, precio
FROM (
    SELECT 
        categoria, 
        producto, 
        precio,
        ROW_NUMBER() OVER (PARTITION BY categoria ORDER BY precio DESC) AS ranking
    FROM food_sales_clean
    WHERE precio IS NOT NULL
)
WHERE ranking = 1
ORDER BY precio DESC;
