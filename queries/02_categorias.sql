--Cuántos productos hay en cada Sub Category
SELECT categoria, COUNT(PRODUCTO) AS productos_por_categoria, 
FROM food_sales_clean
GROUP BY categoria
ORDER BY productos_por_categoria DESC;

--Precio medio por categoría (comparar cuáles son más caras)
SELECT categoria, ROUND(AVG(precio),2) AS precio_medio_por_categoria
FROM food_sales_clean
GROUP BY categoria
ORDER BY precio_medio_por_categoria DESC;

