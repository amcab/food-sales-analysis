-- 1. Crear tabla limpia extrayendo números de precio y rating
CREATE TABLE food_sales_clean AS
SELECT
    "Sub Category"                                           AS categoria,
    "Title"                                                  AS producto,
    TRY_CAST(REGEXP_EXTRACT(REPLACE(Price, '$', ''), '[0-9]+\.[0-9]+') AS DOUBLE) AS precio,
    "Discount"                                               AS descuento,
    TRY_CAST(REGEXP_EXTRACT(Rating, '[0-9]+\.?[0-9]*') AS DOUBLE) AS rating,
    TRY_CAST(REGEXP_EXTRACT(Rating, 'based on ([0-9]+)', 1) AS INTEGER) AS num_reviews,
    "Feature"                                                AS caracteristicas,
    "Product Description"                                    AS descripcion
FROM food_sales;

-- 2. Verificar calidad de los datos
SELECT 
    COUNT(*) AS total_filas,
    COUNT(precio) AS filas_con_precio,
    COUNT(rating) AS filas_con_rating,
    COUNT(num_reviews) AS filas_con_reviews
FROM food_sales_clean;
