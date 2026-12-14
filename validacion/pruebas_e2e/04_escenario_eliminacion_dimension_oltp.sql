-- ============================================================================
-- 04. Escenario 4 - Eliminacion (DELETE) de Dimensiones en OLTP
-- Esquema destino: "OLTP" (NO toca el esquema dwh directamente)
-- Prerrequisito: Haber ejecutado Escenario 01 (y opcionalmente 02 y 03) + ETL
--
-- Objetivo:
--   Demostrar que al eliminar registros dimensionales en la fuente OLTP
--   (junto con los hechos del ingreso 90001 que dependian de ellos) y correr
--   manualmente etl/JB_MASTER_ETL.kjb:
--     1. TR_FACT_* recarga las 4 tablas de hechos sin los registros de 90001.
--     2. TR_SYNC_DELETES_DIMENSIONES.ktr elimina automaticamente en dwh.dim_*
--        las 10 dimensiones borradas en OLTP sin violar llaves foraneas.
--     3. El historico original (01-07) y el ingreso 90002 sobre dimensiones
--        existentes (QUALITAS, CONSTITUCION, CIRUGIA) permanecen intactos.
--     4. Al refrescar Power BI desaparecen limpiamente SEGUROS HORIZONTE CA,
--        OFTALMOLOGIA, LABORATORIOS BIOTECH y OFTALMOLOGICO.
--
-- Nota: Tambien funciona si se ejecuta inmediatamente despues del Escenario 01
--       (eliminacion pura de dimensiones sin hechos asociados).
--
-- Despues de ejecutar este script:
--   1. Correr etl/JB_MASTER_ETL.kjb en Pentaho.
--   2. Ejecutar 00_verificar_dwh_indicadores.sql.
--   3. Pulsar "Actualizar" en dashboard/SanaSaludDashboard.pbix.
-- ============================================================================

BEGIN;

SET LOCAL search_path TO "OLTP";

-- ----------------------------------------------------------------------------
-- 1. Eliminar hechos dependientes del Ingreso 90001 (si se corrio Escenario 02)
--    Nota: El Ingreso 90002 (sobre dimensiones existentes) NO se elimina aqui.
-- ----------------------------------------------------------------------------
DELETE FROM "OLTP".FACTURA_DETALLE
WHERE ID_DETALLE BETWEEN 99001 AND 99003;

DELETE FROM "OLTP".FACTURA
WHERE ID_FACTURA BETWEEN 96001 AND 96003;

DELETE FROM "OLTP".EFECTO_SECUNDARIO_PACIENTE
WHERE ID_PRESCRIPCION IN (
    SELECT ID_PRESCRIPCION
    FROM "OLTP".PRESCRIBE
    WHERE NUMBER_INGRESO = 90001
);

DELETE FROM "OLTP".REALIZA
WHERE NUMBER_INGRESO = 90001;

DELETE FROM "OLTP".PRESCRIBE
WHERE NUMBER_INGRESO = 90001;

DELETE FROM "OLTP".PRACTICA
WHERE NUMBER_INGRESO = 90001;

DELETE FROM "OLTP".OCUPA
WHERE NUMBER_INGRESO = 90001;

DELETE FROM "OLTP".INGRESO
WHERE NUMBER_INGRESO = 90001;

-- ----------------------------------------------------------------------------
-- 2. Eliminar las dimensiones de prueba en "OLTP" (orden inverso a FKs)
--    El ETL (TR_SYNC_DELETES_DIMENSIONES.ktr) propagara estas bajas a dwh.dim_*
-- ----------------------------------------------------------------------------
DELETE FROM "OLTP".POLIZA
WHERE ID_POLIZA = 901;

DELETE FROM "OLTP".ASEGURADORA
WHERE ID_ASEGURADORA = 91;

DELETE FROM "OLTP".PAC
WHERE CI_PAC = 20364901;

DELETE FROM "OLTP".APLICA
WHERE ID_MEDICINA = 91 OR ID_TRATAMIENTO = 91;

DELETE FROM "OLTP".TRATAMIENTO
WHERE ID_TRATAMIENTO = 91;

DELETE FROM "OLTP".MEDICINA
WHERE ID_MEDICINA = 91;

DELETE FROM "OLTP".PROVEE
WHERE ID_PROVEE = 91;

DELETE FROM "OLTP".DIAGN
WHERE ID_DIAGN = 91;

DELETE FROM "OLTP".INTERVENCION
WHERE ID_INTERVENCION = 91;

DELETE FROM "OLTP".PERSONAL_SANITARIO
WHERE CI_PERSONAL = 15000091;

DELETE FROM "OLTP".CAMA
WHERE ID_NUMBER_CAMA = 1101;

DELETE FROM "OLTP".TRABAJA
WHERE ID_MEDICO = 10000091 OR ID_AREA = 91;

DELETE FROM "OLTP".AREA
WHERE ID_AREA = 91;

DELETE FROM "OLTP".TIENE
WHERE CI_MEDICO = 10000091;

DELETE FROM "OLTP".MEDICO
WHERE CI_MEDICO = 10000091;

DELETE FROM "OLTP".ESPECIALIDAD
WHERE ID_ESPECIALIDAD = 91;

COMMIT;
