USE db_test_7b;

/* ---------- 8.1 Cantidad de objetos de la base ---------- */
SELECT
  (SELECT COUNT(*) FROM information_schema.tables
    WHERE table_schema = 'db_test_7b' AND table_type = 'BASE TABLE')           AS tablas,       -- 25
  (SELECT COUNT(*) FROM information_schema.triggers
    WHERE trigger_schema = 'db_test_7b')                                        AS triggers,     -- 72
  (SELECT COUNT(*) FROM information_schema.views
    WHERE table_schema = 'db_test_7b')                                          AS vistas,       -- 25
  (SELECT COUNT(*) FROM information_schema.routines
    WHERE routine_schema = 'db_test_7b' AND routine_type = 'PROCEDURE')         AS procedimientos,
  (SELECT COUNT(*) FROM information_schema.routines
    WHERE routine_schema = 'db_test_7b' AND routine_type = 'FUNCTION')          AS funciones,
  (SELECT COUNT(*) FROM information_schema.events
    WHERE event_schema = 'db_test_7b')                                          AS eventos,
  (SELECT COUNT(*) FROM information_schema.referential_constraints
    WHERE constraint_schema = 'db_test_7b')                                     AS llaves_foraneas;

-- Registros por tabla
SELECT table_name, table_rows AS registros_aprox
FROM information_schema.tables
WHERE table_schema = 'db_test_7b' AND table_type = 'BASE TABLE'
ORDER BY table_rows DESC;

SELECT 'tb_users' AS tabla, COUNT(*) AS registros FROM tb_users
UNION ALL SELECT 'tb_people',               COUNT(*) FROM tb_people
UNION ALL SELECT 'tb_products',             COUNT(*) FROM tb_products
UNION ALL SELECT 'tb_categories',           COUNT(*) FROM tb_categories
UNION ALL SELECT 'tbd_products_categories', COUNT(*) FROM tbd_products_categories
UNION ALL SELECT 'tb_logs',                 COUNT(*) FROM tb_logs;

/* ---------- 8.2 Distribucion de los 7,500 usuarios simulados ---------- */
SELECT COUNT(*) AS usuarios_simulados
FROM tb_users WHERE email LIKE '%@sim-ecommerce.com';                           -- 7500

SELECT gender, COUNT(*) AS total FROM tb_people p
JOIN tb_users u ON u.ID = p.id_user WHERE u.email LIKE '%@sim-ecommerce.com'
GROUP BY gender;

SELECT country_code, COUNT(*) AS total FROM tb_people p
JOIN tb_users u ON u.ID = p.id_user WHERE u.email LIKE '%@sim-ecommerce.com'
GROUP BY country_code ORDER BY total DESC;

/* ---------- 8.3 Proporcion de activos e inactivos ---------- */
SELECT IF(status = 1, 'Activo', 'Inactivo') AS estado, COUNT(*) AS total,
       ROUND(COUNT(*) * 100 / SUM(COUNT(*)) OVER (), 2) AS porcentaje
FROM tb_users WHERE email LIKE '%@sim-ecommerce.com'
GROUP BY status;

/* ---------- 8.4 Productos y su distribucion entre vendedores ---------- */
SELECT COUNT(*) AS total_productos FROM tb_products;                           -- >= 7000

SELECT u.nick AS vendedor, COUNT(*) AS productos
FROM tbd_products_users_providers pp JOIN tb_users u ON u.ID = pp.user_id
GROUP BY u.nick;

/* ---------- 8.5 Categorias o subcategorias con menos de 5 productos ---------- */
SELECT * FROM vw_products_by_category WHERE minimo_5_productos = 'No cumple';  -- 0 filas

/* ---------- 8.6 Productos descontinuados ---------- */
SELECT IF(status = 1, 'Disponible', 'Descontinuado') AS estado, COUNT(*) AS total
FROM tb_products GROUP BY status;

SELECT categoria, subcategoria, disponibles, descontinuados
FROM vw_products_by_category WHERE descontinuados > 0
ORDER BY categoria, subcategoria;

/* ---------- 8.7 Trazabilidad de superadmin y sellers ---------- */
SELECT 'usuarios'  AS origen, cuenta, equipo, operacion, COUNT(*) AS registros
FROM vw_trazabilidad_usuarios  GROUP BY cuenta, equipo, operacion
UNION ALL
SELECT 'people',             cuenta, equipo, operacion, COUNT(*)
FROM vw_trazabilidad_people    GROUP BY cuenta, equipo, operacion
UNION ALL
SELECT 'productos',          cuenta, equipo, operacion, COUNT(*)
FROM vw_trazabilidad_productos GROUP BY cuenta, equipo, operacion;

/* ---------- 8.8 Integridad referencial: registros huerfanos (todo debe dar 0) ---------- */
SELECT
  (SELECT COUNT(*) FROM tb_users u
    WHERE u.email LIKE '%@sim-ecommerce.com'
      AND NOT EXISTS (SELECT 1 FROM tb_people p WHERE p.id_user = u.ID))         AS usuarios_sin_persona,
  (SELECT COUNT(*) FROM tb_people p
    WHERE p.id_user IS NOT NULL
      AND NOT EXISTS (SELECT 1 FROM tb_users u WHERE u.ID = p.id_user))          AS personas_sin_usuario,
  (SELECT COUNT(*) FROM tb_products pr
    WHERE NOT EXISTS (SELECT 1 FROM tbd_products_categories pc
                      WHERE pc.product_id = pr.product_id))                      AS productos_sin_categoria,
  (SELECT COUNT(*) FROM tb_products pr
    WHERE NOT EXISTS (SELECT 1 FROM tbd_products_users_providers pp
                      WHERE pp.product_id = pr.product_id))                      AS productos_sin_vendedor,
  (SELECT COUNT(*) FROM tb_categories c
    WHERE c.sup_id_category IS NOT NULL
      AND NOT EXISTS (SELECT 1 FROM tb_categories p
                      WHERE p.category_id = c.sup_id_category))                  AS subcategorias_sin_padre;

-- Prueba de restriccion: debe FALLAR por llave foranea (producto inexistente)
INSERT INTO tbd_products_categories (product_id, category_id) VALUES (999999, 1);

-- Prueba de restriccion: debe FALLAR por correo duplicado (UNIQUE)
INSERT INTO tb_users (email, nick, password)
SELECT email, CONCAT(nick, '_dup'), 'x' FROM tb_users LIMIT 1;

-- Duplicados: deben dar 0 filas
SELECT email, COUNT(*) FROM tb_users    GROUP BY email HAVING COUNT(*) > 1;
SELECT SKU,   COUNT(*) FROM tb_products GROUP BY SKU   HAVING COUNT(*) > 1;