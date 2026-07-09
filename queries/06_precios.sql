--Consulta 11 — Clasificar productos por rango de precio
SELECT 
	CASE 
		WHEN precio < 20 THEN 'Barato(<20)'
		WHEN precio BETWEEN 20 AND 100 THEN 'Medio(20-100)'
		ELSE 'Caro(>100)'
	END AS rango_precio,
	COUNT(*) AS total_productos
FROM food_sales_clean
WHERE precio IS NOT NULL
GROUP BY rango_precio
ORDER BY total_productos DESC;

--Consulta 12 — Distribución de precio por categoría
SELECT 
	categoria, 
	CASE 
		WHEN precio < 20 THEN 'Barato(<20)'
		WHEN precio BETWEEN 20 AND 100 THEN 'Medio(20-100)'
		ELSE 'Caro(>100)'
	END AS rango_precio,
	COUNT(*) AS total_productos
FROM food_sales_clean
WHERE precio IS NOT NULL
GROUP BY categoria, rango_precio
ORDER BY categoria, rango_precio;
ORDER BY total_productos DESC
	
	
