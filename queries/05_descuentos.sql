--Análisis de descuentos
--Consulta 8 — Cuántos productos tienen descuento vs no
SELECT 
	CASE 
		WHEN descuento = 'No Discount' THEN 'Sin descuento'
		ELSE 'Con descuento'
	END AS tiene_descuento,	
	COUNT(*) AS total_productos
FROM food_sales_clean
GROUP BY tiene_descuento;

--Consulta 9 — Precio medio: productos con descuento vs sin descuento
SELECT 
	CASE 
		WHEN descuento = 'No Discount' THEN 'Sin descuento'
		ELSE 'Con descuento'
	END AS tiene_descuento,	
	ROUND(AVG(precio),2) AS precio_medio
FROM food_sales_clean
WHERE precio IS NOT NULL
GROUP BY tiene_descuento;

--Consulta 10 — Rating medio: productos con descuento vs sin descuento
SELECT 
	CASE 
		WHEN descuento = 'No Discount' THEN 'Sin descuento'
		ELSE 'Con descuento'
	END AS tiene_descuento,	
	ROUND(AVG(rating),2) AS rating_medio
FROM food_sales_clean
WHERE rating IS NOT NULL
GROUP BY tiene_descuento;
