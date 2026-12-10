-- ============================================================================
-- 03. Escenario 3 - Modificaciones (UPDATE) sobre Registros Existentes en OLTP
-- Esquema destino: "OLTP"
-- Prerrequisito: Haber ejecutado Escenarios 01 y 02 + corrida de ETL
--
-- Objetivo:
--   Validar que el ETL propaga correctamente ACTUALIZACIONES (no solo altas):
--     1. SCD Tipo 1 (InsertUpdate en dimensiones sin duplicar filas):
--        - Renombre de aseguradora 91:
--          'SEGUROS HORIZONTE' -> 'SEGUROS HORIZONTE CA' (dwh.dim_poliza)
--        - Reubicacion de piso del area 91:
--          Piso 11 -> Piso 12 (dwh.dim_area y dwh.dim_medico)
--        - Ajuste tarifario del tratamiento 91:
--          120.000 Bs -> 180.000 Bs (dwh.dim_tratamiento -> sube I05 de
--          LABORATORIOS BIOTECH de 120.000,00 Bs a 180.000,00 Bs)
--     2. Actualizacion de hecho (cobro de factura pendiente 96003):
--        - Factura 96003 (100.000 Bs) pasa de PENDIENTE a PAGADA el 2026-08-28
--          (10 dias desde emision 2026-08-18):
--          * I01 (Morosidad SEGUROS HORIZONTE CA): baja de 81,48% a 44,44%
--            (150.000 pagado / 120.000 pendiente sobre 270.000 facturado)
--          * I04 (DSO SEGUROS HORIZONTE CA): baja de 60,00 dias a 35,00 dias
--            (promedio de 60 dias y 10 dias)
--
-- Nota: Solo modifica registros de prueba (ID 91 / 96003); los datos base
--       originales permanecen intactos.
-- ============================================================================

BEGIN;

SET LOCAL search_path TO "OLTP";

-- 1. Actualizacion de atributos dimensionales (SCD Tipo 1)
UPDATE "OLTP".ASEGURADORA
SET NOMBRE = 'SEGUROS HORIZONTE CA'
WHERE ID_ASEGURADORA = 91;

UPDATE "OLTP".AREA
SET PISO = 12
WHERE ID_AREA = 91;

UPDATE "OLTP".TRATAMIENTO
SET COSTO = 180000.00
WHERE ID_TRATAMIENTO = 91;

-- 2. Actualizacion de hecho: cobro total de la factura pendiente 96003
--    (Emision: 2026-08-18 -> Pago: 2026-08-28 => 10 dias de cobro)
UPDATE "OLTP".FACTURA
SET ID_ESTADO    = 1,
    F_PAGO       = DATE '2026-08-28',
    MONTO_PAGADO = 100000.00
WHERE ID_FACTURA = 96003;

COMMIT;
