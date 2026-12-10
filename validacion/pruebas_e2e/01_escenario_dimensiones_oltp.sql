-- ============================================================================
-- 01. Escenario 1 - Alta de Nuevas Dimensiones en OLTP
-- Esquema destino: "OLTP"
--
-- Objetivo:
--   Insertar nuevas entidades dimensionales en el OLTP (sin agregar hechos
--   todavia) para validar que etl/JB_MASTER_ETL.kjb (pasos InsertUpdate)
--   carga correctamente todas las nuevas dimensiones en el DWH sin alterar
--   las tablas de hechos existentes.
--
-- Entidades nuevas creadas (IDs reservados >= 91 / 901 / 1101 / ..91):
--   1. Especialidad y Area hospitalaria: OFTALMOLOGIA (id_area = 91, piso 11)
--      + Medico jefe (10000091), Personal sanitario (15000091), Cama (1101).
--   2. Aseguradora y Poliza: SEGUROS HORIZONTE (id_aseguradora = 91)
--      + Paciente (20364901) + Poliza PRINCIPAL (id_poliza = 901).
--   3. Proveedor, Medicina, Tratamiento y Composicion (APLICA):
--      LABORATORIOS BIOTECH (id_provee = 91) -> BIOTECH-RX (id_medicina = 91)
--      -> TERAPIA OFTALMOLOGICA AVANZADA (id_tratamiento = 91, 120.000 Bs).
--   4. Diagnostico e Intervencion:
--      DIAGN 91 (tipo OFTALMOLOGICO, GLAUCOMA AGUDO, 50.000 Bs)
--      INTERVENCION 91 (tipo OFTALMOLOGIA, CIRUGIA LASER OCULAR).
--
-- Despues de ejecutar este script:
--   1. Correr etl/JB_MASTER_ETL.kjb en Pentaho.
--   2. Ejecutar 00_verificar_dwh_indicadores.sql y comprobar que las 10
--      dimensiones incrementaron en +1 fila y las 4 tablas fact_* no cambiaron.
-- ============================================================================

BEGIN;

SET LOCAL search_path TO "OLTP";

-- ----------------------------------------------------------------------------
-- 1. Nueva Especialidad, Medico Jefe, Area Hospitalaria, Cama y Personal
--    Impacta: dwh.dim_area, dwh.dim_medico, dwh.dim_personal_sanit
-- ----------------------------------------------------------------------------
INSERT INTO "OLTP".ESPECIALIDAD (ID_ESPECIALIDAD, DESCRIP)
VALUES (91, 'OFTALMOLOGIA')
ON CONFLICT (ID_ESPECIALIDAD) DO NOTHING;

INSERT INTO "OLTP".MEDICO (
    CI_MEDICO, COD_COLEGIO_MEDICO, NOMBRE, APELLIDO,
    F_NACIMIENTO, F_CONTRATACION, ID_SX, ID_ESTADO_CIVIL,
    ID_ESPECIALIDAD, ID_CIUDAD
)
VALUES (
    10000091, 50091, 'ANDREA', 'MENDEZ',
    DATE '1983-06-14', DATE '2015-03-01', 2, 2,
    91, 9
)
ON CONFLICT (CI_MEDICO) DO NOTHING;

INSERT INTO "OLTP".TIENE (CI_MEDICO, ID_ESPECIALIDAD, ANOS_EXPERIENCIA)
VALUES (10000091, 2, 8)
ON CONFLICT (CI_MEDICO, ID_ESPECIALIDAD) DO NOTHING;

INSERT INTO "OLTP".AREA (ID_AREA, ID_ESPECIALIDAD, CI_MEDICO_ENCARGADO, PISO, PASILLO)
VALUES (91, 91, 10000091, 11, 1)
ON CONFLICT (ID_AREA) DO NOTHING;

-- TRABAJA no tiene PK/UNIQUE en el DDL; se asegura idempotencia con NOT EXISTS.
INSERT INTO "OLTP".TRABAJA (ID_MEDICO, ID_AREA, F)
SELECT 10000091, 91, DATE '2026-01-01'
WHERE NOT EXISTS (
    SELECT 1
    FROM "OLTP".TRABAJA
    WHERE ID_MEDICO = 10000091
      AND ID_AREA = 91
);

INSERT INTO "OLTP".CAMA (ID_NUMBER_CAMA, ID_AREA_HOSPITAL)
VALUES (1101, 91)
ON CONFLICT (ID_NUMBER_CAMA) DO NOTHING;

INSERT INTO "OLTP".PERSONAL_SANITARIO (CI_PERSONAL, NOMBRE, APELLIDO, FUNCION, ID_AREA)
VALUES (15000091, 'LUIS', 'TORREALBA', 'TECNICO OFTALMOLOGICO', 91)
ON CONFLICT (CI_PERSONAL) DO NOTHING;

-- ----------------------------------------------------------------------------
-- 2. Nueva Aseguradora, Paciente y Poliza PRINCIPAL
--    Impacta: dwh.dim_poliza, dwh.dim_paciente
-- ----------------------------------------------------------------------------
INSERT INTO "OLTP".ASEGURADORA (ID_ASEGURADORA, NOMBRE, RIF, TELEFONO)
VALUES (91, 'SEGUROS HORIZONTE', 'J-30999991-0', '0212-5559901')
ON CONFLICT (ID_ASEGURADORA) DO NOTHING;

INSERT INTO "OLTP".PAC (
    CI_PAC, NOMBRE, APELLIDO, F_NACIMIENTO, TIPO_SANGRE,
    NACIONALIDAD, ID_ESTADO_CIVIL, ID_SX, ID_CIUDAD
)
VALUES (
    20364901, 'ELENA', 'VALIDADORA', DATE '1985-05-15', 'O+',
    'VENEZOLANA', 2, 2, 9
)
ON CONFLICT (CI_PAC) DO NOTHING;

INSERT INTO "OLTP".POLIZA (
    ID_POLIZA, CI_PAC, ID_ASEGURADORA, TITULAR, TIPO_POLIZA,
    HOSPITALIZACION, CIRUGIA, MATERNIDAD, RADIOGRAFIAS, EXAMENES, AMBULANCIA,
    COBERTURA, APROBADA, F_DESDE, F_HASTA, DIAS_COBERTURA
)
VALUES (
    901, 20364901, 91, TRUE, 'PRINCIPAL',
    TRUE, TRUE, FALSE, TRUE, TRUE, TRUE,
    80000.00, TRUE, DATE '2025-01-01', DATE '2026-12-31', 10
)
ON CONFLICT (ID_POLIZA) DO NOTHING;

-- ----------------------------------------------------------------------------
-- 3. Nuevo Laboratorio Proveedor, Medicina, Tratamiento y Composicion (APLICA)
--    Impacta: dwh.dim_proveedor, dwh.dim_medicamento, dwh.dim_tratamiento
-- ----------------------------------------------------------------------------
INSERT INTO "OLTP".PROVEE (
    ID_PROVEE, NOMBRE, RIF, TELEFONO, FAX, ID_TIPO, ID_CIUDAD, DIRECCION
)
VALUES (
    91, 'LABORATORIOS BIOTECH', 'J-30999992-8', '0212-5559902',
    '0212-5559903', 1, 9, 'AV. FRANCISCO DE MIRANDA, TORRE BIOTECH, CARACAS'
)
ON CONFLICT (ID_PROVEE) DO NOTHING;

INSERT INTO "OLTP".MEDICINA (
    ID_MEDICINA, NOMBRE, PRESENTACION, POSOLOGIA, EFECTOS_SECUNDARIOS, ID_PROVEE
)
VALUES (
    91, 'BIOTECH-RX', 'GOTAS 10 ML', '2 GOTAS CADA 8 HORAS',
    'ARDOR OCULAR LEVE', 91
)
ON CONFLICT (ID_MEDICINA) DO NOTHING;

INSERT INTO "OLTP".TRATAMIENTO (ID_TRATAMIENTO, DESCRIP, COSTO)
VALUES (91, 'TERAPIA OFTALMOLOGICA AVANZADA', 120000.00)
ON CONFLICT (ID_TRATAMIENTO) DO NOTHING;

INSERT INTO "OLTP".APLICA (ID_MEDICINA, ID_TRATAMIENTO, CANT_DIAS, F_INICIO, F_FIN)
VALUES (91, 91, 10, DATE '2026-01-01', DATE '2026-12-31')
ON CONFLICT (ID_MEDICINA, ID_TRATAMIENTO) DO NOTHING;

-- ----------------------------------------------------------------------------
-- 4. Nuevo Diagnostico y Nueva Intervencion
--    Impacta: dwh.dim_diagnostico, dwh.dim_intervencion
-- ----------------------------------------------------------------------------
INSERT INTO "OLTP".DIAGN (ID_DIAGN, TIPO, NOMBRE, DESCRIP, COSTO)
VALUES (
    91, 'OFTALMOLOGICO', 'GLAUCOMA AGUDO',
    'AUMENTO SUBITO DE PRESION INTRAOCULAR', 50000.00
)
ON CONFLICT (ID_DIAGN) DO NOTHING;

INSERT INTO "OLTP".INTERVENCION (ID_INTERVENCION, DESCRIP, TIPO)
VALUES (91, 'CIRUGIA LASER OCULAR', 'OFTALMOLOGIA')
ON CONFLICT (ID_INTERVENCION) DO NOTHING;

COMMIT;
