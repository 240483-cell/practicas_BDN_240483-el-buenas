/* ==============================================================================
   PRACTICA 02 - CREACION DE USUARIOS REMOTOS, ROLES Y PRIVILEGIOS
   Base de datos: db_test_7b  |  Servidor: puerto 40483
   Ejecutar con root DESPUES de crear las tablas
   ============================================================================== */

SET NAMES utf8mb4;

/* 1. ELIMINACION PREVIA (permite volver a ejecutar el script) */
DROP USER IF EXISTS 'marco.ramirez'@'%';
DROP USER IF EXISTS 'samuel.ramirez'@'%';
DROP USER IF EXISTS 'josue.oloarte'@'%';
DROP USER IF EXISTS 'vanessa.vergara'@'%';
DROP USER IF EXISTS 'oliver.sanchez'@'%';
DROP USER IF EXISTS 'alfonso.garcia'@'%';
DROP USER IF EXISTS 'harold.peralta'@'%';

DROP ROLE IF EXISTS 'superadmin', 'admin', 'seller', 'buyer',
                    'support', 'common_user', 'user_not_registered';

/* 2. CREACION DE USUARIOS REMOTOS */
CREATE USER 'marco.ramirez'@'%'   IDENTIFIED BY 'qwerty123';
CREATE USER 'samuel.ramirez'@'%' IDENTIFIED BY '240483';
CREATE USER 'josue.oloarte'@'%'  IDENTIFIED BY '240272';
CREATE USER 'vanessa.vergara'@'%' IDENTIFIED BY '240270';
CREATE USER 'oliver.sanchez'@'%'  IDENTIFIED BY '240615';
CREATE USER 'alfonso.garcia'@'%'  IDENTIFIED BY '240904';
CREATE USER 'harold.peralta'@'%'  IDENTIFIED BY '240497';

/* 3. CREACION DE ROLES */
CREATE ROLE 'superadmin', 'admin', 'seller', 'buyer',
            'support', 'common_user', 'user_not_registered';

/* 4. PRIVILEGIOS DIRECTOS A USUARIOS */
-- Samuel: superadministrador del servidor
GRANT ALL PRIVILEGES ON *.* TO 'samuel.ramirez'@'%' WITH GRANT OPTION;
-- Josue: operaciones de datos sobre toda la base
GRANT SELECT, INSERT, UPDATE, DELETE ON db_test_7b.* TO 'josue.oloarte'@'%';

/* 5. PRIVILEGIOS A LOS ROLES */
GRANT ALL PRIVILEGES ON *.* TO 'superadmin';
GRANT ALL PRIVILEGES ON db_test_7b.* TO 'admin';
GRANT SELECT, INSERT, UPDATE ON db_test_7b.tb_users    TO 'support';
GRANT SELECT, INSERT, UPDATE ON db_test_7b.tb_products TO 'support';
GRANT SELECT, INSERT, UPDATE ON db_test_7b.tb_products TO 'seller';

/* 6. ASIGNACION DE ROLES */
GRANT 'superadmin' TO 'samuel.ramirez'@'%';
GRANT 'admin'      TO 'marco.ramirez'@'%';
GRANT 'support'    TO 'josue.oloarte'@'%';
GRANT 'seller'     TO 'vanessa.vergara'@'%', 'oliver.sanchez'@'%',
                      'alfonso.garcia'@'%', 'harold.peralta'@'%';

/* 7. ACTIVACION DE ROLES POR DEFECTO */
SET DEFAULT ROLE 'superadmin' TO 'samuel.ramirez'@'%';
SET DEFAULT ROLE 'admin'      TO 'marco.ramirez'@'%';
SET DEFAULT ROLE 'support'    TO 'josue.oloarte'@'%';
SET DEFAULT ROLE 'seller'     TO 'vanessa.vergara'@'%', 'oliver.sanchez'@'%',
                                 'alfonso.garcia'@'%', 'harold.peralta'@'%';

FLUSH PRIVILEGES;

SELECT 'Los usuarios y privilegios han sido creados correctamente' AS mensaje;