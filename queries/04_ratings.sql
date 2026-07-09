--Productos con rating más alto y más reviews
SELECT categoria, producto, rating, num_reviews
FROM food_sales_clean
WHERE rating IS NOT NULL AND num_reviews >= 50
ORDER BY rating DESC, num_reviews DESC
LIMIT 10;

--Consulta 6 — Rating medio por categoría
SELECT categoria, ROUND(AVG(rating),2) AS rating_medio_por_categoria, COUNT(rating) AS productos_valorados
FROM food_sales_clean
GROUP BY categoria 
ORDER BY rating_medio_por_categoria DESC;

--Consulta 7 — Productos con más reviews (los más populares)
SELECT categoria, producto, num_reviews FROM food_sales_clean
WHERE num_reviews IS NOT NULL
ORDER BY num_reviews DESC
LIMIT 10;
