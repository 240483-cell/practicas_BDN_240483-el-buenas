/* ==============================================================================
   PRACTICA 03 - USUARIOS REMOTOS, 7 ROLES Y PRIVILEGIOS POR TABLA
   Base de datos: db_test_7b  |  Servidor: puerto 40483
   Ejecutar con root DESPUES de crear tablas, triggers y vistas.
   Nota: en el repo, reemplazar las contrasenas por '********' (proteger credenciales).
   ============================================================================== */

SET NAMES utf8mb4;
USE db_test_7b;

/* 1. ELIMINACION PREVIA (permite volver a ejecutar el script) */
DROP USER IF EXISTS 'marco.ramirez'@'%', 'samuel.ramirez'@'%', 'josue.oloarte'@'%',
                    'vanessa.vergara'@'%', 'oliver.sanchez'@'%', 'alfonso.garcia'@'%',
                    'harold.peralta'@'%',
                    'test.buyer'@'%', 'test.common'@'%', 'test.visitante'@'%';

DROP ROLE IF EXISTS 'superadmin', 'admin', 'support', 'seller', 'buyer',
                    'common_user', 'user_not_registered';

/* 2. CREACION DE USUARIOS REMOTOS */
CREATE USER 'marco.ramirez'@'%'   IDENTIFIED BY 'qwerty123';   -- profesor
CREATE USER 'samuel.ramirez'@'%'  IDENTIFIED BY '240483';      -- duenio del servidor
CREATE USER 'josue.oloarte'@'%'   IDENTIFIED BY '240272';
CREATE USER 'vanessa.vergara'@'%' IDENTIFIED BY '240270';
CREATE USER 'oliver.sanchez'@'%'  IDENTIFIED BY '240615';
CREATE USER 'alfonso.garcia'@'%'  IDENTIFIED BY '240904';      -- seller2
CREATE USER 'harold.peralta'@'%'  IDENTIFIED BY '240497';      -- seller1
-- Cuentas de prueba para verificar los roles restantes
CREATE USER 'test.buyer'@'%'      IDENTIFIED BY 'buyer123';
CREATE USER 'test.common'@'%'     IDENTIFIED BY 'common123';
CREATE USER 'test.visitante'@'%'  IDENTIFIED BY 'visit123';

/* 3. CREACION DE LOS 7 ROLES */
CREATE ROLE 'superadmin', 'admin', 'support', 'seller', 'buyer',
            'common_user', 'user_not_registered';

/* 4. PRIVILEGIOS DE CADA ROL */

-- SUPERADMIN: control total del servidor
GRANT ALL PRIVILEGES ON *.* TO 'superadmin' WITH GRANT OPTION;

-- ADMIN: control total de la base del e-commerce
GRANT ALL PRIVILEGES ON db_test_7b.* TO 'admin';

-- SUPPORT: consulta todo; atiende cuentas, direcciones, cancelaciones, devoluciones y envios
GRANT SELECT ON db_test_7b.* TO 'support';
GRANT INSERT, UPDATE ON db_test_7b.tb_users               TO 'support';
GRANT INSERT, UPDATE ON db_test_7b.tb_people              TO 'support';
GRANT INSERT, UPDATE ON db_test_7b.tb_user_addresses      TO 'support';
GRANT INSERT, UPDATE ON db_test_7b.tbd_address_components TO 'support';
GRANT INSERT, UPDATE ON db_test_7b.tb_order_cancellations TO 'support';
GRANT INSERT, UPDATE ON db_test_7b.tbd_cancellation_items TO 'support';
GRANT INSERT, UPDATE ON db_test_7b.tb_returns             TO 'support';
GRANT INSERT, UPDATE ON db_test_7b.tbd_return_items       TO 'support';
GRANT INSERT, UPDATE ON db_test_7b.tb_refunds             TO 'support';
GRANT INSERT, UPDATE ON db_test_7b.tb_shipments           TO 'support';

-- SELLER: administra sus productos, sus categorias asignadas, sus pedidos y envios
GRANT SELECT, INSERT, UPDATE ON db_test_7b.tb_products                  TO 'seller';
GRANT SELECT, INSERT, UPDATE ON db_test_7b.tbd_products_categories      TO 'seller';
GRANT SELECT, INSERT, UPDATE ON db_test_7b.tbd_products_users_providers TO 'seller';
GRANT SELECT, UPDATE         ON db_test_7b.tb_buyer_orders              TO 'seller';
GRANT SELECT, INSERT, UPDATE ON db_test_7b.tb_shipments                 TO 'seller';
GRANT SELECT ON db_test_7b.tb_categories     TO 'seller';
GRANT SELECT ON db_test_7b.tbd_order_items   TO 'seller';
GRANT SELECT ON db_test_7b.tb_returns        TO 'seller';
GRANT SELECT ON db_test_7b.tbd_return_items  TO 'seller';

-- BUYER: navega el catalogo, usa carrito y lista de deseos, compra, paga, cancela y devuelve
GRANT SELECT ON db_test_7b.tb_products                  TO 'buyer';
GRANT SELECT ON db_test_7b.tb_categories                TO 'buyer';
GRANT SELECT ON db_test_7b.tbd_products_categories      TO 'buyer';
GRANT SELECT ON db_test_7b.tbd_products_users_providers TO 'buyer';
GRANT SELECT ON db_test_7b.tbc_payment_methods_types    TO 'buyer';
GRANT SELECT ON db_test_7b.tb_shipments                 TO 'buyer';
GRANT SELECT ON db_test_7b.tb_refunds                   TO 'buyer';
GRANT SELECT, INSERT, UPDATE         ON db_test_7b.tb_carts                    TO 'buyer';
GRANT SELECT, INSERT, UPDATE, DELETE ON db_test_7b.tbd_carts_items             TO 'buyer';
GRANT SELECT, INSERT, DELETE         ON db_test_7b.tbd_users_wishlist_products TO 'buyer';
GRANT SELECT, INSERT                 ON db_test_7b.tb_buyer_orders             TO 'buyer';
GRANT SELECT, INSERT                 ON db_test_7b.tbd_order_items             TO 'buyer';
GRANT SELECT, INSERT                 ON db_test_7b.tb_payments                 TO 'buyer';
GRANT SELECT, INSERT                 ON db_test_7b.tb_payment_transaction      TO 'buyer';
GRANT SELECT, INSERT, UPDATE         ON db_test_7b.tb_payment_methods          TO 'buyer';
GRANT SELECT, INSERT, UPDATE         ON db_test_7b.tbd_user_payment_methods    TO 'buyer';
GRANT SELECT, INSERT, UPDATE         ON db_test_7b.tb_user_addresses           TO 'buyer';
GRANT SELECT, INSERT, UPDATE         ON db_test_7b.tbd_address_components      TO 'buyer';
GRANT SELECT, INSERT                 ON db_test_7b.tb_order_cancellations      TO 'buyer';
GRANT SELECT, INSERT                 ON db_test_7b.tbd_cancellation_items      TO 'buyer';
GRANT SELECT, INSERT                 ON db_test_7b.tb_returns                  TO 'buyer';
GRANT SELECT, INSERT                 ON db_test_7b.tbd_return_items            TO 'buyer';

-- COMMON_USER: usuario registrado que aun no compra; ve catalogo, edita su perfil y lista de deseos
GRANT SELECT ON db_test_7b.tb_products             TO 'common_user';
GRANT SELECT ON db_test_7b.tb_categories           TO 'common_user';
GRANT SELECT ON db_test_7b.tbd_products_categories TO 'common_user';
GRANT SELECT, UPDATE ON db_test_7b.tb_users        TO 'common_user';
GRANT SELECT, UPDATE ON db_test_7b.tb_people       TO 'common_user';
GRANT SELECT, INSERT, DELETE ON db_test_7b.tbd_users_wishlist_products TO 'common_user';

-- USER_NOT_REGISTERED: visitante; solo ve el catalogo y puede registrarse
GRANT SELECT ON db_test_7b.tb_products             TO 'user_not_registered';
GRANT SELECT ON db_test_7b.tb_categories           TO 'user_not_registered';
GRANT SELECT ON db_test_7b.tbd_products_categories TO 'user_not_registered';
GRANT INSERT ON db_test_7b.tb_users                TO 'user_not_registered';
GRANT INSERT ON db_test_7b.tb_people               TO 'user_not_registered';

/* 5. PRIVILEGIOS DIRECTOS */
GRANT ALL PRIVILEGES ON *.* TO 'samuel.ramirez'@'%' WITH GRANT OPTION;
GRANT SELECT, INSERT, UPDATE, DELETE ON db_test_7b.* TO 'josue.oloarte'@'%';

/* 6. ASIGNACION DE ROLES */
GRANT 'superadmin'          TO 'samuel.ramirez'@'%';
GRANT 'admin'               TO 'marco.ramirez'@'%';
GRANT 'support'             TO 'josue.oloarte'@'%';
GRANT 'seller'              TO 'vanessa.vergara'@'%', 'oliver.sanchez'@'%',
                               'alfonso.garcia'@'%', 'harold.peralta'@'%';
GRANT 'buyer'               TO 'test.buyer'@'%';
GRANT 'common_user'         TO 'test.common'@'%';
GRANT 'user_not_registered' TO 'test.visitante'@'%';

/* 7. ROLES ACTIVOS POR DEFECTO */
SET DEFAULT ROLE 'superadmin'          TO 'samuel.ramirez'@'%';
SET DEFAULT ROLE 'admin'               TO 'marco.ramirez'@'%';
SET DEFAULT ROLE 'support'             TO 'josue.oloarte'@'%';
SET DEFAULT ROLE 'seller'              TO 'vanessa.vergara'@'%', 'oliver.sanchez'@'%',
                                          'alfonso.garcia'@'%', 'harold.peralta'@'%';
SET DEFAULT ROLE 'buyer'               TO 'test.buyer'@'%';
SET DEFAULT ROLE 'common_user'         TO 'test.common'@'%';
SET DEFAULT ROLE 'user_not_registered' TO 'test.visitante'@'%';

FLUSH PRIVILEGES;

/* 8. VERIFICACION */
-- Usuarios remotos
SELECT user, host FROM mysql.user WHERE host = '%' AND account_locked = 'N';
-- Roles (en MySQL los roles son cuentas bloqueadas)
SELECT user AS rol FROM mysql.user WHERE host = '%' AND account_locked = 'Y';
-- Quien tiene que rol
SELECT TO_USER AS usuario, FROM_USER AS rol FROM mysql.role_edges ORDER BY FROM_USER, TO_USER;
-- Roles por defecto
SELECT USER AS usuario, DEFAULT_ROLE_USER AS rol_por_defecto FROM mysql.default_roles;
-- Privilegios por tabla de cada rol
SELECT GRANTEE, TABLE_NAME, GROUP_CONCAT(PRIVILEGE_TYPE ORDER BY PRIVILEGE_TYPE) AS privilegios
FROM information_schema.table_privileges
WHERE TABLE_SCHEMA = 'db_test_7b'
GROUP BY GRANTEE, TABLE_NAME
ORDER BY GRANTEE, TABLE_NAME;