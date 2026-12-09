/* =====================================================================
   PRACTICA 03 - VISTAS (25 = 24 de trazabilidad + 1 productos por categoria)
   Las vistas de trazabilidad relacionan cada registro de la bitacora (tb_logs)
   con la tabla afectada: que operacion fue, quien la hizo, desde que equipo y
   si el registro sigue existiendo y con que estado.
   ===================================================================== */

USE db_test_7b;

CREATE OR REPLACE VIEW vw_trazabilidad_buyer_orders AS
SELECT
    l.ID AS log_id,
    l.table_name AS tabla,
    SUBSTRING_INDEX(SUBSTRING(l.operation_description, LOCATE(': ', l.operation_description) + 2), ', ', 1) AS registro,
    l.table_operation AS operacion,
    SUBSTRING_INDEX(l.db_user, '@', 1) AS cuenta,
    SUBSTRING_INDEX(l.db_user, '@', -1) AS equipo,
    l.db_user AS inserted_by,
    l.operation_date,
    l.operation_description AS descripcion,
    IF(t.`ID` IS NULL, 'No', 'Si') AS existe_actualmente,
    CAST(t.`status` AS UNSIGNED) AS estado_actual
FROM tb_logs l
LEFT JOIN `tb_buyer_orders` t ON t.`ID` = SUBSTRING_INDEX(SUBSTRING_INDEX(SUBSTRING(l.operation_description, LOCATE(': ', l.operation_description) + 2), ',', 1), '=', -1)
WHERE l.table_name = 'tb_buyer_orders';

CREATE OR REPLACE VIEW vw_trazabilidad_carts AS
SELECT
    l.ID AS log_id,
    l.table_name AS tabla,
    SUBSTRING_INDEX(SUBSTRING(l.operation_description, LOCATE(': ', l.operation_description) + 2), ', ', 1) AS registro,
    l.table_operation AS operacion,
    SUBSTRING_INDEX(l.db_user, '@', 1) AS cuenta,
    SUBSTRING_INDEX(l.db_user, '@', -1) AS equipo,
    l.db_user AS inserted_by,
    l.operation_date,
    l.operation_description AS descripcion,
    IF(t.`ID` IS NULL, 'No', 'Si') AS existe_actualmente,
    CAST(t.`status` AS UNSIGNED) AS estado_actual
FROM tb_logs l
LEFT JOIN `tb_carts` t ON t.`ID` = SUBSTRING_INDEX(SUBSTRING_INDEX(SUBSTRING(l.operation_description, LOCATE(': ', l.operation_description) + 2), ',', 1), '=', -1)
WHERE l.table_name = 'tb_carts';

CREATE OR REPLACE VIEW vw_trazabilidad_categorias AS
SELECT
    l.ID AS log_id,
    l.table_name AS tabla,
    SUBSTRING_INDEX(SUBSTRING(l.operation_description, LOCATE(': ', l.operation_description) + 2), ', ', 1) AS registro,
    l.table_operation AS operacion,
    SUBSTRING_INDEX(l.db_user, '@', 1) AS cuenta,
    SUBSTRING_INDEX(l.db_user, '@', -1) AS equipo,
    l.db_user AS inserted_by,
    l.operation_date,
    l.operation_description AS descripcion,
    IF(t.`category_id` IS NULL, 'No', 'Si') AS existe_actualmente,
    CAST(t.`status` AS UNSIGNED) AS estado_actual
FROM tb_logs l
LEFT JOIN `tb_categories` t ON t.`category_id` = SUBSTRING_INDEX(SUBSTRING_INDEX(SUBSTRING(l.operation_description, LOCATE(': ', l.operation_description) + 2), ',', 1), '=', -1)
WHERE l.table_name = 'tb_categories';

CREATE OR REPLACE VIEW vw_trazabilidad_order_cancellations AS
SELECT
    l.ID AS log_id,
    l.table_name AS tabla,
    SUBSTRING_INDEX(SUBSTRING(l.operation_description, LOCATE(': ', l.operation_description) + 2), ', ', 1) AS registro,
    l.table_operation AS operacion,
    SUBSTRING_INDEX(l.db_user, '@', 1) AS cuenta,
    SUBSTRING_INDEX(l.db_user, '@', -1) AS equipo,
    l.db_user AS inserted_by,
    l.operation_date,
    l.operation_description AS descripcion,
    IF(t.`ID` IS NULL, 'No', 'Si') AS existe_actualmente,
    CAST(t.`status` AS UNSIGNED) AS estado_actual
FROM tb_logs l
LEFT JOIN `tb_order_cancellations` t ON t.`ID` = SUBSTRING_INDEX(SUBSTRING_INDEX(SUBSTRING(l.operation_description, LOCATE(': ', l.operation_description) + 2), ',', 1), '=', -1)
WHERE l.table_name = 'tb_order_cancellations';

CREATE OR REPLACE VIEW vw_trazabilidad_payment_methods AS
SELECT
    l.ID AS log_id,
    l.table_name AS tabla,
    SUBSTRING_INDEX(SUBSTRING(l.operation_description, LOCATE(': ', l.operation_description) + 2), ', ', 1) AS registro,
    l.table_operation AS operacion,
    SUBSTRING_INDEX(l.db_user, '@', 1) AS cuenta,
    SUBSTRING_INDEX(l.db_user, '@', -1) AS equipo,
    l.db_user AS inserted_by,
    l.operation_date,
    l.operation_description AS descripcion,
    IF(t.`ID` IS NULL, 'No', 'Si') AS existe_actualmente,
    CAST(t.`status` AS UNSIGNED) AS estado_actual
FROM tb_logs l
LEFT JOIN `tb_payment_methods` t ON t.`ID` = SUBSTRING_INDEX(SUBSTRING_INDEX(SUBSTRING(l.operation_description, LOCATE(': ', l.operation_description) + 2), ',', 1), '=', -1)
WHERE l.table_name = 'tb_payment_methods';

CREATE OR REPLACE VIEW vw_trazabilidad_payment_transaction AS
SELECT
    l.ID AS log_id,
    l.table_name AS tabla,
    SUBSTRING_INDEX(SUBSTRING(l.operation_description, LOCATE(': ', l.operation_description) + 2), ', ', 1) AS registro,
    l.table_operation AS operacion,
    SUBSTRING_INDEX(l.db_user, '@', 1) AS cuenta,
    SUBSTRING_INDEX(l.db_user, '@', -1) AS equipo,
    l.db_user AS inserted_by,
    l.operation_date,
    l.operation_description AS descripcion,
    IF(t.`ID` IS NULL, 'No', 'Si') AS existe_actualmente,
    CAST(t.`status` AS UNSIGNED) AS estado_actual
FROM tb_logs l
LEFT JOIN `tb_payment_transaction` t ON t.`ID` = SUBSTRING_INDEX(SUBSTRING_INDEX(SUBSTRING(l.operation_description, LOCATE(': ', l.operation_description) + 2), ',', 1), '=', -1)
WHERE l.table_name = 'tb_payment_transaction';

CREATE OR REPLACE VIEW vw_trazabilidad_payments AS
SELECT
    l.ID AS log_id,
    l.table_name AS tabla,
    SUBSTRING_INDEX(SUBSTRING(l.operation_description, LOCATE(': ', l.operation_description) + 2), ', ', 1) AS registro,
    l.table_operation AS operacion,
    SUBSTRING_INDEX(l.db_user, '@', 1) AS cuenta,
    SUBSTRING_INDEX(l.db_user, '@', -1) AS equipo,
    l.db_user AS inserted_by,
    l.operation_date,
    l.operation_description AS descripcion,
    IF(t.`ID` IS NULL, 'No', 'Si') AS existe_actualmente,
    CAST(t.`status` AS UNSIGNED) AS estado_actual
FROM tb_logs l
LEFT JOIN `tb_payments` t ON t.`ID` = SUBSTRING_INDEX(SUBSTRING_INDEX(SUBSTRING(l.operation_description, LOCATE(': ', l.operation_description) + 2), ',', 1), '=', -1)
WHERE l.table_name = 'tb_payments';

CREATE OR REPLACE VIEW vw_trazabilidad_people AS
SELECT
    l.ID AS log_id,
    l.table_name AS tabla,
    SUBSTRING_INDEX(SUBSTRING(l.operation_description, LOCATE(': ', l.operation_description) + 2), ', ', 1) AS registro,
    l.table_operation AS operacion,
    SUBSTRING_INDEX(l.db_user, '@', 1) AS cuenta,
    SUBSTRING_INDEX(l.db_user, '@', -1) AS equipo,
    l.db_user AS inserted_by,
    l.operation_date,
    l.operation_description AS descripcion,
    IF(t.`id_people` IS NULL, 'No', 'Si') AS existe_actualmente,
    CAST(t.`status` AS UNSIGNED) AS estado_actual
FROM tb_logs l
LEFT JOIN `tb_people` t ON t.`id_people` = SUBSTRING_INDEX(SUBSTRING_INDEX(SUBSTRING(l.operation_description, LOCATE(': ', l.operation_description) + 2), ',', 1), '=', -1)
WHERE l.table_name = 'tb_people';

CREATE OR REPLACE VIEW vw_trazabilidad_productos AS
SELECT
    l.ID AS log_id,
    l.table_name AS tabla,
    SUBSTRING_INDEX(SUBSTRING(l.operation_description, LOCATE(': ', l.operation_description) + 2), ', ', 1) AS registro,
    l.table_operation AS operacion,
    SUBSTRING_INDEX(l.db_user, '@', 1) AS cuenta,
    SUBSTRING_INDEX(l.db_user, '@', -1) AS equipo,
    l.db_user AS inserted_by,
    l.operation_date,
    l.operation_description AS descripcion,
    IF(t.`product_id` IS NULL, 'No', 'Si') AS existe_actualmente,
    CAST(t.`status` AS UNSIGNED) AS estado_actual
FROM tb_logs l
LEFT JOIN `tb_products` t ON t.`product_id` = SUBSTRING_INDEX(SUBSTRING_INDEX(SUBSTRING(l.operation_description, LOCATE(': ', l.operation_description) + 2), ',', 1), '=', -1)
WHERE l.table_name = 'tb_products';

CREATE OR REPLACE VIEW vw_trazabilidad_refunds AS
SELECT
    l.ID AS log_id,
    l.table_name AS tabla,
    SUBSTRING_INDEX(SUBSTRING(l.operation_description, LOCATE(': ', l.operation_description) + 2), ', ', 1) AS registro,
    l.table_operation AS operacion,
    SUBSTRING_INDEX(l.db_user, '@', 1) AS cuenta,
    SUBSTRING_INDEX(l.db_user, '@', -1) AS equipo,
    l.db_user AS inserted_by,
    l.operation_date,
    l.operation_description AS descripcion,
    IF(t.`id_refund` IS NULL, 'No', 'Si') AS existe_actualmente,
    CAST(t.`status` AS UNSIGNED) AS estado_actual
FROM tb_logs l
LEFT JOIN `tb_refunds` t ON t.`id_refund` = SUBSTRING_INDEX(SUBSTRING_INDEX(SUBSTRING(l.operation_description, LOCATE(': ', l.operation_description) + 2), ',', 1), '=', -1)
WHERE l.table_name = 'tb_refunds';

CREATE OR REPLACE VIEW vw_trazabilidad_returns AS
SELECT
    l.ID AS log_id,
    l.table_name AS tabla,
    SUBSTRING_INDEX(SUBSTRING(l.operation_description, LOCATE(': ', l.operation_description) + 2), ', ', 1) AS registro,
    l.table_operation AS operacion,
    SUBSTRING_INDEX(l.db_user, '@', 1) AS cuenta,
    SUBSTRING_INDEX(l.db_user, '@', -1) AS equipo,
    l.db_user AS inserted_by,
    l.operation_date,
    l.operation_description AS descripcion,
    IF(t.`ID` IS NULL, 'No', 'Si') AS existe_actualmente,
    CAST(t.`status` AS UNSIGNED) AS estado_actual
FROM tb_logs l
LEFT JOIN `tb_returns` t ON t.`ID` = SUBSTRING_INDEX(SUBSTRING_INDEX(SUBSTRING(l.operation_description, LOCATE(': ', l.operation_description) + 2), ',', 1), '=', -1)
WHERE l.table_name = 'tb_returns';

CREATE OR REPLACE VIEW vw_trazabilidad_shipments AS
SELECT
    l.ID AS log_id,
    l.table_name AS tabla,
    SUBSTRING_INDEX(SUBSTRING(l.operation_description, LOCATE(': ', l.operation_description) + 2), ', ', 1) AS registro,
    l.table_operation AS operacion,
    SUBSTRING_INDEX(l.db_user, '@', 1) AS cuenta,
    SUBSTRING_INDEX(l.db_user, '@', -1) AS equipo,
    l.db_user AS inserted_by,
    l.operation_date,
    l.operation_description AS descripcion,
    IF(t.`ID` IS NULL, 'No', 'Si') AS existe_actualmente,
    CAST(t.`status` AS UNSIGNED) AS estado_actual
FROM tb_logs l
LEFT JOIN `tb_shipments` t ON t.`ID` = SUBSTRING_INDEX(SUBSTRING_INDEX(SUBSTRING(l.operation_description, LOCATE(': ', l.operation_description) + 2), ',', 1), '=', -1)
WHERE l.table_name = 'tb_shipments';

CREATE OR REPLACE VIEW vw_trazabilidad_user_addresses AS
SELECT
    l.ID AS log_id,
    l.table_name AS tabla,
    SUBSTRING_INDEX(SUBSTRING(l.operation_description, LOCATE(': ', l.operation_description) + 2), ', ', 1) AS registro,
    l.table_operation AS operacion,
    SUBSTRING_INDEX(l.db_user, '@', 1) AS cuenta,
    SUBSTRING_INDEX(l.db_user, '@', -1) AS equipo,
    l.db_user AS inserted_by,
    l.operation_date,
    l.operation_description AS descripcion,
    IF(t.`ID` IS NULL, 'No', 'Si') AS existe_actualmente,
    CAST(t.`status` AS UNSIGNED) AS estado_actual
FROM tb_logs l
LEFT JOIN `tb_user_addresses` t ON t.`ID` = SUBSTRING_INDEX(SUBSTRING_INDEX(SUBSTRING(l.operation_description, LOCATE(': ', l.operation_description) + 2), ',', 1), '=', -1)
WHERE l.table_name = 'tb_user_addresses';

CREATE OR REPLACE VIEW vw_trazabilidad_usuarios AS
SELECT
    l.ID AS log_id,
    l.table_name AS tabla,
    SUBSTRING_INDEX(SUBSTRING(l.operation_description, LOCATE(': ', l.operation_description) + 2), ', ', 1) AS registro,
    l.table_operation AS operacion,
    SUBSTRING_INDEX(l.db_user, '@', 1) AS cuenta,
    SUBSTRING_INDEX(l.db_user, '@', -1) AS equipo,
    l.db_user AS inserted_by,
    l.operation_date,
    l.operation_description AS descripcion,
    IF(t.`ID` IS NULL, 'No', 'Si') AS existe_actualmente,
    CAST(t.`status` AS UNSIGNED) AS estado_actual
FROM tb_logs l
LEFT JOIN `tb_users` t ON t.`ID` = SUBSTRING_INDEX(SUBSTRING_INDEX(SUBSTRING(l.operation_description, LOCATE(': ', l.operation_description) + 2), ',', 1), '=', -1)
WHERE l.table_name = 'tb_users';

CREATE OR REPLACE VIEW vw_trazabilidad_payment_methods_types AS
SELECT
    l.ID AS log_id,
    l.table_name AS tabla,
    SUBSTRING_INDEX(SUBSTRING(l.operation_description, LOCATE(': ', l.operation_description) + 2), ', ', 1) AS registro,
    l.table_operation AS operacion,
    SUBSTRING_INDEX(l.db_user, '@', 1) AS cuenta,
    SUBSTRING_INDEX(l.db_user, '@', -1) AS equipo,
    l.db_user AS inserted_by,
    l.operation_date,
    l.operation_description AS descripcion,
    IF(t.`ID` IS NULL, 'No', 'Si') AS existe_actualmente,
    CAST(t.`status` AS UNSIGNED) AS estado_actual
FROM tb_logs l
LEFT JOIN `tbc_payment_methods_types` t ON t.`ID` = SUBSTRING_INDEX(SUBSTRING_INDEX(SUBSTRING(l.operation_description, LOCATE(': ', l.operation_description) + 2), ',', 1), '=', -1)
WHERE l.table_name = 'tbc_payment_methods_types';

CREATE OR REPLACE VIEW vw_trazabilidad_address_components AS
SELECT
    l.ID AS log_id,
    l.table_name AS tabla,
    SUBSTRING_INDEX(SUBSTRING(l.operation_description, LOCATE(': ', l.operation_description) + 2), ', ', 1) AS registro,
    l.table_operation AS operacion,
    SUBSTRING_INDEX(l.db_user, '@', 1) AS cuenta,
    SUBSTRING_INDEX(l.db_user, '@', -1) AS equipo,
    l.db_user AS inserted_by,
    l.operation_date,
    l.operation_description AS descripcion,
    IF(t.`ID` IS NULL, 'No', 'Si') AS existe_actualmente,
    CAST(t.`status` AS UNSIGNED) AS estado_actual
FROM tb_logs l
LEFT JOIN `tbd_address_components` t ON t.`ID` = SUBSTRING_INDEX(SUBSTRING_INDEX(SUBSTRING(l.operation_description, LOCATE(': ', l.operation_description) + 2), ',', 1), '=', -1)
WHERE l.table_name = 'tbd_address_components';

CREATE OR REPLACE VIEW vw_trazabilidad_cancellation_items AS
SELECT
    l.ID AS log_id,
    l.table_name AS tabla,
    SUBSTRING_INDEX(SUBSTRING(l.operation_description, LOCATE(': ', l.operation_description) + 2), ', ', 2) AS registro,
    l.table_operation AS operacion,
    SUBSTRING_INDEX(l.db_user, '@', 1) AS cuenta,
    SUBSTRING_INDEX(l.db_user, '@', -1) AS equipo,
    l.db_user AS inserted_by,
    l.operation_date,
    l.operation_description AS descripcion
FROM tb_logs l
WHERE l.table_name = 'tbd_cancellation_items';

CREATE OR REPLACE VIEW vw_trazabilidad_carts_items AS
SELECT
    l.ID AS log_id,
    l.table_name AS tabla,
    SUBSTRING_INDEX(SUBSTRING(l.operation_description, LOCATE(': ', l.operation_description) + 2), ', ', 3) AS registro,
    l.table_operation AS operacion,
    SUBSTRING_INDEX(l.db_user, '@', 1) AS cuenta,
    SUBSTRING_INDEX(l.db_user, '@', -1) AS equipo,
    l.db_user AS inserted_by,
    l.operation_date,
    l.operation_description AS descripcion
FROM tb_logs l
WHERE l.table_name = 'tbd_carts_items';

CREATE OR REPLACE VIEW vw_trazabilidad_order_items AS
SELECT
    l.ID AS log_id,
    l.table_name AS tabla,
    SUBSTRING_INDEX(SUBSTRING(l.operation_description, LOCATE(': ', l.operation_description) + 2), ', ', 1) AS registro,
    l.table_operation AS operacion,
    SUBSTRING_INDEX(l.db_user, '@', 1) AS cuenta,
    SUBSTRING_INDEX(l.db_user, '@', -1) AS equipo,
    l.db_user AS inserted_by,
    l.operation_date,
    l.operation_description AS descripcion,
    IF(t.`ID` IS NULL, 'No', 'Si') AS existe_actualmente
FROM tb_logs l
LEFT JOIN `tbd_order_items` t ON t.`ID` = SUBSTRING_INDEX(SUBSTRING_INDEX(SUBSTRING(l.operation_description, LOCATE(': ', l.operation_description) + 2), ',', 1), '=', -1)
WHERE l.table_name = 'tbd_order_items';

CREATE OR REPLACE VIEW vw_trazabilidad_products_categories AS
SELECT
    l.ID AS log_id,
    l.table_name AS tabla,
    SUBSTRING_INDEX(SUBSTRING(l.operation_description, LOCATE(': ', l.operation_description) + 2), ', ', 2) AS registro,
    l.table_operation AS operacion,
    SUBSTRING_INDEX(l.db_user, '@', 1) AS cuenta,
    SUBSTRING_INDEX(l.db_user, '@', -1) AS equipo,
    l.db_user AS inserted_by,
    l.operation_date,
    l.operation_description AS descripcion
FROM tb_logs l
WHERE l.table_name = 'tbd_products_categories';

CREATE OR REPLACE VIEW vw_trazabilidad_products_users_providers AS
SELECT
    l.ID AS log_id,
    l.table_name AS tabla,
    SUBSTRING_INDEX(SUBSTRING(l.operation_description, LOCATE(': ', l.operation_description) + 2), ', ', 2) AS registro,
    l.table_operation AS operacion,
    SUBSTRING_INDEX(l.db_user, '@', 1) AS cuenta,
    SUBSTRING_INDEX(l.db_user, '@', -1) AS equipo,
    l.db_user AS inserted_by,
    l.operation_date,
    l.operation_description AS descripcion
FROM tb_logs l
WHERE l.table_name = 'tbd_products_users_providers';

CREATE OR REPLACE VIEW vw_trazabilidad_return_items AS
SELECT
    l.ID AS log_id,
    l.table_name AS tabla,
    SUBSTRING_INDEX(SUBSTRING(l.operation_description, LOCATE(': ', l.operation_description) + 2), ', ', 2) AS registro,
    l.table_operation AS operacion,
    SUBSTRING_INDEX(l.db_user, '@', 1) AS cuenta,
    SUBSTRING_INDEX(l.db_user, '@', -1) AS equipo,
    l.db_user AS inserted_by,
    l.operation_date,
    l.operation_description AS descripcion
FROM tb_logs l
WHERE l.table_name = 'tbd_return_items';

CREATE OR REPLACE VIEW vw_trazabilidad_user_payment_methods AS
SELECT
    l.ID AS log_id,
    l.table_name AS tabla,
    SUBSTRING_INDEX(SUBSTRING(l.operation_description, LOCATE(': ', l.operation_description) + 2), ', ', 1) AS registro,
    l.table_operation AS operacion,
    SUBSTRING_INDEX(l.db_user, '@', 1) AS cuenta,
    SUBSTRING_INDEX(l.db_user, '@', -1) AS equipo,
    l.db_user AS inserted_by,
    l.operation_date,
    l.operation_description AS descripcion,
    IF(t.`ID` IS NULL, 'No', 'Si') AS existe_actualmente,
    CAST(t.`status` AS UNSIGNED) AS estado_actual
FROM tb_logs l
LEFT JOIN `tbd_user_payment_methods` t ON t.`ID` = SUBSTRING_INDEX(SUBSTRING_INDEX(SUBSTRING(l.operation_description, LOCATE(': ', l.operation_description) + 2), ',', 1), '=', -1)
WHERE l.table_name = 'tbd_user_payment_methods';

CREATE OR REPLACE VIEW vw_trazabilidad_users_wishlist_products AS
SELECT
    l.ID AS log_id,
    l.table_name AS tabla,
    SUBSTRING_INDEX(SUBSTRING(l.operation_description, LOCATE(': ', l.operation_description) + 2), ', ', 2) AS registro,
    l.table_operation AS operacion,
    SUBSTRING_INDEX(l.db_user, '@', 1) AS cuenta,
    SUBSTRING_INDEX(l.db_user, '@', -1) AS equipo,
    l.db_user AS inserted_by,
    l.operation_date,
    l.operation_description AS descripcion
FROM tb_logs l
WHERE l.table_name = 'tbd_users_wishlist_products';

CREATE OR REPLACE VIEW vw_products_by_category AS
SELECT
    COALESCE(cp.name, c.name)                          AS categoria,
    IF(c.sup_id_category IS NULL, '(principal)', c.name) AS subcategoria,
    c.category_id,
    CAST(c.status AS UNSIGNED)                         AS categoria_activa,
    COUNT(p.product_id)                                AS total_productos,
    COALESCE(SUM(p.status = 1), 0)                     AS disponibles,
    COALESCE(SUM(p.status = 0), 0)                     AS descontinuados,
    IF(COUNT(p.product_id) >= 5, 'Cumple', 'No cumple') AS minimo_5_productos
FROM tb_categories c
LEFT JOIN tb_categories cp          ON cp.category_id = c.sup_id_category
LEFT JOIN tbd_products_categories pc ON pc.category_id = c.category_id
LEFT JOIN tb_products p             ON p.product_id   = pc.product_id
GROUP BY c.category_id, c.name, c.sup_id_category, c.status, cp.name;

SELECT COUNT(*) AS total_vistas FROM information_schema.views WHERE table_schema = 'db_test_7b';
