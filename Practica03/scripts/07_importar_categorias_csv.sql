/* ==============================================================================
   PRACTICA 03 - IMPORTACION DE LAS 100 CATEGORIAS DESDE CSV
   Archivo: Practica03/seeds/tb_categories_100.csv
     10 categorias principales (ID 1-10, sup_id_category vacio)
     90 subcategorias        (ID 11-100, sup_id_category = ID de su principal)
   Ejecutar con root. La conexion de root necesita OPT_LOCAL_INFILE=1
   (Edit Connection -> Advanced -> Others) y SET GLOBAL local_infile = 1.
   Reemplaza las 07_categorias.sql y 07b_categorias_100.sql.
   ============================================================================== */

USE db_test_7b;
SET GLOBAL local_infile = 1;
SET SQL_SAFE_UPDATES = 0;

/* 1. Quitar productos y categorias anteriores (los productos se recargan despues) */
DELETE FROM tbd_products_users_providers;
DELETE FROM tbd_products_categories;
DELETE FROM tb_products;
DELETE FROM tb_categories WHERE sup_id_category IS NOT NULL;   -- primero las hijas
DELETE FROM tb_categories;                                     -- luego las principales

-- Limpiar de la bitacora las cargas de prueba anteriores
DELETE FROM tb_logs
WHERE table_name IN ('tb_products', 'tbd_products_categories',
                     'tbd_products_users_providers', 'tb_categories')
  AND operation_description NOT LIKE 'Evento%';

ALTER TABLE tb_products   AUTO_INCREMENT = 1;
ALTER TABLE tb_categories AUTO_INCREMENT = 1;
SET SQL_SAFE_UPDATES = 1;

/* 2. Importar el CSV (ajustar la ruta si el repo esta en otro lado) */
LOAD DATA LOCAL INFILE 'C:/240483/practicas_BDN_240483-el-buenas/Practica03/seeds/tb_categories_100.csv'
INTO TABLE tb_categories
FIELDS TERMINATED BY ','
LINES TERMINATED BY '\r\n'
IGNORE 1 LINES
(category_id, name, description, @sup)
SET sup_id_category = NULLIF(@sup, '');

/* 3. Verificacion: 100 = 10 principales + 90 subcategorias */
SELECT COUNT(*) AS total_categorias,
       SUM(sup_id_category IS NULL)     AS principales,
       SUM(sup_id_category IS NOT NULL) AS subcategorias
FROM tb_categories;

SELECT p.name AS categoria, COUNT(c.category_id) AS subcategorias
FROM tb_categories p
LEFT JOIN tb_categories c ON c.sup_id_category = p.category_id
WHERE p.sup_id_category IS NULL
GROUP BY p.category_id, p.name
ORDER BY p.category_id;

SELECT COUNT(*) AS productos FROM tb_products;   -- 0, listo para recargar con los sellers
