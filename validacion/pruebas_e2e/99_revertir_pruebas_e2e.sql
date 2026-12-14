-- ============================================================================
-- 99. Reversion Completa de Pruebas End-to-End (OLTP y DWH)
-- Esquemas afectados: "OLTP" y dwh (si existe)
--
-- Proposito:
--   Eliminar unicamente los registros insertados por los scripts 01, 02 y 03
--   (identificados por sus IDs reservados altos) y devolver tanto "OLTP" como
--   dwh exactamente al estado base original.
--
-- Nota sobre el bloque de limpieza en dwh:
--   Desde la incorporacion de TR_SYNC_DELETES_DIMENSIONES.ktr al final de
--   etl/JB_MASTER_ETL.kjb, basta re-ejecutar el ETL tras borrar en "OLTP"
--   para que tanto dwh.fact_* como dwh.dim_* queden sincronizados. Aun asi,
--   este script conserva la limpieza defensiva en dwh para dejar ambos
--   esquemas restaurados de inmediato incluso si no se re-ejecuta el ETL.
--
-- Despues de ejecutar este script:
--   1. (Opcional recomendado) Re-ejecutar etl/JB_MASTER_ETL.kjb.
--   2. Ejecutar validacion/validar_minimos.sql para confirmar integridad base.
--   3. Pulsar "Actualizar" en dashboard/SanaSaludDashboard.pbix.
-- ============================================================================

BEGIN;

-- ----------------------------------------------------------------------------
-- 1. Limpieza en "OLTP" (en orden inverso a las dependencias FK)
-- ----------------------------------------------------------------------------
DELETE FROM "OLTP".FACTURA_DETALLE
WHERE ID_DETALLE BETWEEN 99001 AND 99006;

DELETE FROM "OLTP".FACTURA
WHERE ID_FACTURA BETWEEN 96001 AND 96006;

DELETE FROM "OLTP".EFECTO_SECUNDARIO_PACIENTE
WHERE ID_PRESCRIPCION IN (
    SELECT ID_PRESCRIPCION
    FROM "OLTP".PRESCRIBE
    WHERE NUMBER_INGRESO IN (90001, 90002)
);

DELETE FROM "OLTP".REALIZA
WHERE NUMBER_INGRESO IN (90001, 90002);

DELETE FROM "OLTP".PRESCRIBE
WHERE NUMBER_INGRESO IN (90001, 90002);

DELETE FROM "OLTP".PRACTICA
WHERE NUMBER_INGRESO IN (90001, 90002);

DELETE FROM "OLTP".OCUPA
WHERE NUMBER_INGRESO IN (90001, 90002);

DELETE FROM "OLTP".INGRESO
WHERE NUMBER_INGRESO IN (90001, 90002);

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

-- ----------------------------------------------------------------------------
-- 2. Limpieza de filas de prueba en dwh (si el esquema dwh ya fue creado)
-- ----------------------------------------------------------------------------
DO $$
BEGIN
    IF to_regclass('dwh.fact_facturacion') IS NOT NULL THEN
        -- Hechos de prueba
        DELETE FROM dwh.fact_facturacion  WHERE id_factura BETWEEN 96001 AND 96006 OR num_ingreso IN (90001, 90002);
        DELETE FROM dwh.fact_diagnostico  WHERE num_ingreso IN (90001, 90002);
        DELETE FROM dwh.fact_intervencion WHERE num_ingreso IN (90001, 90002);
        DELETE FROM dwh.fact_tratamiento  WHERE numero_ingreso IN (90001, 90002);

        -- Dimensiones de prueba (orden respetando copo de nieve medicamento -> proveedor)
        DELETE FROM dwh.dim_medicamento    WHERE id_medicina = 91;
        DELETE FROM dwh.dim_proveedor      WHERE id_proveedor = 91;
        DELETE FROM dwh.dim_tratamiento    WHERE id_tratamiento = 91;
        DELETE FROM dwh.dim_diagnostico    WHERE id_diagnostico = 91;
        DELETE FROM dwh.dim_intervencion   WHERE id_intervencion = 91;
        DELETE FROM dwh.dim_poliza         WHERE id_poliza = 901;
        DELETE FROM dwh.dim_paciente       WHERE cedula = 20364901;
        DELETE FROM dwh.dim_personal_sanit WHERE ci_personal = 15000091;
        DELETE FROM dwh.dim_medico         WHERE cedula = 10000091;
        DELETE FROM dwh.dim_area           WHERE id_area = 91;
    END IF;
END;
$$;

COMMIT;
