-- ============================================================================
-- Carga completa de datos de prueba - OLTP (PostgreSQL)
-- Esquema destino: "OLTP"
--
-- Archivo consolidado con las fases 01 a 07.
-- Compatible con cualquier cliente SQL (pgAdmin, DBeaver, DataGrip, psql).
-- ============================================================================

-- >>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
-- INICIO: 01_catalogos.sql
-- <<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
-- ============================================================================
-- Fase 2 - Catalogos (PostgreSQL)
-- Esquema destino: "OLTP"
--
-- Contenido:
--   * Geografia, sexo, estado civil y especialidades (RN-01).
--   * Proveedores, medicinas, tratamientos y su composicion (RN-07).
--   * Diagnosticos e intervenciones.
--   * Catalogos de facturacion: aseguradoras, tipos de servicio y estados.
--   * Costos reescalados a bolivares para que la cobertura de poliza y el
--     copago del paciente sean significativos.
--
-- Orden de ejecucion: 01_catalogos.sql -> 02_maestros.sql -> fases 3 a 7.
-- El TRUNCATE ... CASCADE limpia los datos dependientes para permitir
-- re-ejecutar la carga desde cero.
-- ============================================================================

SET search_path TO "OLTP";

TRUNCATE TABLE
	"OLTP".ESTADO,
	"OLTP".CIUDAD,
	"OLTP".SX,
	"OLTP".ESTADO_CIVIL,
	"OLTP".ESPECIALIDAD,
	"OLTP".TIPO_PROVEE,
	"OLTP".PROVEE,
	"OLTP".MEDICINA,
	"OLTP".TRATAMIENTO,
	"OLTP".APLICA,
	"OLTP".DIAGN,
	"OLTP".INTERVENCION,
	"OLTP".ASEGURADORA,
	"OLTP".TIPO_SERVICIO,
	"OLTP".ESTADO_FACTURA
CASCADE;

-- ============================================================================
-- Geografia
-- ============================================================================
INSERT INTO ESTADO (ID_ESTADO, NOMBRE) VALUES
	(1,  'AMAZONAS'),
	(2,  'ANZOATEGUI'),
	(3,  'APURE'),
	(4,  'ARAGUA'),
	(5,  'BARINAS'),
	(6,  'BOLIVAR'),
	(7,  'CARABOBO'),
	(8,  'COJEDES'),
	(9,  'DISTRITO CAPITAL'),
	(10, 'LARA'),
	(11, 'MIRANDA'),
	(12, 'SUCRE'),
	(13, 'VARGAS'),
	(14, 'YARACUY'),
	(15, 'ZULIA');

INSERT INTO CIUDAD (ID_CIUDAD, NOMBRE, ID_ESTADO) VALUES
	(1,  'PUERTO AYACUCHO',       1),
	(2,  'BARCELONA',             2),
	(3,  'SAN FERNANDO DE APURE', 3),
	(4,  'MARACAY',               4),
	(5,  'BARINAS',               5),
	(6,  'CIUDAD BOLIVAR',        6),
	(7,  'VALENCIA',              7),
	(8,  'SAN CARLOS',            8),
	(9,  'CARACAS',               9),
	(10, 'BARQUISIMETO',         10),
	(11, 'LOS TEQUES',           11),
	(12, 'CUMANA',               12),
	(13, 'LA GUAIRA',            13),
	(14, 'SAN FELIPE',           14),
	(15, 'MARACAIBO',            15);

-- ============================================================================
-- Sexo, estado civil y especialidades
-- ============================================================================
INSERT INTO SX (ID_SX, DESCRIP) VALUES
	(1, 'MASCULINO'),
	(2, 'FEMENINO');

INSERT INTO ESTADO_CIVIL (ID_ESTADO_CIVIL, DESCRIP) VALUES
	(1, 'SOLTERO'),
	(2, 'CASADO'),
	(3, 'DIVORCIADO'),
	(4, 'VIUDO'),
	(5, 'CONCUBINATO');

INSERT INTO ESPECIALIDAD (ID_ESPECIALIDAD, DESCRIP) VALUES
	(1,  'CARDIOLOGIA'),
	(2,  'CIRUGIA'),
	(3,  'DERMATOLOGIA'),
	(4,  'ENDOCRINOLOGIA'),
	(5,  'GASTROENTEROLOGIA'),
	(6,  'NEUROLOGIA'),
	(7,  'PEDIATRIA'),
	(8,  'PSIQUIATRIA'),
	(9,  'RADIOTERAPIA'),
	(10, 'TRAUMATOLOGIA');

-- ============================================================================
-- Proveedores
-- ============================================================================
INSERT INTO TIPO_PROVEE (ID_TIPO, DESCRIP) VALUES
	(1, 'LABORATORIO FARMACEUTICO'),
	(2, 'DISTRIBUIDOR'),
	(3, 'FARMACIA');

INSERT INTO PROVEE (ID_PROVEE, NOMBRE, RIF, TELEFONO, FAX, ID_TIPO, ID_CIUDAD, DIRECCION) VALUES
	(1, 'LABORATORIOS FARMACIA CENTRAL', 'J-30123456-7', '0212-5550101', '0212-5550102', 1, 9,  'AV. PRINCIPAL, EDIF. CENTRAL, CARACAS'),
	(2, 'DISTRIBUIDORA MEDICA DEL CENTRO', 'J-30234567-8', '0241-5550201', '0241-5550202', 2, 7,  'CALLE SUCRE, GALPON 4, VALENCIA'),
	(3, 'FARMACIA LA SALUD', 'J-30345678-9', '0261-5550301', '0261-5550302', 3, 15, 'AV. BELLAVISTA, LOCAL 12, MARACAIBO'),
	(4, 'LABORATORIOS ANDINOS', 'J-30456789-0', '0271-5550401', '0271-5550402', 1, 14, 'CARRERA 5, ZONA INDUSTRIAL, SAN FELIPE'),
	(5, 'DISTRIBUIDORA ORIENTAL', 'J-30567890-1', '0285-5550501', '0285-5550502', 2, 2,  'AV. INTERCOMUNAL, GALPON 8, BARCELONA'),
	(6, 'FARMACIA SAN JOSE', 'J-30678901-2', '0212-5550601', '0212-5550602', 3, 9,  'CALLE REAL, LOCAL 3, CARACAS');

-- ============================================================================
-- Aseguradoras (RN-12 y RN-14)
-- Nombres normalizados a partir de POLIZAS_DE_SEGUROS.csv.
-- ============================================================================
INSERT INTO ASEGURADORA (ID_ASEGURADORA, NOMBRE, RIF, TELEFONO) VALUES
	(1, 'QUALITAS',    'J-30012345-6', '0212-5551001'),
	(2, 'CONSTITUCION','J-30023456-7', '0212-5551002'),
	(3, 'VENEZOLANA',  'J-30034567-8', '0212-5551003'),
	(4, 'MERCANTIL',   'J-30045678-9', '0212-5551004'),
	(5, 'CARACAS',     'J-30056789-0', '0212-5551005'),
	(6, 'SANITAS',     'J-30067890-1', '0212-5551006'),
	(7, 'RESCARVEN',   'J-30078901-2', '0212-5551007');

-- ============================================================================
-- Catalogos de facturacion (RN-11 y RN-13)
-- ============================================================================
INSERT INTO TIPO_SERVICIO (ID_TIPO_SERVICIO, DESCRIP, CATEGORIA_POLIZA) VALUES
	(1, 'DIAGNOSTICO', 'EXAMENES'),
	(2, 'TRATAMIENTO', 'HOSPITALIZACION'),
	(3, 'INTERVENCION', 'CIRUGIA');

INSERT INTO ESTADO_FACTURA (ID_ESTADO, DESCRIP) VALUES
	(1, 'PAGADA'),
	(2, 'PENDIENTE'),
	(3, 'VENCIDA');

-- ============================================================================
-- Medicinas
-- ============================================================================
INSERT INTO MEDICINA (ID_MEDICINA, NOMBRE, PRESENTACION, POSOLOGIA, EFECTOS_SECUNDARIOS, ID_PROVEE) VALUES
	(1,  'ACETAMINOFEN',        'TABLETA 500 MG',        '1 TABLETA CADA 8 HORAS',           'NAUSEAS, HEPATOTOXICIDAD',         1),
	(2,  'IBUPROFENO',          'TABLETA 400 MG',        '1 TABLETA CADA 8 HORAS',           'GASTRITIS, MAREOS',                2),
	(3,  'AMOXICILINA',         'CAPSULA 500 MG',        '1 CAPSULA CADA 8 HORAS POR 7 DIAS','DIARREA, RASH CUTANEO',            1),
	(4,  'LOSARTAN',            'TABLETA 50 MG',         '1 TABLETA CADA 12 HORAS',          'MAREO, HIPOTENSION',               3),
	(5,  'METFORMINA',          'TABLETA 850 MG',        '1 TABLETA CON CADA COMIDA',        'NAUSEAS, ACIDOSIS LACTICA',        1),
	(6,  'OMEPRAZOL',           'CAPSULA 20 MG',         '1 CAPSULA EN AYUNAS',              'CEFALEA, DIARREA',                 2),
	(7,  'ATORVASTATINA',       'TABLETA 20 MG',         '1 TABLETA POR LA NOCHE',           'MIALGIA, ELEVACION DE TRANSAMINAS',4),
	(8,  'SALBUTAMOL',          'INHALADOR 100 MCG',     '2 INHALACIONES CADA 6 HORAS',      'TAQUICARDIA, TEMBLOR',             5),
	(9,  'DEXAMETASONA',        'AMPOLLA 4 MG',          '1 AMPOLLA CADA 12 HORAS',          'HIPERGLUCEMIA, INSOMNIO',          1),
	(10, 'INSULINA GLARGINA',   'PLUMA 100 UI/ML',       '10 UI SUBCUTANEA AL DIA',          'HIPOGLUCEMIA',                     3),
	(11, 'PARACETAMOL',         'JARABE 120 MG/5 ML',    '5 ML CADA 6 HORAS',                'NAUSEAS',                          5),
	(12, 'SERTRALINA',          'TABLETA 50 MG',         '1 TABLETA AL DIA',                 'INSOMNIO, NAUSEAS',                2),
	(13, 'LEVOTIROXINA',        'TABLETA 50 MCG',        '1 TABLETA EN AYUNAS',              'PALPITACIONES',                    4),
	(14, 'DICLOFENAC',          'GEL 1%',                'APLICAR 3 VECES AL DIA',           'IRRITACION LOCAL',                 6),
	(15, 'CIPROFLOXACINO',      'TABLETA 500 MG',        '1 TABLETA CADA 12 HORAS',          'TENDINITIS, NAUSEAS',              1),
	(16, 'CARBAMAZEPINA',       'TABLETA 200 MG',        '1 TABLETA CADA 12 HORAS',          'MAREO, SOMNOLENCIA, RASH CUTANEO', 1);

-- ============================================================================
-- Tratamientos con costos en bolivares (rango 5.000 - 80.000)
-- ============================================================================
INSERT INTO TRATAMIENTO (ID_TRATAMIENTO, DESCRIP, COSTO) VALUES
	(1,  'CONTROL DE HIPERTENSION',        18000.00),
	(2,  'TERAPIA ANTIBIOTICA',            32000.00),
	(3,  'MANEJO DE DIABETES',             26000.00),
	(4,  'TERAPIA RESPIRATORIA',           24000.00),
	(5,  'TRATAMIENTO DERMATOLOGICO',      12000.00),
	(6,  'TERAPIA GASTROINTESTINAL',       20000.00),
	(7,  'MANEJO PSIQUIATRICO',            38000.00),
	(8,  'REHABILITACION TRAUMATOLOGICA',  45000.00),
	(9,  'TERAPIA ONCOLOGICA',             78000.00),
	(10, 'CONTROL PEDIATRICO',              9000.00),
	(11, 'TERAPIA ENDOCRINA',              21000.00),
	(12, 'MANEJO NEUROLOGICO',             42000.00);

-- Composicion estandar medicina - tratamiento (RN-07).
-- El tratamiento 12 ahora tiene una medicina asociada.
INSERT INTO APLICA (ID_MEDICINA, ID_TRATAMIENTO, CANT_DIAS, F_INICIO, F_FIN) VALUES
	(4,  1,  30, '2025-01-05', '2025-02-04'),
	(3,  2,   7, '2025-01-12', '2025-01-19'),
	(5,  3,  90, '2025-01-06', '2025-04-06'),
	(8,  4,  15, '2025-02-20', '2025-03-07'),
	(9,  5,  10, '2025-02-01', '2025-02-11'),
	(6,  6,  21, '2025-02-10', '2025-03-03'),
	(12, 7,  60, '2025-03-01', '2025-04-30'),
	(2,  8,  20, '2025-03-10', '2025-03-30'),
	(9,  9,  45, '2025-03-05', '2025-04-19'),
	(11, 10,  5, '2025-04-07', '2025-04-12'),
	(13, 11, 120, '2025-04-03', '2025-08-01'),
	(14, 8,  14, '2025-04-15', '2025-04-29'),
	(1,  1,  10, '2025-05-01', '2025-05-11'),
	(15, 2,  10, '2025-05-03', '2025-05-13'),
	(10, 3, 180, '2025-05-05', '2025-11-01'),
	(16, 12, 60, '2025-01-10', '2025-03-10');

-- ============================================================================
-- Diagnosticos con costos en bolivares (rango 2.000 - 15.000)
-- ============================================================================
INSERT INTO DIAGN (ID_DIAGN, TIPO, NOMBRE, DESCRIP, COSTO) VALUES
	(1,  'CARDIOVASCULAR',  'HIPERTENSION ARTERIAL',       'TENSION ARTERIAL ELEVADA DE FORMA SOSTENIDA',  6000.00),
	(2,  'ENDOCRINO',       'DIABETES MELLITUS TIPO 2',    'GLICEMIA EN AYUNAS POR ENCIMA DE 126 MG/DL',   7000.00),
	(3,  'RESPIRATORIO',    'ASMA BRONQUIAL',              'OBSTRUCCION REVERSIBLE DE LA VIA AEREA',       5000.00),
	(4,  'DERMATOLOGICO',   'DERMATITIS ATOPICA',          'INFLAMACION CRONICA DE LA PIEL',               4500.00),
	(5,  'GASTROINTESTINAL','GASTRITIS AGUDA',             'INFLAMACION DE LA MUCOSA GASTRICA',            5500.00),
	(6,  'NEUROLOGICO',     'MIGRANA',                     'CEFALEA RECURRENTE CON FOTOFOBIA',             6500.00),
	(7,  'PSIQUIATRICO',    'DEPRESION MAYOR',             'TRASTORNO DEL ESTADO DE ANIMO PERSISTENTE',    8000.00),
	(8,  'TRAUMATOLOGICO',  'FRACTURA DE FEMUR',           'SOLUCION DE CONTINUIDAD OSEA EN FEMUR',       12000.00),
	(9,  'TRAUMATOLOGICO',  'ARTROSIS DE RODILLA',         'DEGENERACION DEL CARTILAGO ARTICULAR',         9500.00),
	(10, 'ENDOCRINO',       'OBESIDAD',                    'INDICE DE MASA CORPORAL MAYOR A 30',           4000.00),
	(11, 'RESPIRATORIO',    'RINOFARINGITIS',              'INFLAMACION DE VIAS AEREAS SUPERIORES',        3500.00),
	(12, 'GASTROINTESTINAL','COLITIS ULCEROSA',            'INFLAMACION CRONICA DEL COLON',                9000.00),
	(13, 'NEUROLOGICO',     'EPILEPSIA',                   'CRISIS CONVULSIVAS RECURRENTES',               11000.00),
	(14, 'PSIQUIATRICO',    'ANSIEDAD GENERALIZADA',       'PREOCUPACION EXCESIVA Y PERSISTENTE',          7500.00),
	(15, 'ONCOLOGICO',      'NEOPLASIA DE MAMA',           'TUMOR MALIGNO EN TEJIDO MAMARIO',             15000.00),
	-- Diagnosticos adicionales para las areas de Cirugia/Obstetricia y
	-- Radioterapia (Fase 4). Se mantiene el rango de costo 2.000-15.000 Bs.
	(16, 'QUIRURGICO',      'APENDICITIS AGUDA',           'INFLAMACION AGUDA DEL APENDICE',              12000.00),
	(17, 'OBSTETRICO',      'EMBARAZO A TERMINO',          'GESTACION A TERMINO PARA ATENCION DEL PARTO',   9000.00),
	(18, 'ONCOLOGICO',      'NEOPLASIA DE PROSTATA',       'TUMOR MALIGNO EN GLANDULA PROSTATICA',        15000.00),
	(19, 'ONCOLOGICO',      'LINFOMA NO HODGKIN',          'PROLIFERACION MALIGNA DE LINFOCITOS',         14000.00),
	-- Diagnosticos adicionales de la Fase 5 para que Cardiologia y Dermatologia
	-- tengan dos diagnosticos compatibles por ingreso.
	(20, 'CARDIOVASCULAR',  'ANGINA DE PECHO ESTABLE',     'DOLOR TORACICO POR ISQUEMIA MIOCARDICA',       8500.00),
	(21, 'DERMATOLOGICO',   'PSORIASIS',                   'PLACAS ESCAMOSAS E INFLAMADAS EN LA PIEL',     9500.00),
	(22, 'OBSTETRICO',      'INFECCION URINARIA',          'INFECCION DE VIAS URINARIAS EN EL EMBARAZO',   6000.00);

-- ============================================================================
-- Intervenciones
-- ============================================================================
INSERT INTO INTERVENCION (ID_INTERVENCION, DESCRIP, TIPO) VALUES
	(1,  'APENDICECTOMIA',          'CIRUGIA'),
	(2,  'COLECISTECTOMIA',         'CIRUGIA'),
	(3,  'CESAREA',                 'CIRUGIA'),
	(4,  'REDUCCION DE FRACTURA',   'TRAUMATOLOGIA'),
	(5,  'BIOPSIA DE PIEL',         'PROCEDIMIENTO'),
	(6,  'ENDOSCOPIA DIGESTIVA',    'PROCEDIMIENTO'),
	(7,  'CIRUGIA DE CATARATAS',    'CIRUGIA'),
	(8,  'EXTRACCION DE TUMOR',     'ONCOLOGIA'),
	(9,  'DRENAJE DE ABSCESO',      'PROCEDIMIENTO'),
	(10, 'ARTROSCOPIA',             'TRAUMATOLOGIA'),
	-- Intervenciones adicionales de la Fase 5 para las areas que no tenian
	-- una intervencion compatible (Cardiologia, Endocrinologia, Neurologia,
	-- Pediatria y Psiquiatria).
	(11, 'CATETERISMO CARDIACO',          'CARDIOVASCULAR'),
	(12, 'COLOCACION DE BOMBA DE INSULINA','ENDOCRINOLOGIA'),
	(13, 'BLOQUEO NERVIOSO',              'NEUROLOGIA'),
	(14, 'NEBULIZACION',                  'PEDIATRIA'),
	(15, 'TERAPIA ELECTROCONVULSIVA',     'PSIQUIATRIA');

-- >>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
-- INICIO: 02_maestros.sql
-- <<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
-- ============================================================================
-- Fase 2 - Maestros (PostgreSQL)
-- Esquema destino: "OLTP"
--
-- Contenido:
--   * 12 medicos con su especialidad principal y experiencia adicional.
--   * 10 areas, una por especialidad, con jefe acorde (RN-01, RN-02).
--   * 26 camas distribuidas por area (RN-03).
--   * 12 miembros del personal sanitario con funciones acordes al area.
--   * 40 pacientes: los 26 de las fuentes y 14 adicionales.
--
-- Los pacientes sinteticos 20364227-20364240 se reutilizan ajustando su
-- fecha de nacimiento para cubrir pediatria, maternidad, oncologia y
-- traumatologia sin agregar pacientes.
--
-- Requiere: 01_catalogos.sql.
-- ============================================================================

SET search_path TO "OLTP";

TRUNCATE TABLE
	"OLTP".PAC,
	"OLTP".MEDICO,
	"OLTP".TIENE,
	"OLTP".AREA,
	"OLTP".TRABAJA,
	"OLTP".CAMA,
	"OLTP".PERSONAL_SANITARIO
CASCADE;

-- ============================================================================
-- Medicos (RN-05)
-- ============================================================================
INSERT INTO MEDICO (CI_MEDICO, COD_COLEGIO_MEDICO, NOMBRE, APELLIDO, F_NACIMIENTO, F_CONTRATACION, ID_SX, ID_ESTADO_CIVIL, ID_ESPECIALIDAD, ID_CIUDAD) VALUES
	(10000001, 50001, 'CARLOS',    'RODRIGUEZ',   '1970-04-12', '2000-03-01', 1, 2,  1, 9),
	(10000002, 50002, 'ANA',       'MARTINEZ',    '1975-08-23', '2005-01-15', 2, 2,  2, 7),
	(10000003, 50003, 'LUIS',      'FERNANDEZ',   '1978-11-05', '2008-06-01', 1, 1,  3, 9),
	(10000004, 50004, 'GABRIELA',  'SANCHEZ',     '1980-02-18', '2010-09-01', 2, 2,  4, 10),
	(10000005, 50005, 'PEDRO',     'RAMIREZ',     '1972-06-30', '2002-04-01', 1, 2,  5, 11),
	(10000006, 50006, 'SOFIA',     'TORRES',      '1982-09-14', '2012-01-10', 2, 1,  6, 9),
	(10000007, 50007, 'MIGUEL',    'DIAZ',        '1976-12-02', '2006-08-15', 1, 2,  7, 4),
	(10000008, 50008, 'VALENTINA', 'RIVAS',       '1984-03-27', '2014-02-01', 2, 1,  8, 9),
	(10000009, 50009, 'JORGE',     'MORALES',     '1968-07-08', '1998-05-01', 1, 2,  9, 12),
	(10000010, 50010, 'DANIELA',   'ORTEGA',      '1981-10-19', '2011-03-01', 2, 1, 10, 7),
	(10000011, 50011, 'RICARDO',   'BLANCO',      '1985-01-25', '2015-07-01', 1, 1,  1, 9),
	(10000012, 50012, 'CARMEN',    'VEGA',        '1986-05-16', '2016-10-01', 2, 1,  7, 2);

-- Experiencia adicional en otras especialidades (RN-05)
INSERT INTO TIENE (CI_MEDICO, ID_ESPECIALIDAD, ANOS_EXPERIENCIA) VALUES
	(10000001,  4, 10),
	(10000002, 10, 12),
	(10000005,  2,  8),
	(10000007,  3,  5),
	(10000010,  2, 10),
	(10000011,  4,  6),
	(10000012, 10,  4);

-- ============================================================================
-- Areas (RN-02): un piso por especialidad y un jefe de la misma especialidad
-- ============================================================================
INSERT INTO AREA (ID_AREA, ID_ESPECIALIDAD, CI_MEDICO_ENCARGADO, PISO, PASILLO) VALUES
	(1,  1, 10000001,  3, 4),
	(2,  2, 10000002,  4, 1),
	(3,  3, 10000003,  2, 2),
	(4,  4, 10000004,  5, 3),
	(5,  5, 10000005,  6, 1),
	(6,  6, 10000006,  7, 2),
	(7,  7, 10000007,  1, 1),
	(8,  8, 10000008,  8, 1),
	(9,  9, 10000009,  9, 1),
	(10, 10, 10000010, 10, 1);

-- Medicos asignados a su area de trabajo (RN-05).
-- El medico 10000012 (pediatria) queda activo en el area 7.
INSERT INTO TRABAJA (ID_MEDICO, ID_AREA, F) VALUES
	(10000001,  1, '2024-01-15'),
	(10000011,  1, '2024-01-15'),
	(10000002,  2, '2024-01-15'),
	(10000003,  3, '2024-01-15'),
	(10000004,  4, '2024-01-15'),
	(10000005,  5, '2024-01-15'),
	(10000006,  6, '2024-01-15'),
	(10000007,  7, '2024-01-15'),
	(10000012,  7, '2024-02-01'),
	(10000008,  8, '2024-01-15'),
	(10000009,  9, '2024-01-15'),
	(10000010, 10, '2024-01-15');

-- ============================================================================
-- Camas (RN-03): 26 camas, al menos 2 por area
-- ============================================================================
INSERT INTO CAMA (ID_NUMBER_CAMA, ID_AREA_HOSPITAL) VALUES
	(301,  1), (302,  1), (303,  1), (304,  1),
	(401,  2), (402,  2), (403,  2), (404,  2),
	(201,  3), (202,  3),
	(501,  4), (502,  4),
	(601,  5), (602,  5),
	(701,  6), (702,  6),
	(101,  7), (102,  7), (103,  7), (104,  7),
	(801,  8), (802,  8),
	(901,  9), (902,  9),
	(1001, 10), (1002, 10);

-- ============================================================================
-- Personal sanitario: funciones acordes al area (RN-09)
-- ============================================================================
INSERT INTO PERSONAL_SANITARIO (CI_PERSONAL, NOMBRE, APELLIDO, FUNCION, ID_AREA) VALUES
	(15000001, 'MARIA',   'LOPEZ',     'ENFERMERA JEFE',        1),
	(15000002, 'JOSE',    'GARCIA',    'CAMILLERO',             1),
	(15000003, 'ELENA',   'PEREZ',     'INSTRUMENTISTA',        2),
	(15000004, 'RAMON',   'HERNANDEZ', 'ANESTESISTA',           2),
	(15000005, 'LUCIA',   'MORENO',    'ENFERMERA',             3),
	(15000006, 'PABLO',   'CASTRO',    'ENFERMERO',             4),
	(15000007, 'TERESA',  'RIOS',      'ENFERMERA',             5),
	(15000008, 'ANDRES',  'NAVAS',     'ENFERMERO',             6),
	(15000009, 'CARMEN',  'SOSA',      'ENFERMERA PEDIATRA',    7),
	(15000010, 'FELIPE',  'MONTES',    'ENFERMERO PSIQUIATRICO',8),
	(15000011, 'YOLANDA', 'CAMPOS',    'TECNICO EN RADIOTERAPIA',9),
	(15000012, 'ALBERTO', 'TAPIA',     'FISIOTERAPEUTA',       10);

-- ============================================================================
-- Pacientes (40)
--   * 20364201-20364226: cedulas de HISTORIAS_MEDICAS.csv y
--     POLIZAS_DE_SEGUROS.csv.
--   * 20364227-20364240: pacientes adicionales de prueba, con fechas
--     ajustadas para cubrir pediatria, maternidad y otros perfiles.
-- ============================================================================
INSERT INTO PAC (CI_PAC, NOMBRE, APELLIDO, F_NACIMIENTO, TIPO_SANGRE, NACIONALIDAD, ID_ESTADO_CIVIL, ID_SX, ID_CIUDAD) VALUES
	(20364201, 'JOSE',      'PEREZ',      '1996-03-14', 'O+',  'VENEZOLANA', 1, 1,  1),
	(20364202, 'MARIA',     'GONZALEZ',   '1995-07-22', 'O-',  'VENEZOLANA', 2, 2,  2),
	(20364203, 'CARLOS',    'RODRIGUEZ',  '1994-11-05', 'AB+', 'VENEZOLANA', 1, 1,  3),
	(20364204, 'ANA',       'MARTINEZ',   '1993-01-30', 'AB-', 'VENEZOLANA', 2, 2,  4),
	(20364205, 'LUIS',      'FERNANDEZ',  '1992-06-18', 'O-',  'VENEZOLANA', 1, 1,  5),
	(20364206, 'GABRIELA',  'SANCHEZ',    '1991-09-09', 'B-',  'VENEZOLANA', 2, 2,  6),
	(20364207, 'PEDRO',     'RAMIREZ',    '1990-12-25', 'AB+', 'VENEZOLANA', 1, 1,  7),
	(20364208, 'SOFIA',     'TORRES',     '1989-04-11', 'AB-', 'VENEZOLANA', 3, 2,  8),
	(20364209, 'MIGUEL',    'DIAZ',       '1988-08-02', 'O-',  'VENEZOLANA', 2, 1,  9),
	(20364210, 'VALENTINA', 'RIVAS',      '1987-02-17', 'B-',  'VENEZOLANA', 1, 2, 10),
	(20364211, 'JORGE',     'MORALES',    '1986-05-28', 'B+',  'VENEZOLANA', 2, 1, 11),
	(20364212, 'DANIELA',   'ORTEGA',     '1985-10-03', 'AB+', 'VENEZOLANA', 1, 2, 12),
	(20364213, 'RICARDO',   'BLANCO',     '1984-07-19', 'AB-', 'VENEZOLANA', 2, 1,  1),
	(20364214, 'CARMEN',    'VEGA',       '1983-03-08', 'O-',  'VENEZOLANA', 3, 2,  2),
	(20364215, 'ANDRES',    'GUERRERO',   '1982-11-21', 'AB-', 'VENEZOLANA', 2, 1,  3),
	(20364216, 'PATRICIA',  'MENDOZA',    '1981-06-12', 'O-',  'VENEZOLANA', 1, 2,  4),
	(20364217, 'FERNANDO',  'CASTILLO',   '1980-01-26', 'B-',  'VENEZOLANA', 2, 1,  5),
	(20364218, 'ROSA',      'HERRERA',    '1979-09-14', 'B+',  'VENEZOLANA', 1, 2,  6),
	(20364219, 'EDUARDO',   'JIMENEZ',    '1978-04-07', 'AB+', 'VENEZOLANA', 2, 1,  7),
	(20364220, 'LUCIA',     'ROMERO',     '1977-12-30', 'AB-', 'VENEZOLANA', 3, 2,  8),
	(20364221, 'RAFAEL',    'SUAREZ',     '1976-08-16', 'O-',  'VENEZOLANA', 2, 1,  9),
	(20364222, 'ISABEL',    'CONTRERAS',  '1975-02-04', 'AB-', 'VENEZOLANA', 1, 2, 10),
	(20364223, 'MANUEL',    'AGUILAR',    '1974-05-24', 'O-',  'VENEZOLANA', 2, 1, 11),
	(20364224, 'PAULA',     'MEDINA',     '1973-10-10', 'B-',  'VENEZOLANA', 4, 2, 12),
	(20364225, 'DIEGO',     'PAREDES',    '1972-07-01', 'B+',  'VENEZOLANA', 2, 1,  1),
	(20364226, 'LAURA',     'SILVA',      '1971-03-20', 'O+',  'VENEZOLANA', 1, 2,  2),
	(20364227, 'HECTOR',    'PALACIOS',   '2014-09-12', 'A+',  'VENEZOLANA', 1, 1,  3),
	(20364228, 'TERESA',    'MOLINA',     '1982-08-27', 'A-',  'VENEZOLANA', 2, 2,  4),
	(20364229, 'ALBERTO',   'ROJAS',      '1968-01-19', 'O+',  'VENEZOLANA', 2, 1,  5),
	(20364230, 'NATALIA',   'ACOSTA',     '2011-05-06', 'B+',  'VENEZOLANA', 1, 2,  6),
	(20364231, 'GREGORIO',  'LEON',       '1959-11-11', 'AB+', 'VENEZOLANA', 4, 1,  7),
	(20364232, 'BEATRIZ',   'NAVARRO',    '1975-07-23', 'O-',  'VENEZOLANA', 2, 2,  8),
	(20364233, 'OSCAR',     'DELGADO',    '1985-12-02', 'A+',  'VENEZOLANA', 1, 1,  9),
	(20364234, 'MIRANDA',   'FIGUEROA',   '2016-04-17', 'O+',  'VENEZOLANA', 1, 2, 10),
	(20364235, 'JAVIER',    'CORDERO',    '1962-06-29', 'B-',  'VENEZOLANA', 2, 1, 11),
	(20364236, 'ADRIANA',   'PONCE',      '1979-02-08', 'AB-', 'VENEZOLANA', 3, 2, 12),
	(20364237, 'EMILIO',    'SALAZAR',    '1955-10-14', 'O+',  'VENEZOLANA', 4, 1,  1),
	(20364238, 'VERONICA',  'CABRERA',    '2009-08-31', 'A-',  'VENEZOLANA', 1, 2,  2),
	(20364239, 'NICOLAS',   'BRICENO',    '1987-04-25', 'B+',  'VENEZOLANA', 2, 1,  3),
	(20364240, 'JULIETA',   'MARCANO',    '2013-12-09', 'O-',  'VENEZOLANA', 1, 2,  4);

-- >>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
-- INICIO: 03_polizas.sql
-- <<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
-- ============================================================================
-- Fase 3 - Polizas (PostgreSQL)
-- Esquema destino: "OLTP"
--
-- Contenido:
--   * Las 26 polizas de POLIZAS_DE_SEGUROS.csv, limpiadas.
--   * 8 polizas secundarias para ejercitar el caso principal + secundaria.
--   * 8 polizas principales para pacientes adicionales.
--   * Pacientes sin poliza: quedan como autopago.
--
-- Limpieza aplicada al CSV:
--   * 'NO ' / 'SI ' -> FALSE / TRUE.
--   * 'NI' en AMBULANCIA -> FALSE.
--   * COBERTURA '10.000' -> 10000 (monto en bolivares).
--   * Las 4 filas vacias del final se ignoran.
--   * Si un paciente solo tenia una poliza SECUNDARIA, se promueve a
--     PRINCIPAL. Asi todos los pacientes del CSV tienen una principal y se
--     respeta el maximo de una principal por paciente.
--
-- Fechas y cobertura:
--   * Todas las polizas estan vigentes durante el periodo 2025-11-01 a
--     2026-10-31; algunas tienen F_HASTA NULL (vigencia abierta).
--   * DIAS_COBERTURA es 0 cuando HOSPITALIZACION = FALSE. Cuando cubre
--     hospitalizacion toma valores 3, 5, 10, 15 o 30 para que algunas
--     internaciones tengan cobertura parcial (RN-14 / invariante 9).
--
-- Requiere: 01_catalogos.sql y 02_maestros.sql.
-- ============================================================================

SET search_path TO "OLTP";

TRUNCATE TABLE "OLTP".POLIZA CASCADE;

-- ============================================================================
-- Polizas del CSV (20364201 - 20364226)
-- ============================================================================
INSERT INTO POLIZA (
	ID_POLIZA, CI_PAC, ID_ASEGURADORA, TITULAR, TIPO_POLIZA,
	HOSPITALIZACION, CIRUGIA, MATERNIDAD, RADIOGRAFIAS, EXAMENES, AMBULANCIA,
	COBERTURA, APROBADA, F_DESDE, F_HASTA, DIAS_COBERTURA
) VALUES
	-- 20364201 - QUALITAS
	(1,  20364201, 1, TRUE,  'PRINCIPAL', FALSE, TRUE,  TRUE,  FALSE, TRUE,  TRUE,  10000.00, TRUE,  '2025-01-01', '2026-12-31',  0),
	-- 20364202 - CONSTITUCION
	(2,  20364202, 2, FALSE, 'PRINCIPAL', TRUE,  FALSE, FALSE, TRUE,  FALSE, TRUE,  20000.00, TRUE,  '2025-01-01', '2026-12-31', 10),
	-- 20364203 - VENEZOLANA (SECUNDARIA del CSV, promovida)
	(3,  20364203, 3, FALSE, 'PRINCIPAL', TRUE,  TRUE,  TRUE,  TRUE,  TRUE,  TRUE,  30000.00, TRUE,  '2024-07-01', '2026-12-31',  5),
	-- 20364204 - MERCANTIL (SECUNDARIA del CSV, promovida)
	(4,  20364204, 4, FALSE, 'PRINCIPAL', FALSE, TRUE,  TRUE,  FALSE, FALSE, FALSE, 50000.00, FALSE, '2025-03-01', '2026-12-31',  0),
	-- 20364205 - CARACAS
	(5,  20364205, 5, FALSE, 'PRINCIPAL', TRUE,  TRUE,  FALSE, TRUE,  FALSE, FALSE, 60000.00, TRUE,  '2025-01-01', NULL,         15),
	-- 20364206 - SANITAS
	(6,  20364206, 6, TRUE,  'PRINCIPAL', FALSE, TRUE,  FALSE, FALSE, TRUE,  FALSE, 100000.00, TRUE, '2025-01-01', '2026-12-31',  0),
	-- 20364207 - RESCARVEN
	(7,  20364207, 7, TRUE,  'PRINCIPAL', FALSE, FALSE, FALSE, FALSE, TRUE,  TRUE,  10000.00, FALSE, '2024-10-01', '2026-12-31',  0),
	-- 20364208 - QUALITAS (SECUNDARIA del CSV, promovida)
	(8,  20364208, 1, TRUE,  'PRINCIPAL', TRUE,  FALSE, TRUE,  TRUE,  TRUE,  TRUE,  20000.00, TRUE,  '2025-01-01', '2026-12-31', 10),
	-- 20364209 - CONSTITUCION (SECUNDARIA del CSV, promovida)
	(9,  20364209, 2, FALSE, 'PRINCIPAL', TRUE,  FALSE, TRUE,  TRUE,  FALSE, FALSE, 30000.00, FALSE, '2025-01-01', '2027-06-30',  3),
	-- 20364210 - VENEZOLANA (SECUNDARIA del CSV, promovida)
	(10, 20364210, 3, TRUE,  'PRINCIPAL', TRUE,  TRUE,  TRUE,  TRUE,  FALSE, FALSE, 50000.00, TRUE,  '2025-05-01', '2026-12-31', 15),
	-- 20364211 - MERCANTIL (SECUNDARIA del CSV, promovida)
	(11, 20364211, 4, FALSE, 'PRINCIPAL', TRUE,  FALSE, TRUE,  TRUE,  TRUE,  TRUE,  60000.00, FALSE, '2025-01-01', '2026-12-31', 30),
	-- 20364212 - CARACAS
	(12, 20364212, 5, TRUE,  'PRINCIPAL', TRUE,  TRUE,  TRUE,  TRUE,  TRUE,  TRUE,  100000.00, TRUE, '2024-01-01', NULL,         30),
	-- 20364213 - SANITAS
	(13, 20364213, 6, TRUE,  'PRINCIPAL', FALSE, TRUE,  TRUE,  FALSE, TRUE,  FALSE, 10000.00, TRUE,  '2025-01-01', '2026-12-31',  0),
	-- 20364214 - RESCARVEN (SECUNDARIA del CSV, promovida)
	(14, 20364214, 7, FALSE, 'PRINCIPAL', TRUE,  TRUE,  FALSE, TRUE,  TRUE,  FALSE, 20000.00, TRUE,  '2025-02-01', '2026-12-31', 10),
	-- 20364215 - QUALITAS
	(15, 20364215, 1, TRUE,  'PRINCIPAL', FALSE, TRUE,  TRUE,  TRUE,  FALSE, FALSE, 30000.00, FALSE, '2025-01-01', '2026-12-31',  0),
	-- 20364216 - CONSTITUCION
	(16, 20364216, 2, FALSE, 'PRINCIPAL', TRUE,  FALSE, TRUE,  TRUE,  TRUE,  TRUE,  50000.00, TRUE,  '2024-09-01', '2026-12-31', 15),
	-- 20364217 - VENEZOLANA (SECUNDARIA del CSV, promovida)
	(17, 20364217, 3, FALSE, 'PRINCIPAL', TRUE,  TRUE,  FALSE, FALSE, TRUE,  TRUE,  60000.00, FALSE, '2025-01-01', '2027-01-01',  5),
	-- 20364218 - MERCANTIL (SECUNDARIA del CSV, promovida)
	(18, 20364218, 4, FALSE, 'PRINCIPAL', FALSE, TRUE,  TRUE,  TRUE,  TRUE,  FALSE, 100000.00, TRUE, '2025-06-01', '2026-12-31',  0),
	-- 20364219 - CARACAS
	(19, 20364219, 5, FALSE, 'PRINCIPAL', TRUE,  TRUE,  TRUE,  TRUE,  TRUE,  FALSE, 10000.00, FALSE, '2025-01-01', '2026-12-31', 10),
	-- 20364220 - SANITAS
	(20, 20364220, 6, TRUE,  'PRINCIPAL', FALSE, TRUE,  FALSE, TRUE,  FALSE, FALSE, 20000.00, TRUE,  '2024-11-01', '2026-12-31',  0),
	-- 20364221 - RESCARVEN
	(21, 20364221, 7, TRUE,  'PRINCIPAL', FALSE, FALSE, TRUE,  FALSE, TRUE,  TRUE,  30000.00, TRUE,  '2025-01-01', NULL,          0),
	-- 20364222 - QUALITAS (SECUNDARIA del CSV, promovida)
	(22, 20364222, 1, TRUE,  'PRINCIPAL', TRUE,  TRUE,  TRUE,  TRUE,  TRUE,  TRUE,  50000.00, TRUE,  '2025-03-01', '2026-12-31', 30),
	-- 20364223 - CONSTITUCION (SECUNDARIA del CSV, promovida)
	(23, 20364223, 2, FALSE, 'PRINCIPAL', TRUE,  TRUE,  FALSE, TRUE,  TRUE,  FALSE, 60000.00, FALSE, '2025-01-01', '2026-12-31', 15),
	-- 20364224 - VENEZOLANA (SECUNDARIA del CSV, promovida)
	(24, 20364224, 3, TRUE,  'PRINCIPAL', TRUE,  TRUE,  TRUE,  TRUE,  TRUE,  FALSE, 100000.00, TRUE, '2024-05-01', '2027-12-31', 10),
	-- 20364225 - MERCANTIL (SECUNDARIA del CSV, promovida)
	(25, 20364225, 4, FALSE, 'PRINCIPAL', TRUE,  TRUE,  TRUE,  FALSE, FALSE, FALSE, 10000.00, FALSE, '2025-01-01', '2026-12-31', 30),
	-- 20364226 - CARACAS
	(26, 20364226, 5, TRUE,  'PRINCIPAL', TRUE,  FALSE, FALSE, TRUE,  TRUE,  TRUE,  20000.00, TRUE,  '2025-07-01', '2026-12-31',  5);

-- ============================================================================
-- Polizas secundarias (8 pacientes)
-- Cada secundaria usa una aseguradora distinta de la principal y cubre al
-- menos una categoria que la principal no cubre. Las de los pacientes con
-- principal no aprobada quedan aprobadas para ejercitar el respaldo.
-- ============================================================================
INSERT INTO POLIZA (
	ID_POLIZA, CI_PAC, ID_ASEGURADORA, TITULAR, TIPO_POLIZA,
	HOSPITALIZACION, CIRUGIA, MATERNIDAD, RADIOGRAFIAS, EXAMENES, AMBULANCIA,
	COBERTURA, APROBADA, F_DESDE, F_HASTA, DIAS_COBERTURA
) VALUES
	-- 20364201: la principal no cubre hospitalizacion ni radiografias.
	(27, 20364201, 2, FALSE, 'SECUNDARIA', TRUE,  FALSE, FALSE, TRUE,  FALSE, FALSE, 40000.00, TRUE, '2025-01-01', '2026-12-31', 10),
	-- 20364202: la principal no cubre cirugia, maternidad ni examenes.
	(28, 20364202, 3, FALSE, 'SECUNDARIA', FALSE, TRUE,  TRUE,  FALSE, TRUE,  FALSE, 50000.00, TRUE, '2025-01-01', '2026-12-31',  0),
	-- 20364204: la principal no esta aprobada.
	(29, 20364204, 6, FALSE, 'SECUNDARIA', TRUE,  FALSE, FALSE, TRUE,  TRUE,  FALSE, 30000.00, TRUE, '2025-01-01', '2026-12-31',  5),
	-- 20364207: la principal no esta aprobada.
	(30, 20364207, 5, FALSE, 'SECUNDARIA', TRUE,  TRUE,  FALSE, TRUE,  FALSE, FALSE, 20000.00, TRUE, '2025-01-01', '2026-12-31',  3),
	-- 20364213: la principal no cubre hospitalizacion, radiografias ni ambulancia.
	(31, 20364213, 4, FALSE, 'SECUNDARIA', TRUE,  FALSE, FALSE, TRUE,  FALSE, TRUE,  40000.00, TRUE, '2025-01-01', '2026-12-31', 10),
	-- 20364217: la principal no esta aprobada.
	(32, 20364217, 1, FALSE, 'SECUNDARIA', FALSE, FALSE, TRUE,  TRUE,  FALSE, FALSE, 30000.00, TRUE, '2025-01-01', '2026-12-31',  0),
	-- 20364220: la principal no cubre hospitalizacion, maternidad ni examenes.
	(33, 20364220, 2, FALSE, 'SECUNDARIA', TRUE,  FALSE, TRUE,  FALSE, TRUE,  FALSE, 50000.00, TRUE, '2025-01-01', '2026-12-31', 15),
	-- 20364226: la principal no cubre cirugia ni maternidad.
	(34, 20364226, 1, FALSE, 'SECUNDARIA', FALSE, TRUE,  TRUE,  FALSE, FALSE, FALSE, 40000.00, TRUE, '2025-01-01', '2026-12-31',  0);

-- ============================================================================
-- Polizas principales para pacientes adicionales
-- 20364228, 20364229, 20364230 (pediatria), 20364232, 20364233
-- (traumatologia), 20364235, 20364236 y 20364237 (oncologia).
-- Los demas pacientes adicionales quedan como autopago.
-- ============================================================================
INSERT INTO POLIZA (
	ID_POLIZA, CI_PAC, ID_ASEGURADORA, TITULAR, TIPO_POLIZA,
	HOSPITALIZACION, CIRUGIA, MATERNIDAD, RADIOGRAFIAS, EXAMENES, AMBULANCIA,
	COBERTURA, APROBADA, F_DESDE, F_HASTA, DIAS_COBERTURA
) VALUES
	(35, 20364228, 1, TRUE,  'PRINCIPAL', TRUE,  FALSE, FALSE, TRUE,  TRUE,  FALSE, 30000.00, TRUE,  '2025-06-01', '2026-12-31',  5),
	(36, 20364229, 2, TRUE,  'PRINCIPAL', TRUE,  TRUE,  FALSE, FALSE, TRUE,  FALSE, 60000.00, TRUE,  '2025-01-01', '2026-12-31', 10),
	(37, 20364230, 3, TRUE,  'PRINCIPAL', TRUE,  FALSE, FALSE, TRUE,  TRUE,  TRUE,  40000.00, TRUE,  '2025-01-01', '2026-12-31', 15),
	(38, 20364232, 4, TRUE,  'PRINCIPAL', FALSE, TRUE,  TRUE,  FALSE, TRUE,  FALSE, 50000.00, TRUE,  '2025-01-01', '2026-12-31',  0),
	(39, 20364233, 5, TRUE,  'PRINCIPAL', TRUE,  TRUE,  FALSE, TRUE,  TRUE,  FALSE, 80000.00, TRUE,  '2025-01-01', '2026-12-31', 30),
	(40, 20364235, 6, TRUE,  'PRINCIPAL', TRUE,  TRUE,  FALSE, FALSE, FALSE, FALSE, 20000.00, FALSE, '2025-01-01', '2026-12-31',  3),
	(41, 20364236, 7, TRUE,  'PRINCIPAL', TRUE,  FALSE, TRUE,  TRUE,  TRUE,  TRUE,  70000.00, TRUE,  '2025-01-01', '2026-12-31', 10),
	(42, 20364237, 1, TRUE,  'PRINCIPAL', TRUE,  TRUE,  FALSE, TRUE,  TRUE,  FALSE, 100000.00, TRUE, '2025-01-01', '2026-12-31', 30);

-- >>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
-- INICIO: 04_ingresos_ocupaciones.sql
-- <<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
-- ============================================================================
-- Fase 4 - Ingresos y ocupaciones (PostgreSQL)
-- Esquema destino: "OLTP"
--
-- Generado por oltp/datos_prueba/generar_datos.py.
-- No editar a mano: los cambios deben hacerse en el generador.
--
-- Contenido: 60 ingresos, 60 ocupaciones y 4 estancias ACTIVA.
-- Los ingresos se distribuyen en los 12 meses del periodo.
-- Una cama no se repite en fechas superpuestas y un paciente no tiene
-- dos ingresos simultaneos.
--
-- Requiere: 01_catalogos.sql, 02_maestros.sql y 03_polizas.sql.
-- ============================================================================

SET search_path TO "OLTP";

TRUNCATE TABLE "OLTP".INGRESO CASCADE;

-- ============================================================================
-- Ingresos
-- ============================================================================
INSERT INTO INGRESO (NUMBER_INGRESO, CI_PAC, F_INGRESO, F_ALTA, ID_AREA) VALUES
	(5001, 20364201, '2025-11-01', '2025-11-03', 1),  -- 20364201 area 1 diag 1 medico 10000001
	(5002, 20364208, '2025-11-03', '2025-11-13', 2),  -- 20364208 area 2 diag 17 medico 10000002
	(5003, 20364214, '2025-11-05', '2025-11-13', 8),  -- 20364214 area 8 diag 7 medico 10000008
	(5004, 20364221, '2025-11-07', '2025-11-14', 10),  -- 20364221 area 10 diag 8 medico 10000010
	(5005, 20364231, '2025-11-09', '2025-11-18', 6),  -- 20364231 area 6 diag 13 medico 10000006
	(5006, 20364201, '2025-12-01', '2025-12-04', 1),  -- 20364201 area 1 diag 1 medico 10000011
	(5007, 20364208, '2025-12-03', '2025-12-05', 2),  -- 20364208 area 2 diag 17 medico 10000002
	(5008, 20364215, '2025-12-05', '2025-12-15', 3),  -- 20364215 area 3 diag 4 medico 10000003
	(5009, 20364222, '2025-12-07', '2025-12-16', 10),  -- 20364222 area 10 diag 9 medico 10000010
	(5010, 20364232, '2025-12-09', '2025-12-11', 6),  -- 20364232 area 6 diag 6 medico 10000006
	(5011, 20364201, '2026-01-01', '2026-01-05', 1),  -- 20364201 area 1 diag 1 medico 10000001
	(5012, 20364209, '2026-01-03', '2026-01-07', 1),  -- 20364209 area 1 diag 1 medico 10000011
	(5013, 20364216, '2026-01-05', '2026-01-08', 4),  -- 20364216 area 4 diag 2 medico 10000004
	(5014, 20364223, '2026-01-07', '2026-01-09', 10),  -- 20364223 area 10 diag 8 medico 10000010
	(5015, 20364233, '2026-01-09', '2026-01-13', 10),  -- 20364233 area 10 diag 9 medico 10000010
	(5016, 20364202, '2026-02-01', '2026-02-07', 2),  -- 20364202 area 2 diag 17 medico 10000002
	(5017, 20364209, '2026-02-03', '2026-02-08', 1),  -- 20364209 area 1 diag 1 medico 10000001
	(5018, 20364216, '2026-02-05', '2026-02-09', 4),  -- 20364216 area 4 diag 2 medico 10000004
	(5019, 20364224, '2026-02-07', '2026-02-11', 4),  -- 20364224 area 4 diag 2 medico 10000004
	(5020, 20364233, '2026-02-09', '2026-02-14', 10),  -- 20364233 area 10 diag 9 medico 10000010
	(5021, 20364202, '2026-03-01', '2026-03-08', 2),  -- 20364202 area 2 diag 17 medico 10000002
	(5022, 20364209, '2026-03-03', '2026-03-09', 1),  -- 20364209 area 1 diag 1 medico 10000011
	(5023, 20364217, '2026-03-05', '2026-03-11', 5),  -- 20364217 area 5 diag 5 medico 10000005
	(5024, 20364225, '2026-03-07', '2026-03-13', 5),  -- 20364225 area 5 diag 12 medico 10000005
	(5025, 20364233, '2026-03-09', '2026-03-15', 10),  -- 20364233 area 10 diag 9 medico 10000010
	(5026, 20364203, '2026-04-01', '2026-04-10', 3),  -- 20364203 area 3 diag 4 medico 10000003
	(5027, 20364210, '2026-04-03', '2026-04-11', 2),  -- 20364210 area 2 diag 17 medico 10000002
	(5028, 20364217, '2026-04-05', '2026-04-12', 5),  -- 20364217 area 5 diag 5 medico 10000005
	(5029, 20364225, '2026-04-07', '2026-04-14', 5),  -- 20364225 area 5 diag 12 medico 10000005
	(5030, 20364234, '2026-04-09', '2026-04-17', 7),  -- 20364234 area 7 diag 11 medico 10000007
	(5031, 20364204, '2026-05-01', '2026-05-03', 2),  -- 20364204 area 2 diag 17 medico 10000002
	(5032, 20364210, '2026-05-03', '2026-05-12', 2),  -- 20364210 area 2 diag 17 medico 10000002
	(5033, 20364217, '2026-05-05', '2026-05-13', 5),  -- 20364217 area 5 diag 5 medico 10000005
	(5034, 20364225, '2026-05-07', '2026-05-15', 5),  -- 20364225 area 5 diag 12 medico 10000005
	(5035, 20364235, '2026-05-09', '2026-05-19', 8),  -- 20364235 area 8 diag 7 medico 10000008
	(5036, 20364204, '2026-06-01', '2026-06-04', 2),  -- 20364204 area 2 diag 17 medico 10000002
	(5037, 20364211, '2026-06-03', '2026-06-05', 3),  -- 20364211 area 3 diag 4 medico 10000003
	(5038, 20364218, '2026-06-05', '2026-06-15', 4),  -- 20364218 area 4 diag 10 medico 10000004
	(5039, 20364226, '2026-06-07', '2026-06-17', 5),  -- 20364226 area 5 diag 5 medico 10000005
	(5040, 20364236, '2026-06-09', '2026-06-12', 8),  -- 20364236 area 8 diag 14 medico 10000008
	(5041, 20364205, '2026-07-01', '2026-07-06', 1),  -- 20364205 area 1 diag 1 medico 10000001
	(5042, 20364212, '2026-07-03', '2026-07-07', 4),  -- 20364212 area 4 diag 2 medico 10000004
	(5043, 20364218, '2026-07-05', '2026-07-07', 4),  -- 20364218 area 4 diag 10 medico 10000004
	(5044, 20364227, '2026-07-07', '2026-07-10', 7),  -- 20364227 area 7 diag 3 medico 10000012
	(5045, 20364237, '2026-07-09', '2026-07-14', 9),  -- 20364237 area 9 diag 18 medico 10000009
	(5046, 20364206, '2026-08-01', '2026-08-08', 2),  -- 20364206 area 2 diag 17 medico 10000002
	(5047, 20364212, '2026-08-03', '2026-08-08', 4),  -- 20364212 area 4 diag 2 medico 10000004
	(5048, 20364219, '2026-08-05', '2026-08-09', 9),  -- 20364219 area 9 diag 19 medico 10000009
	(5049, 20364228, '2026-08-07', '2026-08-12', 6),  -- 20364228 area 6 diag 6 medico 10000006
	(5050, 20364238, '2026-08-09', '2026-08-16', 7),  -- 20364238 area 7 diag 3 medico 10000007
	(5051, 20364206, '2026-09-01', '2026-09-09', 2),  -- 20364206 area 2 diag 17 medico 10000002
	(5052, 20364213, '2026-09-03', '2026-09-10', 1),  -- 20364213 area 1 diag 1 medico 10000011
	(5053, 20364220, '2026-09-05', '2026-09-11', 9),  -- 20364220 area 9 diag 15 medico 10000009
	(5054, 20364229, '2026-09-07', '2026-09-14', 6),  -- 20364229 area 6 diag 13 medico 10000006
	(5055, 20364239, '2026-09-09', '2026-09-18', 8),  -- 20364239 area 8 diag 14 medico 10000008
	(5056, 20364207, '2026-10-05', '2026-10-09', 3),  -- 20364207 area 3 diag 4 medico 10000003
	(5057, 20364214, '2026-10-22', NULL, 8),  -- 20364214 area 8 diag 7 medico 10000008
	(5058, 20364220, '2026-10-24', NULL, 9),  -- 20364220 area 9 diag 15 medico 10000009
	(5059, 20364230, '2026-10-26', NULL, 7),  -- 20364230 area 7 diag 3 medico 10000012
	(5060, 20364240, '2026-10-28', NULL, 7);  -- 20364240 area 7 diag 11 medico 10000007

-- ============================================================================
-- Ocupaciones
-- ============================================================================
INSERT INTO OCUPA (CI_PAC, ID_NUMBER_CAMA, F_INICIO, CANTIDAD_DIAS, DIAS_CUBIERTOS_SEGURO, COSTO_DIARIO, ESTATUS, NUMBER_INGRESO, ID_POLIZA) VALUES
	(20364201, 301, '2025-11-01', 2, 2, 2000.00, 'ALTA', 5001, 27),  -- ingreso 5001 cama 301
	(20364208, 401, '2025-11-03', 10, 10, 2800.00, 'ALTA', 5002, 8),  -- ingreso 5002 cama 401
	(20364214, 801, '2025-11-05', 8, 8, 2200.00, 'ALTA', 5003, 14),  -- ingreso 5003 cama 801
	(20364221, 1001, '2025-11-07', 7, 0, 2800.00, 'ALTA', 5004, NULL),  -- ingreso 5004 cama 1001
	(20364231, 701, '2025-11-09', 9, 0, 2400.00, 'ALTA', 5005, NULL),  -- ingreso 5005 cama 701
	(20364201, 302, '2025-12-01', 3, 3, 1800.00, 'ALTA', 5006, 27),  -- ingreso 5006 cama 302
	(20364208, 402, '2025-12-03', 2, 2, 2600.00, 'ALTA', 5007, 8),  -- ingreso 5007 cama 402
	(20364215, 201, '2025-12-05', 10, 0, 1400.00, 'ALTA', 5008, NULL),  -- ingreso 5008 cama 201
	(20364222, 1002, '2025-12-07', 9, 9, 2800.00, 'ALTA', 5009, 22),  -- ingreso 5009 cama 1002
	(20364232, 702, '2025-12-09', 2, 0, 2400.00, 'ALTA', 5010, NULL),  -- ingreso 5010 cama 702
	(20364201, 303, '2026-01-01', 4, 4, 1900.00, 'ALTA', 5011, 27),  -- ingreso 5011 cama 303
	(20364209, 304, '2026-01-03', 4, 0, 1800.00, 'ALTA', 5012, NULL),  -- ingreso 5012 cama 304
	(20364216, 501, '2026-01-05', 3, 3, 1700.00, 'ALTA', 5013, 16),  -- ingreso 5013 cama 501
	(20364223, 1001, '2026-01-07', 2, 0, 2800.00, 'ALTA', 5014, NULL),  -- ingreso 5014 cama 1001
	(20364233, 1002, '2026-01-09', 4, 4, 2800.00, 'ALTA', 5015, 39),  -- ingreso 5015 cama 1002
	(20364202, 403, '2026-02-01', 6, 6, 2700.00, 'ALTA', 5016, 2),  -- ingreso 5016 cama 403
	(20364209, 301, '2026-02-03', 5, 0, 1900.00, 'ALTA', 5017, NULL),  -- ingreso 5017 cama 301
	(20364216, 502, '2026-02-05', 4, 4, 1800.00, 'ALTA', 5018, 16),  -- ingreso 5018 cama 502
	(20364224, 501, '2026-02-07', 4, 4, 1700.00, 'ALTA', 5019, 24),  -- ingreso 5019 cama 501
	(20364233, 1001, '2026-02-09', 5, 5, 2900.00, 'ALTA', 5020, 39),  -- ingreso 5020 cama 1001
	(20364202, 404, '2026-03-01', 7, 7, 2800.00, 'ALTA', 5021, 2),  -- ingreso 5021 cama 404
	(20364209, 302, '2026-03-03', 6, 0, 2000.00, 'ALTA', 5022, NULL),  -- ingreso 5022 cama 302
	(20364217, 601, '2026-03-05', 6, 0, 2100.00, 'ALTA', 5023, NULL),  -- ingreso 5023 cama 601
	(20364225, 602, '2026-03-07', 6, 0, 2000.00, 'ALTA', 5024, NULL),  -- ingreso 5024 cama 602
	(20364233, 1002, '2026-03-09', 6, 6, 3000.00, 'ALTA', 5025, 39),  -- ingreso 5025 cama 1002
	(20364203, 202, '2026-04-01', 9, 5, 1600.00, 'ALTA', 5026, 3),  -- ingreso 5026 cama 202
	(20364210, 401, '2026-04-03', 8, 8, 2800.00, 'ALTA', 5027, 10),  -- ingreso 5027 cama 401
	(20364217, 601, '2026-04-05', 7, 0, 2200.00, 'ALTA', 5028, NULL),  -- ingreso 5028 cama 601
	(20364225, 602, '2026-04-07', 7, 0, 2100.00, 'ALTA', 5029, NULL),  -- ingreso 5029 cama 602
	(20364234, 101, '2026-04-09', 8, 0, 1800.00, 'ALTA', 5030, NULL),  -- ingreso 5030 cama 101
	(20364204, 402, '2026-05-01', 2, 2, 2800.00, 'ALTA', 5031, 29),  -- ingreso 5031 cama 402
	(20364210, 403, '2026-05-03', 9, 9, 2600.00, 'ALTA', 5032, 10),  -- ingreso 5032 cama 403
	(20364217, 601, '2026-05-05', 8, 0, 2000.00, 'ALTA', 5033, NULL),  -- ingreso 5033 cama 601
	(20364225, 602, '2026-05-07', 8, 0, 2200.00, 'ALTA', 5034, NULL),  -- ingreso 5034 cama 602
	(20364235, 802, '2026-05-09', 10, 0, 2400.00, 'ALTA', 5035, NULL),  -- ingreso 5035 cama 802
	(20364204, 404, '2026-06-01', 3, 3, 2600.00, 'ALTA', 5036, 29),  -- ingreso 5036 cama 404
	(20364211, 201, '2026-06-03', 2, 0, 1400.00, 'ALTA', 5037, NULL),  -- ingreso 5037 cama 201
	(20364218, 502, '2026-06-05', 10, 0, 1700.00, 'ALTA', 5038, NULL),  -- ingreso 5038 cama 502
	(20364226, 601, '2026-06-07', 10, 5, 2200.00, 'ALTA', 5039, 26),  -- ingreso 5039 cama 601
	(20364236, 801, '2026-06-09', 3, 3, 2400.00, 'ALTA', 5040, 41),  -- ingreso 5040 cama 801
	(20364205, 303, '2026-07-01', 5, 5, 1800.00, 'ALTA', 5041, 5),  -- ingreso 5041 cama 303
	(20364212, 501, '2026-07-03', 4, 4, 1700.00, 'ALTA', 5042, 12),  -- ingreso 5042 cama 501
	(20364218, 502, '2026-07-05', 2, 0, 1800.00, 'ALTA', 5043, NULL),  -- ingreso 5043 cama 502
	(20364227, 102, '2026-07-07', 3, 0, 1800.00, 'ALTA', 5044, NULL),  -- ingreso 5044 cama 102
	(20364237, 901, '2026-07-09', 5, 5, 3400.00, 'ALTA', 5045, 42),  -- ingreso 5045 cama 901
	(20364206, 401, '2026-08-01', 7, 0, 2600.00, 'ALTA', 5046, NULL),  -- ingreso 5046 cama 401
	(20364212, 501, '2026-08-03', 5, 5, 1800.00, 'ALTA', 5047, 12),  -- ingreso 5047 cama 501
	(20364219, 902, '2026-08-05', 4, 0, 3300.00, 'ALTA', 5048, NULL),  -- ingreso 5048 cama 902
	(20364228, 701, '2026-08-07', 5, 5, 2600.00, 'ALTA', 5049, 35),  -- ingreso 5049 cama 701
	(20364238, 103, '2026-08-09', 7, 0, 1800.00, 'ALTA', 5050, NULL),  -- ingreso 5050 cama 103
	(20364206, 402, '2026-09-01', 8, 0, 2700.00, 'ALTA', 5051, NULL),  -- ingreso 5051 cama 402
	(20364213, 304, '2026-09-03', 7, 7, 1900.00, 'ALTA', 5052, 31),  -- ingreso 5052 cama 304
	(20364220, 901, '2026-09-05', 6, 6, 3300.00, 'ALTA', 5053, 33),  -- ingreso 5053 cama 901
	(20364229, 702, '2026-09-07', 7, 7, 2600.00, 'ALTA', 5054, 36),  -- ingreso 5054 cama 702
	(20364239, 802, '2026-09-09', 9, 0, 2400.00, 'ALTA', 5055, NULL),  -- ingreso 5055 cama 802
	(20364207, 202, '2026-10-05', 4, 3, 1500.00, 'ALTA', 5056, 30),  -- ingreso 5056 cama 202
	(20364214, 801, '2026-10-22', 10, 10, 2400.00, 'ACTIVA', 5057, 14),  -- ingreso 5057 cama 801
	(20364220, 902, '2026-10-24', 8, 8, 3200.00, 'ACTIVA', 5058, 33),  -- ingreso 5058 cama 902
	(20364230, 104, '2026-10-26', 6, 6, 1800.00, 'ACTIVA', 5059, 37),  -- ingreso 5059 cama 104
	(20364240, 101, '2026-10-28', 4, 0, 1700.00, 'ACTIVA', 5060, NULL);  -- ingreso 5060 cama 101

-- >>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
-- INICIO: 05_servicios.sql
-- <<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
-- ============================================================================
-- Fase 5 - Servicios clinicos (PostgreSQL)
-- Esquema destino: "OLTP"
--
-- Generado por oltp/datos_prueba/generar_datos.py.
-- No editar a mano: los cambios deben hacerse en el generador.
--
-- Contenido: 120 diagnosticos, 120 prescripciones y 60 intervenciones.
-- Cada ingreso tiene 2 diagnosticos, 2 prescripciones y 1 intervencion.
-- Las fechas quedan dentro de la internacion y los servicios usan
-- medicos y personal del area del ingreso.
--
-- Requiere: 01_catalogos.sql, 02_maestros.sql, 03_polizas.sql
--           y 04_ingresos_ocupaciones.sql.
-- ============================================================================

SET search_path TO "OLTP";

TRUNCATE TABLE "OLTP".FACTURA, "OLTP".REALIZA, "OLTP".PRESCRIBE, "OLTP".PRACTICA CASCADE;

-- ============================================================================
-- Diagnosticos realizados
-- ============================================================================
INSERT INTO REALIZA (CI_MEDICO, CI_PAC, ID_DIAGN, NUMBER_INGRESO, F_ELABORACION) VALUES
	(10000001, 20364201, 1, 5001, '2025-11-01'),  -- ingreso 5001 area 1
	(10000001, 20364201, 20, 5001, '2025-11-02'),  -- ingreso 5001 area 1
	(10000002, 20364208, 17, 5002, '2025-11-03'),  -- ingreso 5002 area 2
	(10000002, 20364208, 22, 5002, '2025-11-04'),  -- ingreso 5002 area 2
	(10000008, 20364214, 7, 5003, '2025-11-05'),  -- ingreso 5003 area 8
	(10000008, 20364214, 14, 5003, '2025-11-06'),  -- ingreso 5003 area 8
	(10000010, 20364221, 8, 5004, '2025-11-07'),  -- ingreso 5004 area 10
	(10000010, 20364221, 9, 5004, '2025-11-08'),  -- ingreso 5004 area 10
	(10000006, 20364231, 13, 5005, '2025-11-09'),  -- ingreso 5005 area 6
	(10000006, 20364231, 6, 5005, '2025-11-10'),  -- ingreso 5005 area 6
	(10000011, 20364201, 1, 5006, '2025-12-01'),  -- ingreso 5006 area 1
	(10000011, 20364201, 20, 5006, '2025-12-02'),  -- ingreso 5006 area 1
	(10000002, 20364208, 17, 5007, '2025-12-03'),  -- ingreso 5007 area 2
	(10000002, 20364208, 22, 5007, '2025-12-04'),  -- ingreso 5007 area 2
	(10000003, 20364215, 4, 5008, '2025-12-05'),  -- ingreso 5008 area 3
	(10000003, 20364215, 21, 5008, '2025-12-06'),  -- ingreso 5008 area 3
	(10000010, 20364222, 9, 5009, '2025-12-07'),  -- ingreso 5009 area 10
	(10000010, 20364222, 8, 5009, '2025-12-08'),  -- ingreso 5009 area 10
	(10000006, 20364232, 6, 5010, '2025-12-09'),  -- ingreso 5010 area 6
	(10000006, 20364232, 13, 5010, '2025-12-10'),  -- ingreso 5010 area 6
	(10000001, 20364201, 1, 5011, '2026-01-01'),  -- ingreso 5011 area 1
	(10000001, 20364201, 20, 5011, '2026-01-02'),  -- ingreso 5011 area 1
	(10000011, 20364209, 1, 5012, '2026-01-03'),  -- ingreso 5012 area 1
	(10000011, 20364209, 20, 5012, '2026-01-04'),  -- ingreso 5012 area 1
	(10000004, 20364216, 2, 5013, '2026-01-05'),  -- ingreso 5013 area 4
	(10000004, 20364216, 10, 5013, '2026-01-06'),  -- ingreso 5013 area 4
	(10000010, 20364223, 8, 5014, '2026-01-07'),  -- ingreso 5014 area 10
	(10000010, 20364223, 9, 5014, '2026-01-08'),  -- ingreso 5014 area 10
	(10000010, 20364233, 9, 5015, '2026-01-09'),  -- ingreso 5015 area 10
	(10000010, 20364233, 8, 5015, '2026-01-10'),  -- ingreso 5015 area 10
	(10000002, 20364202, 17, 5016, '2026-02-01'),  -- ingreso 5016 area 2
	(10000002, 20364202, 22, 5016, '2026-02-02'),  -- ingreso 5016 area 2
	(10000001, 20364209, 1, 5017, '2026-02-03'),  -- ingreso 5017 area 1
	(10000001, 20364209, 20, 5017, '2026-02-04'),  -- ingreso 5017 area 1
	(10000004, 20364216, 2, 5018, '2026-02-05'),  -- ingreso 5018 area 4
	(10000004, 20364216, 10, 5018, '2026-02-06'),  -- ingreso 5018 area 4
	(10000004, 20364224, 2, 5019, '2026-02-07'),  -- ingreso 5019 area 4
	(10000004, 20364224, 10, 5019, '2026-02-08'),  -- ingreso 5019 area 4
	(10000010, 20364233, 9, 5020, '2026-02-09'),  -- ingreso 5020 area 10
	(10000010, 20364233, 8, 5020, '2026-02-10'),  -- ingreso 5020 area 10
	(10000002, 20364202, 17, 5021, '2026-03-01'),  -- ingreso 5021 area 2
	(10000002, 20364202, 22, 5021, '2026-03-02'),  -- ingreso 5021 area 2
	(10000011, 20364209, 1, 5022, '2026-03-03'),  -- ingreso 5022 area 1
	(10000011, 20364209, 20, 5022, '2026-03-04'),  -- ingreso 5022 area 1
	(10000005, 20364217, 5, 5023, '2026-03-05'),  -- ingreso 5023 area 5
	(10000005, 20364217, 12, 5023, '2026-03-06'),  -- ingreso 5023 area 5
	(10000005, 20364225, 12, 5024, '2026-03-07'),  -- ingreso 5024 area 5
	(10000005, 20364225, 5, 5024, '2026-03-08'),  -- ingreso 5024 area 5
	(10000010, 20364233, 9, 5025, '2026-03-09'),  -- ingreso 5025 area 10
	(10000010, 20364233, 8, 5025, '2026-03-10'),  -- ingreso 5025 area 10
	(10000003, 20364203, 4, 5026, '2026-04-01'),  -- ingreso 5026 area 3
	(10000003, 20364203, 21, 5026, '2026-04-02'),  -- ingreso 5026 area 3
	(10000002, 20364210, 17, 5027, '2026-04-03'),  -- ingreso 5027 area 2
	(10000002, 20364210, 22, 5027, '2026-04-04'),  -- ingreso 5027 area 2
	(10000005, 20364217, 5, 5028, '2026-04-05'),  -- ingreso 5028 area 5
	(10000005, 20364217, 12, 5028, '2026-04-06'),  -- ingreso 5028 area 5
	(10000005, 20364225, 12, 5029, '2026-04-07'),  -- ingreso 5029 area 5
	(10000005, 20364225, 5, 5029, '2026-04-08'),  -- ingreso 5029 area 5
	(10000007, 20364234, 11, 5030, '2026-04-09'),  -- ingreso 5030 area 7
	(10000007, 20364234, 3, 5030, '2026-04-10'),  -- ingreso 5030 area 7
	(10000002, 20364204, 17, 5031, '2026-05-01'),  -- ingreso 5031 area 2
	(10000002, 20364204, 22, 5031, '2026-05-02'),  -- ingreso 5031 area 2
	(10000002, 20364210, 17, 5032, '2026-05-03'),  -- ingreso 5032 area 2
	(10000002, 20364210, 22, 5032, '2026-05-04'),  -- ingreso 5032 area 2
	(10000005, 20364217, 5, 5033, '2026-05-05'),  -- ingreso 5033 area 5
	(10000005, 20364217, 12, 5033, '2026-05-06'),  -- ingreso 5033 area 5
	(10000005, 20364225, 12, 5034, '2026-05-07'),  -- ingreso 5034 area 5
	(10000005, 20364225, 5, 5034, '2026-05-08'),  -- ingreso 5034 area 5
	(10000008, 20364235, 7, 5035, '2026-05-09'),  -- ingreso 5035 area 8
	(10000008, 20364235, 14, 5035, '2026-05-10'),  -- ingreso 5035 area 8
	(10000002, 20364204, 17, 5036, '2026-06-01'),  -- ingreso 5036 area 2
	(10000002, 20364204, 22, 5036, '2026-06-02'),  -- ingreso 5036 area 2
	(10000003, 20364211, 4, 5037, '2026-06-03'),  -- ingreso 5037 area 3
	(10000003, 20364211, 21, 5037, '2026-06-04'),  -- ingreso 5037 area 3
	(10000004, 20364218, 10, 5038, '2026-06-05'),  -- ingreso 5038 area 4
	(10000004, 20364218, 2, 5038, '2026-06-06'),  -- ingreso 5038 area 4
	(10000005, 20364226, 5, 5039, '2026-06-07'),  -- ingreso 5039 area 5
	(10000005, 20364226, 12, 5039, '2026-06-08'),  -- ingreso 5039 area 5
	(10000008, 20364236, 14, 5040, '2026-06-09'),  -- ingreso 5040 area 8
	(10000008, 20364236, 7, 5040, '2026-06-10'),  -- ingreso 5040 area 8
	(10000001, 20364205, 1, 5041, '2026-07-01'),  -- ingreso 5041 area 1
	(10000001, 20364205, 20, 5041, '2026-07-02'),  -- ingreso 5041 area 1
	(10000004, 20364212, 2, 5042, '2026-07-03'),  -- ingreso 5042 area 4
	(10000004, 20364212, 10, 5042, '2026-07-04'),  -- ingreso 5042 area 4
	(10000004, 20364218, 10, 5043, '2026-07-05'),  -- ingreso 5043 area 4
	(10000004, 20364218, 2, 5043, '2026-07-06'),  -- ingreso 5043 area 4
	(10000012, 20364227, 3, 5044, '2026-07-07'),  -- ingreso 5044 area 7
	(10000012, 20364227, 11, 5044, '2026-07-08'),  -- ingreso 5044 area 7
	(10000009, 20364237, 18, 5045, '2026-07-09'),  -- ingreso 5045 area 9
	(10000009, 20364237, 19, 5045, '2026-07-10'),  -- ingreso 5045 area 9
	(10000002, 20364206, 17, 5046, '2026-08-01'),  -- ingreso 5046 area 2
	(10000002, 20364206, 22, 5046, '2026-08-02'),  -- ingreso 5046 area 2
	(10000004, 20364212, 2, 5047, '2026-08-03'),  -- ingreso 5047 area 4
	(10000004, 20364212, 10, 5047, '2026-08-04'),  -- ingreso 5047 area 4
	(10000009, 20364219, 19, 5048, '2026-08-05'),  -- ingreso 5048 area 9
	(10000009, 20364219, 18, 5048, '2026-08-06'),  -- ingreso 5048 area 9
	(10000006, 20364228, 6, 5049, '2026-08-07'),  -- ingreso 5049 area 6
	(10000006, 20364228, 13, 5049, '2026-08-08'),  -- ingreso 5049 area 6
	(10000007, 20364238, 3, 5050, '2026-08-09'),  -- ingreso 5050 area 7
	(10000007, 20364238, 11, 5050, '2026-08-10'),  -- ingreso 5050 area 7
	(10000002, 20364206, 17, 5051, '2026-09-01'),  -- ingreso 5051 area 2
	(10000002, 20364206, 22, 5051, '2026-09-02'),  -- ingreso 5051 area 2
	(10000011, 20364213, 1, 5052, '2026-09-03'),  -- ingreso 5052 area 1
	(10000011, 20364213, 20, 5052, '2026-09-04'),  -- ingreso 5052 area 1
	(10000009, 20364220, 15, 5053, '2026-09-05'),  -- ingreso 5053 area 9
	(10000009, 20364220, 19, 5053, '2026-09-06'),  -- ingreso 5053 area 9
	(10000006, 20364229, 13, 5054, '2026-09-07'),  -- ingreso 5054 area 6
	(10000006, 20364229, 6, 5054, '2026-09-08'),  -- ingreso 5054 area 6
	(10000008, 20364239, 14, 5055, '2026-09-09'),  -- ingreso 5055 area 8
	(10000008, 20364239, 7, 5055, '2026-09-10'),  -- ingreso 5055 area 8
	(10000003, 20364207, 4, 5056, '2026-10-05'),  -- ingreso 5056 area 3
	(10000003, 20364207, 21, 5056, '2026-10-06'),  -- ingreso 5056 area 3
	(10000008, 20364214, 7, 5057, '2026-10-22'),  -- ingreso 5057 area 8
	(10000008, 20364214, 14, 5057, '2026-10-23'),  -- ingreso 5057 area 8
	(10000009, 20364220, 15, 5058, '2026-10-24'),  -- ingreso 5058 area 9
	(10000009, 20364220, 19, 5058, '2026-10-25'),  -- ingreso 5058 area 9
	(10000012, 20364230, 3, 5059, '2026-10-26'),  -- ingreso 5059 area 7
	(10000012, 20364230, 11, 5059, '2026-10-27'),  -- ingreso 5059 area 7
	(10000007, 20364240, 11, 5060, '2026-10-28'),  -- ingreso 5060 area 7
	(10000007, 20364240, 3, 5060, '2026-10-29');  -- ingreso 5060 area 7

-- ============================================================================
-- Prescripciones
-- ============================================================================
INSERT INTO PRESCRIBE (CI_MEDICO, CI_PAC, ID_TRATAMIENTO, NUMBER_INGRESO, F_ELABORACION, F_INICIO, F_FIN, CANT_DIAS, DOSIS_DIARIA) VALUES
	(10000001, 20364201, 1, 5001, '2025-11-01', '2025-11-01', '2025-11-02', 2, '1 TABLETA CADA 12 HORAS'),  -- ingreso 5001 area 1 tratamiento 1
	(10000001, 20364201, 1, 5001, '2025-11-02', '2025-11-02', '2025-11-02', 1, '1 TABLETA CADA 12 HORAS'),  -- ingreso 5001 area 1 tratamiento 1
	(10000002, 20364208, 2, 5002, '2025-11-03', '2025-11-03', '2025-11-08', 6, '1 CAPSULA CADA 8 HORAS POR 7 DIAS'),  -- ingreso 5002 area 2 tratamiento 2
	(10000002, 20364208, 2, 5002, '2025-11-04', '2025-11-04', '2025-11-06', 3, '1 CAPSULA CADA 8 HORAS POR 7 DIAS'),  -- ingreso 5002 area 2 tratamiento 2
	(10000008, 20364214, 7, 5003, '2025-11-05', '2025-11-05', '2025-11-09', 5, '1 TABLETA AL DIA'),  -- ingreso 5003 area 8 tratamiento 7
	(10000008, 20364214, 7, 5003, '2025-11-06', '2025-11-06', '2025-11-11', 6, '1 TABLETA AL DIA'),  -- ingreso 5003 area 8 tratamiento 7
	(10000010, 20364221, 8, 5004, '2025-11-07', '2025-11-07', '2025-11-11', 5, '1 TABLETA CADA 8 HORAS'),  -- ingreso 5004 area 10 tratamiento 8
	(10000010, 20364221, 2, 5004, '2025-11-08', '2025-11-08', '2025-11-13', 6, '1 CAPSULA CADA 8 HORAS POR 7 DIAS'),  -- ingreso 5004 area 10 tratamiento 2
	(10000006, 20364231, 12, 5005, '2025-11-09', '2025-11-09', '2025-11-12', 4, '1 TABLETA CADA 12 HORAS'),  -- ingreso 5005 area 6 tratamiento 12
	(10000006, 20364231, 12, 5005, '2025-11-10', '2025-11-10', '2025-11-14', 5, '1 TABLETA CADA 12 HORAS'),  -- ingreso 5005 area 6 tratamiento 12
	(10000011, 20364201, 1, 5006, '2025-12-01', '2025-12-01', '2025-12-03', 3, '1 TABLETA CADA 12 HORAS'),  -- ingreso 5006 area 1 tratamiento 1
	(10000011, 20364201, 1, 5006, '2025-12-02', '2025-12-02', '2025-12-03', 2, '1 TABLETA CADA 12 HORAS'),  -- ingreso 5006 area 1 tratamiento 1
	(10000002, 20364208, 2, 5007, '2025-12-03', '2025-12-03', '2025-12-04', 2, '1 CAPSULA CADA 8 HORAS POR 7 DIAS'),  -- ingreso 5007 area 2 tratamiento 2
	(10000002, 20364208, 2, 5007, '2025-12-04', '2025-12-04', '2025-12-04', 1, '1 CAPSULA CADA 8 HORAS POR 7 DIAS'),  -- ingreso 5007 area 2 tratamiento 2
	(10000003, 20364215, 5, 5008, '2025-12-05', '2025-12-05', '2025-12-07', 3, '1 AMPOLLA CADA 12 HORAS'),  -- ingreso 5008 area 3 tratamiento 5
	(10000003, 20364215, 2, 5008, '2025-12-06', '2025-12-06', '2025-12-09', 4, '1 CAPSULA CADA 8 HORAS POR 7 DIAS'),  -- ingreso 5008 area 3 tratamiento 2
	(10000010, 20364222, 8, 5009, '2025-12-07', '2025-12-07', '2025-12-09', 3, '1 TABLETA CADA 8 HORAS'),  -- ingreso 5009 area 10 tratamiento 8
	(10000010, 20364222, 2, 5009, '2025-12-08', '2025-12-08', '2025-12-11', 4, '1 CAPSULA CADA 8 HORAS POR 7 DIAS'),  -- ingreso 5009 area 10 tratamiento 2
	(10000006, 20364232, 12, 5010, '2025-12-09', '2025-12-09', '2025-12-10', 2, '1 TABLETA CADA 12 HORAS'),  -- ingreso 5010 area 6 tratamiento 12
	(10000006, 20364232, 12, 5010, '2025-12-10', '2025-12-10', '2025-12-10', 1, '1 TABLETA CADA 12 HORAS'),  -- ingreso 5010 area 6 tratamiento 12
	(10000001, 20364201, 1, 5011, '2026-01-01', '2026-01-01', '2026-01-04', 4, '1 TABLETA CADA 12 HORAS'),  -- ingreso 5011 area 1 tratamiento 1
	(10000001, 20364201, 1, 5011, '2026-01-02', '2026-01-02', '2026-01-04', 3, '1 TABLETA CADA 12 HORAS'),  -- ingreso 5011 area 1 tratamiento 1
	(10000011, 20364209, 1, 5012, '2026-01-03', '2026-01-03', '2026-01-06', 4, '1 TABLETA CADA 12 HORAS'),  -- ingreso 5012 area 1 tratamiento 1
	(10000011, 20364209, 1, 5012, '2026-01-04', '2026-01-04', '2026-01-06', 3, '1 TABLETA CADA 12 HORAS'),  -- ingreso 5012 area 1 tratamiento 1
	(10000004, 20364216, 3, 5013, '2026-01-05', '2026-01-05', '2026-01-07', 3, '1 TABLETA CON CADA COMIDA'),  -- ingreso 5013 area 4 tratamiento 3
	(10000004, 20364216, 11, 5013, '2026-01-06', '2026-01-06', '2026-01-07', 2, '1 TABLETA EN AYUNAS'),  -- ingreso 5013 area 4 tratamiento 11
	(10000010, 20364223, 8, 5014, '2026-01-07', '2026-01-07', '2026-01-08', 2, '1 TABLETA CADA 8 HORAS'),  -- ingreso 5014 area 10 tratamiento 8
	(10000010, 20364223, 2, 5014, '2026-01-08', '2026-01-08', '2026-01-08', 1, '1 CAPSULA CADA 8 HORAS POR 7 DIAS'),  -- ingreso 5014 area 10 tratamiento 2
	(10000010, 20364233, 8, 5015, '2026-01-09', '2026-01-09', '2026-01-12', 4, '1 TABLETA CADA 8 HORAS'),  -- ingreso 5015 area 10 tratamiento 8
	(10000010, 20364233, 2, 5015, '2026-01-10', '2026-01-10', '2026-01-12', 3, '1 CAPSULA CADA 8 HORAS POR 7 DIAS'),  -- ingreso 5015 area 10 tratamiento 2
	(10000002, 20364202, 2, 5016, '2026-02-01', '2026-02-01', '2026-02-06', 6, '1 CAPSULA CADA 8 HORAS POR 7 DIAS'),  -- ingreso 5016 area 2 tratamiento 2
	(10000002, 20364202, 2, 5016, '2026-02-02', '2026-02-02', '2026-02-04', 3, '1 CAPSULA CADA 8 HORAS POR 7 DIAS'),  -- ingreso 5016 area 2 tratamiento 2
	(10000001, 20364209, 1, 5017, '2026-02-03', '2026-02-03', '2026-02-07', 5, '1 TABLETA CADA 12 HORAS'),  -- ingreso 5017 area 1 tratamiento 1
	(10000001, 20364209, 1, 5017, '2026-02-04', '2026-02-04', '2026-02-06', 3, '1 TABLETA CADA 12 HORAS'),  -- ingreso 5017 area 1 tratamiento 1
	(10000004, 20364216, 3, 5018, '2026-02-05', '2026-02-05', '2026-02-08', 4, '1 TABLETA CON CADA COMIDA'),  -- ingreso 5018 area 4 tratamiento 3
	(10000004, 20364216, 11, 5018, '2026-02-06', '2026-02-06', '2026-02-08', 3, '1 TABLETA EN AYUNAS'),  -- ingreso 5018 area 4 tratamiento 11
	(10000004, 20364224, 3, 5019, '2026-02-07', '2026-02-07', '2026-02-09', 3, '1 TABLETA CON CADA COMIDA'),  -- ingreso 5019 area 4 tratamiento 3
	(10000004, 20364224, 11, 5019, '2026-02-08', '2026-02-08', '2026-02-10', 3, '1 TABLETA EN AYUNAS'),  -- ingreso 5019 area 4 tratamiento 11
	(10000010, 20364233, 8, 5020, '2026-02-09', '2026-02-09', '2026-02-13', 5, '1 TABLETA CADA 8 HORAS'),  -- ingreso 5020 area 10 tratamiento 8
	(10000010, 20364233, 2, 5020, '2026-02-10', '2026-02-10', '2026-02-13', 4, '1 CAPSULA CADA 8 HORAS POR 7 DIAS'),  -- ingreso 5020 area 10 tratamiento 2
	(10000002, 20364202, 2, 5021, '2026-03-01', '2026-03-01', '2026-03-03', 3, '1 CAPSULA CADA 8 HORAS POR 7 DIAS'),  -- ingreso 5021 area 2 tratamiento 2
	(10000002, 20364202, 2, 5021, '2026-03-02', '2026-03-02', '2026-03-05', 4, '1 CAPSULA CADA 8 HORAS POR 7 DIAS'),  -- ingreso 5021 area 2 tratamiento 2
	(10000011, 20364209, 1, 5022, '2026-03-03', '2026-03-03', '2026-03-05', 3, '1 TABLETA CADA 12 HORAS'),  -- ingreso 5022 area 1 tratamiento 1
	(10000011, 20364209, 1, 5022, '2026-03-04', '2026-03-04', '2026-03-07', 4, '1 TABLETA CADA 12 HORAS'),  -- ingreso 5022 area 1 tratamiento 1
	(10000005, 20364217, 6, 5023, '2026-03-05', '2026-03-05', '2026-03-08', 4, '1 CAPSULA EN AYUNAS'),  -- ingreso 5023 area 5 tratamiento 6
	(10000005, 20364217, 2, 5023, '2026-03-06', '2026-03-06', '2026-03-10', 5, '1 CAPSULA CADA 8 HORAS POR 7 DIAS'),  -- ingreso 5023 area 5 tratamiento 2
	(10000005, 20364225, 6, 5024, '2026-03-07', '2026-03-07', '2026-03-11', 5, '1 CAPSULA EN AYUNAS'),  -- ingreso 5024 area 5 tratamiento 6
	(10000005, 20364225, 2, 5024, '2026-03-08', '2026-03-08', '2026-03-12', 5, '1 CAPSULA CADA 8 HORAS POR 7 DIAS'),  -- ingreso 5024 area 5 tratamiento 2
	(10000010, 20364233, 8, 5025, '2026-03-09', '2026-03-09', '2026-03-14', 6, '1 TABLETA CADA 8 HORAS'),  -- ingreso 5025 area 10 tratamiento 8
	(10000010, 20364233, 2, 5025, '2026-03-10', '2026-03-10', '2026-03-12', 3, '1 CAPSULA CADA 8 HORAS POR 7 DIAS'),  -- ingreso 5025 area 10 tratamiento 2
	(10000003, 20364203, 5, 5026, '2026-04-01', '2026-04-01', '2026-04-05', 5, '1 AMPOLLA CADA 12 HORAS'),  -- ingreso 5026 area 3 tratamiento 5
	(10000003, 20364203, 2, 5026, '2026-04-02', '2026-04-02', '2026-04-07', 6, '1 CAPSULA CADA 8 HORAS POR 7 DIAS'),  -- ingreso 5026 area 3 tratamiento 2
	(10000002, 20364210, 2, 5027, '2026-04-03', '2026-04-03', '2026-04-07', 5, '1 CAPSULA CADA 8 HORAS POR 7 DIAS'),  -- ingreso 5027 area 2 tratamiento 2
	(10000002, 20364210, 2, 5027, '2026-04-04', '2026-04-04', '2026-04-09', 6, '1 CAPSULA CADA 8 HORAS POR 7 DIAS'),  -- ingreso 5027 area 2 tratamiento 2
	(10000005, 20364217, 6, 5028, '2026-04-05', '2026-04-05', '2026-04-09', 5, '1 CAPSULA EN AYUNAS'),  -- ingreso 5028 area 5 tratamiento 6
	(10000005, 20364217, 2, 5028, '2026-04-06', '2026-04-06', '2026-04-11', 6, '1 CAPSULA CADA 8 HORAS POR 7 DIAS'),  -- ingreso 5028 area 5 tratamiento 2
	(10000005, 20364225, 6, 5029, '2026-04-07', '2026-04-07', '2026-04-12', 6, '1 CAPSULA EN AYUNAS'),  -- ingreso 5029 area 5 tratamiento 6
	(10000005, 20364225, 2, 5029, '2026-04-08', '2026-04-08', '2026-04-10', 3, '1 CAPSULA CADA 8 HORAS POR 7 DIAS'),  -- ingreso 5029 area 5 tratamiento 2
	(10000007, 20364234, 10, 5030, '2026-04-09', '2026-04-09', '2026-04-12', 4, '5 ML CADA 6 HORAS'),  -- ingreso 5030 area 7 tratamiento 10
	(10000007, 20364234, 4, 5030, '2026-04-10', '2026-04-10', '2026-04-14', 5, '2 INHALACIONES CADA 6 HORAS'),  -- ingreso 5030 area 7 tratamiento 4
	(10000002, 20364204, 2, 5031, '2026-05-01', '2026-05-01', '2026-05-02', 2, '1 CAPSULA CADA 8 HORAS POR 7 DIAS'),  -- ingreso 5031 area 2 tratamiento 2
	(10000002, 20364204, 2, 5031, '2026-05-02', '2026-05-02', '2026-05-02', 1, '1 CAPSULA CADA 8 HORAS POR 7 DIAS'),  -- ingreso 5031 area 2 tratamiento 2
	(10000002, 20364210, 2, 5032, '2026-05-03', '2026-05-03', '2026-05-08', 6, '1 CAPSULA CADA 8 HORAS POR 7 DIAS'),  -- ingreso 5032 area 2 tratamiento 2
	(10000002, 20364210, 2, 5032, '2026-05-04', '2026-05-04', '2026-05-06', 3, '1 CAPSULA CADA 8 HORAS POR 7 DIAS'),  -- ingreso 5032 area 2 tratamiento 2
	(10000005, 20364217, 6, 5033, '2026-05-05', '2026-05-05', '2026-05-10', 6, '1 CAPSULA EN AYUNAS'),  -- ingreso 5033 area 5 tratamiento 6
	(10000005, 20364217, 2, 5033, '2026-05-06', '2026-05-06', '2026-05-08', 3, '1 CAPSULA CADA 8 HORAS POR 7 DIAS'),  -- ingreso 5033 area 5 tratamiento 2
	(10000005, 20364225, 6, 5034, '2026-05-07', '2026-05-07', '2026-05-09', 3, '1 CAPSULA EN AYUNAS'),  -- ingreso 5034 area 5 tratamiento 6
	(10000005, 20364225, 2, 5034, '2026-05-08', '2026-05-08', '2026-05-11', 4, '1 CAPSULA CADA 8 HORAS POR 7 DIAS'),  -- ingreso 5034 area 5 tratamiento 2
	(10000008, 20364235, 7, 5035, '2026-05-09', '2026-05-09', '2026-05-14', 6, '1 TABLETA AL DIA'),  -- ingreso 5035 area 8 tratamiento 7
	(10000008, 20364235, 7, 5035, '2026-05-10', '2026-05-10', '2026-05-12', 3, '1 TABLETA AL DIA'),  -- ingreso 5035 area 8 tratamiento 7
	(10000002, 20364204, 2, 5036, '2026-06-01', '2026-06-01', '2026-06-03', 3, '1 CAPSULA CADA 8 HORAS POR 7 DIAS'),  -- ingreso 5036 area 2 tratamiento 2
	(10000002, 20364204, 2, 5036, '2026-06-02', '2026-06-02', '2026-06-03', 2, '1 CAPSULA CADA 8 HORAS POR 7 DIAS'),  -- ingreso 5036 area 2 tratamiento 2
	(10000003, 20364211, 5, 5037, '2026-06-03', '2026-06-03', '2026-06-04', 2, '1 AMPOLLA CADA 12 HORAS'),  -- ingreso 5037 area 3 tratamiento 5
	(10000003, 20364211, 2, 5037, '2026-06-04', '2026-06-04', '2026-06-04', 1, '1 CAPSULA CADA 8 HORAS POR 7 DIAS'),  -- ingreso 5037 area 3 tratamiento 2
	(10000004, 20364218, 11, 5038, '2026-06-05', '2026-06-05', '2026-06-08', 4, '1 TABLETA EN AYUNAS'),  -- ingreso 5038 area 4 tratamiento 11
	(10000004, 20364218, 3, 5038, '2026-06-06', '2026-06-06', '2026-06-10', 5, '1 TABLETA CON CADA COMIDA'),  -- ingreso 5038 area 4 tratamiento 3
	(10000005, 20364226, 6, 5039, '2026-06-07', '2026-06-07', '2026-06-11', 5, '1 CAPSULA EN AYUNAS'),  -- ingreso 5039 area 5 tratamiento 6
	(10000005, 20364226, 2, 5039, '2026-06-08', '2026-06-08', '2026-06-13', 6, '1 CAPSULA CADA 8 HORAS POR 7 DIAS'),  -- ingreso 5039 area 5 tratamiento 2
	(10000008, 20364236, 7, 5040, '2026-06-09', '2026-06-09', '2026-06-11', 3, '1 TABLETA AL DIA'),  -- ingreso 5040 area 8 tratamiento 7
	(10000008, 20364236, 7, 5040, '2026-06-10', '2026-06-10', '2026-06-11', 2, '1 TABLETA AL DIA'),  -- ingreso 5040 area 8 tratamiento 7
	(10000001, 20364205, 1, 5041, '2026-07-01', '2026-07-01', '2026-07-05', 5, '1 TABLETA CADA 12 HORAS'),  -- ingreso 5041 area 1 tratamiento 1
	(10000001, 20364205, 1, 5041, '2026-07-02', '2026-07-02', '2026-07-04', 3, '1 TABLETA CADA 12 HORAS'),  -- ingreso 5041 area 1 tratamiento 1
	(10000004, 20364212, 3, 5042, '2026-07-03', '2026-07-03', '2026-07-06', 4, '1 TABLETA CON CADA COMIDA'),  -- ingreso 5042 area 4 tratamiento 3
	(10000004, 20364212, 11, 5042, '2026-07-04', '2026-07-04', '2026-07-06', 3, '1 TABLETA EN AYUNAS'),  -- ingreso 5042 area 4 tratamiento 11
	(10000004, 20364218, 11, 5043, '2026-07-05', '2026-07-05', '2026-07-06', 2, '1 TABLETA EN AYUNAS'),  -- ingreso 5043 area 4 tratamiento 11
	(10000004, 20364218, 3, 5043, '2026-07-06', '2026-07-06', '2026-07-06', 1, '1 TABLETA CON CADA COMIDA'),  -- ingreso 5043 area 4 tratamiento 3
	(10000012, 20364227, 4, 5044, '2026-07-07', '2026-07-07', '2026-07-09', 3, '2 INHALACIONES CADA 6 HORAS'),  -- ingreso 5044 area 7 tratamiento 4
	(10000012, 20364227, 10, 5044, '2026-07-08', '2026-07-08', '2026-07-09', 2, '5 ML CADA 6 HORAS'),  -- ingreso 5044 area 7 tratamiento 10
	(10000009, 20364237, 9, 5045, '2026-07-09', '2026-07-09', '2026-07-13', 5, '1 AMPOLLA CADA 12 HORAS'),  -- ingreso 5045 area 9 tratamiento 9
	(10000009, 20364237, 9, 5045, '2026-07-10', '2026-07-10', '2026-07-12', 3, '1 AMPOLLA CADA 12 HORAS'),  -- ingreso 5045 area 9 tratamiento 9
	(10000002, 20364206, 2, 5046, '2026-08-01', '2026-08-01', '2026-08-04', 4, '1 CAPSULA CADA 8 HORAS POR 7 DIAS'),  -- ingreso 5046 area 2 tratamiento 2
	(10000002, 20364206, 2, 5046, '2026-08-02', '2026-08-02', '2026-08-06', 5, '1 CAPSULA CADA 8 HORAS POR 7 DIAS'),  -- ingreso 5046 area 2 tratamiento 2
	(10000004, 20364212, 3, 5047, '2026-08-03', '2026-08-03', '2026-08-05', 3, '1 TABLETA CON CADA COMIDA'),  -- ingreso 5047 area 4 tratamiento 3
	(10000004, 20364212, 11, 5047, '2026-08-04', '2026-08-04', '2026-08-07', 4, '1 TABLETA EN AYUNAS'),  -- ingreso 5047 area 4 tratamiento 11
	(10000009, 20364219, 9, 5048, '2026-08-05', '2026-08-05', '2026-08-07', 3, '1 AMPOLLA CADA 12 HORAS'),  -- ingreso 5048 area 9 tratamiento 9
	(10000009, 20364219, 9, 5048, '2026-08-06', '2026-08-06', '2026-08-08', 3, '1 AMPOLLA CADA 12 HORAS'),  -- ingreso 5048 area 9 tratamiento 9
	(10000006, 20364228, 12, 5049, '2026-08-07', '2026-08-07', '2026-08-11', 5, '1 TABLETA CADA 12 HORAS'),  -- ingreso 5049 area 6 tratamiento 12
	(10000006, 20364228, 12, 5049, '2026-08-08', '2026-08-08', '2026-08-11', 4, '1 TABLETA CADA 12 HORAS'),  -- ingreso 5049 area 6 tratamiento 12
	(10000007, 20364238, 4, 5050, '2026-08-09', '2026-08-09', '2026-08-12', 4, '2 INHALACIONES CADA 6 HORAS'),  -- ingreso 5050 area 7 tratamiento 4
	(10000007, 20364238, 10, 5050, '2026-08-10', '2026-08-10', '2026-08-14', 5, '5 ML CADA 6 HORAS'),  -- ingreso 5050 area 7 tratamiento 10
	(10000002, 20364206, 2, 5051, '2026-09-01', '2026-09-01', '2026-09-05', 5, '1 CAPSULA CADA 8 HORAS POR 7 DIAS'),  -- ingreso 5051 area 2 tratamiento 2
	(10000002, 20364206, 2, 5051, '2026-09-02', '2026-09-02', '2026-09-07', 6, '1 CAPSULA CADA 8 HORAS POR 7 DIAS'),  -- ingreso 5051 area 2 tratamiento 2
	(10000011, 20364213, 1, 5052, '2026-09-03', '2026-09-03', '2026-09-07', 5, '1 TABLETA CADA 12 HORAS'),  -- ingreso 5052 area 1 tratamiento 1
	(10000011, 20364213, 1, 5052, '2026-09-04', '2026-09-04', '2026-09-09', 6, '1 TABLETA CADA 12 HORAS'),  -- ingreso 5052 area 1 tratamiento 1
	(10000009, 20364220, 9, 5053, '2026-09-05', '2026-09-05', '2026-09-09', 5, '1 AMPOLLA CADA 12 HORAS'),  -- ingreso 5053 area 9 tratamiento 9
	(10000009, 20364220, 9, 5053, '2026-09-06', '2026-09-06', '2026-09-10', 5, '1 AMPOLLA CADA 12 HORAS'),  -- ingreso 5053 area 9 tratamiento 9
	(10000006, 20364229, 12, 5054, '2026-09-07', '2026-09-07', '2026-09-09', 3, '1 TABLETA CADA 12 HORAS'),  -- ingreso 5054 area 6 tratamiento 12
	(10000006, 20364229, 12, 5054, '2026-09-08', '2026-09-08', '2026-09-11', 4, '1 TABLETA CADA 12 HORAS'),  -- ingreso 5054 area 6 tratamiento 12
	(10000008, 20364239, 7, 5055, '2026-09-09', '2026-09-09', '2026-09-14', 6, '1 TABLETA AL DIA'),  -- ingreso 5055 area 8 tratamiento 7
	(10000008, 20364239, 7, 5055, '2026-09-10', '2026-09-10', '2026-09-12', 3, '1 TABLETA AL DIA'),  -- ingreso 5055 area 8 tratamiento 7
	(10000003, 20364207, 5, 5056, '2026-10-05', '2026-10-05', '2026-10-07', 3, '1 AMPOLLA CADA 12 HORAS'),  -- ingreso 5056 area 3 tratamiento 5
	(10000003, 20364207, 2, 5056, '2026-10-06', '2026-10-06', '2026-10-08', 3, '1 CAPSULA CADA 8 HORAS POR 7 DIAS'),  -- ingreso 5056 area 3 tratamiento 2
	(10000008, 20364214, 7, 5057, '2026-10-22', '2026-10-22', '2026-10-24', 3, '1 TABLETA AL DIA'),  -- ingreso 5057 area 8 tratamiento 7
	(10000008, 20364214, 7, 5057, '2026-10-23', '2026-10-23', '2026-10-26', 4, '1 TABLETA AL DIA'),  -- ingreso 5057 area 8 tratamiento 7
	(10000009, 20364220, 9, 5058, '2026-10-24', '2026-10-24', '2026-10-29', 6, '1 AMPOLLA CADA 12 HORAS'),  -- ingreso 5058 area 9 tratamiento 9
	(10000009, 20364220, 9, 5058, '2026-10-25', '2026-10-25', '2026-10-27', 3, '1 AMPOLLA CADA 12 HORAS'),  -- ingreso 5058 area 9 tratamiento 9
	(10000012, 20364230, 4, 5059, '2026-10-26', '2026-10-26', '2026-10-30', 5, '2 INHALACIONES CADA 6 HORAS'),  -- ingreso 5059 area 7 tratamiento 4
	(10000012, 20364230, 10, 5059, '2026-10-27', '2026-10-27', '2026-10-31', 5, '5 ML CADA 6 HORAS'),  -- ingreso 5059 area 7 tratamiento 10
	(10000007, 20364240, 10, 5060, '2026-10-28', '2026-10-28', '2026-10-31', 4, '5 ML CADA 6 HORAS'),  -- ingreso 5060 area 7 tratamiento 10
	(10000007, 20364240, 4, 5060, '2026-10-29', '2026-10-29', '2026-10-31', 3, '2 INHALACIONES CADA 6 HORAS');  -- ingreso 5060 area 7 tratamiento 4

-- ============================================================================
-- Intervenciones
-- ============================================================================
INSERT INTO PRACTICA (CI_MEDICO, CI_PAC, ID_INTERVENCION, CI_PERSONAL_SANITARIO, F, RIESGO, DURACION, GASTO_EQUIPOS, COSTO, HONORARIO_EQUIPO, NUMBER_INGRESO) VALUES
	(10000001, 20364201, 11, 15000001, '2025-11-02', 'ALTO', 90, 6000.00, 40000.00, 8000.00, 5001),  -- ingreso 5001 area 1 intervencion 11
	(10000002, 20364208, 3, 15000003, '2025-11-04', 'ALTO', 60, 5400.00, 36000.00, 7200.00, 5002),  -- ingreso 5002 area 2 intervencion 3
	(10000008, 20364214, 15, 15000010, '2025-11-06', 'MEDIO', 60, 2700.00, 18000.00, 3600.00, 5003),  -- ingreso 5003 area 8 intervencion 15
	(10000010, 20364221, 4, 15000012, '2025-11-08', 'MEDIO', 90, 4350.00, 29000.00, 5800.00, 5004),  -- ingreso 5004 area 10 intervencion 4
	(10000006, 20364231, 13, 15000008, '2025-11-10', 'BAJO', 30, 1575.00, 10500.00, 2100.00, 5005),  -- ingreso 5005 area 6 intervencion 13
	(10000011, 20364201, 11, 15000001, '2025-12-02', 'ALTO', 90, 6150.00, 41000.00, 8200.00, 5006),  -- ingreso 5006 area 1 intervencion 11
	(10000002, 20364208, 3, 15000003, '2025-12-04', 'ALTO', 60, 5325.00, 35500.00, 7100.00, 5007),  -- ingreso 5007 area 2 intervencion 3
	(10000003, 20364215, 5, 15000005, '2025-12-06', 'BAJO', 30, 900.00, 6000.00, 1200.00, 5008),  -- ingreso 5008 area 3 intervencion 5
	(10000010, 20364222, 10, 15000012, '2025-12-08', 'MEDIO', 60, 3450.00, 23000.00, 4600.00, 5009),  -- ingreso 5009 area 10 intervencion 10
	(10000006, 20364232, 13, 15000008, '2025-12-10', 'BAJO', 30, 1575.00, 10500.00, 2100.00, 5010),  -- ingreso 5010 area 6 intervencion 13
	(10000001, 20364201, 11, 15000001, '2026-01-02', 'ALTO', 90, 6075.00, 40500.00, 8100.00, 5011),  -- ingreso 5011 area 1 intervencion 11
	(10000011, 20364209, 11, 15000001, '2026-01-04', 'ALTO', 90, 6075.00, 40500.00, 8100.00, 5012),  -- ingreso 5012 area 1 intervencion 11
	(10000004, 20364216, 12, 15000006, '2026-01-06', 'MEDIO', 45, 2250.00, 15000.00, 3000.00, 5013),  -- ingreso 5013 area 4 intervencion 12
	(10000010, 20364223, 4, 15000012, '2026-01-08', 'MEDIO', 90, 4350.00, 29000.00, 5800.00, 5014),  -- ingreso 5014 area 10 intervencion 4
	(10000010, 20364233, 10, 15000012, '2026-01-10', 'MEDIO', 60, 3375.00, 22500.00, 4500.00, 5015),  -- ingreso 5015 area 10 intervencion 10
	(10000002, 20364202, 3, 15000003, '2026-02-02', 'ALTO', 60, 5325.00, 35500.00, 7100.00, 5016),  -- ingreso 5016 area 2 intervencion 3
	(10000001, 20364209, 11, 15000001, '2026-02-04', 'ALTO', 90, 6000.00, 40000.00, 8000.00, 5017),  -- ingreso 5017 area 1 intervencion 11
	(10000004, 20364216, 12, 15000006, '2026-02-06', 'MEDIO', 45, 2400.00, 16000.00, 3200.00, 5018),  -- ingreso 5018 area 4 intervencion 12
	(10000004, 20364224, 12, 15000006, '2026-02-08', 'MEDIO', 45, 2400.00, 16000.00, 3200.00, 5019),  -- ingreso 5019 area 4 intervencion 12
	(10000010, 20364233, 10, 15000012, '2026-02-10', 'MEDIO', 60, 3300.00, 22000.00, 4400.00, 5020),  -- ingreso 5020 area 10 intervencion 10
	(10000002, 20364202, 3, 15000003, '2026-03-02', 'ALTO', 60, 5250.00, 35000.00, 7000.00, 5021),  -- ingreso 5021 area 2 intervencion 3
	(10000011, 20364209, 11, 15000001, '2026-03-04', 'ALTO', 90, 6150.00, 41000.00, 8200.00, 5022),  -- ingreso 5022 area 1 intervencion 11
	(10000005, 20364217, 6, 15000007, '2026-03-06', 'MEDIO', 45, 1950.00, 13000.00, 2600.00, 5023),  -- ingreso 5023 area 5 intervencion 6
	(10000005, 20364225, 6, 15000007, '2026-03-08', 'MEDIO', 45, 1950.00, 13000.00, 2600.00, 5024),  -- ingreso 5024 area 5 intervencion 6
	(10000010, 20364233, 10, 15000012, '2026-03-10', 'MEDIO', 60, 3450.00, 23000.00, 4600.00, 5025),  -- ingreso 5025 area 10 intervencion 10
	(10000003, 20364203, 5, 15000005, '2026-04-02', 'BAJO', 30, 900.00, 6000.00, 1200.00, 5026),  -- ingreso 5026 area 3 intervencion 5
	(10000002, 20364210, 3, 15000003, '2026-04-04', 'ALTO', 60, 5400.00, 36000.00, 7200.00, 5027),  -- ingreso 5027 area 2 intervencion 3
	(10000005, 20364217, 6, 15000007, '2026-04-06', 'MEDIO', 45, 1875.00, 12500.00, 2500.00, 5028),  -- ingreso 5028 area 5 intervencion 6
	(10000005, 20364225, 6, 15000007, '2026-04-08', 'MEDIO', 45, 1875.00, 12500.00, 2500.00, 5029),  -- ingreso 5029 area 5 intervencion 6
	(10000007, 20364234, 14, 15000009, '2026-04-10', 'BAJO', 20, 675.00, 4500.00, 900.00, 5030),  -- ingreso 5030 area 7 intervencion 14
	(10000002, 20364204, 3, 15000003, '2026-05-02', 'ALTO', 60, 5250.00, 35000.00, 7000.00, 5031),  -- ingreso 5031 area 2 intervencion 3
	(10000002, 20364210, 3, 15000003, '2026-05-04', 'ALTO', 60, 5325.00, 35500.00, 7100.00, 5032),  -- ingreso 5032 area 2 intervencion 3
	(10000005, 20364217, 6, 15000007, '2026-05-06', 'MEDIO', 45, 1800.00, 12000.00, 2400.00, 5033),  -- ingreso 5033 area 5 intervencion 6
	(10000005, 20364225, 6, 15000007, '2026-05-08', 'MEDIO', 45, 1800.00, 12000.00, 2400.00, 5034),  -- ingreso 5034 area 5 intervencion 6
	(10000008, 20364235, 15, 15000010, '2026-05-10', 'MEDIO', 60, 2850.00, 19000.00, 3800.00, 5035),  -- ingreso 5035 area 8 intervencion 15
	(10000002, 20364204, 3, 15000003, '2026-06-02', 'ALTO', 60, 5400.00, 36000.00, 7200.00, 5036),  -- ingreso 5036 area 2 intervencion 3
	(10000003, 20364211, 5, 15000005, '2026-06-04', 'BAJO', 30, 975.00, 6500.00, 1300.00, 5037),  -- ingreso 5037 area 3 intervencion 5
	(10000004, 20364218, 12, 15000006, '2026-06-06', 'MEDIO', 45, 2250.00, 15000.00, 3000.00, 5038),  -- ingreso 5038 area 4 intervencion 12
	(10000005, 20364226, 6, 15000007, '2026-06-08', 'MEDIO', 45, 1800.00, 12000.00, 2400.00, 5039),  -- ingreso 5039 area 5 intervencion 6
	(10000008, 20364236, 15, 15000010, '2026-06-10', 'MEDIO', 60, 2850.00, 19000.00, 3800.00, 5040),  -- ingreso 5040 area 8 intervencion 15
	(10000001, 20364205, 11, 15000001, '2026-07-02', 'ALTO', 90, 6150.00, 41000.00, 8200.00, 5041),  -- ingreso 5041 area 1 intervencion 11
	(10000004, 20364212, 12, 15000006, '2026-07-04', 'MEDIO', 45, 2325.00, 15500.00, 3100.00, 5042),  -- ingreso 5042 area 4 intervencion 12
	(10000004, 20364218, 12, 15000006, '2026-07-06', 'MEDIO', 45, 2400.00, 16000.00, 3200.00, 5043),  -- ingreso 5043 area 4 intervencion 12
	(10000012, 20364227, 14, 15000009, '2026-07-08', 'BAJO', 20, 525.00, 3500.00, 700.00, 5044),  -- ingreso 5044 area 7 intervencion 14
	(10000009, 20364237, 8, 15000011, '2026-07-10', 'ALTO', 180, 8400.00, 56000.00, 11200.00, 5045),  -- ingreso 5045 area 9 intervencion 8
	(10000002, 20364206, 3, 15000003, '2026-08-02', 'ALTO', 60, 5400.00, 36000.00, 7200.00, 5046),  -- ingreso 5046 area 2 intervencion 3
	(10000004, 20364212, 12, 15000006, '2026-08-04', 'MEDIO', 45, 2250.00, 15000.00, 3000.00, 5047),  -- ingreso 5047 area 4 intervencion 12
	(10000009, 20364219, 8, 15000011, '2026-08-06', 'ALTO', 180, 8400.00, 56000.00, 11200.00, 5048),  -- ingreso 5048 area 9 intervencion 8
	(10000006, 20364228, 13, 15000008, '2026-08-08', 'BAJO', 30, 1500.00, 10000.00, 2000.00, 5049),  -- ingreso 5049 area 6 intervencion 13
	(10000007, 20364238, 14, 15000009, '2026-08-10', 'BAJO', 20, 675.00, 4500.00, 900.00, 5050),  -- ingreso 5050 area 7 intervencion 14
	(10000002, 20364206, 3, 15000003, '2026-09-02', 'ALTO', 60, 5325.00, 35500.00, 7100.00, 5051),  -- ingreso 5051 area 2 intervencion 3
	(10000011, 20364213, 11, 15000001, '2026-09-04', 'ALTO', 90, 6000.00, 40000.00, 8000.00, 5052),  -- ingreso 5052 area 1 intervencion 11
	(10000009, 20364220, 8, 15000011, '2026-09-06', 'ALTO', 180, 8400.00, 56000.00, 11200.00, 5053),  -- ingreso 5053 area 9 intervencion 8
	(10000006, 20364229, 13, 15000008, '2026-09-08', 'BAJO', 30, 1500.00, 10000.00, 2000.00, 5054),  -- ingreso 5054 area 6 intervencion 13
	(10000008, 20364239, 15, 15000010, '2026-09-10', 'MEDIO', 60, 2850.00, 19000.00, 3800.00, 5055),  -- ingreso 5055 area 8 intervencion 15
	(10000003, 20364207, 5, 15000005, '2026-10-06', 'BAJO', 30, 975.00, 6500.00, 1300.00, 5056),  -- ingreso 5056 area 3 intervencion 5
	(10000008, 20364214, 15, 15000010, '2026-10-23', 'MEDIO', 60, 2700.00, 18000.00, 3600.00, 5057),  -- ingreso 5057 area 8 intervencion 15
	(10000009, 20364220, 8, 15000011, '2026-10-25', 'ALTO', 180, 8325.00, 55500.00, 11100.00, 5058),  -- ingreso 5058 area 9 intervencion 8
	(10000012, 20364230, 14, 15000009, '2026-10-27', 'BAJO', 20, 525.00, 3500.00, 700.00, 5059),  -- ingreso 5059 area 7 intervencion 14
	(10000007, 20364240, 14, 15000009, '2026-10-29', 'BAJO', 20, 675.00, 4500.00, 900.00, 5060);  -- ingreso 5060 area 7 intervencion 14

-- >>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
-- INICIO: 06_facturacion.sql
-- <<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
-- ============================================================================
-- Fase 6 - Facturacion (PostgreSQL)
-- Esquema destino: "OLTP"
--
-- Generado por oltp/datos_prueba/generar_datos.py.
-- No editar a mano: los cambios deben hacerse en el generador.
--
-- Contenido: 300 facturas y 300 detalles (una por servicio).
-- Estados: 180 pagadas (36 con pago parcial), 75 pendientes y 45 vencidas.
-- La fecha de emision es la fecha del servicio y el vencimiento
-- es la emision + 30 dias.
-- La cobertura usa la poliza principal vigente; si no cubre la
-- categoria, intenta la secundaria. Sin poliza el paciente paga todo.
--
-- Requiere: 01_catalogos.sql, 02_maestros.sql, 03_polizas.sql,
--           04_ingresos_ocupaciones.sql y 05_servicios.sql.
-- ============================================================================

SET search_path TO "OLTP";

TRUNCATE TABLE "OLTP".FACTURA, "OLTP".FACTURA_DETALLE CASCADE;

-- ============================================================================
-- Facturas
-- ============================================================================
INSERT INTO FACTURA (ID_FACTURA, NUMBER_INGRESO, CI_PAC, ID_POLIZA, ID_ASEGURADORA, TIPO_CLIENTE, F_EMISION, F_VENCIMIENTO, MONTO_TOTAL, MONTO_CUBIERTO, MONTO_PACIENTE, ID_ESTADO, F_PAGO, MONTO_PAGADO) VALUES
	(6001, 5001, 20364201, 1, 1, 'ASEGURADORA', '2025-11-01', '2025-12-01', 6000.00, 6000.00, 0.00, 3, NULL, NULL),  -- ingreso 5001 area 1 realiza 1 VENCIDA
	(6002, 5001, 20364201, 27, 2, 'ASEGURADORA', '2025-11-01', '2025-12-01', 18000.00, 18000.00, 0.00, 1, '2025-11-06', 18000.00),  -- ingreso 5001 area 1 prescribe 1 PAGADA
	(6003, 5001, 20364201, 1, 1, 'ASEGURADORA', '2025-11-02', '2025-12-02', 8500.00, 8500.00, 0.00, 1, '2025-11-14', 8500.00),  -- ingreso 5001 area 1 realiza 20 PAGADA
	(6004, 5001, 20364201, 27, 2, 'ASEGURADORA', '2025-11-02', '2025-12-02', 18000.00, 18000.00, 0.00, 1, '2025-11-21', 18000.00),  -- ingreso 5001 area 1 prescribe 1 PAGADA
	(6005, 5001, 20364201, 1, 1, 'ASEGURADORA', '2025-11-02', '2025-12-02', 40000.00, 10000.00, 30000.00, 1, '2025-11-28', 22000.00),  -- ingreso 5001 area 1 practica 11 PAGADA
	(6006, 5002, 20364208, 8, 1, 'ASEGURADORA', '2025-11-03', '2025-12-03', 9000.00, 9000.00, 0.00, 3, NULL, NULL),  -- ingreso 5002 area 2 realiza 17 VENCIDA
	(6007, 5002, 20364208, 8, 1, 'ASEGURADORA', '2025-11-03', '2025-12-03', 32000.00, 20000.00, 12000.00, 1, '2025-12-06', 32000.00),  -- ingreso 5002 area 2 prescribe 2 PAGADA
	(6008, 5002, 20364208, 8, 1, 'ASEGURADORA', '2025-11-04', '2025-12-04', 6000.00, 6000.00, 0.00, 1, '2025-12-14', 6000.00),  -- ingreso 5002 area 2 realiza 22 PAGADA
	(6009, 5002, 20364208, 8, 1, 'ASEGURADORA', '2025-11-04', '2025-12-04', 32000.00, 20000.00, 12000.00, 1, '2025-12-21', 32000.00),  -- ingreso 5002 area 2 prescribe 2 PAGADA
	(6010, 5002, 20364208, NULL, NULL, 'PACIENTE', '2025-11-04', '2025-12-04', 36000.00, 0.00, 36000.00, 1, '2025-12-28', 36000.00),  -- ingreso 5002 area 2 practica 3 PAGADA
	(6011, 5003, 20364214, 14, 7, 'ASEGURADORA', '2025-11-05', '2025-12-05', 8000.00, 8000.00, 0.00, 3, NULL, NULL),  -- ingreso 5003 area 8 realiza 7 VENCIDA
	(6012, 5003, 20364214, 14, 7, 'ASEGURADORA', '2025-11-05', '2025-12-05', 38000.00, 20000.00, 18000.00, 1, '2026-01-05', 30400.00),  -- ingreso 5003 area 8 prescribe 7 PAGADA
	(6013, 5003, 20364214, 14, 7, 'ASEGURADORA', '2025-11-06', '2025-12-06', 7500.00, 7500.00, 0.00, 1, '2026-01-13', 7500.00),  -- ingreso 5003 area 8 realiza 14 PAGADA
	(6014, 5003, 20364214, 14, 7, 'ASEGURADORA', '2025-11-06', '2025-12-06', 38000.00, 20000.00, 18000.00, 1, '2026-01-20', 38000.00),  -- ingreso 5003 area 8 prescribe 7 PAGADA
	(6015, 5003, 20364214, 14, 7, 'ASEGURADORA', '2025-11-06', '2025-12-06', 18000.00, 18000.00, 0.00, 1, '2026-01-27', 18000.00),  -- ingreso 5003 area 8 practica 15 PAGADA
	(6016, 5004, 20364221, 21, 7, 'ASEGURADORA', '2025-11-07', '2025-12-07', 12000.00, 12000.00, 0.00, 3, NULL, NULL),  -- ingreso 5004 area 10 realiza 8 VENCIDA
	(6017, 5004, 20364221, NULL, NULL, 'PACIENTE', '2025-11-07', '2025-12-07', 45000.00, 0.00, 45000.00, 1, '2026-02-04', 45000.00),  -- ingreso 5004 area 10 prescribe 8 PAGADA
	(6018, 5004, 20364221, 21, 7, 'ASEGURADORA', '2025-11-08', '2025-12-08', 9500.00, 9500.00, 0.00, 1, '2025-11-18', 4750.00),  -- ingreso 5004 area 10 realiza 9 PAGADA
	(6019, 5004, 20364221, NULL, NULL, 'PACIENTE', '2025-11-08', '2025-12-08', 32000.00, 0.00, 32000.00, 1, '2025-11-25', 32000.00),  -- ingreso 5004 area 10 prescribe 2 PAGADA
	(6020, 5004, 20364221, NULL, NULL, 'PACIENTE', '2025-11-08', '2025-12-08', 29000.00, 0.00, 29000.00, 1, '2025-12-02', 29000.00),  -- ingreso 5004 area 10 practica 4 PAGADA
	(6021, 5005, 20364231, NULL, NULL, 'PACIENTE', '2025-11-09', '2025-12-09', 11000.00, 0.00, 11000.00, 3, NULL, NULL),  -- ingreso 5005 area 6 realiza 13 VENCIDA
	(6022, 5005, 20364231, NULL, NULL, 'PACIENTE', '2025-11-09', '2025-12-09', 42000.00, 0.00, 42000.00, 1, '2025-12-10', 42000.00),  -- ingreso 5005 area 6 prescribe 12 PAGADA
	(6023, 5005, 20364231, NULL, NULL, 'PACIENTE', '2025-11-10', '2025-12-10', 6500.00, 0.00, 6500.00, 1, '2025-12-18', 6500.00),  -- ingreso 5005 area 6 realiza 6 PAGADA
	(6024, 5005, 20364231, NULL, NULL, 'PACIENTE', '2025-11-10', '2025-12-10', 42000.00, 0.00, 42000.00, 1, '2025-12-25', 31500.00),  -- ingreso 5005 area 6 prescribe 12 PAGADA
	(6025, 5005, 20364231, NULL, NULL, 'PACIENTE', '2025-11-10', '2025-12-10', 10500.00, 0.00, 10500.00, 1, '2026-01-01', 10500.00),  -- ingreso 5005 area 6 practica 13 PAGADA
	(6026, 5006, 20364201, 1, 1, 'ASEGURADORA', '2025-12-01', '2025-12-31', 6000.00, 6000.00, 0.00, 3, NULL, NULL),  -- ingreso 5006 area 1 realiza 1 VENCIDA
	(6027, 5006, 20364201, 27, 2, 'ASEGURADORA', '2025-12-01', '2025-12-31', 18000.00, 18000.00, 0.00, 1, '2026-01-29', 18000.00),  -- ingreso 5006 area 1 prescribe 1 PAGADA
	(6028, 5006, 20364201, 1, 1, 'ASEGURADORA', '2025-12-02', '2026-01-01', 8500.00, 8500.00, 0.00, 1, '2026-02-06', 8500.00),  -- ingreso 5006 area 1 realiza 20 PAGADA
	(6029, 5006, 20364201, 27, 2, 'ASEGURADORA', '2025-12-02', '2026-01-01', 18000.00, 18000.00, 0.00, 1, '2026-02-13', 18000.00),  -- ingreso 5006 area 1 prescribe 1 PAGADA
	(6030, 5006, 20364201, 1, 1, 'ASEGURADORA', '2025-12-02', '2026-01-01', 41000.00, 10000.00, 31000.00, 1, '2026-02-20', 18450.00),  -- ingreso 5006 area 1 practica 11 PAGADA
	(6031, 5007, 20364208, 8, 1, 'ASEGURADORA', '2025-12-03', '2026-01-02', 9000.00, 9000.00, 0.00, 3, NULL, NULL),  -- ingreso 5007 area 2 realiza 17 VENCIDA
	(6032, 5007, 20364208, 8, 1, 'ASEGURADORA', '2025-12-03', '2026-01-02', 32000.00, 20000.00, 12000.00, 1, '2026-02-28', 32000.00),  -- ingreso 5007 area 2 prescribe 2 PAGADA
	(6033, 5007, 20364208, 8, 1, 'ASEGURADORA', '2025-12-04', '2026-01-03', 6000.00, 6000.00, 0.00, 1, '2025-12-12', 6000.00),  -- ingreso 5007 area 2 realiza 22 PAGADA
	(6034, 5007, 20364208, 8, 1, 'ASEGURADORA', '2025-12-04', '2026-01-03', 32000.00, 20000.00, 12000.00, 1, '2025-12-19', 32000.00),  -- ingreso 5007 area 2 prescribe 2 PAGADA
	(6035, 5007, 20364208, NULL, NULL, 'PACIENTE', '2025-12-04', '2026-01-03', 35500.00, 0.00, 35500.00, 1, '2025-12-26', 35500.00),  -- ingreso 5007 area 2 practica 3 PAGADA
	(6036, 5008, 20364215, NULL, NULL, 'PACIENTE', '2025-12-05', '2026-01-04', 4500.00, 0.00, 4500.00, 3, NULL, NULL),  -- ingreso 5008 area 3 realiza 4 VENCIDA
	(6037, 5008, 20364215, NULL, NULL, 'PACIENTE', '2025-12-05', '2026-01-04', 12000.00, 0.00, 12000.00, 1, '2026-01-03', 8400.00),  -- ingreso 5008 area 3 prescribe 5 PAGADA
	(6038, 5008, 20364215, NULL, NULL, 'PACIENTE', '2025-12-06', '2026-01-05', 9500.00, 0.00, 9500.00, 1, '2026-01-11', 9500.00),  -- ingreso 5008 area 3 realiza 21 PAGADA
	(6039, 5008, 20364215, NULL, NULL, 'PACIENTE', '2025-12-06', '2026-01-05', 32000.00, 0.00, 32000.00, 1, '2026-01-18', 32000.00),  -- ingreso 5008 area 3 prescribe 2 PAGADA
	(6040, 5008, 20364215, NULL, NULL, 'PACIENTE', '2025-12-06', '2026-01-05', 6000.00, 0.00, 6000.00, 1, '2026-01-25', 6000.00),  -- ingreso 5008 area 3 practica 5 PAGADA
	(6041, 5009, 20364222, 22, 1, 'ASEGURADORA', '2025-12-07', '2026-01-06', 9500.00, 9500.00, 0.00, 3, NULL, NULL),  -- ingreso 5009 area 10 realiza 9 VENCIDA
	(6042, 5009, 20364222, 22, 1, 'ASEGURADORA', '2025-12-07', '2026-01-06', 45000.00, 45000.00, 0.00, 1, '2026-02-02', 45000.00),  -- ingreso 5009 area 10 prescribe 8 PAGADA
	(6043, 5009, 20364222, 22, 1, 'ASEGURADORA', '2025-12-08', '2026-01-07', 12000.00, 12000.00, 0.00, 1, '2026-02-10', 4800.00),  -- ingreso 5009 area 10 realiza 8 PAGADA
	(6044, 5009, 20364222, 22, 1, 'ASEGURADORA', '2025-12-08', '2026-01-07', 32000.00, 32000.00, 0.00, 1, '2026-02-17', 32000.00),  -- ingreso 5009 area 10 prescribe 2 PAGADA
	(6045, 5009, 20364222, 22, 1, 'ASEGURADORA', '2025-12-08', '2026-01-07', 23000.00, 23000.00, 0.00, 1, '2026-02-24', 23000.00),  -- ingreso 5009 area 10 practica 10 PAGADA
	(6046, 5010, 20364232, 38, 4, 'ASEGURADORA', '2025-12-09', '2026-01-08', 6500.00, 6500.00, 0.00, 3, NULL, NULL),  -- ingreso 5010 area 6 realiza 6 VENCIDA
	(6047, 5010, 20364232, NULL, NULL, 'PACIENTE', '2025-12-09', '2026-01-08', 42000.00, 0.00, 42000.00, 1, '2026-03-04', 42000.00),  -- ingreso 5010 area 6 prescribe 12 PAGADA
	(6048, 5010, 20364232, 38, 4, 'ASEGURADORA', '2025-12-10', '2026-01-09', 11000.00, 11000.00, 0.00, 1, '2025-12-16', 11000.00),  -- ingreso 5010 area 6 realiza 13 PAGADA
	(6049, 5010, 20364232, NULL, NULL, 'PACIENTE', '2025-12-10', '2026-01-09', 42000.00, 0.00, 42000.00, 1, '2025-12-23', 27300.00),  -- ingreso 5010 area 6 prescribe 12 PAGADA
	(6050, 5010, 20364232, 38, 4, 'ASEGURADORA', '2025-12-10', '2026-01-09', 10500.00, 10500.00, 0.00, 1, '2025-12-30', 10500.00),  -- ingreso 5010 area 6 practica 13 PAGADA
	(6051, 5011, 20364201, 1, 1, 'ASEGURADORA', '2026-01-01', '2026-01-31', 6000.00, 6000.00, 0.00, 3, NULL, NULL),  -- ingreso 5011 area 1 realiza 1 VENCIDA
	(6052, 5011, 20364201, 27, 2, 'ASEGURADORA', '2026-01-01', '2026-01-31', 18000.00, 18000.00, 0.00, 1, '2026-01-28', 18000.00),  -- ingreso 5011 area 1 prescribe 1 PAGADA
	(6053, 5011, 20364201, 1, 1, 'ASEGURADORA', '2026-01-02', '2026-02-01', 8500.00, 8500.00, 0.00, 1, '2026-02-05', 8500.00),  -- ingreso 5011 area 1 realiza 20 PAGADA
	(6054, 5011, 20364201, 27, 2, 'ASEGURADORA', '2026-01-02', '2026-02-01', 18000.00, 18000.00, 0.00, 1, '2026-02-12', 18000.00),  -- ingreso 5011 area 1 prescribe 1 PAGADA
	(6055, 5011, 20364201, 1, 1, 'ASEGURADORA', '2026-01-02', '2026-02-01', 40500.00, 10000.00, 30500.00, 1, '2026-02-19', 36450.00),  -- ingreso 5011 area 1 practica 11 PAGADA
	(6056, 5012, 20364209, NULL, NULL, 'PACIENTE', '2026-01-03', '2026-02-02', 6000.00, 0.00, 6000.00, 3, NULL, NULL),  -- ingreso 5012 area 1 realiza 1 VENCIDA
	(6057, 5012, 20364209, NULL, NULL, 'PACIENTE', '2026-01-03', '2026-02-02', 18000.00, 0.00, 18000.00, 1, '2026-02-27', 18000.00),  -- ingreso 5012 area 1 prescribe 1 PAGADA
	(6058, 5012, 20364209, NULL, NULL, 'PACIENTE', '2026-01-04', '2026-02-03', 8500.00, 0.00, 8500.00, 1, '2026-03-07', 8500.00),  -- ingreso 5012 area 1 realiza 20 PAGADA
	(6059, 5012, 20364209, NULL, NULL, 'PACIENTE', '2026-01-04', '2026-02-03', 18000.00, 0.00, 18000.00, 1, '2026-03-14', 18000.00),  -- ingreso 5012 area 1 prescribe 1 PAGADA
	(6060, 5012, 20364209, NULL, NULL, 'PACIENTE', '2026-01-04', '2026-02-03', 40500.00, 0.00, 40500.00, 1, '2026-03-21', 40500.00),  -- ingreso 5012 area 1 practica 11 PAGADA
	(6061, 5013, 20364216, 16, 2, 'ASEGURADORA', '2026-01-05', '2026-02-04', 7000.00, 7000.00, 0.00, 3, NULL, NULL),  -- ingreso 5013 area 4 realiza 2 VENCIDA
	(6062, 5013, 20364216, 16, 2, 'ASEGURADORA', '2026-01-05', '2026-02-04', 26000.00, 26000.00, 0.00, 1, '2026-03-29', 15600.00),  -- ingreso 5013 area 4 prescribe 3 PAGADA
	(6063, 5013, 20364216, 16, 2, 'ASEGURADORA', '2026-01-06', '2026-02-05', 4000.00, 4000.00, 0.00, 1, '2026-04-06', 4000.00),  -- ingreso 5013 area 4 realiza 10 PAGADA
	(6064, 5013, 20364216, 16, 2, 'ASEGURADORA', '2026-01-06', '2026-02-05', 21000.00, 21000.00, 0.00, 1, '2026-01-17', 21000.00),  -- ingreso 5013 area 4 prescribe 11 PAGADA
	(6065, 5013, 20364216, NULL, NULL, 'PACIENTE', '2026-01-06', '2026-02-05', 15000.00, 0.00, 15000.00, 1, '2026-01-24', 15000.00),  -- ingreso 5013 area 4 practica 12 PAGADA
	(6066, 5014, 20364223, NULL, NULL, 'PACIENTE', '2026-01-07', '2026-02-06', 12000.00, 0.00, 12000.00, 3, NULL, NULL),  -- ingreso 5014 area 10 realiza 8 VENCIDA
	(6067, 5014, 20364223, NULL, NULL, 'PACIENTE', '2026-01-07', '2026-02-06', 45000.00, 0.00, 45000.00, 1, '2026-02-01', 45000.00),  -- ingreso 5014 area 10 prescribe 8 PAGADA
	(6068, 5014, 20364223, NULL, NULL, 'PACIENTE', '2026-01-08', '2026-02-07', 9500.00, 0.00, 9500.00, 1, '2026-02-09', 8075.00),  -- ingreso 5014 area 10 realiza 9 PAGADA
	(6069, 5014, 20364223, NULL, NULL, 'PACIENTE', '2026-01-08', '2026-02-07', 32000.00, 0.00, 32000.00, 1, '2026-02-16', 32000.00),  -- ingreso 5014 area 10 prescribe 2 PAGADA
	(6070, 5014, 20364223, NULL, NULL, 'PACIENTE', '2026-01-08', '2026-02-07', 29000.00, 0.00, 29000.00, 1, '2026-02-23', 29000.00),  -- ingreso 5014 area 10 practica 4 PAGADA
	(6071, 5015, 20364233, 39, 5, 'ASEGURADORA', '2026-01-09', '2026-02-08', 9500.00, 9500.00, 0.00, 3, NULL, NULL),  -- ingreso 5015 area 10 realiza 9 VENCIDA
	(6072, 5015, 20364233, 39, 5, 'ASEGURADORA', '2026-01-09', '2026-02-08', 45000.00, 45000.00, 0.00, 1, '2026-03-03', 45000.00),  -- ingreso 5015 area 10 prescribe 8 PAGADA
	(6073, 5015, 20364233, 39, 5, 'ASEGURADORA', '2026-01-10', '2026-02-09', 12000.00, 12000.00, 0.00, 1, '2026-03-11', 12000.00),  -- ingreso 5015 area 10 realiza 8 PAGADA
	(6074, 5015, 20364233, 39, 5, 'ASEGURADORA', '2026-01-10', '2026-02-09', 32000.00, 32000.00, 0.00, 1, '2026-03-18', 17600.00),  -- ingreso 5015 area 10 prescribe 2 PAGADA
	(6075, 5015, 20364233, 39, 5, 'ASEGURADORA', '2026-01-10', '2026-02-09', 22500.00, 22500.00, 0.00, 1, '2026-03-25', 22500.00),  -- ingreso 5015 area 10 practica 10 PAGADA
	(6076, 5016, 20364202, 28, 3, 'ASEGURADORA', '2026-02-01', '2026-03-03', 9000.00, 9000.00, 0.00, 3, NULL, NULL),  -- ingreso 5016 area 2 realiza 17 VENCIDA
	(6077, 5016, 20364202, 2, 2, 'ASEGURADORA', '2026-02-01', '2026-03-03', 32000.00, 20000.00, 12000.00, 1, '2026-04-23', 32000.00),  -- ingreso 5016 area 2 prescribe 2 PAGADA
	(6078, 5016, 20364202, 28, 3, 'ASEGURADORA', '2026-02-02', '2026-03-04', 6000.00, 6000.00, 0.00, 1, '2026-05-01', 6000.00),  -- ingreso 5016 area 2 realiza 22 PAGADA
	(6079, 5016, 20364202, 2, 2, 'ASEGURADORA', '2026-02-02', '2026-03-04', 32000.00, 20000.00, 12000.00, 1, '2026-02-11', 32000.00),  -- ingreso 5016 area 2 prescribe 2 PAGADA
	(6080, 5016, 20364202, 28, 3, 'ASEGURADORA', '2026-02-02', '2026-03-04', 35500.00, 35500.00, 0.00, 1, '2026-02-18', 28400.00),  -- ingreso 5016 area 2 practica 3 PAGADA
	(6081, 5017, 20364209, NULL, NULL, 'PACIENTE', '2026-02-03', '2026-03-05', 6000.00, 0.00, 6000.00, 3, NULL, NULL),  -- ingreso 5017 area 1 realiza 1 VENCIDA
	(6082, 5017, 20364209, NULL, NULL, 'PACIENTE', '2026-02-03', '2026-03-05', 18000.00, 0.00, 18000.00, 1, '2026-02-26', 18000.00),  -- ingreso 5017 area 1 prescribe 1 PAGADA
	(6083, 5017, 20364209, NULL, NULL, 'PACIENTE', '2026-02-04', '2026-03-06', 8500.00, 0.00, 8500.00, 1, '2026-03-06', 8500.00),  -- ingreso 5017 area 1 realiza 20 PAGADA
	(6084, 5017, 20364209, NULL, NULL, 'PACIENTE', '2026-02-04', '2026-03-06', 18000.00, 0.00, 18000.00, 1, '2026-03-13', 18000.00),  -- ingreso 5017 area 1 prescribe 1 PAGADA
	(6085, 5017, 20364209, NULL, NULL, 'PACIENTE', '2026-02-04', '2026-03-06', 40000.00, 0.00, 40000.00, 1, '2026-03-20', 40000.00),  -- ingreso 5017 area 1 practica 11 PAGADA
	(6086, 5018, 20364216, 16, 2, 'ASEGURADORA', '2026-02-05', '2026-03-07', 7000.00, 7000.00, 0.00, 3, NULL, NULL),  -- ingreso 5018 area 4 realiza 2 VENCIDA
	(6087, 5018, 20364216, 16, 2, 'ASEGURADORA', '2026-02-05', '2026-03-07', 26000.00, 26000.00, 0.00, 1, '2026-03-28', 13000.00),  -- ingreso 5018 area 4 prescribe 3 PAGADA
	(6088, 5018, 20364216, 16, 2, 'ASEGURADORA', '2026-02-06', '2026-03-08', 4000.00, 4000.00, 0.00, 1, '2026-04-05', 4000.00),  -- ingreso 5018 area 4 realiza 10 PAGADA
	(6089, 5018, 20364216, 16, 2, 'ASEGURADORA', '2026-02-06', '2026-03-08', 21000.00, 21000.00, 0.00, 1, '2026-04-12', 21000.00),  -- ingreso 5018 area 4 prescribe 11 PAGADA
	(6090, 5018, 20364216, NULL, NULL, 'PACIENTE', '2026-02-06', '2026-03-08', 16000.00, 0.00, 16000.00, 1, '2026-04-19', 16000.00),  -- ingreso 5018 area 4 practica 12 PAGADA
	(6091, 5019, 20364224, 24, 3, 'ASEGURADORA', '2026-02-07', '2026-03-09', 7000.00, 7000.00, 0.00, 3, NULL, NULL),  -- ingreso 5019 area 4 realiza 2 VENCIDA
	(6092, 5019, 20364224, 24, 3, 'ASEGURADORA', '2026-02-07', '2026-03-09', 26000.00, 26000.00, 0.00, 1, '2026-04-27', 26000.00),  -- ingreso 5019 area 4 prescribe 3 PAGADA
	(6093, 5019, 20364224, 24, 3, 'ASEGURADORA', '2026-02-08', '2026-03-10', 4000.00, 4000.00, 0.00, 1, '2026-05-05', 3000.00),  -- ingreso 5019 area 4 realiza 10 PAGADA
	(6094, 5019, 20364224, 24, 3, 'ASEGURADORA', '2026-02-08', '2026-03-10', 21000.00, 21000.00, 0.00, 1, '2026-02-15', 21000.00),  -- ingreso 5019 area 4 prescribe 11 PAGADA
	(6095, 5019, 20364224, 24, 3, 'ASEGURADORA', '2026-02-08', '2026-03-10', 16000.00, 16000.00, 0.00, 1, '2026-02-22', 16000.00),  -- ingreso 5019 area 4 practica 12 PAGADA
	(6096, 5020, 20364233, 39, 5, 'ASEGURADORA', '2026-02-09', '2026-03-11', 9500.00, 9500.00, 0.00, 3, NULL, NULL),  -- ingreso 5020 area 10 realiza 9 VENCIDA
	(6097, 5020, 20364233, 39, 5, 'ASEGURADORA', '2026-02-09', '2026-03-11', 45000.00, 45000.00, 0.00, 1, '2026-03-02', 45000.00),  -- ingreso 5020 area 10 prescribe 8 PAGADA
	(6098, 5020, 20364233, 39, 5, 'ASEGURADORA', '2026-02-10', '2026-03-12', 12000.00, 12000.00, 0.00, 1, '2026-03-10', 12000.00),  -- ingreso 5020 area 10 realiza 8 PAGADA
	(6099, 5020, 20364233, 39, 5, 'ASEGURADORA', '2026-02-10', '2026-03-12', 32000.00, 32000.00, 0.00, 1, '2026-03-17', 14400.00),  -- ingreso 5020 area 10 prescribe 2 PAGADA
	(6100, 5020, 20364233, 39, 5, 'ASEGURADORA', '2026-02-10', '2026-03-12', 22000.00, 22000.00, 0.00, 1, '2026-03-24', 22000.00),  -- ingreso 5020 area 10 practica 10 PAGADA
	(6101, 5021, 20364202, 28, 3, 'ASEGURADORA', '2026-03-01', '2026-03-31', 9000.00, 9000.00, 0.00, 3, NULL, NULL),  -- ingreso 5021 area 2 realiza 17 VENCIDA
	(6102, 5021, 20364202, 2, 2, 'ASEGURADORA', '2026-03-01', '2026-03-31', 32000.00, 20000.00, 12000.00, 1, '2026-04-19', 32000.00),  -- ingreso 5021 area 2 prescribe 2 PAGADA
	(6103, 5021, 20364202, 28, 3, 'ASEGURADORA', '2026-03-02', '2026-04-01', 6000.00, 6000.00, 0.00, 1, '2026-04-27', 6000.00),  -- ingreso 5021 area 2 realiza 22 PAGADA
	(6104, 5021, 20364202, 2, 2, 'ASEGURADORA', '2026-03-02', '2026-04-01', 32000.00, 20000.00, 12000.00, 1, '2026-05-04', 32000.00),  -- ingreso 5021 area 2 prescribe 2 PAGADA
	(6105, 5021, 20364202, 28, 3, 'ASEGURADORA', '2026-03-02', '2026-04-01', 35000.00, 35000.00, 0.00, 1, '2026-05-11', 24500.00),  -- ingreso 5021 area 2 practica 3 PAGADA
	(6106, 5022, 20364209, NULL, NULL, 'PACIENTE', '2026-03-03', '2026-04-02', 6000.00, 0.00, 6000.00, 3, NULL, NULL),  -- ingreso 5022 area 1 realiza 1 VENCIDA
	(6107, 5022, 20364209, NULL, NULL, 'PACIENTE', '2026-03-03', '2026-04-02', 18000.00, 0.00, 18000.00, 1, '2026-05-19', 18000.00),  -- ingreso 5022 area 1 prescribe 1 PAGADA
	(6108, 5022, 20364209, NULL, NULL, 'PACIENTE', '2026-03-04', '2026-04-03', 8500.00, 0.00, 8500.00, 1, '2026-05-27', 8500.00),  -- ingreso 5022 area 1 realiza 20 PAGADA
	(6109, 5022, 20364209, NULL, NULL, 'PACIENTE', '2026-03-04', '2026-04-03', 18000.00, 0.00, 18000.00, 1, '2026-03-09', 18000.00),  -- ingreso 5022 area 1 prescribe 1 PAGADA
	(6110, 5022, 20364209, NULL, NULL, 'PACIENTE', '2026-03-04', '2026-04-03', 41000.00, 0.00, 41000.00, 1, '2026-03-16', 41000.00),  -- ingreso 5022 area 1 practica 11 PAGADA
	(6111, 5023, 20364217, NULL, NULL, 'PACIENTE', '2026-03-05', '2026-04-04', 5500.00, 0.00, 5500.00, 3, NULL, NULL),  -- ingreso 5023 area 5 realiza 5 VENCIDA
	(6112, 5023, 20364217, NULL, NULL, 'PACIENTE', '2026-03-05', '2026-04-04', 20000.00, 0.00, 20000.00, 1, '2026-03-24', 8000.00),  -- ingreso 5023 area 5 prescribe 6 PAGADA
	(6113, 5023, 20364217, NULL, NULL, 'PACIENTE', '2026-03-06', '2026-04-05', 9000.00, 0.00, 9000.00, 1, '2026-04-01', 9000.00),  -- ingreso 5023 area 5 realiza 12 PAGADA
	(6114, 5023, 20364217, NULL, NULL, 'PACIENTE', '2026-03-06', '2026-04-05', 32000.00, 0.00, 32000.00, 1, '2026-04-08', 32000.00),  -- ingreso 5023 area 5 prescribe 2 PAGADA
	(6115, 5023, 20364217, NULL, NULL, 'PACIENTE', '2026-03-06', '2026-04-05', 13000.00, 0.00, 13000.00, 1, '2026-04-15', 13000.00),  -- ingreso 5023 area 5 practica 6 PAGADA
	(6116, 5024, 20364225, NULL, NULL, 'PACIENTE', '2026-03-07', '2026-04-06', 9000.00, 0.00, 9000.00, 3, NULL, NULL),  -- ingreso 5024 area 5 realiza 12 VENCIDA
	(6117, 5024, 20364225, NULL, NULL, 'PACIENTE', '2026-03-07', '2026-04-06', 20000.00, 0.00, 20000.00, 1, '2026-04-23', 20000.00),  -- ingreso 5024 area 5 prescribe 6 PAGADA
	(6118, 5024, 20364225, NULL, NULL, 'PACIENTE', '2026-03-08', '2026-04-07', 5500.00, 0.00, 5500.00, 1, '2026-05-01', 3575.00),  -- ingreso 5024 area 5 realiza 5 PAGADA
	(6119, 5024, 20364225, NULL, NULL, 'PACIENTE', '2026-03-08', '2026-04-07', 32000.00, 0.00, 32000.00, 1, '2026-05-08', 32000.00),  -- ingreso 5024 area 5 prescribe 2 PAGADA
	(6120, 5024, 20364225, NULL, NULL, 'PACIENTE', '2026-03-08', '2026-04-07', 13000.00, 0.00, 13000.00, 1, '2026-05-15', 13000.00),  -- ingreso 5024 area 5 practica 6 PAGADA
	(6121, 5025, 20364233, 39, 5, 'ASEGURADORA', '2026-03-09', '2026-04-08', 9500.00, 9500.00, 0.00, 3, NULL, NULL),  -- ingreso 5025 area 10 realiza 9 VENCIDA
	(6122, 5025, 20364233, 39, 5, 'ASEGURADORA', '2026-03-09', '2026-04-08', 45000.00, 45000.00, 0.00, 1, '2026-05-23', 45000.00),  -- ingreso 5025 area 10 prescribe 8 PAGADA
	(6123, 5025, 20364233, 39, 5, 'ASEGURADORA', '2026-03-10', '2026-04-09', 12000.00, 12000.00, 0.00, 1, '2026-05-31', 12000.00),  -- ingreso 5025 area 10 realiza 8 PAGADA
	(6124, 5025, 20364233, 39, 5, 'ASEGURADORA', '2026-03-10', '2026-04-09', 32000.00, 32000.00, 0.00, 1, '2026-06-07', 28800.00),  -- ingreso 5025 area 10 prescribe 2 PAGADA
	(6125, 5025, 20364233, 39, 5, 'ASEGURADORA', '2026-03-10', '2026-04-09', 23000.00, 23000.00, 0.00, 1, '2026-03-20', 23000.00),  -- ingreso 5025 area 10 practica 10 PAGADA
	(6126, 5026, 20364203, 3, 3, 'ASEGURADORA', '2026-04-01', '2026-05-01', 4500.00, 4500.00, 0.00, 3, NULL, NULL),  -- ingreso 5026 area 3 realiza 4 VENCIDA
	(6127, 5026, 20364203, 3, 3, 'ASEGURADORA', '2026-04-01', '2026-05-01', 12000.00, 12000.00, 0.00, 1, '2026-04-18', 12000.00),  -- ingreso 5026 area 3 prescribe 5 PAGADA
	(6128, 5026, 20364203, 3, 3, 'ASEGURADORA', '2026-04-02', '2026-05-02', 9500.00, 9500.00, 0.00, 1, '2026-04-26', 9500.00),  -- ingreso 5026 area 3 realiza 21 PAGADA
	(6129, 5026, 20364203, 3, 3, 'ASEGURADORA', '2026-04-02', '2026-05-02', 32000.00, 30000.00, 2000.00, 1, '2026-05-03', 32000.00),  -- ingreso 5026 area 3 prescribe 2 PAGADA
	(6130, 5026, 20364203, 3, 3, 'ASEGURADORA', '2026-04-02', '2026-05-02', 6000.00, 6000.00, 0.00, 1, '2026-05-10', 3600.00),  -- ingreso 5026 area 3 practica 5 PAGADA
	(6131, 5027, 20364210, NULL, NULL, 'PACIENTE', '2026-04-03', '2026-05-03', 9000.00, 0.00, 9000.00, 3, NULL, NULL),  -- ingreso 5027 area 2 realiza 17 VENCIDA
	(6132, 5027, 20364210, 10, 3, 'ASEGURADORA', '2026-04-03', '2026-05-03', 32000.00, 32000.00, 0.00, 1, '2026-05-18', 32000.00),  -- ingreso 5027 area 2 prescribe 2 PAGADA
	(6133, 5027, 20364210, NULL, NULL, 'PACIENTE', '2026-04-04', '2026-05-04', 6000.00, 0.00, 6000.00, 1, '2026-05-26', 6000.00),  -- ingreso 5027 area 2 realiza 22 PAGADA
	(6134, 5027, 20364210, 10, 3, 'ASEGURADORA', '2026-04-04', '2026-05-04', 32000.00, 32000.00, 0.00, 1, '2026-06-02', 32000.00),  -- ingreso 5027 area 2 prescribe 2 PAGADA
	(6135, 5027, 20364210, 10, 3, 'ASEGURADORA', '2026-04-04', '2026-05-04', 36000.00, 36000.00, 0.00, 1, '2026-06-09', 36000.00),  -- ingreso 5027 area 2 practica 3 PAGADA
	(6136, 5028, 20364217, NULL, NULL, 'PACIENTE', '2026-04-05', '2026-05-05', 5500.00, 0.00, 5500.00, 3, NULL, NULL),  -- ingreso 5028 area 5 realiza 5 VENCIDA
	(6137, 5028, 20364217, NULL, NULL, 'PACIENTE', '2026-04-05', '2026-05-05', 20000.00, 0.00, 20000.00, 1, '2026-06-17', 17000.00),  -- ingreso 5028 area 5 prescribe 6 PAGADA
	(6138, 5028, 20364217, NULL, NULL, 'PACIENTE', '2026-04-06', '2026-05-06', 9000.00, 0.00, 9000.00, 1, '2026-06-25', 9000.00),  -- ingreso 5028 area 5 realiza 12 PAGADA
	(6139, 5028, 20364217, NULL, NULL, 'PACIENTE', '2026-04-06', '2026-05-06', 32000.00, 0.00, 32000.00, 1, '2026-07-02', 32000.00),  -- ingreso 5028 area 5 prescribe 2 PAGADA
	(6140, 5028, 20364217, NULL, NULL, 'PACIENTE', '2026-04-06', '2026-05-06', 12500.00, 0.00, 12500.00, 1, '2026-04-14', 12500.00),  -- ingreso 5028 area 5 practica 6 PAGADA
	(6141, 5029, 20364225, NULL, NULL, 'PACIENTE', '2026-04-07', '2026-05-07', 9000.00, 0.00, 9000.00, 3, NULL, NULL),  -- ingreso 5029 area 5 realiza 12 VENCIDA
	(6142, 5029, 20364225, NULL, NULL, 'PACIENTE', '2026-04-07', '2026-05-07', 20000.00, 0.00, 20000.00, 1, '2026-04-22', 20000.00),  -- ingreso 5029 area 5 prescribe 6 PAGADA
	(6143, 5029, 20364225, NULL, NULL, 'PACIENTE', '2026-04-08', '2026-05-08', 5500.00, 0.00, 5500.00, 1, '2026-04-30', 3025.00),  -- ingreso 5029 area 5 realiza 5 PAGADA
	(6144, 5029, 20364225, NULL, NULL, 'PACIENTE', '2026-04-08', '2026-05-08', 32000.00, 0.00, 32000.00, 1, '2026-05-07', 32000.00),  -- ingreso 5029 area 5 prescribe 2 PAGADA
	(6145, 5029, 20364225, NULL, NULL, 'PACIENTE', '2026-04-08', '2026-05-08', 12500.00, 0.00, 12500.00, 1, '2026-05-14', 12500.00),  -- ingreso 5029 area 5 practica 6 PAGADA
	(6146, 5030, 20364234, NULL, NULL, 'PACIENTE', '2026-04-09', '2026-05-09', 3500.00, 0.00, 3500.00, 3, NULL, NULL),  -- ingreso 5030 area 7 realiza 11 VENCIDA
	(6147, 5030, 20364234, NULL, NULL, 'PACIENTE', '2026-04-09', '2026-05-09', 9000.00, 0.00, 9000.00, 1, '2026-05-22', 9000.00),  -- ingreso 5030 area 7 prescribe 10 PAGADA
	(6148, 5030, 20364234, NULL, NULL, 'PACIENTE', '2026-04-10', '2026-05-10', 5000.00, 0.00, 5000.00, 1, '2026-05-30', 5000.00),  -- ingreso 5030 area 7 realiza 3 PAGADA
	(6149, 5030, 20364234, NULL, NULL, 'PACIENTE', '2026-04-10', '2026-05-10', 24000.00, 0.00, 24000.00, 1, '2026-06-06', 19200.00),  -- ingreso 5030 area 7 prescribe 4 PAGADA
	(6150, 5030, 20364234, NULL, NULL, 'PACIENTE', '2026-04-10', '2026-05-10', 4500.00, 0.00, 4500.00, 1, '2026-06-13', 4500.00),  -- ingreso 5030 area 7 practica 14 PAGADA
	(6151, 5031, 20364204, 29, 6, 'ASEGURADORA', '2026-05-01', '2026-05-31', 9000.00, 9000.00, 0.00, 3, NULL, NULL),  -- ingreso 5031 area 2 realiza 17 VENCIDA
	(6152, 5031, 20364204, 29, 6, 'ASEGURADORA', '2026-05-01', '2026-05-31', 32000.00, 30000.00, 2000.00, 1, '2026-07-11', 32000.00),  -- ingreso 5031 area 2 prescribe 2 PAGADA
	(6153, 5031, 20364204, 29, 6, 'ASEGURADORA', '2026-05-02', '2026-06-01', 6000.00, 6000.00, 0.00, 1, '2026-07-19', 6000.00),  -- ingreso 5031 area 2 realiza 22 PAGADA
	(6154, 5031, 20364204, 29, 6, 'ASEGURADORA', '2026-05-02', '2026-06-01', 32000.00, 30000.00, 2000.00, 1, '2026-07-26', 32000.00),  -- ingreso 5031 area 2 prescribe 2 PAGADA
	(6155, 5031, 20364204, NULL, NULL, 'PACIENTE', '2026-05-02', '2026-06-01', 35000.00, 0.00, 35000.00, 1, '2026-05-08', 17500.00),  -- ingreso 5031 area 2 practica 3 PAGADA
	(6156, 5032, 20364210, NULL, NULL, 'PACIENTE', '2026-05-03', '2026-06-02', 9000.00, 0.00, 9000.00, 3, NULL, NULL),  -- ingreso 5032 area 2 realiza 17 VENCIDA
	(6157, 5032, 20364210, 10, 3, 'ASEGURADORA', '2026-05-03', '2026-06-02', 32000.00, 32000.00, 0.00, 1, '2026-05-16', 32000.00),  -- ingreso 5032 area 2 prescribe 2 PAGADA
	(6158, 5032, 20364210, NULL, NULL, 'PACIENTE', '2026-05-04', '2026-06-03', 6000.00, 0.00, 6000.00, 1, '2026-05-24', 6000.00),  -- ingreso 5032 area 2 realiza 22 PAGADA
	(6159, 5032, 20364210, 10, 3, 'ASEGURADORA', '2026-05-04', '2026-06-03', 32000.00, 32000.00, 0.00, 1, '2026-05-31', 32000.00),  -- ingreso 5032 area 2 prescribe 2 PAGADA
	(6160, 5032, 20364210, 10, 3, 'ASEGURADORA', '2026-05-04', '2026-06-03', 35500.00, 35500.00, 0.00, 1, '2026-06-07', 35500.00),  -- ingreso 5032 area 2 practica 3 PAGADA
	(6161, 5033, 20364217, NULL, NULL, 'PACIENTE', '2026-05-05', '2026-06-04', 5500.00, 0.00, 5500.00, 3, NULL, NULL),  -- ingreso 5033 area 5 realiza 5 VENCIDA
	(6162, 5033, 20364217, NULL, NULL, 'PACIENTE', '2026-05-05', '2026-06-04', 20000.00, 0.00, 20000.00, 1, '2026-06-15', 15000.00),  -- ingreso 5033 area 5 prescribe 6 PAGADA
	(6163, 5033, 20364217, NULL, NULL, 'PACIENTE', '2026-05-06', '2026-06-05', 9000.00, 0.00, 9000.00, 1, '2026-06-23', 9000.00),  -- ingreso 5033 area 5 realiza 12 PAGADA
	(6164, 5033, 20364217, NULL, NULL, 'PACIENTE', '2026-05-06', '2026-06-05', 32000.00, 0.00, 32000.00, 1, '2026-06-30', 32000.00),  -- ingreso 5033 area 5 prescribe 2 PAGADA
	(6165, 5033, 20364217, NULL, NULL, 'PACIENTE', '2026-05-06', '2026-06-05', 12000.00, 0.00, 12000.00, 1, '2026-07-07', 12000.00),  -- ingreso 5033 area 5 practica 6 PAGADA
	(6166, 5034, 20364225, NULL, NULL, 'PACIENTE', '2026-05-07', '2026-06-06', 9000.00, 0.00, 9000.00, 3, NULL, NULL),  -- ingreso 5034 area 5 realiza 12 VENCIDA
	(6167, 5034, 20364225, NULL, NULL, 'PACIENTE', '2026-05-07', '2026-06-06', 20000.00, 0.00, 20000.00, 1, '2026-07-15', 20000.00),  -- ingreso 5034 area 5 prescribe 6 PAGADA
	(6168, 5034, 20364225, NULL, NULL, 'PACIENTE', '2026-05-08', '2026-06-07', 5500.00, 0.00, 5500.00, 1, '2026-07-23', 2475.00),  -- ingreso 5034 area 5 realiza 5 PAGADA
	(6169, 5034, 20364225, NULL, NULL, 'PACIENTE', '2026-05-08', '2026-06-07', 32000.00, 0.00, 32000.00, 1, '2026-07-30', 32000.00),  -- ingreso 5034 area 5 prescribe 2 PAGADA
	(6170, 5034, 20364225, NULL, NULL, 'PACIENTE', '2026-05-08', '2026-06-07', 12000.00, 0.00, 12000.00, 1, '2026-08-06', 12000.00),  -- ingreso 5034 area 5 practica 6 PAGADA
	(6171, 5035, 20364235, NULL, NULL, 'PACIENTE', '2026-05-09', '2026-06-08', 8000.00, 0.00, 8000.00, 3, NULL, NULL),  -- ingreso 5035 area 8 realiza 7 VENCIDA
	(6172, 5035, 20364235, NULL, NULL, 'PACIENTE', '2026-05-09', '2026-06-08', 38000.00, 0.00, 38000.00, 1, '2026-05-20', 38000.00),  -- ingreso 5035 area 8 prescribe 7 PAGADA
	(6173, 5035, 20364235, NULL, NULL, 'PACIENTE', '2026-05-10', '2026-06-09', 7500.00, 0.00, 7500.00, 1, '2026-05-28', 7500.00),  -- ingreso 5035 area 8 realiza 14 PAGADA
	(6174, 5035, 20364235, NULL, NULL, 'PACIENTE', '2026-05-10', '2026-06-09', 38000.00, 0.00, 38000.00, 1, '2026-06-04', 26600.00),  -- ingreso 5035 area 8 prescribe 7 PAGADA
	(6175, 5035, 20364235, NULL, NULL, 'PACIENTE', '2026-05-10', '2026-06-09', 19000.00, 0.00, 19000.00, 1, '2026-06-11', 19000.00),  -- ingreso 5035 area 8 practica 15 PAGADA
	(6176, 5036, 20364204, 29, 6, 'ASEGURADORA', '2026-06-01', '2026-07-01', 9000.00, 9000.00, 0.00, 3, NULL, NULL),  -- ingreso 5036 area 2 realiza 17 VENCIDA
	(6177, 5036, 20364204, 29, 6, 'ASEGURADORA', '2026-06-01', '2026-07-01', 32000.00, 30000.00, 2000.00, 1, '2026-07-10', 32000.00),  -- ingreso 5036 area 2 prescribe 2 PAGADA
	(6178, 5036, 20364204, 29, 6, 'ASEGURADORA', '2026-06-02', '2026-07-02', 6000.00, 6000.00, 0.00, 1, '2026-07-18', 6000.00),  -- ingreso 5036 area 2 realiza 22 PAGADA
	(6179, 5036, 20364204, 29, 6, 'ASEGURADORA', '2026-06-02', '2026-07-02', 32000.00, 30000.00, 2000.00, 1, '2026-07-25', 32000.00),  -- ingreso 5036 area 2 prescribe 2 PAGADA
	(6180, 5036, 20364204, NULL, NULL, 'PACIENTE', '2026-06-02', '2026-07-02', 36000.00, 0.00, 36000.00, 1, '2026-08-01', 14400.00),  -- ingreso 5036 area 2 practica 3 PAGADA
	(6181, 5037, 20364211, NULL, NULL, 'PACIENTE', '2026-06-03', '2026-07-03', 4500.00, 0.00, 4500.00, 3, NULL, NULL),  -- ingreso 5037 area 3 realiza 4 VENCIDA
	(6182, 5037, 20364211, NULL, NULL, 'PACIENTE', '2026-06-03', '2026-07-03', 12000.00, 0.00, 12000.00, 1, '2026-08-09', 12000.00),  -- ingreso 5037 area 3 prescribe 5 PAGADA
	(6183, 5037, 20364211, NULL, NULL, 'PACIENTE', '2026-06-04', '2026-07-04', 9500.00, 0.00, 9500.00, 1, '2026-08-17', 9500.00),  -- ingreso 5037 area 3 realiza 21 PAGADA
	(6184, 5037, 20364211, NULL, NULL, 'PACIENTE', '2026-06-04', '2026-07-04', 32000.00, 0.00, 32000.00, 1, '2026-08-24', 32000.00),  -- ingreso 5037 area 3 prescribe 2 PAGADA
	(6185, 5037, 20364211, NULL, NULL, 'PACIENTE', '2026-06-04', '2026-07-04', 6500.00, 0.00, 6500.00, 1, '2026-08-31', 6500.00),  -- ingreso 5037 area 3 practica 5 PAGADA
	(6186, 5038, 20364218, 18, 4, 'ASEGURADORA', '2026-06-05', '2026-07-05', 4000.00, 4000.00, 0.00, 3, NULL, NULL),  -- ingreso 5038 area 4 realiza 10 VENCIDA
	(6187, 5038, 20364218, NULL, NULL, 'PACIENTE', '2026-06-05', '2026-07-05', 21000.00, 0.00, 21000.00, 1, '2026-06-14', 13650.00),  -- ingreso 5038 area 4 prescribe 11 PAGADA
	(6188, 5038, 20364218, 18, 4, 'ASEGURADORA', '2026-06-06', '2026-07-06', 7000.00, 7000.00, 0.00, 1, '2026-06-22', 7000.00),  -- ingreso 5038 area 4 realiza 2 PAGADA
	(6189, 5038, 20364218, NULL, NULL, 'PACIENTE', '2026-06-06', '2026-07-06', 26000.00, 0.00, 26000.00, 1, '2026-06-29', 26000.00),  -- ingreso 5038 area 4 prescribe 3 PAGADA
	(6190, 5038, 20364218, 18, 4, 'ASEGURADORA', '2026-06-06', '2026-07-06', 15000.00, 15000.00, 0.00, 1, '2026-07-06', 15000.00),  -- ingreso 5038 area 4 practica 12 PAGADA
	(6191, 5039, 20364226, 26, 5, 'ASEGURADORA', '2026-06-07', '2026-07-07', 5500.00, 5500.00, 0.00, 3, NULL, NULL),  -- ingreso 5039 area 5 realiza 5 VENCIDA
	(6192, 5039, 20364226, 26, 5, 'ASEGURADORA', '2026-06-07', '2026-07-07', 20000.00, 20000.00, 0.00, 1, '2026-07-14', 20000.00),  -- ingreso 5039 area 5 prescribe 6 PAGADA
	(6193, 5039, 20364226, 26, 5, 'ASEGURADORA', '2026-06-08', '2026-07-08', 9000.00, 9000.00, 0.00, 1, '2026-07-22', 8100.00),  -- ingreso 5039 area 5 realiza 12 PAGADA
	(6194, 5039, 20364226, 26, 5, 'ASEGURADORA', '2026-06-08', '2026-07-08', 32000.00, 20000.00, 12000.00, 1, '2026-07-29', 32000.00),  -- ingreso 5039 area 5 prescribe 2 PAGADA
	(6195, 5039, 20364226, 34, 1, 'ASEGURADORA', '2026-06-08', '2026-07-08', 12000.00, 12000.00, 0.00, 1, '2026-08-05', 12000.00),  -- ingreso 5039 area 5 practica 6 PAGADA
	(6196, 5040, 20364236, 41, 7, 'ASEGURADORA', '2026-06-09', '2026-07-09', 7500.00, 7500.00, 0.00, 3, NULL, NULL),  -- ingreso 5040 area 8 realiza 14 VENCIDA
	(6197, 5040, 20364236, 41, 7, 'ASEGURADORA', '2026-06-09', '2026-07-09', 38000.00, 38000.00, 0.00, 1, '2026-08-13', 38000.00),  -- ingreso 5040 area 8 prescribe 7 PAGADA
	(6198, 5040, 20364236, 41, 7, 'ASEGURADORA', '2026-06-10', '2026-07-10', 8000.00, 8000.00, 0.00, 1, '2026-08-21', 8000.00),  -- ingreso 5040 area 8 realiza 7 PAGADA
	(6199, 5040, 20364236, 41, 7, 'ASEGURADORA', '2026-06-10', '2026-07-10', 38000.00, 38000.00, 0.00, 1, '2026-08-28', 22800.00),  -- ingreso 5040 area 8 prescribe 7 PAGADA
	(6200, 5040, 20364236, NULL, NULL, 'PACIENTE', '2026-06-10', '2026-07-10', 19000.00, 0.00, 19000.00, 1, '2026-09-04', 19000.00),  -- ingreso 5040 area 8 practica 15 PAGADA
	(6201, 5041, 20364205, NULL, NULL, 'PACIENTE', '2026-07-01', '2026-07-31', 6000.00, 0.00, 6000.00, 3, NULL, NULL),  -- ingreso 5041 area 1 realiza 1 VENCIDA
	(6202, 5041, 20364205, 5, 5, 'ASEGURADORA', '2026-07-01', '2026-07-31', 18000.00, 18000.00, 0.00, 1, '2026-07-08', 18000.00),  -- ingreso 5041 area 1 prescribe 1 PAGADA
	(6203, 5041, 20364205, NULL, NULL, 'PACIENTE', '2026-07-02', '2026-08-01', 8500.00, 0.00, 8500.00, 1, '2026-07-16', 8500.00),  -- ingreso 5041 area 1 realiza 20 PAGADA
	(6204, 5041, 20364205, 5, 5, 'ASEGURADORA', '2026-07-02', '2026-08-01', 18000.00, 18000.00, 0.00, 1, '2026-07-23', 18000.00),  -- ingreso 5041 area 1 prescribe 1 PAGADA
	(6205, 5041, 20364205, 5, 5, 'ASEGURADORA', '2026-07-02', '2026-08-01', 41000.00, 41000.00, 0.00, 1, '2026-07-30', 34850.00),  -- ingreso 5041 area 1 practica 11 PAGADA
	(6206, 5042, 20364212, 12, 5, 'ASEGURADORA', '2026-07-03', '2026-08-02', 7000.00, 7000.00, 0.00, 3, NULL, NULL),  -- ingreso 5042 area 4 realiza 2 VENCIDA
	(6207, 5042, 20364212, 12, 5, 'ASEGURADORA', '2026-07-03', '2026-08-02', 26000.00, 26000.00, 0.00, 1, '2026-08-07', 26000.00),  -- ingreso 5042 area 4 prescribe 3 PAGADA
	(6208, 5042, 20364212, 12, 5, 'ASEGURADORA', '2026-07-04', '2026-08-03', 4000.00, 4000.00, 0.00, 1, '2026-08-15', 4000.00),  -- ingreso 5042 area 4 realiza 10 PAGADA
	(6209, 5042, 20364212, 12, 5, 'ASEGURADORA', '2026-07-04', '2026-08-03', 21000.00, 21000.00, 0.00, 1, '2026-08-22', 21000.00),  -- ingreso 5042 area 4 prescribe 11 PAGADA
	(6210, 5042, 20364212, 12, 5, 'ASEGURADORA', '2026-07-04', '2026-08-03', 15500.00, 15500.00, 0.00, 1, '2026-08-29', 15500.00),  -- ingreso 5042 area 4 practica 12 PAGADA
	(6211, 5043, 20364218, 18, 4, 'ASEGURADORA', '2026-07-05', '2026-08-04', 4000.00, 4000.00, 0.00, 3, NULL, NULL),  -- ingreso 5043 area 4 realiza 10 VENCIDA
	(6212, 5043, 20364218, NULL, NULL, 'PACIENTE', '2026-07-05', '2026-08-04', 21000.00, 0.00, 21000.00, 1, '2026-09-06', 11550.00),  -- ingreso 5043 area 4 prescribe 11 PAGADA
	(6213, 5043, 20364218, 18, 4, 'ASEGURADORA', '2026-07-06', '2026-08-05', 7000.00, 7000.00, 0.00, 1, '2026-09-14', 7000.00),  -- ingreso 5043 area 4 realiza 2 PAGADA
	(6214, 5043, 20364218, NULL, NULL, 'PACIENTE', '2026-07-06', '2026-08-05', 26000.00, 0.00, 26000.00, 1, '2026-09-21', 26000.00),  -- ingreso 5043 area 4 prescribe 3 PAGADA
	(6215, 5043, 20364218, 18, 4, 'ASEGURADORA', '2026-07-06', '2026-08-05', 16000.00, 16000.00, 0.00, 1, '2026-09-28', 16000.00),  -- ingreso 5043 area 4 practica 12 PAGADA
	(6216, 5044, 20364227, NULL, NULL, 'PACIENTE', '2026-07-07', '2026-08-06', 5000.00, 0.00, 5000.00, 3, NULL, NULL),  -- ingreso 5044 area 7 realiza 3 VENCIDA
	(6217, 5044, 20364227, NULL, NULL, 'PACIENTE', '2026-07-07', '2026-08-06', 24000.00, 0.00, 24000.00, 1, '2026-07-12', 24000.00),  -- ingreso 5044 area 7 prescribe 4 PAGADA
	(6218, 5044, 20364227, NULL, NULL, 'PACIENTE', '2026-07-08', '2026-08-07', 3500.00, 0.00, 3500.00, 1, '2026-07-20', 2800.00),  -- ingreso 5044 area 7 realiza 11 PAGADA
	(6219, 5044, 20364227, NULL, NULL, 'PACIENTE', '2026-07-08', '2026-08-07', 9000.00, 0.00, 9000.00, 1, '2026-07-27', 9000.00),  -- ingreso 5044 area 7 prescribe 10 PAGADA
	(6220, 5044, 20364227, NULL, NULL, 'PACIENTE', '2026-07-08', '2026-08-07', 3500.00, 0.00, 3500.00, 1, '2026-08-03', 3500.00),  -- ingreso 5044 area 7 practica 14 PAGADA
	(6221, 5045, 20364237, 42, 1, 'ASEGURADORA', '2026-07-09', '2026-08-08', 15000.00, 15000.00, 0.00, 3, NULL, NULL),  -- ingreso 5045 area 9 realiza 18 VENCIDA
	(6222, 5045, 20364237, 42, 1, 'ASEGURADORA', '2026-07-09', '2026-08-08', 78000.00, 78000.00, 0.00, 1, '2026-08-11', 78000.00),  -- ingreso 5045 area 9 prescribe 9 PAGADA
	(6223, 5045, 20364237, 42, 1, 'ASEGURADORA', '2026-07-10', '2026-08-09', 14000.00, 14000.00, 0.00, 1, '2026-08-19', 14000.00),  -- ingreso 5045 area 9 realiza 19 PAGADA
	(6224, 5045, 20364237, 42, 1, 'ASEGURADORA', '2026-07-10', '2026-08-09', 78000.00, 78000.00, 0.00, 1, '2026-08-26', 39000.00),  -- ingreso 5045 area 9 prescribe 9 PAGADA
	(6225, 5045, 20364237, 42, 1, 'ASEGURADORA', '2026-07-10', '2026-08-09', 56000.00, 56000.00, 0.00, 1, '2026-09-02', 56000.00),  -- ingreso 5045 area 9 practica 8 PAGADA
	(6226, 5046, 20364206, 6, 6, 'ASEGURADORA', '2026-08-01', '2026-08-31', 9000.00, 9000.00, 0.00, 2, NULL, NULL),  -- ingreso 5046 area 2 realiza 17 PENDIENTE
	(6227, 5046, 20364206, NULL, NULL, 'PACIENTE', '2026-08-01', '2026-08-31', 32000.00, 0.00, 32000.00, 2, NULL, NULL),  -- ingreso 5046 area 2 prescribe 2 PENDIENTE
	(6228, 5046, 20364206, 6, 6, 'ASEGURADORA', '2026-08-02', '2026-09-01', 6000.00, 6000.00, 0.00, 2, NULL, NULL),  -- ingreso 5046 area 2 realiza 22 PENDIENTE
	(6229, 5046, 20364206, NULL, NULL, 'PACIENTE', '2026-08-02', '2026-09-01', 32000.00, 0.00, 32000.00, 2, NULL, NULL),  -- ingreso 5046 area 2 prescribe 2 PENDIENTE
	(6230, 5046, 20364206, 6, 6, 'ASEGURADORA', '2026-08-02', '2026-09-01', 36000.00, 36000.00, 0.00, 2, NULL, NULL),  -- ingreso 5046 area 2 practica 3 PENDIENTE
	(6231, 5047, 20364212, 12, 5, 'ASEGURADORA', '2026-08-03', '2026-09-02', 7000.00, 7000.00, 0.00, 2, NULL, NULL),  -- ingreso 5047 area 4 realiza 2 PENDIENTE
	(6232, 5047, 20364212, 12, 5, 'ASEGURADORA', '2026-08-03', '2026-09-02', 26000.00, 26000.00, 0.00, 2, NULL, NULL),  -- ingreso 5047 area 4 prescribe 3 PENDIENTE
	(6233, 5047, 20364212, 12, 5, 'ASEGURADORA', '2026-08-04', '2026-09-03', 4000.00, 4000.00, 0.00, 2, NULL, NULL),  -- ingreso 5047 area 4 realiza 10 PENDIENTE
	(6234, 5047, 20364212, 12, 5, 'ASEGURADORA', '2026-08-04', '2026-09-03', 21000.00, 21000.00, 0.00, 2, NULL, NULL),  -- ingreso 5047 area 4 prescribe 11 PENDIENTE
	(6235, 5047, 20364212, 12, 5, 'ASEGURADORA', '2026-08-04', '2026-09-03', 15000.00, 15000.00, 0.00, 2, NULL, NULL),  -- ingreso 5047 area 4 practica 12 PENDIENTE
	(6236, 5048, 20364219, NULL, NULL, 'PACIENTE', '2026-08-05', '2026-09-04', 14000.00, 0.00, 14000.00, 2, NULL, NULL),  -- ingreso 5048 area 9 realiza 19 PENDIENTE
	(6237, 5048, 20364219, NULL, NULL, 'PACIENTE', '2026-08-05', '2026-09-04', 78000.00, 0.00, 78000.00, 2, NULL, NULL),  -- ingreso 5048 area 9 prescribe 9 PENDIENTE
	(6238, 5048, 20364219, NULL, NULL, 'PACIENTE', '2026-08-06', '2026-09-05', 15000.00, 0.00, 15000.00, 2, NULL, NULL),  -- ingreso 5048 area 9 realiza 18 PENDIENTE
	(6239, 5048, 20364219, NULL, NULL, 'PACIENTE', '2026-08-06', '2026-09-05', 78000.00, 0.00, 78000.00, 2, NULL, NULL),  -- ingreso 5048 area 9 prescribe 9 PENDIENTE
	(6240, 5048, 20364219, NULL, NULL, 'PACIENTE', '2026-08-06', '2026-09-05', 56000.00, 0.00, 56000.00, 2, NULL, NULL),  -- ingreso 5048 area 9 practica 8 PENDIENTE
	(6241, 5049, 20364228, 35, 1, 'ASEGURADORA', '2026-08-07', '2026-09-06', 6500.00, 6500.00, 0.00, 2, NULL, NULL),  -- ingreso 5049 area 6 realiza 6 PENDIENTE
	(6242, 5049, 20364228, 35, 1, 'ASEGURADORA', '2026-08-07', '2026-09-06', 42000.00, 30000.00, 12000.00, 2, NULL, NULL),  -- ingreso 5049 area 6 prescribe 12 PENDIENTE
	(6243, 5049, 20364228, 35, 1, 'ASEGURADORA', '2026-08-08', '2026-09-07', 11000.00, 11000.00, 0.00, 2, NULL, NULL),  -- ingreso 5049 area 6 realiza 13 PENDIENTE
	(6244, 5049, 20364228, 35, 1, 'ASEGURADORA', '2026-08-08', '2026-09-07', 42000.00, 30000.00, 12000.00, 2, NULL, NULL),  -- ingreso 5049 area 6 prescribe 12 PENDIENTE
	(6245, 5049, 20364228, NULL, NULL, 'PACIENTE', '2026-08-08', '2026-09-07', 10000.00, 0.00, 10000.00, 2, NULL, NULL),  -- ingreso 5049 area 6 practica 13 PENDIENTE
	(6246, 5050, 20364238, NULL, NULL, 'PACIENTE', '2026-08-09', '2026-09-08', 5000.00, 0.00, 5000.00, 2, NULL, NULL),  -- ingreso 5050 area 7 realiza 3 PENDIENTE
	(6247, 5050, 20364238, NULL, NULL, 'PACIENTE', '2026-08-09', '2026-09-08', 24000.00, 0.00, 24000.00, 2, NULL, NULL),  -- ingreso 5050 area 7 prescribe 4 PENDIENTE
	(6248, 5050, 20364238, NULL, NULL, 'PACIENTE', '2026-08-10', '2026-09-09', 3500.00, 0.00, 3500.00, 2, NULL, NULL),  -- ingreso 5050 area 7 realiza 11 PENDIENTE
	(6249, 5050, 20364238, NULL, NULL, 'PACIENTE', '2026-08-10', '2026-09-09', 9000.00, 0.00, 9000.00, 2, NULL, NULL),  -- ingreso 5050 area 7 prescribe 10 PENDIENTE
	(6250, 5050, 20364238, NULL, NULL, 'PACIENTE', '2026-08-10', '2026-09-09', 4500.00, 0.00, 4500.00, 2, NULL, NULL),  -- ingreso 5050 area 7 practica 14 PENDIENTE
	(6251, 5051, 20364206, 6, 6, 'ASEGURADORA', '2026-09-01', '2026-10-01', 9000.00, 9000.00, 0.00, 2, NULL, NULL),  -- ingreso 5051 area 2 realiza 17 PENDIENTE
	(6252, 5051, 20364206, NULL, NULL, 'PACIENTE', '2026-09-01', '2026-10-01', 32000.00, 0.00, 32000.00, 2, NULL, NULL),  -- ingreso 5051 area 2 prescribe 2 PENDIENTE
	(6253, 5051, 20364206, 6, 6, 'ASEGURADORA', '2026-09-02', '2026-10-02', 6000.00, 6000.00, 0.00, 2, NULL, NULL),  -- ingreso 5051 area 2 realiza 22 PENDIENTE
	(6254, 5051, 20364206, NULL, NULL, 'PACIENTE', '2026-09-02', '2026-10-02', 32000.00, 0.00, 32000.00, 2, NULL, NULL),  -- ingreso 5051 area 2 prescribe 2 PENDIENTE
	(6255, 5051, 20364206, 6, 6, 'ASEGURADORA', '2026-09-02', '2026-10-02', 35500.00, 35500.00, 0.00, 2, NULL, NULL),  -- ingreso 5051 area 2 practica 3 PENDIENTE
	(6256, 5052, 20364213, 13, 6, 'ASEGURADORA', '2026-09-03', '2026-10-03', 6000.00, 6000.00, 0.00, 2, NULL, NULL),  -- ingreso 5052 area 1 realiza 1 PENDIENTE
	(6257, 5052, 20364213, 31, 4, 'ASEGURADORA', '2026-09-03', '2026-10-03', 18000.00, 18000.00, 0.00, 2, NULL, NULL),  -- ingreso 5052 area 1 prescribe 1 PENDIENTE
	(6258, 5052, 20364213, 13, 6, 'ASEGURADORA', '2026-09-04', '2026-10-04', 8500.00, 8500.00, 0.00, 2, NULL, NULL),  -- ingreso 5052 area 1 realiza 20 PENDIENTE
	(6259, 5052, 20364213, 31, 4, 'ASEGURADORA', '2026-09-04', '2026-10-04', 18000.00, 18000.00, 0.00, 2, NULL, NULL),  -- ingreso 5052 area 1 prescribe 1 PENDIENTE
	(6260, 5052, 20364213, 13, 6, 'ASEGURADORA', '2026-09-04', '2026-10-04', 40000.00, 10000.00, 30000.00, 2, NULL, NULL),  -- ingreso 5052 area 1 practica 11 PENDIENTE
	(6261, 5053, 20364220, 33, 2, 'ASEGURADORA', '2026-09-05', '2026-10-05', 15000.00, 15000.00, 0.00, 2, NULL, NULL),  -- ingreso 5053 area 9 realiza 15 PENDIENTE
	(6262, 5053, 20364220, 33, 2, 'ASEGURADORA', '2026-09-05', '2026-10-05', 78000.00, 50000.00, 28000.00, 2, NULL, NULL),  -- ingreso 5053 area 9 prescribe 9 PENDIENTE
	(6263, 5053, 20364220, 33, 2, 'ASEGURADORA', '2026-09-06', '2026-10-06', 14000.00, 14000.00, 0.00, 2, NULL, NULL),  -- ingreso 5053 area 9 realiza 19 PENDIENTE
	(6264, 5053, 20364220, 33, 2, 'ASEGURADORA', '2026-09-06', '2026-10-06', 78000.00, 50000.00, 28000.00, 2, NULL, NULL),  -- ingreso 5053 area 9 prescribe 9 PENDIENTE
	(6265, 5053, 20364220, 20, 6, 'ASEGURADORA', '2026-09-06', '2026-10-06', 56000.00, 20000.00, 36000.00, 2, NULL, NULL),  -- ingreso 5053 area 9 practica 8 PENDIENTE
	(6266, 5054, 20364229, 36, 2, 'ASEGURADORA', '2026-09-07', '2026-10-07', 11000.00, 11000.00, 0.00, 2, NULL, NULL),  -- ingreso 5054 area 6 realiza 13 PENDIENTE
	(6267, 5054, 20364229, 36, 2, 'ASEGURADORA', '2026-09-07', '2026-10-07', 42000.00, 42000.00, 0.00, 2, NULL, NULL),  -- ingreso 5054 area 6 prescribe 12 PENDIENTE
	(6268, 5054, 20364229, 36, 2, 'ASEGURADORA', '2026-09-08', '2026-10-08', 6500.00, 6500.00, 0.00, 2, NULL, NULL),  -- ingreso 5054 area 6 realiza 6 PENDIENTE
	(6269, 5054, 20364229, 36, 2, 'ASEGURADORA', '2026-09-08', '2026-10-08', 42000.00, 42000.00, 0.00, 2, NULL, NULL),  -- ingreso 5054 area 6 prescribe 12 PENDIENTE
	(6270, 5054, 20364229, 36, 2, 'ASEGURADORA', '2026-09-08', '2026-10-08', 10000.00, 10000.00, 0.00, 2, NULL, NULL),  -- ingreso 5054 area 6 practica 13 PENDIENTE
	(6271, 5055, 20364239, NULL, NULL, 'PACIENTE', '2026-09-09', '2026-10-09', 7500.00, 0.00, 7500.00, 2, NULL, NULL),  -- ingreso 5055 area 8 realiza 14 PENDIENTE
	(6272, 5055, 20364239, NULL, NULL, 'PACIENTE', '2026-09-09', '2026-10-09', 38000.00, 0.00, 38000.00, 2, NULL, NULL),  -- ingreso 5055 area 8 prescribe 7 PENDIENTE
	(6273, 5055, 20364239, NULL, NULL, 'PACIENTE', '2026-09-10', '2026-10-10', 8000.00, 0.00, 8000.00, 2, NULL, NULL),  -- ingreso 5055 area 8 realiza 7 PENDIENTE
	(6274, 5055, 20364239, NULL, NULL, 'PACIENTE', '2026-09-10', '2026-10-10', 38000.00, 0.00, 38000.00, 2, NULL, NULL),  -- ingreso 5055 area 8 prescribe 7 PENDIENTE
	(6275, 5055, 20364239, NULL, NULL, 'PACIENTE', '2026-09-10', '2026-10-10', 19000.00, 0.00, 19000.00, 2, NULL, NULL),  -- ingreso 5055 area 8 practica 15 PENDIENTE
	(6276, 5056, 20364207, NULL, NULL, 'PACIENTE', '2026-10-05', '2026-11-04', 4500.00, 0.00, 4500.00, 2, NULL, NULL),  -- ingreso 5056 area 3 realiza 4 PENDIENTE
	(6277, 5056, 20364207, 30, 5, 'ASEGURADORA', '2026-10-05', '2026-11-04', 12000.00, 12000.00, 0.00, 2, NULL, NULL),  -- ingreso 5056 area 3 prescribe 5 PENDIENTE
	(6278, 5056, 20364207, NULL, NULL, 'PACIENTE', '2026-10-06', '2026-11-05', 9500.00, 0.00, 9500.00, 2, NULL, NULL),  -- ingreso 5056 area 3 realiza 21 PENDIENTE
	(6279, 5056, 20364207, 30, 5, 'ASEGURADORA', '2026-10-06', '2026-11-05', 32000.00, 20000.00, 12000.00, 2, NULL, NULL),  -- ingreso 5056 area 3 prescribe 2 PENDIENTE
	(6280, 5056, 20364207, 30, 5, 'ASEGURADORA', '2026-10-06', '2026-11-05', 6500.00, 6500.00, 0.00, 2, NULL, NULL),  -- ingreso 5056 area 3 practica 5 PENDIENTE
	(6281, 5057, 20364214, 14, 7, 'ASEGURADORA', '2026-10-22', '2026-11-21', 8000.00, 8000.00, 0.00, 2, NULL, NULL),  -- ingreso 5057 area 8 realiza 7 PENDIENTE
	(6282, 5057, 20364214, 14, 7, 'ASEGURADORA', '2026-10-22', '2026-11-21', 38000.00, 20000.00, 18000.00, 2, NULL, NULL),  -- ingreso 5057 area 8 prescribe 7 PENDIENTE
	(6283, 5057, 20364214, 14, 7, 'ASEGURADORA', '2026-10-23', '2026-11-22', 7500.00, 7500.00, 0.00, 2, NULL, NULL),  -- ingreso 5057 area 8 realiza 14 PENDIENTE
	(6284, 5057, 20364214, 14, 7, 'ASEGURADORA', '2026-10-23', '2026-11-22', 38000.00, 20000.00, 18000.00, 2, NULL, NULL),  -- ingreso 5057 area 8 prescribe 7 PENDIENTE
	(6285, 5057, 20364214, 14, 7, 'ASEGURADORA', '2026-10-23', '2026-11-22', 18000.00, 18000.00, 0.00, 2, NULL, NULL),  -- ingreso 5057 area 8 practica 15 PENDIENTE
	(6286, 5058, 20364220, 33, 2, 'ASEGURADORA', '2026-10-24', '2026-11-23', 15000.00, 15000.00, 0.00, 2, NULL, NULL),  -- ingreso 5058 area 9 realiza 15 PENDIENTE
	(6287, 5058, 20364220, 33, 2, 'ASEGURADORA', '2026-10-24', '2026-11-23', 78000.00, 50000.00, 28000.00, 2, NULL, NULL),  -- ingreso 5058 area 9 prescribe 9 PENDIENTE
	(6288, 5058, 20364220, 33, 2, 'ASEGURADORA', '2026-10-25', '2026-11-24', 14000.00, 14000.00, 0.00, 2, NULL, NULL),  -- ingreso 5058 area 9 realiza 19 PENDIENTE
	(6289, 5058, 20364220, 33, 2, 'ASEGURADORA', '2026-10-25', '2026-11-24', 78000.00, 50000.00, 28000.00, 2, NULL, NULL),  -- ingreso 5058 area 9 prescribe 9 PENDIENTE
	(6290, 5058, 20364220, 20, 6, 'ASEGURADORA', '2026-10-25', '2026-11-24', 55500.00, 20000.00, 35500.00, 2, NULL, NULL),  -- ingreso 5058 area 9 practica 8 PENDIENTE
	(6291, 5059, 20364230, 37, 3, 'ASEGURADORA', '2026-10-26', '2026-11-25', 5000.00, 5000.00, 0.00, 2, NULL, NULL),  -- ingreso 5059 area 7 realiza 3 PENDIENTE
	(6292, 5059, 20364230, 37, 3, 'ASEGURADORA', '2026-10-26', '2026-11-25', 24000.00, 24000.00, 0.00, 2, NULL, NULL),  -- ingreso 5059 area 7 prescribe 4 PENDIENTE
	(6293, 5059, 20364230, 37, 3, 'ASEGURADORA', '2026-10-27', '2026-11-26', 3500.00, 3500.00, 0.00, 2, NULL, NULL),  -- ingreso 5059 area 7 realiza 11 PENDIENTE
	(6294, 5059, 20364230, 37, 3, 'ASEGURADORA', '2026-10-27', '2026-11-26', 9000.00, 9000.00, 0.00, 2, NULL, NULL),  -- ingreso 5059 area 7 prescribe 10 PENDIENTE
	(6295, 5059, 20364230, NULL, NULL, 'PACIENTE', '2026-10-27', '2026-11-26', 3500.00, 0.00, 3500.00, 2, NULL, NULL),  -- ingreso 5059 area 7 practica 14 PENDIENTE
	(6296, 5060, 20364240, NULL, NULL, 'PACIENTE', '2026-10-28', '2026-11-27', 3500.00, 0.00, 3500.00, 2, NULL, NULL),  -- ingreso 5060 area 7 realiza 11 PENDIENTE
	(6297, 5060, 20364240, NULL, NULL, 'PACIENTE', '2026-10-28', '2026-11-27', 9000.00, 0.00, 9000.00, 2, NULL, NULL),  -- ingreso 5060 area 7 prescribe 10 PENDIENTE
	(6298, 5060, 20364240, NULL, NULL, 'PACIENTE', '2026-10-29', '2026-11-28', 5000.00, 0.00, 5000.00, 2, NULL, NULL),  -- ingreso 5060 area 7 realiza 3 PENDIENTE
	(6299, 5060, 20364240, NULL, NULL, 'PACIENTE', '2026-10-29', '2026-11-28', 24000.00, 0.00, 24000.00, 2, NULL, NULL),  -- ingreso 5060 area 7 prescribe 4 PENDIENTE
	(6300, 5060, 20364240, NULL, NULL, 'PACIENTE', '2026-10-29', '2026-11-28', 4500.00, 0.00, 4500.00, 2, NULL, NULL);  -- ingreso 5060 area 7 practica 14 PENDIENTE

-- ============================================================================
-- Detalle de factura (un servicio por linea)
-- ============================================================================
INSERT INTO FACTURA_DETALLE (ID_DETALLE, ID_FACTURA, ID_TIPO_SERVICIO, ID_REALIZA, ID_PRESCRIPCION, ID_PRACTICA, F_SERVICIO, MONTO) VALUES
	(9001, 6001, 1, (SELECT ID_REALIZA FROM REALIZA WHERE CI_MEDICO = 10000001 AND CI_PAC = 20364201 AND ID_DIAGN = 1 AND NUMBER_INGRESO = 5001 AND F_ELABORACION = '2025-11-01'), NULL, NULL, '2025-11-01', 6000.00),
	(9002, 6002, 2, NULL, (SELECT ID_PRESCRIPCION FROM PRESCRIBE WHERE CI_MEDICO = 10000001 AND CI_PAC = 20364201 AND ID_TRATAMIENTO = 1 AND NUMBER_INGRESO = 5001 AND F_ELABORACION = '2025-11-01'), NULL, '2025-11-01', 18000.00),
	(9003, 6003, 1, (SELECT ID_REALIZA FROM REALIZA WHERE CI_MEDICO = 10000001 AND CI_PAC = 20364201 AND ID_DIAGN = 20 AND NUMBER_INGRESO = 5001 AND F_ELABORACION = '2025-11-02'), NULL, NULL, '2025-11-02', 8500.00),
	(9004, 6004, 2, NULL, (SELECT ID_PRESCRIPCION FROM PRESCRIBE WHERE CI_MEDICO = 10000001 AND CI_PAC = 20364201 AND ID_TRATAMIENTO = 1 AND NUMBER_INGRESO = 5001 AND F_ELABORACION = '2025-11-02'), NULL, '2025-11-02', 18000.00),
	(9005, 6005, 3, NULL, NULL, (SELECT ID_PRACTICA FROM PRACTICA WHERE CI_MEDICO = 10000001 AND CI_PAC = 20364201 AND ID_INTERVENCION = 11 AND CI_PERSONAL_SANITARIO = 15000001 AND F = '2025-11-02'), '2025-11-02', 40000.00),
	(9006, 6006, 1, (SELECT ID_REALIZA FROM REALIZA WHERE CI_MEDICO = 10000002 AND CI_PAC = 20364208 AND ID_DIAGN = 17 AND NUMBER_INGRESO = 5002 AND F_ELABORACION = '2025-11-03'), NULL, NULL, '2025-11-03', 9000.00),
	(9007, 6007, 2, NULL, (SELECT ID_PRESCRIPCION FROM PRESCRIBE WHERE CI_MEDICO = 10000002 AND CI_PAC = 20364208 AND ID_TRATAMIENTO = 2 AND NUMBER_INGRESO = 5002 AND F_ELABORACION = '2025-11-03'), NULL, '2025-11-03', 32000.00),
	(9008, 6008, 1, (SELECT ID_REALIZA FROM REALIZA WHERE CI_MEDICO = 10000002 AND CI_PAC = 20364208 AND ID_DIAGN = 22 AND NUMBER_INGRESO = 5002 AND F_ELABORACION = '2025-11-04'), NULL, NULL, '2025-11-04', 6000.00),
	(9009, 6009, 2, NULL, (SELECT ID_PRESCRIPCION FROM PRESCRIBE WHERE CI_MEDICO = 10000002 AND CI_PAC = 20364208 AND ID_TRATAMIENTO = 2 AND NUMBER_INGRESO = 5002 AND F_ELABORACION = '2025-11-04'), NULL, '2025-11-04', 32000.00),
	(9010, 6010, 3, NULL, NULL, (SELECT ID_PRACTICA FROM PRACTICA WHERE CI_MEDICO = 10000002 AND CI_PAC = 20364208 AND ID_INTERVENCION = 3 AND CI_PERSONAL_SANITARIO = 15000003 AND F = '2025-11-04'), '2025-11-04', 36000.00),
	(9011, 6011, 1, (SELECT ID_REALIZA FROM REALIZA WHERE CI_MEDICO = 10000008 AND CI_PAC = 20364214 AND ID_DIAGN = 7 AND NUMBER_INGRESO = 5003 AND F_ELABORACION = '2025-11-05'), NULL, NULL, '2025-11-05', 8000.00),
	(9012, 6012, 2, NULL, (SELECT ID_PRESCRIPCION FROM PRESCRIBE WHERE CI_MEDICO = 10000008 AND CI_PAC = 20364214 AND ID_TRATAMIENTO = 7 AND NUMBER_INGRESO = 5003 AND F_ELABORACION = '2025-11-05'), NULL, '2025-11-05', 38000.00),
	(9013, 6013, 1, (SELECT ID_REALIZA FROM REALIZA WHERE CI_MEDICO = 10000008 AND CI_PAC = 20364214 AND ID_DIAGN = 14 AND NUMBER_INGRESO = 5003 AND F_ELABORACION = '2025-11-06'), NULL, NULL, '2025-11-06', 7500.00),
	(9014, 6014, 2, NULL, (SELECT ID_PRESCRIPCION FROM PRESCRIBE WHERE CI_MEDICO = 10000008 AND CI_PAC = 20364214 AND ID_TRATAMIENTO = 7 AND NUMBER_INGRESO = 5003 AND F_ELABORACION = '2025-11-06'), NULL, '2025-11-06', 38000.00),
	(9015, 6015, 3, NULL, NULL, (SELECT ID_PRACTICA FROM PRACTICA WHERE CI_MEDICO = 10000008 AND CI_PAC = 20364214 AND ID_INTERVENCION = 15 AND CI_PERSONAL_SANITARIO = 15000010 AND F = '2025-11-06'), '2025-11-06', 18000.00),
	(9016, 6016, 1, (SELECT ID_REALIZA FROM REALIZA WHERE CI_MEDICO = 10000010 AND CI_PAC = 20364221 AND ID_DIAGN = 8 AND NUMBER_INGRESO = 5004 AND F_ELABORACION = '2025-11-07'), NULL, NULL, '2025-11-07', 12000.00),
	(9017, 6017, 2, NULL, (SELECT ID_PRESCRIPCION FROM PRESCRIBE WHERE CI_MEDICO = 10000010 AND CI_PAC = 20364221 AND ID_TRATAMIENTO = 8 AND NUMBER_INGRESO = 5004 AND F_ELABORACION = '2025-11-07'), NULL, '2025-11-07', 45000.00),
	(9018, 6018, 1, (SELECT ID_REALIZA FROM REALIZA WHERE CI_MEDICO = 10000010 AND CI_PAC = 20364221 AND ID_DIAGN = 9 AND NUMBER_INGRESO = 5004 AND F_ELABORACION = '2025-11-08'), NULL, NULL, '2025-11-08', 9500.00),
	(9019, 6019, 2, NULL, (SELECT ID_PRESCRIPCION FROM PRESCRIBE WHERE CI_MEDICO = 10000010 AND CI_PAC = 20364221 AND ID_TRATAMIENTO = 2 AND NUMBER_INGRESO = 5004 AND F_ELABORACION = '2025-11-08'), NULL, '2025-11-08', 32000.00),
	(9020, 6020, 3, NULL, NULL, (SELECT ID_PRACTICA FROM PRACTICA WHERE CI_MEDICO = 10000010 AND CI_PAC = 20364221 AND ID_INTERVENCION = 4 AND CI_PERSONAL_SANITARIO = 15000012 AND F = '2025-11-08'), '2025-11-08', 29000.00),
	(9021, 6021, 1, (SELECT ID_REALIZA FROM REALIZA WHERE CI_MEDICO = 10000006 AND CI_PAC = 20364231 AND ID_DIAGN = 13 AND NUMBER_INGRESO = 5005 AND F_ELABORACION = '2025-11-09'), NULL, NULL, '2025-11-09', 11000.00),
	(9022, 6022, 2, NULL, (SELECT ID_PRESCRIPCION FROM PRESCRIBE WHERE CI_MEDICO = 10000006 AND CI_PAC = 20364231 AND ID_TRATAMIENTO = 12 AND NUMBER_INGRESO = 5005 AND F_ELABORACION = '2025-11-09'), NULL, '2025-11-09', 42000.00),
	(9023, 6023, 1, (SELECT ID_REALIZA FROM REALIZA WHERE CI_MEDICO = 10000006 AND CI_PAC = 20364231 AND ID_DIAGN = 6 AND NUMBER_INGRESO = 5005 AND F_ELABORACION = '2025-11-10'), NULL, NULL, '2025-11-10', 6500.00),
	(9024, 6024, 2, NULL, (SELECT ID_PRESCRIPCION FROM PRESCRIBE WHERE CI_MEDICO = 10000006 AND CI_PAC = 20364231 AND ID_TRATAMIENTO = 12 AND NUMBER_INGRESO = 5005 AND F_ELABORACION = '2025-11-10'), NULL, '2025-11-10', 42000.00),
	(9025, 6025, 3, NULL, NULL, (SELECT ID_PRACTICA FROM PRACTICA WHERE CI_MEDICO = 10000006 AND CI_PAC = 20364231 AND ID_INTERVENCION = 13 AND CI_PERSONAL_SANITARIO = 15000008 AND F = '2025-11-10'), '2025-11-10', 10500.00),
	(9026, 6026, 1, (SELECT ID_REALIZA FROM REALIZA WHERE CI_MEDICO = 10000011 AND CI_PAC = 20364201 AND ID_DIAGN = 1 AND NUMBER_INGRESO = 5006 AND F_ELABORACION = '2025-12-01'), NULL, NULL, '2025-12-01', 6000.00),
	(9027, 6027, 2, NULL, (SELECT ID_PRESCRIPCION FROM PRESCRIBE WHERE CI_MEDICO = 10000011 AND CI_PAC = 20364201 AND ID_TRATAMIENTO = 1 AND NUMBER_INGRESO = 5006 AND F_ELABORACION = '2025-12-01'), NULL, '2025-12-01', 18000.00),
	(9028, 6028, 1, (SELECT ID_REALIZA FROM REALIZA WHERE CI_MEDICO = 10000011 AND CI_PAC = 20364201 AND ID_DIAGN = 20 AND NUMBER_INGRESO = 5006 AND F_ELABORACION = '2025-12-02'), NULL, NULL, '2025-12-02', 8500.00),
	(9029, 6029, 2, NULL, (SELECT ID_PRESCRIPCION FROM PRESCRIBE WHERE CI_MEDICO = 10000011 AND CI_PAC = 20364201 AND ID_TRATAMIENTO = 1 AND NUMBER_INGRESO = 5006 AND F_ELABORACION = '2025-12-02'), NULL, '2025-12-02', 18000.00),
	(9030, 6030, 3, NULL, NULL, (SELECT ID_PRACTICA FROM PRACTICA WHERE CI_MEDICO = 10000011 AND CI_PAC = 20364201 AND ID_INTERVENCION = 11 AND CI_PERSONAL_SANITARIO = 15000001 AND F = '2025-12-02'), '2025-12-02', 41000.00),
	(9031, 6031, 1, (SELECT ID_REALIZA FROM REALIZA WHERE CI_MEDICO = 10000002 AND CI_PAC = 20364208 AND ID_DIAGN = 17 AND NUMBER_INGRESO = 5007 AND F_ELABORACION = '2025-12-03'), NULL, NULL, '2025-12-03', 9000.00),
	(9032, 6032, 2, NULL, (SELECT ID_PRESCRIPCION FROM PRESCRIBE WHERE CI_MEDICO = 10000002 AND CI_PAC = 20364208 AND ID_TRATAMIENTO = 2 AND NUMBER_INGRESO = 5007 AND F_ELABORACION = '2025-12-03'), NULL, '2025-12-03', 32000.00),
	(9033, 6033, 1, (SELECT ID_REALIZA FROM REALIZA WHERE CI_MEDICO = 10000002 AND CI_PAC = 20364208 AND ID_DIAGN = 22 AND NUMBER_INGRESO = 5007 AND F_ELABORACION = '2025-12-04'), NULL, NULL, '2025-12-04', 6000.00),
	(9034, 6034, 2, NULL, (SELECT ID_PRESCRIPCION FROM PRESCRIBE WHERE CI_MEDICO = 10000002 AND CI_PAC = 20364208 AND ID_TRATAMIENTO = 2 AND NUMBER_INGRESO = 5007 AND F_ELABORACION = '2025-12-04'), NULL, '2025-12-04', 32000.00),
	(9035, 6035, 3, NULL, NULL, (SELECT ID_PRACTICA FROM PRACTICA WHERE CI_MEDICO = 10000002 AND CI_PAC = 20364208 AND ID_INTERVENCION = 3 AND CI_PERSONAL_SANITARIO = 15000003 AND F = '2025-12-04'), '2025-12-04', 35500.00),
	(9036, 6036, 1, (SELECT ID_REALIZA FROM REALIZA WHERE CI_MEDICO = 10000003 AND CI_PAC = 20364215 AND ID_DIAGN = 4 AND NUMBER_INGRESO = 5008 AND F_ELABORACION = '2025-12-05'), NULL, NULL, '2025-12-05', 4500.00),
	(9037, 6037, 2, NULL, (SELECT ID_PRESCRIPCION FROM PRESCRIBE WHERE CI_MEDICO = 10000003 AND CI_PAC = 20364215 AND ID_TRATAMIENTO = 5 AND NUMBER_INGRESO = 5008 AND F_ELABORACION = '2025-12-05'), NULL, '2025-12-05', 12000.00),
	(9038, 6038, 1, (SELECT ID_REALIZA FROM REALIZA WHERE CI_MEDICO = 10000003 AND CI_PAC = 20364215 AND ID_DIAGN = 21 AND NUMBER_INGRESO = 5008 AND F_ELABORACION = '2025-12-06'), NULL, NULL, '2025-12-06', 9500.00),
	(9039, 6039, 2, NULL, (SELECT ID_PRESCRIPCION FROM PRESCRIBE WHERE CI_MEDICO = 10000003 AND CI_PAC = 20364215 AND ID_TRATAMIENTO = 2 AND NUMBER_INGRESO = 5008 AND F_ELABORACION = '2025-12-06'), NULL, '2025-12-06', 32000.00),
	(9040, 6040, 3, NULL, NULL, (SELECT ID_PRACTICA FROM PRACTICA WHERE CI_MEDICO = 10000003 AND CI_PAC = 20364215 AND ID_INTERVENCION = 5 AND CI_PERSONAL_SANITARIO = 15000005 AND F = '2025-12-06'), '2025-12-06', 6000.00),
	(9041, 6041, 1, (SELECT ID_REALIZA FROM REALIZA WHERE CI_MEDICO = 10000010 AND CI_PAC = 20364222 AND ID_DIAGN = 9 AND NUMBER_INGRESO = 5009 AND F_ELABORACION = '2025-12-07'), NULL, NULL, '2025-12-07', 9500.00),
	(9042, 6042, 2, NULL, (SELECT ID_PRESCRIPCION FROM PRESCRIBE WHERE CI_MEDICO = 10000010 AND CI_PAC = 20364222 AND ID_TRATAMIENTO = 8 AND NUMBER_INGRESO = 5009 AND F_ELABORACION = '2025-12-07'), NULL, '2025-12-07', 45000.00),
	(9043, 6043, 1, (SELECT ID_REALIZA FROM REALIZA WHERE CI_MEDICO = 10000010 AND CI_PAC = 20364222 AND ID_DIAGN = 8 AND NUMBER_INGRESO = 5009 AND F_ELABORACION = '2025-12-08'), NULL, NULL, '2025-12-08', 12000.00),
	(9044, 6044, 2, NULL, (SELECT ID_PRESCRIPCION FROM PRESCRIBE WHERE CI_MEDICO = 10000010 AND CI_PAC = 20364222 AND ID_TRATAMIENTO = 2 AND NUMBER_INGRESO = 5009 AND F_ELABORACION = '2025-12-08'), NULL, '2025-12-08', 32000.00),
	(9045, 6045, 3, NULL, NULL, (SELECT ID_PRACTICA FROM PRACTICA WHERE CI_MEDICO = 10000010 AND CI_PAC = 20364222 AND ID_INTERVENCION = 10 AND CI_PERSONAL_SANITARIO = 15000012 AND F = '2025-12-08'), '2025-12-08', 23000.00),
	(9046, 6046, 1, (SELECT ID_REALIZA FROM REALIZA WHERE CI_MEDICO = 10000006 AND CI_PAC = 20364232 AND ID_DIAGN = 6 AND NUMBER_INGRESO = 5010 AND F_ELABORACION = '2025-12-09'), NULL, NULL, '2025-12-09', 6500.00),
	(9047, 6047, 2, NULL, (SELECT ID_PRESCRIPCION FROM PRESCRIBE WHERE CI_MEDICO = 10000006 AND CI_PAC = 20364232 AND ID_TRATAMIENTO = 12 AND NUMBER_INGRESO = 5010 AND F_ELABORACION = '2025-12-09'), NULL, '2025-12-09', 42000.00),
	(9048, 6048, 1, (SELECT ID_REALIZA FROM REALIZA WHERE CI_MEDICO = 10000006 AND CI_PAC = 20364232 AND ID_DIAGN = 13 AND NUMBER_INGRESO = 5010 AND F_ELABORACION = '2025-12-10'), NULL, NULL, '2025-12-10', 11000.00),
	(9049, 6049, 2, NULL, (SELECT ID_PRESCRIPCION FROM PRESCRIBE WHERE CI_MEDICO = 10000006 AND CI_PAC = 20364232 AND ID_TRATAMIENTO = 12 AND NUMBER_INGRESO = 5010 AND F_ELABORACION = '2025-12-10'), NULL, '2025-12-10', 42000.00),
	(9050, 6050, 3, NULL, NULL, (SELECT ID_PRACTICA FROM PRACTICA WHERE CI_MEDICO = 10000006 AND CI_PAC = 20364232 AND ID_INTERVENCION = 13 AND CI_PERSONAL_SANITARIO = 15000008 AND F = '2025-12-10'), '2025-12-10', 10500.00),
	(9051, 6051, 1, (SELECT ID_REALIZA FROM REALIZA WHERE CI_MEDICO = 10000001 AND CI_PAC = 20364201 AND ID_DIAGN = 1 AND NUMBER_INGRESO = 5011 AND F_ELABORACION = '2026-01-01'), NULL, NULL, '2026-01-01', 6000.00),
	(9052, 6052, 2, NULL, (SELECT ID_PRESCRIPCION FROM PRESCRIBE WHERE CI_MEDICO = 10000001 AND CI_PAC = 20364201 AND ID_TRATAMIENTO = 1 AND NUMBER_INGRESO = 5011 AND F_ELABORACION = '2026-01-01'), NULL, '2026-01-01', 18000.00),
	(9053, 6053, 1, (SELECT ID_REALIZA FROM REALIZA WHERE CI_MEDICO = 10000001 AND CI_PAC = 20364201 AND ID_DIAGN = 20 AND NUMBER_INGRESO = 5011 AND F_ELABORACION = '2026-01-02'), NULL, NULL, '2026-01-02', 8500.00),
	(9054, 6054, 2, NULL, (SELECT ID_PRESCRIPCION FROM PRESCRIBE WHERE CI_MEDICO = 10000001 AND CI_PAC = 20364201 AND ID_TRATAMIENTO = 1 AND NUMBER_INGRESO = 5011 AND F_ELABORACION = '2026-01-02'), NULL, '2026-01-02', 18000.00),
	(9055, 6055, 3, NULL, NULL, (SELECT ID_PRACTICA FROM PRACTICA WHERE CI_MEDICO = 10000001 AND CI_PAC = 20364201 AND ID_INTERVENCION = 11 AND CI_PERSONAL_SANITARIO = 15000001 AND F = '2026-01-02'), '2026-01-02', 40500.00),
	(9056, 6056, 1, (SELECT ID_REALIZA FROM REALIZA WHERE CI_MEDICO = 10000011 AND CI_PAC = 20364209 AND ID_DIAGN = 1 AND NUMBER_INGRESO = 5012 AND F_ELABORACION = '2026-01-03'), NULL, NULL, '2026-01-03', 6000.00),
	(9057, 6057, 2, NULL, (SELECT ID_PRESCRIPCION FROM PRESCRIBE WHERE CI_MEDICO = 10000011 AND CI_PAC = 20364209 AND ID_TRATAMIENTO = 1 AND NUMBER_INGRESO = 5012 AND F_ELABORACION = '2026-01-03'), NULL, '2026-01-03', 18000.00),
	(9058, 6058, 1, (SELECT ID_REALIZA FROM REALIZA WHERE CI_MEDICO = 10000011 AND CI_PAC = 20364209 AND ID_DIAGN = 20 AND NUMBER_INGRESO = 5012 AND F_ELABORACION = '2026-01-04'), NULL, NULL, '2026-01-04', 8500.00),
	(9059, 6059, 2, NULL, (SELECT ID_PRESCRIPCION FROM PRESCRIBE WHERE CI_MEDICO = 10000011 AND CI_PAC = 20364209 AND ID_TRATAMIENTO = 1 AND NUMBER_INGRESO = 5012 AND F_ELABORACION = '2026-01-04'), NULL, '2026-01-04', 18000.00),
	(9060, 6060, 3, NULL, NULL, (SELECT ID_PRACTICA FROM PRACTICA WHERE CI_MEDICO = 10000011 AND CI_PAC = 20364209 AND ID_INTERVENCION = 11 AND CI_PERSONAL_SANITARIO = 15000001 AND F = '2026-01-04'), '2026-01-04', 40500.00),
	(9061, 6061, 1, (SELECT ID_REALIZA FROM REALIZA WHERE CI_MEDICO = 10000004 AND CI_PAC = 20364216 AND ID_DIAGN = 2 AND NUMBER_INGRESO = 5013 AND F_ELABORACION = '2026-01-05'), NULL, NULL, '2026-01-05', 7000.00),
	(9062, 6062, 2, NULL, (SELECT ID_PRESCRIPCION FROM PRESCRIBE WHERE CI_MEDICO = 10000004 AND CI_PAC = 20364216 AND ID_TRATAMIENTO = 3 AND NUMBER_INGRESO = 5013 AND F_ELABORACION = '2026-01-05'), NULL, '2026-01-05', 26000.00),
	(9063, 6063, 1, (SELECT ID_REALIZA FROM REALIZA WHERE CI_MEDICO = 10000004 AND CI_PAC = 20364216 AND ID_DIAGN = 10 AND NUMBER_INGRESO = 5013 AND F_ELABORACION = '2026-01-06'), NULL, NULL, '2026-01-06', 4000.00),
	(9064, 6064, 2, NULL, (SELECT ID_PRESCRIPCION FROM PRESCRIBE WHERE CI_MEDICO = 10000004 AND CI_PAC = 20364216 AND ID_TRATAMIENTO = 11 AND NUMBER_INGRESO = 5013 AND F_ELABORACION = '2026-01-06'), NULL, '2026-01-06', 21000.00),
	(9065, 6065, 3, NULL, NULL, (SELECT ID_PRACTICA FROM PRACTICA WHERE CI_MEDICO = 10000004 AND CI_PAC = 20364216 AND ID_INTERVENCION = 12 AND CI_PERSONAL_SANITARIO = 15000006 AND F = '2026-01-06'), '2026-01-06', 15000.00),
	(9066, 6066, 1, (SELECT ID_REALIZA FROM REALIZA WHERE CI_MEDICO = 10000010 AND CI_PAC = 20364223 AND ID_DIAGN = 8 AND NUMBER_INGRESO = 5014 AND F_ELABORACION = '2026-01-07'), NULL, NULL, '2026-01-07', 12000.00),
	(9067, 6067, 2, NULL, (SELECT ID_PRESCRIPCION FROM PRESCRIBE WHERE CI_MEDICO = 10000010 AND CI_PAC = 20364223 AND ID_TRATAMIENTO = 8 AND NUMBER_INGRESO = 5014 AND F_ELABORACION = '2026-01-07'), NULL, '2026-01-07', 45000.00),
	(9068, 6068, 1, (SELECT ID_REALIZA FROM REALIZA WHERE CI_MEDICO = 10000010 AND CI_PAC = 20364223 AND ID_DIAGN = 9 AND NUMBER_INGRESO = 5014 AND F_ELABORACION = '2026-01-08'), NULL, NULL, '2026-01-08', 9500.00),
	(9069, 6069, 2, NULL, (SELECT ID_PRESCRIPCION FROM PRESCRIBE WHERE CI_MEDICO = 10000010 AND CI_PAC = 20364223 AND ID_TRATAMIENTO = 2 AND NUMBER_INGRESO = 5014 AND F_ELABORACION = '2026-01-08'), NULL, '2026-01-08', 32000.00),
	(9070, 6070, 3, NULL, NULL, (SELECT ID_PRACTICA FROM PRACTICA WHERE CI_MEDICO = 10000010 AND CI_PAC = 20364223 AND ID_INTERVENCION = 4 AND CI_PERSONAL_SANITARIO = 15000012 AND F = '2026-01-08'), '2026-01-08', 29000.00),
	(9071, 6071, 1, (SELECT ID_REALIZA FROM REALIZA WHERE CI_MEDICO = 10000010 AND CI_PAC = 20364233 AND ID_DIAGN = 9 AND NUMBER_INGRESO = 5015 AND F_ELABORACION = '2026-01-09'), NULL, NULL, '2026-01-09', 9500.00),
	(9072, 6072, 2, NULL, (SELECT ID_PRESCRIPCION FROM PRESCRIBE WHERE CI_MEDICO = 10000010 AND CI_PAC = 20364233 AND ID_TRATAMIENTO = 8 AND NUMBER_INGRESO = 5015 AND F_ELABORACION = '2026-01-09'), NULL, '2026-01-09', 45000.00),
	(9073, 6073, 1, (SELECT ID_REALIZA FROM REALIZA WHERE CI_MEDICO = 10000010 AND CI_PAC = 20364233 AND ID_DIAGN = 8 AND NUMBER_INGRESO = 5015 AND F_ELABORACION = '2026-01-10'), NULL, NULL, '2026-01-10', 12000.00),
	(9074, 6074, 2, NULL, (SELECT ID_PRESCRIPCION FROM PRESCRIBE WHERE CI_MEDICO = 10000010 AND CI_PAC = 20364233 AND ID_TRATAMIENTO = 2 AND NUMBER_INGRESO = 5015 AND F_ELABORACION = '2026-01-10'), NULL, '2026-01-10', 32000.00),
	(9075, 6075, 3, NULL, NULL, (SELECT ID_PRACTICA FROM PRACTICA WHERE CI_MEDICO = 10000010 AND CI_PAC = 20364233 AND ID_INTERVENCION = 10 AND CI_PERSONAL_SANITARIO = 15000012 AND F = '2026-01-10'), '2026-01-10', 22500.00),
	(9076, 6076, 1, (SELECT ID_REALIZA FROM REALIZA WHERE CI_MEDICO = 10000002 AND CI_PAC = 20364202 AND ID_DIAGN = 17 AND NUMBER_INGRESO = 5016 AND F_ELABORACION = '2026-02-01'), NULL, NULL, '2026-02-01', 9000.00),
	(9077, 6077, 2, NULL, (SELECT ID_PRESCRIPCION FROM PRESCRIBE WHERE CI_MEDICO = 10000002 AND CI_PAC = 20364202 AND ID_TRATAMIENTO = 2 AND NUMBER_INGRESO = 5016 AND F_ELABORACION = '2026-02-01'), NULL, '2026-02-01', 32000.00),
	(9078, 6078, 1, (SELECT ID_REALIZA FROM REALIZA WHERE CI_MEDICO = 10000002 AND CI_PAC = 20364202 AND ID_DIAGN = 22 AND NUMBER_INGRESO = 5016 AND F_ELABORACION = '2026-02-02'), NULL, NULL, '2026-02-02', 6000.00),
	(9079, 6079, 2, NULL, (SELECT ID_PRESCRIPCION FROM PRESCRIBE WHERE CI_MEDICO = 10000002 AND CI_PAC = 20364202 AND ID_TRATAMIENTO = 2 AND NUMBER_INGRESO = 5016 AND F_ELABORACION = '2026-02-02'), NULL, '2026-02-02', 32000.00),
	(9080, 6080, 3, NULL, NULL, (SELECT ID_PRACTICA FROM PRACTICA WHERE CI_MEDICO = 10000002 AND CI_PAC = 20364202 AND ID_INTERVENCION = 3 AND CI_PERSONAL_SANITARIO = 15000003 AND F = '2026-02-02'), '2026-02-02', 35500.00),
	(9081, 6081, 1, (SELECT ID_REALIZA FROM REALIZA WHERE CI_MEDICO = 10000001 AND CI_PAC = 20364209 AND ID_DIAGN = 1 AND NUMBER_INGRESO = 5017 AND F_ELABORACION = '2026-02-03'), NULL, NULL, '2026-02-03', 6000.00),
	(9082, 6082, 2, NULL, (SELECT ID_PRESCRIPCION FROM PRESCRIBE WHERE CI_MEDICO = 10000001 AND CI_PAC = 20364209 AND ID_TRATAMIENTO = 1 AND NUMBER_INGRESO = 5017 AND F_ELABORACION = '2026-02-03'), NULL, '2026-02-03', 18000.00),
	(9083, 6083, 1, (SELECT ID_REALIZA FROM REALIZA WHERE CI_MEDICO = 10000001 AND CI_PAC = 20364209 AND ID_DIAGN = 20 AND NUMBER_INGRESO = 5017 AND F_ELABORACION = '2026-02-04'), NULL, NULL, '2026-02-04', 8500.00),
	(9084, 6084, 2, NULL, (SELECT ID_PRESCRIPCION FROM PRESCRIBE WHERE CI_MEDICO = 10000001 AND CI_PAC = 20364209 AND ID_TRATAMIENTO = 1 AND NUMBER_INGRESO = 5017 AND F_ELABORACION = '2026-02-04'), NULL, '2026-02-04', 18000.00),
	(9085, 6085, 3, NULL, NULL, (SELECT ID_PRACTICA FROM PRACTICA WHERE CI_MEDICO = 10000001 AND CI_PAC = 20364209 AND ID_INTERVENCION = 11 AND CI_PERSONAL_SANITARIO = 15000001 AND F = '2026-02-04'), '2026-02-04', 40000.00),
	(9086, 6086, 1, (SELECT ID_REALIZA FROM REALIZA WHERE CI_MEDICO = 10000004 AND CI_PAC = 20364216 AND ID_DIAGN = 2 AND NUMBER_INGRESO = 5018 AND F_ELABORACION = '2026-02-05'), NULL, NULL, '2026-02-05', 7000.00),
	(9087, 6087, 2, NULL, (SELECT ID_PRESCRIPCION FROM PRESCRIBE WHERE CI_MEDICO = 10000004 AND CI_PAC = 20364216 AND ID_TRATAMIENTO = 3 AND NUMBER_INGRESO = 5018 AND F_ELABORACION = '2026-02-05'), NULL, '2026-02-05', 26000.00),
	(9088, 6088, 1, (SELECT ID_REALIZA FROM REALIZA WHERE CI_MEDICO = 10000004 AND CI_PAC = 20364216 AND ID_DIAGN = 10 AND NUMBER_INGRESO = 5018 AND F_ELABORACION = '2026-02-06'), NULL, NULL, '2026-02-06', 4000.00),
	(9089, 6089, 2, NULL, (SELECT ID_PRESCRIPCION FROM PRESCRIBE WHERE CI_MEDICO = 10000004 AND CI_PAC = 20364216 AND ID_TRATAMIENTO = 11 AND NUMBER_INGRESO = 5018 AND F_ELABORACION = '2026-02-06'), NULL, '2026-02-06', 21000.00),
	(9090, 6090, 3, NULL, NULL, (SELECT ID_PRACTICA FROM PRACTICA WHERE CI_MEDICO = 10000004 AND CI_PAC = 20364216 AND ID_INTERVENCION = 12 AND CI_PERSONAL_SANITARIO = 15000006 AND F = '2026-02-06'), '2026-02-06', 16000.00),
	(9091, 6091, 1, (SELECT ID_REALIZA FROM REALIZA WHERE CI_MEDICO = 10000004 AND CI_PAC = 20364224 AND ID_DIAGN = 2 AND NUMBER_INGRESO = 5019 AND F_ELABORACION = '2026-02-07'), NULL, NULL, '2026-02-07', 7000.00),
	(9092, 6092, 2, NULL, (SELECT ID_PRESCRIPCION FROM PRESCRIBE WHERE CI_MEDICO = 10000004 AND CI_PAC = 20364224 AND ID_TRATAMIENTO = 3 AND NUMBER_INGRESO = 5019 AND F_ELABORACION = '2026-02-07'), NULL, '2026-02-07', 26000.00),
	(9093, 6093, 1, (SELECT ID_REALIZA FROM REALIZA WHERE CI_MEDICO = 10000004 AND CI_PAC = 20364224 AND ID_DIAGN = 10 AND NUMBER_INGRESO = 5019 AND F_ELABORACION = '2026-02-08'), NULL, NULL, '2026-02-08', 4000.00),
	(9094, 6094, 2, NULL, (SELECT ID_PRESCRIPCION FROM PRESCRIBE WHERE CI_MEDICO = 10000004 AND CI_PAC = 20364224 AND ID_TRATAMIENTO = 11 AND NUMBER_INGRESO = 5019 AND F_ELABORACION = '2026-02-08'), NULL, '2026-02-08', 21000.00),
	(9095, 6095, 3, NULL, NULL, (SELECT ID_PRACTICA FROM PRACTICA WHERE CI_MEDICO = 10000004 AND CI_PAC = 20364224 AND ID_INTERVENCION = 12 AND CI_PERSONAL_SANITARIO = 15000006 AND F = '2026-02-08'), '2026-02-08', 16000.00),
	(9096, 6096, 1, (SELECT ID_REALIZA FROM REALIZA WHERE CI_MEDICO = 10000010 AND CI_PAC = 20364233 AND ID_DIAGN = 9 AND NUMBER_INGRESO = 5020 AND F_ELABORACION = '2026-02-09'), NULL, NULL, '2026-02-09', 9500.00),
	(9097, 6097, 2, NULL, (SELECT ID_PRESCRIPCION FROM PRESCRIBE WHERE CI_MEDICO = 10000010 AND CI_PAC = 20364233 AND ID_TRATAMIENTO = 8 AND NUMBER_INGRESO = 5020 AND F_ELABORACION = '2026-02-09'), NULL, '2026-02-09', 45000.00),
	(9098, 6098, 1, (SELECT ID_REALIZA FROM REALIZA WHERE CI_MEDICO = 10000010 AND CI_PAC = 20364233 AND ID_DIAGN = 8 AND NUMBER_INGRESO = 5020 AND F_ELABORACION = '2026-02-10'), NULL, NULL, '2026-02-10', 12000.00),
	(9099, 6099, 2, NULL, (SELECT ID_PRESCRIPCION FROM PRESCRIBE WHERE CI_MEDICO = 10000010 AND CI_PAC = 20364233 AND ID_TRATAMIENTO = 2 AND NUMBER_INGRESO = 5020 AND F_ELABORACION = '2026-02-10'), NULL, '2026-02-10', 32000.00),
	(9100, 6100, 3, NULL, NULL, (SELECT ID_PRACTICA FROM PRACTICA WHERE CI_MEDICO = 10000010 AND CI_PAC = 20364233 AND ID_INTERVENCION = 10 AND CI_PERSONAL_SANITARIO = 15000012 AND F = '2026-02-10'), '2026-02-10', 22000.00),
	(9101, 6101, 1, (SELECT ID_REALIZA FROM REALIZA WHERE CI_MEDICO = 10000002 AND CI_PAC = 20364202 AND ID_DIAGN = 17 AND NUMBER_INGRESO = 5021 AND F_ELABORACION = '2026-03-01'), NULL, NULL, '2026-03-01', 9000.00),
	(9102, 6102, 2, NULL, (SELECT ID_PRESCRIPCION FROM PRESCRIBE WHERE CI_MEDICO = 10000002 AND CI_PAC = 20364202 AND ID_TRATAMIENTO = 2 AND NUMBER_INGRESO = 5021 AND F_ELABORACION = '2026-03-01'), NULL, '2026-03-01', 32000.00),
	(9103, 6103, 1, (SELECT ID_REALIZA FROM REALIZA WHERE CI_MEDICO = 10000002 AND CI_PAC = 20364202 AND ID_DIAGN = 22 AND NUMBER_INGRESO = 5021 AND F_ELABORACION = '2026-03-02'), NULL, NULL, '2026-03-02', 6000.00),
	(9104, 6104, 2, NULL, (SELECT ID_PRESCRIPCION FROM PRESCRIBE WHERE CI_MEDICO = 10000002 AND CI_PAC = 20364202 AND ID_TRATAMIENTO = 2 AND NUMBER_INGRESO = 5021 AND F_ELABORACION = '2026-03-02'), NULL, '2026-03-02', 32000.00),
	(9105, 6105, 3, NULL, NULL, (SELECT ID_PRACTICA FROM PRACTICA WHERE CI_MEDICO = 10000002 AND CI_PAC = 20364202 AND ID_INTERVENCION = 3 AND CI_PERSONAL_SANITARIO = 15000003 AND F = '2026-03-02'), '2026-03-02', 35000.00),
	(9106, 6106, 1, (SELECT ID_REALIZA FROM REALIZA WHERE CI_MEDICO = 10000011 AND CI_PAC = 20364209 AND ID_DIAGN = 1 AND NUMBER_INGRESO = 5022 AND F_ELABORACION = '2026-03-03'), NULL, NULL, '2026-03-03', 6000.00),
	(9107, 6107, 2, NULL, (SELECT ID_PRESCRIPCION FROM PRESCRIBE WHERE CI_MEDICO = 10000011 AND CI_PAC = 20364209 AND ID_TRATAMIENTO = 1 AND NUMBER_INGRESO = 5022 AND F_ELABORACION = '2026-03-03'), NULL, '2026-03-03', 18000.00),
	(9108, 6108, 1, (SELECT ID_REALIZA FROM REALIZA WHERE CI_MEDICO = 10000011 AND CI_PAC = 20364209 AND ID_DIAGN = 20 AND NUMBER_INGRESO = 5022 AND F_ELABORACION = '2026-03-04'), NULL, NULL, '2026-03-04', 8500.00),
	(9109, 6109, 2, NULL, (SELECT ID_PRESCRIPCION FROM PRESCRIBE WHERE CI_MEDICO = 10000011 AND CI_PAC = 20364209 AND ID_TRATAMIENTO = 1 AND NUMBER_INGRESO = 5022 AND F_ELABORACION = '2026-03-04'), NULL, '2026-03-04', 18000.00),
	(9110, 6110, 3, NULL, NULL, (SELECT ID_PRACTICA FROM PRACTICA WHERE CI_MEDICO = 10000011 AND CI_PAC = 20364209 AND ID_INTERVENCION = 11 AND CI_PERSONAL_SANITARIO = 15000001 AND F = '2026-03-04'), '2026-03-04', 41000.00),
	(9111, 6111, 1, (SELECT ID_REALIZA FROM REALIZA WHERE CI_MEDICO = 10000005 AND CI_PAC = 20364217 AND ID_DIAGN = 5 AND NUMBER_INGRESO = 5023 AND F_ELABORACION = '2026-03-05'), NULL, NULL, '2026-03-05', 5500.00),
	(9112, 6112, 2, NULL, (SELECT ID_PRESCRIPCION FROM PRESCRIBE WHERE CI_MEDICO = 10000005 AND CI_PAC = 20364217 AND ID_TRATAMIENTO = 6 AND NUMBER_INGRESO = 5023 AND F_ELABORACION = '2026-03-05'), NULL, '2026-03-05', 20000.00),
	(9113, 6113, 1, (SELECT ID_REALIZA FROM REALIZA WHERE CI_MEDICO = 10000005 AND CI_PAC = 20364217 AND ID_DIAGN = 12 AND NUMBER_INGRESO = 5023 AND F_ELABORACION = '2026-03-06'), NULL, NULL, '2026-03-06', 9000.00),
	(9114, 6114, 2, NULL, (SELECT ID_PRESCRIPCION FROM PRESCRIBE WHERE CI_MEDICO = 10000005 AND CI_PAC = 20364217 AND ID_TRATAMIENTO = 2 AND NUMBER_INGRESO = 5023 AND F_ELABORACION = '2026-03-06'), NULL, '2026-03-06', 32000.00),
	(9115, 6115, 3, NULL, NULL, (SELECT ID_PRACTICA FROM PRACTICA WHERE CI_MEDICO = 10000005 AND CI_PAC = 20364217 AND ID_INTERVENCION = 6 AND CI_PERSONAL_SANITARIO = 15000007 AND F = '2026-03-06'), '2026-03-06', 13000.00),
	(9116, 6116, 1, (SELECT ID_REALIZA FROM REALIZA WHERE CI_MEDICO = 10000005 AND CI_PAC = 20364225 AND ID_DIAGN = 12 AND NUMBER_INGRESO = 5024 AND F_ELABORACION = '2026-03-07'), NULL, NULL, '2026-03-07', 9000.00),
	(9117, 6117, 2, NULL, (SELECT ID_PRESCRIPCION FROM PRESCRIBE WHERE CI_MEDICO = 10000005 AND CI_PAC = 20364225 AND ID_TRATAMIENTO = 6 AND NUMBER_INGRESO = 5024 AND F_ELABORACION = '2026-03-07'), NULL, '2026-03-07', 20000.00),
	(9118, 6118, 1, (SELECT ID_REALIZA FROM REALIZA WHERE CI_MEDICO = 10000005 AND CI_PAC = 20364225 AND ID_DIAGN = 5 AND NUMBER_INGRESO = 5024 AND F_ELABORACION = '2026-03-08'), NULL, NULL, '2026-03-08', 5500.00),
	(9119, 6119, 2, NULL, (SELECT ID_PRESCRIPCION FROM PRESCRIBE WHERE CI_MEDICO = 10000005 AND CI_PAC = 20364225 AND ID_TRATAMIENTO = 2 AND NUMBER_INGRESO = 5024 AND F_ELABORACION = '2026-03-08'), NULL, '2026-03-08', 32000.00),
	(9120, 6120, 3, NULL, NULL, (SELECT ID_PRACTICA FROM PRACTICA WHERE CI_MEDICO = 10000005 AND CI_PAC = 20364225 AND ID_INTERVENCION = 6 AND CI_PERSONAL_SANITARIO = 15000007 AND F = '2026-03-08'), '2026-03-08', 13000.00),
	(9121, 6121, 1, (SELECT ID_REALIZA FROM REALIZA WHERE CI_MEDICO = 10000010 AND CI_PAC = 20364233 AND ID_DIAGN = 9 AND NUMBER_INGRESO = 5025 AND F_ELABORACION = '2026-03-09'), NULL, NULL, '2026-03-09', 9500.00),
	(9122, 6122, 2, NULL, (SELECT ID_PRESCRIPCION FROM PRESCRIBE WHERE CI_MEDICO = 10000010 AND CI_PAC = 20364233 AND ID_TRATAMIENTO = 8 AND NUMBER_INGRESO = 5025 AND F_ELABORACION = '2026-03-09'), NULL, '2026-03-09', 45000.00),
	(9123, 6123, 1, (SELECT ID_REALIZA FROM REALIZA WHERE CI_MEDICO = 10000010 AND CI_PAC = 20364233 AND ID_DIAGN = 8 AND NUMBER_INGRESO = 5025 AND F_ELABORACION = '2026-03-10'), NULL, NULL, '2026-03-10', 12000.00),
	(9124, 6124, 2, NULL, (SELECT ID_PRESCRIPCION FROM PRESCRIBE WHERE CI_MEDICO = 10000010 AND CI_PAC = 20364233 AND ID_TRATAMIENTO = 2 AND NUMBER_INGRESO = 5025 AND F_ELABORACION = '2026-03-10'), NULL, '2026-03-10', 32000.00),
	(9125, 6125, 3, NULL, NULL, (SELECT ID_PRACTICA FROM PRACTICA WHERE CI_MEDICO = 10000010 AND CI_PAC = 20364233 AND ID_INTERVENCION = 10 AND CI_PERSONAL_SANITARIO = 15000012 AND F = '2026-03-10'), '2026-03-10', 23000.00),
	(9126, 6126, 1, (SELECT ID_REALIZA FROM REALIZA WHERE CI_MEDICO = 10000003 AND CI_PAC = 20364203 AND ID_DIAGN = 4 AND NUMBER_INGRESO = 5026 AND F_ELABORACION = '2026-04-01'), NULL, NULL, '2026-04-01', 4500.00),
	(9127, 6127, 2, NULL, (SELECT ID_PRESCRIPCION FROM PRESCRIBE WHERE CI_MEDICO = 10000003 AND CI_PAC = 20364203 AND ID_TRATAMIENTO = 5 AND NUMBER_INGRESO = 5026 AND F_ELABORACION = '2026-04-01'), NULL, '2026-04-01', 12000.00),
	(9128, 6128, 1, (SELECT ID_REALIZA FROM REALIZA WHERE CI_MEDICO = 10000003 AND CI_PAC = 20364203 AND ID_DIAGN = 21 AND NUMBER_INGRESO = 5026 AND F_ELABORACION = '2026-04-02'), NULL, NULL, '2026-04-02', 9500.00),
	(9129, 6129, 2, NULL, (SELECT ID_PRESCRIPCION FROM PRESCRIBE WHERE CI_MEDICO = 10000003 AND CI_PAC = 20364203 AND ID_TRATAMIENTO = 2 AND NUMBER_INGRESO = 5026 AND F_ELABORACION = '2026-04-02'), NULL, '2026-04-02', 32000.00),
	(9130, 6130, 3, NULL, NULL, (SELECT ID_PRACTICA FROM PRACTICA WHERE CI_MEDICO = 10000003 AND CI_PAC = 20364203 AND ID_INTERVENCION = 5 AND CI_PERSONAL_SANITARIO = 15000005 AND F = '2026-04-02'), '2026-04-02', 6000.00),
	(9131, 6131, 1, (SELECT ID_REALIZA FROM REALIZA WHERE CI_MEDICO = 10000002 AND CI_PAC = 20364210 AND ID_DIAGN = 17 AND NUMBER_INGRESO = 5027 AND F_ELABORACION = '2026-04-03'), NULL, NULL, '2026-04-03', 9000.00),
	(9132, 6132, 2, NULL, (SELECT ID_PRESCRIPCION FROM PRESCRIBE WHERE CI_MEDICO = 10000002 AND CI_PAC = 20364210 AND ID_TRATAMIENTO = 2 AND NUMBER_INGRESO = 5027 AND F_ELABORACION = '2026-04-03'), NULL, '2026-04-03', 32000.00),
	(9133, 6133, 1, (SELECT ID_REALIZA FROM REALIZA WHERE CI_MEDICO = 10000002 AND CI_PAC = 20364210 AND ID_DIAGN = 22 AND NUMBER_INGRESO = 5027 AND F_ELABORACION = '2026-04-04'), NULL, NULL, '2026-04-04', 6000.00),
	(9134, 6134, 2, NULL, (SELECT ID_PRESCRIPCION FROM PRESCRIBE WHERE CI_MEDICO = 10000002 AND CI_PAC = 20364210 AND ID_TRATAMIENTO = 2 AND NUMBER_INGRESO = 5027 AND F_ELABORACION = '2026-04-04'), NULL, '2026-04-04', 32000.00),
	(9135, 6135, 3, NULL, NULL, (SELECT ID_PRACTICA FROM PRACTICA WHERE CI_MEDICO = 10000002 AND CI_PAC = 20364210 AND ID_INTERVENCION = 3 AND CI_PERSONAL_SANITARIO = 15000003 AND F = '2026-04-04'), '2026-04-04', 36000.00),
	(9136, 6136, 1, (SELECT ID_REALIZA FROM REALIZA WHERE CI_MEDICO = 10000005 AND CI_PAC = 20364217 AND ID_DIAGN = 5 AND NUMBER_INGRESO = 5028 AND F_ELABORACION = '2026-04-05'), NULL, NULL, '2026-04-05', 5500.00),
	(9137, 6137, 2, NULL, (SELECT ID_PRESCRIPCION FROM PRESCRIBE WHERE CI_MEDICO = 10000005 AND CI_PAC = 20364217 AND ID_TRATAMIENTO = 6 AND NUMBER_INGRESO = 5028 AND F_ELABORACION = '2026-04-05'), NULL, '2026-04-05', 20000.00),
	(9138, 6138, 1, (SELECT ID_REALIZA FROM REALIZA WHERE CI_MEDICO = 10000005 AND CI_PAC = 20364217 AND ID_DIAGN = 12 AND NUMBER_INGRESO = 5028 AND F_ELABORACION = '2026-04-06'), NULL, NULL, '2026-04-06', 9000.00),
	(9139, 6139, 2, NULL, (SELECT ID_PRESCRIPCION FROM PRESCRIBE WHERE CI_MEDICO = 10000005 AND CI_PAC = 20364217 AND ID_TRATAMIENTO = 2 AND NUMBER_INGRESO = 5028 AND F_ELABORACION = '2026-04-06'), NULL, '2026-04-06', 32000.00),
	(9140, 6140, 3, NULL, NULL, (SELECT ID_PRACTICA FROM PRACTICA WHERE CI_MEDICO = 10000005 AND CI_PAC = 20364217 AND ID_INTERVENCION = 6 AND CI_PERSONAL_SANITARIO = 15000007 AND F = '2026-04-06'), '2026-04-06', 12500.00),
	(9141, 6141, 1, (SELECT ID_REALIZA FROM REALIZA WHERE CI_MEDICO = 10000005 AND CI_PAC = 20364225 AND ID_DIAGN = 12 AND NUMBER_INGRESO = 5029 AND F_ELABORACION = '2026-04-07'), NULL, NULL, '2026-04-07', 9000.00),
	(9142, 6142, 2, NULL, (SELECT ID_PRESCRIPCION FROM PRESCRIBE WHERE CI_MEDICO = 10000005 AND CI_PAC = 20364225 AND ID_TRATAMIENTO = 6 AND NUMBER_INGRESO = 5029 AND F_ELABORACION = '2026-04-07'), NULL, '2026-04-07', 20000.00),
	(9143, 6143, 1, (SELECT ID_REALIZA FROM REALIZA WHERE CI_MEDICO = 10000005 AND CI_PAC = 20364225 AND ID_DIAGN = 5 AND NUMBER_INGRESO = 5029 AND F_ELABORACION = '2026-04-08'), NULL, NULL, '2026-04-08', 5500.00),
	(9144, 6144, 2, NULL, (SELECT ID_PRESCRIPCION FROM PRESCRIBE WHERE CI_MEDICO = 10000005 AND CI_PAC = 20364225 AND ID_TRATAMIENTO = 2 AND NUMBER_INGRESO = 5029 AND F_ELABORACION = '2026-04-08'), NULL, '2026-04-08', 32000.00),
	(9145, 6145, 3, NULL, NULL, (SELECT ID_PRACTICA FROM PRACTICA WHERE CI_MEDICO = 10000005 AND CI_PAC = 20364225 AND ID_INTERVENCION = 6 AND CI_PERSONAL_SANITARIO = 15000007 AND F = '2026-04-08'), '2026-04-08', 12500.00),
	(9146, 6146, 1, (SELECT ID_REALIZA FROM REALIZA WHERE CI_MEDICO = 10000007 AND CI_PAC = 20364234 AND ID_DIAGN = 11 AND NUMBER_INGRESO = 5030 AND F_ELABORACION = '2026-04-09'), NULL, NULL, '2026-04-09', 3500.00),
	(9147, 6147, 2, NULL, (SELECT ID_PRESCRIPCION FROM PRESCRIBE WHERE CI_MEDICO = 10000007 AND CI_PAC = 20364234 AND ID_TRATAMIENTO = 10 AND NUMBER_INGRESO = 5030 AND F_ELABORACION = '2026-04-09'), NULL, '2026-04-09', 9000.00),
	(9148, 6148, 1, (SELECT ID_REALIZA FROM REALIZA WHERE CI_MEDICO = 10000007 AND CI_PAC = 20364234 AND ID_DIAGN = 3 AND NUMBER_INGRESO = 5030 AND F_ELABORACION = '2026-04-10'), NULL, NULL, '2026-04-10', 5000.00),
	(9149, 6149, 2, NULL, (SELECT ID_PRESCRIPCION FROM PRESCRIBE WHERE CI_MEDICO = 10000007 AND CI_PAC = 20364234 AND ID_TRATAMIENTO = 4 AND NUMBER_INGRESO = 5030 AND F_ELABORACION = '2026-04-10'), NULL, '2026-04-10', 24000.00),
	(9150, 6150, 3, NULL, NULL, (SELECT ID_PRACTICA FROM PRACTICA WHERE CI_MEDICO = 10000007 AND CI_PAC = 20364234 AND ID_INTERVENCION = 14 AND CI_PERSONAL_SANITARIO = 15000009 AND F = '2026-04-10'), '2026-04-10', 4500.00),
	(9151, 6151, 1, (SELECT ID_REALIZA FROM REALIZA WHERE CI_MEDICO = 10000002 AND CI_PAC = 20364204 AND ID_DIAGN = 17 AND NUMBER_INGRESO = 5031 AND F_ELABORACION = '2026-05-01'), NULL, NULL, '2026-05-01', 9000.00),
	(9152, 6152, 2, NULL, (SELECT ID_PRESCRIPCION FROM PRESCRIBE WHERE CI_MEDICO = 10000002 AND CI_PAC = 20364204 AND ID_TRATAMIENTO = 2 AND NUMBER_INGRESO = 5031 AND F_ELABORACION = '2026-05-01'), NULL, '2026-05-01', 32000.00),
	(9153, 6153, 1, (SELECT ID_REALIZA FROM REALIZA WHERE CI_MEDICO = 10000002 AND CI_PAC = 20364204 AND ID_DIAGN = 22 AND NUMBER_INGRESO = 5031 AND F_ELABORACION = '2026-05-02'), NULL, NULL, '2026-05-02', 6000.00),
	(9154, 6154, 2, NULL, (SELECT ID_PRESCRIPCION FROM PRESCRIBE WHERE CI_MEDICO = 10000002 AND CI_PAC = 20364204 AND ID_TRATAMIENTO = 2 AND NUMBER_INGRESO = 5031 AND F_ELABORACION = '2026-05-02'), NULL, '2026-05-02', 32000.00),
	(9155, 6155, 3, NULL, NULL, (SELECT ID_PRACTICA FROM PRACTICA WHERE CI_MEDICO = 10000002 AND CI_PAC = 20364204 AND ID_INTERVENCION = 3 AND CI_PERSONAL_SANITARIO = 15000003 AND F = '2026-05-02'), '2026-05-02', 35000.00),
	(9156, 6156, 1, (SELECT ID_REALIZA FROM REALIZA WHERE CI_MEDICO = 10000002 AND CI_PAC = 20364210 AND ID_DIAGN = 17 AND NUMBER_INGRESO = 5032 AND F_ELABORACION = '2026-05-03'), NULL, NULL, '2026-05-03', 9000.00),
	(9157, 6157, 2, NULL, (SELECT ID_PRESCRIPCION FROM PRESCRIBE WHERE CI_MEDICO = 10000002 AND CI_PAC = 20364210 AND ID_TRATAMIENTO = 2 AND NUMBER_INGRESO = 5032 AND F_ELABORACION = '2026-05-03'), NULL, '2026-05-03', 32000.00),
	(9158, 6158, 1, (SELECT ID_REALIZA FROM REALIZA WHERE CI_MEDICO = 10000002 AND CI_PAC = 20364210 AND ID_DIAGN = 22 AND NUMBER_INGRESO = 5032 AND F_ELABORACION = '2026-05-04'), NULL, NULL, '2026-05-04', 6000.00),
	(9159, 6159, 2, NULL, (SELECT ID_PRESCRIPCION FROM PRESCRIBE WHERE CI_MEDICO = 10000002 AND CI_PAC = 20364210 AND ID_TRATAMIENTO = 2 AND NUMBER_INGRESO = 5032 AND F_ELABORACION = '2026-05-04'), NULL, '2026-05-04', 32000.00),
	(9160, 6160, 3, NULL, NULL, (SELECT ID_PRACTICA FROM PRACTICA WHERE CI_MEDICO = 10000002 AND CI_PAC = 20364210 AND ID_INTERVENCION = 3 AND CI_PERSONAL_SANITARIO = 15000003 AND F = '2026-05-04'), '2026-05-04', 35500.00),
	(9161, 6161, 1, (SELECT ID_REALIZA FROM REALIZA WHERE CI_MEDICO = 10000005 AND CI_PAC = 20364217 AND ID_DIAGN = 5 AND NUMBER_INGRESO = 5033 AND F_ELABORACION = '2026-05-05'), NULL, NULL, '2026-05-05', 5500.00),
	(9162, 6162, 2, NULL, (SELECT ID_PRESCRIPCION FROM PRESCRIBE WHERE CI_MEDICO = 10000005 AND CI_PAC = 20364217 AND ID_TRATAMIENTO = 6 AND NUMBER_INGRESO = 5033 AND F_ELABORACION = '2026-05-05'), NULL, '2026-05-05', 20000.00),
	(9163, 6163, 1, (SELECT ID_REALIZA FROM REALIZA WHERE CI_MEDICO = 10000005 AND CI_PAC = 20364217 AND ID_DIAGN = 12 AND NUMBER_INGRESO = 5033 AND F_ELABORACION = '2026-05-06'), NULL, NULL, '2026-05-06', 9000.00),
	(9164, 6164, 2, NULL, (SELECT ID_PRESCRIPCION FROM PRESCRIBE WHERE CI_MEDICO = 10000005 AND CI_PAC = 20364217 AND ID_TRATAMIENTO = 2 AND NUMBER_INGRESO = 5033 AND F_ELABORACION = '2026-05-06'), NULL, '2026-05-06', 32000.00),
	(9165, 6165, 3, NULL, NULL, (SELECT ID_PRACTICA FROM PRACTICA WHERE CI_MEDICO = 10000005 AND CI_PAC = 20364217 AND ID_INTERVENCION = 6 AND CI_PERSONAL_SANITARIO = 15000007 AND F = '2026-05-06'), '2026-05-06', 12000.00),
	(9166, 6166, 1, (SELECT ID_REALIZA FROM REALIZA WHERE CI_MEDICO = 10000005 AND CI_PAC = 20364225 AND ID_DIAGN = 12 AND NUMBER_INGRESO = 5034 AND F_ELABORACION = '2026-05-07'), NULL, NULL, '2026-05-07', 9000.00),
	(9167, 6167, 2, NULL, (SELECT ID_PRESCRIPCION FROM PRESCRIBE WHERE CI_MEDICO = 10000005 AND CI_PAC = 20364225 AND ID_TRATAMIENTO = 6 AND NUMBER_INGRESO = 5034 AND F_ELABORACION = '2026-05-07'), NULL, '2026-05-07', 20000.00),
	(9168, 6168, 1, (SELECT ID_REALIZA FROM REALIZA WHERE CI_MEDICO = 10000005 AND CI_PAC = 20364225 AND ID_DIAGN = 5 AND NUMBER_INGRESO = 5034 AND F_ELABORACION = '2026-05-08'), NULL, NULL, '2026-05-08', 5500.00),
	(9169, 6169, 2, NULL, (SELECT ID_PRESCRIPCION FROM PRESCRIBE WHERE CI_MEDICO = 10000005 AND CI_PAC = 20364225 AND ID_TRATAMIENTO = 2 AND NUMBER_INGRESO = 5034 AND F_ELABORACION = '2026-05-08'), NULL, '2026-05-08', 32000.00),
	(9170, 6170, 3, NULL, NULL, (SELECT ID_PRACTICA FROM PRACTICA WHERE CI_MEDICO = 10000005 AND CI_PAC = 20364225 AND ID_INTERVENCION = 6 AND CI_PERSONAL_SANITARIO = 15000007 AND F = '2026-05-08'), '2026-05-08', 12000.00),
	(9171, 6171, 1, (SELECT ID_REALIZA FROM REALIZA WHERE CI_MEDICO = 10000008 AND CI_PAC = 20364235 AND ID_DIAGN = 7 AND NUMBER_INGRESO = 5035 AND F_ELABORACION = '2026-05-09'), NULL, NULL, '2026-05-09', 8000.00),
	(9172, 6172, 2, NULL, (SELECT ID_PRESCRIPCION FROM PRESCRIBE WHERE CI_MEDICO = 10000008 AND CI_PAC = 20364235 AND ID_TRATAMIENTO = 7 AND NUMBER_INGRESO = 5035 AND F_ELABORACION = '2026-05-09'), NULL, '2026-05-09', 38000.00),
	(9173, 6173, 1, (SELECT ID_REALIZA FROM REALIZA WHERE CI_MEDICO = 10000008 AND CI_PAC = 20364235 AND ID_DIAGN = 14 AND NUMBER_INGRESO = 5035 AND F_ELABORACION = '2026-05-10'), NULL, NULL, '2026-05-10', 7500.00),
	(9174, 6174, 2, NULL, (SELECT ID_PRESCRIPCION FROM PRESCRIBE WHERE CI_MEDICO = 10000008 AND CI_PAC = 20364235 AND ID_TRATAMIENTO = 7 AND NUMBER_INGRESO = 5035 AND F_ELABORACION = '2026-05-10'), NULL, '2026-05-10', 38000.00),
	(9175, 6175, 3, NULL, NULL, (SELECT ID_PRACTICA FROM PRACTICA WHERE CI_MEDICO = 10000008 AND CI_PAC = 20364235 AND ID_INTERVENCION = 15 AND CI_PERSONAL_SANITARIO = 15000010 AND F = '2026-05-10'), '2026-05-10', 19000.00),
	(9176, 6176, 1, (SELECT ID_REALIZA FROM REALIZA WHERE CI_MEDICO = 10000002 AND CI_PAC = 20364204 AND ID_DIAGN = 17 AND NUMBER_INGRESO = 5036 AND F_ELABORACION = '2026-06-01'), NULL, NULL, '2026-06-01', 9000.00),
	(9177, 6177, 2, NULL, (SELECT ID_PRESCRIPCION FROM PRESCRIBE WHERE CI_MEDICO = 10000002 AND CI_PAC = 20364204 AND ID_TRATAMIENTO = 2 AND NUMBER_INGRESO = 5036 AND F_ELABORACION = '2026-06-01'), NULL, '2026-06-01', 32000.00),
	(9178, 6178, 1, (SELECT ID_REALIZA FROM REALIZA WHERE CI_MEDICO = 10000002 AND CI_PAC = 20364204 AND ID_DIAGN = 22 AND NUMBER_INGRESO = 5036 AND F_ELABORACION = '2026-06-02'), NULL, NULL, '2026-06-02', 6000.00),
	(9179, 6179, 2, NULL, (SELECT ID_PRESCRIPCION FROM PRESCRIBE WHERE CI_MEDICO = 10000002 AND CI_PAC = 20364204 AND ID_TRATAMIENTO = 2 AND NUMBER_INGRESO = 5036 AND F_ELABORACION = '2026-06-02'), NULL, '2026-06-02', 32000.00),
	(9180, 6180, 3, NULL, NULL, (SELECT ID_PRACTICA FROM PRACTICA WHERE CI_MEDICO = 10000002 AND CI_PAC = 20364204 AND ID_INTERVENCION = 3 AND CI_PERSONAL_SANITARIO = 15000003 AND F = '2026-06-02'), '2026-06-02', 36000.00),
	(9181, 6181, 1, (SELECT ID_REALIZA FROM REALIZA WHERE CI_MEDICO = 10000003 AND CI_PAC = 20364211 AND ID_DIAGN = 4 AND NUMBER_INGRESO = 5037 AND F_ELABORACION = '2026-06-03'), NULL, NULL, '2026-06-03', 4500.00),
	(9182, 6182, 2, NULL, (SELECT ID_PRESCRIPCION FROM PRESCRIBE WHERE CI_MEDICO = 10000003 AND CI_PAC = 20364211 AND ID_TRATAMIENTO = 5 AND NUMBER_INGRESO = 5037 AND F_ELABORACION = '2026-06-03'), NULL, '2026-06-03', 12000.00),
	(9183, 6183, 1, (SELECT ID_REALIZA FROM REALIZA WHERE CI_MEDICO = 10000003 AND CI_PAC = 20364211 AND ID_DIAGN = 21 AND NUMBER_INGRESO = 5037 AND F_ELABORACION = '2026-06-04'), NULL, NULL, '2026-06-04', 9500.00),
	(9184, 6184, 2, NULL, (SELECT ID_PRESCRIPCION FROM PRESCRIBE WHERE CI_MEDICO = 10000003 AND CI_PAC = 20364211 AND ID_TRATAMIENTO = 2 AND NUMBER_INGRESO = 5037 AND F_ELABORACION = '2026-06-04'), NULL, '2026-06-04', 32000.00),
	(9185, 6185, 3, NULL, NULL, (SELECT ID_PRACTICA FROM PRACTICA WHERE CI_MEDICO = 10000003 AND CI_PAC = 20364211 AND ID_INTERVENCION = 5 AND CI_PERSONAL_SANITARIO = 15000005 AND F = '2026-06-04'), '2026-06-04', 6500.00),
	(9186, 6186, 1, (SELECT ID_REALIZA FROM REALIZA WHERE CI_MEDICO = 10000004 AND CI_PAC = 20364218 AND ID_DIAGN = 10 AND NUMBER_INGRESO = 5038 AND F_ELABORACION = '2026-06-05'), NULL, NULL, '2026-06-05', 4000.00),
	(9187, 6187, 2, NULL, (SELECT ID_PRESCRIPCION FROM PRESCRIBE WHERE CI_MEDICO = 10000004 AND CI_PAC = 20364218 AND ID_TRATAMIENTO = 11 AND NUMBER_INGRESO = 5038 AND F_ELABORACION = '2026-06-05'), NULL, '2026-06-05', 21000.00),
	(9188, 6188, 1, (SELECT ID_REALIZA FROM REALIZA WHERE CI_MEDICO = 10000004 AND CI_PAC = 20364218 AND ID_DIAGN = 2 AND NUMBER_INGRESO = 5038 AND F_ELABORACION = '2026-06-06'), NULL, NULL, '2026-06-06', 7000.00),
	(9189, 6189, 2, NULL, (SELECT ID_PRESCRIPCION FROM PRESCRIBE WHERE CI_MEDICO = 10000004 AND CI_PAC = 20364218 AND ID_TRATAMIENTO = 3 AND NUMBER_INGRESO = 5038 AND F_ELABORACION = '2026-06-06'), NULL, '2026-06-06', 26000.00),
	(9190, 6190, 3, NULL, NULL, (SELECT ID_PRACTICA FROM PRACTICA WHERE CI_MEDICO = 10000004 AND CI_PAC = 20364218 AND ID_INTERVENCION = 12 AND CI_PERSONAL_SANITARIO = 15000006 AND F = '2026-06-06'), '2026-06-06', 15000.00),
	(9191, 6191, 1, (SELECT ID_REALIZA FROM REALIZA WHERE CI_MEDICO = 10000005 AND CI_PAC = 20364226 AND ID_DIAGN = 5 AND NUMBER_INGRESO = 5039 AND F_ELABORACION = '2026-06-07'), NULL, NULL, '2026-06-07', 5500.00),
	(9192, 6192, 2, NULL, (SELECT ID_PRESCRIPCION FROM PRESCRIBE WHERE CI_MEDICO = 10000005 AND CI_PAC = 20364226 AND ID_TRATAMIENTO = 6 AND NUMBER_INGRESO = 5039 AND F_ELABORACION = '2026-06-07'), NULL, '2026-06-07', 20000.00),
	(9193, 6193, 1, (SELECT ID_REALIZA FROM REALIZA WHERE CI_MEDICO = 10000005 AND CI_PAC = 20364226 AND ID_DIAGN = 12 AND NUMBER_INGRESO = 5039 AND F_ELABORACION = '2026-06-08'), NULL, NULL, '2026-06-08', 9000.00),
	(9194, 6194, 2, NULL, (SELECT ID_PRESCRIPCION FROM PRESCRIBE WHERE CI_MEDICO = 10000005 AND CI_PAC = 20364226 AND ID_TRATAMIENTO = 2 AND NUMBER_INGRESO = 5039 AND F_ELABORACION = '2026-06-08'), NULL, '2026-06-08', 32000.00),
	(9195, 6195, 3, NULL, NULL, (SELECT ID_PRACTICA FROM PRACTICA WHERE CI_MEDICO = 10000005 AND CI_PAC = 20364226 AND ID_INTERVENCION = 6 AND CI_PERSONAL_SANITARIO = 15000007 AND F = '2026-06-08'), '2026-06-08', 12000.00),
	(9196, 6196, 1, (SELECT ID_REALIZA FROM REALIZA WHERE CI_MEDICO = 10000008 AND CI_PAC = 20364236 AND ID_DIAGN = 14 AND NUMBER_INGRESO = 5040 AND F_ELABORACION = '2026-06-09'), NULL, NULL, '2026-06-09', 7500.00),
	(9197, 6197, 2, NULL, (SELECT ID_PRESCRIPCION FROM PRESCRIBE WHERE CI_MEDICO = 10000008 AND CI_PAC = 20364236 AND ID_TRATAMIENTO = 7 AND NUMBER_INGRESO = 5040 AND F_ELABORACION = '2026-06-09'), NULL, '2026-06-09', 38000.00),
	(9198, 6198, 1, (SELECT ID_REALIZA FROM REALIZA WHERE CI_MEDICO = 10000008 AND CI_PAC = 20364236 AND ID_DIAGN = 7 AND NUMBER_INGRESO = 5040 AND F_ELABORACION = '2026-06-10'), NULL, NULL, '2026-06-10', 8000.00),
	(9199, 6199, 2, NULL, (SELECT ID_PRESCRIPCION FROM PRESCRIBE WHERE CI_MEDICO = 10000008 AND CI_PAC = 20364236 AND ID_TRATAMIENTO = 7 AND NUMBER_INGRESO = 5040 AND F_ELABORACION = '2026-06-10'), NULL, '2026-06-10', 38000.00),
	(9200, 6200, 3, NULL, NULL, (SELECT ID_PRACTICA FROM PRACTICA WHERE CI_MEDICO = 10000008 AND CI_PAC = 20364236 AND ID_INTERVENCION = 15 AND CI_PERSONAL_SANITARIO = 15000010 AND F = '2026-06-10'), '2026-06-10', 19000.00),
	(9201, 6201, 1, (SELECT ID_REALIZA FROM REALIZA WHERE CI_MEDICO = 10000001 AND CI_PAC = 20364205 AND ID_DIAGN = 1 AND NUMBER_INGRESO = 5041 AND F_ELABORACION = '2026-07-01'), NULL, NULL, '2026-07-01', 6000.00),
	(9202, 6202, 2, NULL, (SELECT ID_PRESCRIPCION FROM PRESCRIBE WHERE CI_MEDICO = 10000001 AND CI_PAC = 20364205 AND ID_TRATAMIENTO = 1 AND NUMBER_INGRESO = 5041 AND F_ELABORACION = '2026-07-01'), NULL, '2026-07-01', 18000.00),
	(9203, 6203, 1, (SELECT ID_REALIZA FROM REALIZA WHERE CI_MEDICO = 10000001 AND CI_PAC = 20364205 AND ID_DIAGN = 20 AND NUMBER_INGRESO = 5041 AND F_ELABORACION = '2026-07-02'), NULL, NULL, '2026-07-02', 8500.00),
	(9204, 6204, 2, NULL, (SELECT ID_PRESCRIPCION FROM PRESCRIBE WHERE CI_MEDICO = 10000001 AND CI_PAC = 20364205 AND ID_TRATAMIENTO = 1 AND NUMBER_INGRESO = 5041 AND F_ELABORACION = '2026-07-02'), NULL, '2026-07-02', 18000.00),
	(9205, 6205, 3, NULL, NULL, (SELECT ID_PRACTICA FROM PRACTICA WHERE CI_MEDICO = 10000001 AND CI_PAC = 20364205 AND ID_INTERVENCION = 11 AND CI_PERSONAL_SANITARIO = 15000001 AND F = '2026-07-02'), '2026-07-02', 41000.00),
	(9206, 6206, 1, (SELECT ID_REALIZA FROM REALIZA WHERE CI_MEDICO = 10000004 AND CI_PAC = 20364212 AND ID_DIAGN = 2 AND NUMBER_INGRESO = 5042 AND F_ELABORACION = '2026-07-03'), NULL, NULL, '2026-07-03', 7000.00),
	(9207, 6207, 2, NULL, (SELECT ID_PRESCRIPCION FROM PRESCRIBE WHERE CI_MEDICO = 10000004 AND CI_PAC = 20364212 AND ID_TRATAMIENTO = 3 AND NUMBER_INGRESO = 5042 AND F_ELABORACION = '2026-07-03'), NULL, '2026-07-03', 26000.00),
	(9208, 6208, 1, (SELECT ID_REALIZA FROM REALIZA WHERE CI_MEDICO = 10000004 AND CI_PAC = 20364212 AND ID_DIAGN = 10 AND NUMBER_INGRESO = 5042 AND F_ELABORACION = '2026-07-04'), NULL, NULL, '2026-07-04', 4000.00),
	(9209, 6209, 2, NULL, (SELECT ID_PRESCRIPCION FROM PRESCRIBE WHERE CI_MEDICO = 10000004 AND CI_PAC = 20364212 AND ID_TRATAMIENTO = 11 AND NUMBER_INGRESO = 5042 AND F_ELABORACION = '2026-07-04'), NULL, '2026-07-04', 21000.00),
	(9210, 6210, 3, NULL, NULL, (SELECT ID_PRACTICA FROM PRACTICA WHERE CI_MEDICO = 10000004 AND CI_PAC = 20364212 AND ID_INTERVENCION = 12 AND CI_PERSONAL_SANITARIO = 15000006 AND F = '2026-07-04'), '2026-07-04', 15500.00),
	(9211, 6211, 1, (SELECT ID_REALIZA FROM REALIZA WHERE CI_MEDICO = 10000004 AND CI_PAC = 20364218 AND ID_DIAGN = 10 AND NUMBER_INGRESO = 5043 AND F_ELABORACION = '2026-07-05'), NULL, NULL, '2026-07-05', 4000.00),
	(9212, 6212, 2, NULL, (SELECT ID_PRESCRIPCION FROM PRESCRIBE WHERE CI_MEDICO = 10000004 AND CI_PAC = 20364218 AND ID_TRATAMIENTO = 11 AND NUMBER_INGRESO = 5043 AND F_ELABORACION = '2026-07-05'), NULL, '2026-07-05', 21000.00),
	(9213, 6213, 1, (SELECT ID_REALIZA FROM REALIZA WHERE CI_MEDICO = 10000004 AND CI_PAC = 20364218 AND ID_DIAGN = 2 AND NUMBER_INGRESO = 5043 AND F_ELABORACION = '2026-07-06'), NULL, NULL, '2026-07-06', 7000.00),
	(9214, 6214, 2, NULL, (SELECT ID_PRESCRIPCION FROM PRESCRIBE WHERE CI_MEDICO = 10000004 AND CI_PAC = 20364218 AND ID_TRATAMIENTO = 3 AND NUMBER_INGRESO = 5043 AND F_ELABORACION = '2026-07-06'), NULL, '2026-07-06', 26000.00),
	(9215, 6215, 3, NULL, NULL, (SELECT ID_PRACTICA FROM PRACTICA WHERE CI_MEDICO = 10000004 AND CI_PAC = 20364218 AND ID_INTERVENCION = 12 AND CI_PERSONAL_SANITARIO = 15000006 AND F = '2026-07-06'), '2026-07-06', 16000.00),
	(9216, 6216, 1, (SELECT ID_REALIZA FROM REALIZA WHERE CI_MEDICO = 10000012 AND CI_PAC = 20364227 AND ID_DIAGN = 3 AND NUMBER_INGRESO = 5044 AND F_ELABORACION = '2026-07-07'), NULL, NULL, '2026-07-07', 5000.00),
	(9217, 6217, 2, NULL, (SELECT ID_PRESCRIPCION FROM PRESCRIBE WHERE CI_MEDICO = 10000012 AND CI_PAC = 20364227 AND ID_TRATAMIENTO = 4 AND NUMBER_INGRESO = 5044 AND F_ELABORACION = '2026-07-07'), NULL, '2026-07-07', 24000.00),
	(9218, 6218, 1, (SELECT ID_REALIZA FROM REALIZA WHERE CI_MEDICO = 10000012 AND CI_PAC = 20364227 AND ID_DIAGN = 11 AND NUMBER_INGRESO = 5044 AND F_ELABORACION = '2026-07-08'), NULL, NULL, '2026-07-08', 3500.00),
	(9219, 6219, 2, NULL, (SELECT ID_PRESCRIPCION FROM PRESCRIBE WHERE CI_MEDICO = 10000012 AND CI_PAC = 20364227 AND ID_TRATAMIENTO = 10 AND NUMBER_INGRESO = 5044 AND F_ELABORACION = '2026-07-08'), NULL, '2026-07-08', 9000.00),
	(9220, 6220, 3, NULL, NULL, (SELECT ID_PRACTICA FROM PRACTICA WHERE CI_MEDICO = 10000012 AND CI_PAC = 20364227 AND ID_INTERVENCION = 14 AND CI_PERSONAL_SANITARIO = 15000009 AND F = '2026-07-08'), '2026-07-08', 3500.00),
	(9221, 6221, 1, (SELECT ID_REALIZA FROM REALIZA WHERE CI_MEDICO = 10000009 AND CI_PAC = 20364237 AND ID_DIAGN = 18 AND NUMBER_INGRESO = 5045 AND F_ELABORACION = '2026-07-09'), NULL, NULL, '2026-07-09', 15000.00),
	(9222, 6222, 2, NULL, (SELECT ID_PRESCRIPCION FROM PRESCRIBE WHERE CI_MEDICO = 10000009 AND CI_PAC = 20364237 AND ID_TRATAMIENTO = 9 AND NUMBER_INGRESO = 5045 AND F_ELABORACION = '2026-07-09'), NULL, '2026-07-09', 78000.00),
	(9223, 6223, 1, (SELECT ID_REALIZA FROM REALIZA WHERE CI_MEDICO = 10000009 AND CI_PAC = 20364237 AND ID_DIAGN = 19 AND NUMBER_INGRESO = 5045 AND F_ELABORACION = '2026-07-10'), NULL, NULL, '2026-07-10', 14000.00),
	(9224, 6224, 2, NULL, (SELECT ID_PRESCRIPCION FROM PRESCRIBE WHERE CI_MEDICO = 10000009 AND CI_PAC = 20364237 AND ID_TRATAMIENTO = 9 AND NUMBER_INGRESO = 5045 AND F_ELABORACION = '2026-07-10'), NULL, '2026-07-10', 78000.00),
	(9225, 6225, 3, NULL, NULL, (SELECT ID_PRACTICA FROM PRACTICA WHERE CI_MEDICO = 10000009 AND CI_PAC = 20364237 AND ID_INTERVENCION = 8 AND CI_PERSONAL_SANITARIO = 15000011 AND F = '2026-07-10'), '2026-07-10', 56000.00),
	(9226, 6226, 1, (SELECT ID_REALIZA FROM REALIZA WHERE CI_MEDICO = 10000002 AND CI_PAC = 20364206 AND ID_DIAGN = 17 AND NUMBER_INGRESO = 5046 AND F_ELABORACION = '2026-08-01'), NULL, NULL, '2026-08-01', 9000.00),
	(9227, 6227, 2, NULL, (SELECT ID_PRESCRIPCION FROM PRESCRIBE WHERE CI_MEDICO = 10000002 AND CI_PAC = 20364206 AND ID_TRATAMIENTO = 2 AND NUMBER_INGRESO = 5046 AND F_ELABORACION = '2026-08-01'), NULL, '2026-08-01', 32000.00),
	(9228, 6228, 1, (SELECT ID_REALIZA FROM REALIZA WHERE CI_MEDICO = 10000002 AND CI_PAC = 20364206 AND ID_DIAGN = 22 AND NUMBER_INGRESO = 5046 AND F_ELABORACION = '2026-08-02'), NULL, NULL, '2026-08-02', 6000.00),
	(9229, 6229, 2, NULL, (SELECT ID_PRESCRIPCION FROM PRESCRIBE WHERE CI_MEDICO = 10000002 AND CI_PAC = 20364206 AND ID_TRATAMIENTO = 2 AND NUMBER_INGRESO = 5046 AND F_ELABORACION = '2026-08-02'), NULL, '2026-08-02', 32000.00),
	(9230, 6230, 3, NULL, NULL, (SELECT ID_PRACTICA FROM PRACTICA WHERE CI_MEDICO = 10000002 AND CI_PAC = 20364206 AND ID_INTERVENCION = 3 AND CI_PERSONAL_SANITARIO = 15000003 AND F = '2026-08-02'), '2026-08-02', 36000.00),
	(9231, 6231, 1, (SELECT ID_REALIZA FROM REALIZA WHERE CI_MEDICO = 10000004 AND CI_PAC = 20364212 AND ID_DIAGN = 2 AND NUMBER_INGRESO = 5047 AND F_ELABORACION = '2026-08-03'), NULL, NULL, '2026-08-03', 7000.00),
	(9232, 6232, 2, NULL, (SELECT ID_PRESCRIPCION FROM PRESCRIBE WHERE CI_MEDICO = 10000004 AND CI_PAC = 20364212 AND ID_TRATAMIENTO = 3 AND NUMBER_INGRESO = 5047 AND F_ELABORACION = '2026-08-03'), NULL, '2026-08-03', 26000.00),
	(9233, 6233, 1, (SELECT ID_REALIZA FROM REALIZA WHERE CI_MEDICO = 10000004 AND CI_PAC = 20364212 AND ID_DIAGN = 10 AND NUMBER_INGRESO = 5047 AND F_ELABORACION = '2026-08-04'), NULL, NULL, '2026-08-04', 4000.00),
	(9234, 6234, 2, NULL, (SELECT ID_PRESCRIPCION FROM PRESCRIBE WHERE CI_MEDICO = 10000004 AND CI_PAC = 20364212 AND ID_TRATAMIENTO = 11 AND NUMBER_INGRESO = 5047 AND F_ELABORACION = '2026-08-04'), NULL, '2026-08-04', 21000.00),
	(9235, 6235, 3, NULL, NULL, (SELECT ID_PRACTICA FROM PRACTICA WHERE CI_MEDICO = 10000004 AND CI_PAC = 20364212 AND ID_INTERVENCION = 12 AND CI_PERSONAL_SANITARIO = 15000006 AND F = '2026-08-04'), '2026-08-04', 15000.00),
	(9236, 6236, 1, (SELECT ID_REALIZA FROM REALIZA WHERE CI_MEDICO = 10000009 AND CI_PAC = 20364219 AND ID_DIAGN = 19 AND NUMBER_INGRESO = 5048 AND F_ELABORACION = '2026-08-05'), NULL, NULL, '2026-08-05', 14000.00),
	(9237, 6237, 2, NULL, (SELECT ID_PRESCRIPCION FROM PRESCRIBE WHERE CI_MEDICO = 10000009 AND CI_PAC = 20364219 AND ID_TRATAMIENTO = 9 AND NUMBER_INGRESO = 5048 AND F_ELABORACION = '2026-08-05'), NULL, '2026-08-05', 78000.00),
	(9238, 6238, 1, (SELECT ID_REALIZA FROM REALIZA WHERE CI_MEDICO = 10000009 AND CI_PAC = 20364219 AND ID_DIAGN = 18 AND NUMBER_INGRESO = 5048 AND F_ELABORACION = '2026-08-06'), NULL, NULL, '2026-08-06', 15000.00),
	(9239, 6239, 2, NULL, (SELECT ID_PRESCRIPCION FROM PRESCRIBE WHERE CI_MEDICO = 10000009 AND CI_PAC = 20364219 AND ID_TRATAMIENTO = 9 AND NUMBER_INGRESO = 5048 AND F_ELABORACION = '2026-08-06'), NULL, '2026-08-06', 78000.00),
	(9240, 6240, 3, NULL, NULL, (SELECT ID_PRACTICA FROM PRACTICA WHERE CI_MEDICO = 10000009 AND CI_PAC = 20364219 AND ID_INTERVENCION = 8 AND CI_PERSONAL_SANITARIO = 15000011 AND F = '2026-08-06'), '2026-08-06', 56000.00),
	(9241, 6241, 1, (SELECT ID_REALIZA FROM REALIZA WHERE CI_MEDICO = 10000006 AND CI_PAC = 20364228 AND ID_DIAGN = 6 AND NUMBER_INGRESO = 5049 AND F_ELABORACION = '2026-08-07'), NULL, NULL, '2026-08-07', 6500.00),
	(9242, 6242, 2, NULL, (SELECT ID_PRESCRIPCION FROM PRESCRIBE WHERE CI_MEDICO = 10000006 AND CI_PAC = 20364228 AND ID_TRATAMIENTO = 12 AND NUMBER_INGRESO = 5049 AND F_ELABORACION = '2026-08-07'), NULL, '2026-08-07', 42000.00),
	(9243, 6243, 1, (SELECT ID_REALIZA FROM REALIZA WHERE CI_MEDICO = 10000006 AND CI_PAC = 20364228 AND ID_DIAGN = 13 AND NUMBER_INGRESO = 5049 AND F_ELABORACION = '2026-08-08'), NULL, NULL, '2026-08-08', 11000.00),
	(9244, 6244, 2, NULL, (SELECT ID_PRESCRIPCION FROM PRESCRIBE WHERE CI_MEDICO = 10000006 AND CI_PAC = 20364228 AND ID_TRATAMIENTO = 12 AND NUMBER_INGRESO = 5049 AND F_ELABORACION = '2026-08-08'), NULL, '2026-08-08', 42000.00),
	(9245, 6245, 3, NULL, NULL, (SELECT ID_PRACTICA FROM PRACTICA WHERE CI_MEDICO = 10000006 AND CI_PAC = 20364228 AND ID_INTERVENCION = 13 AND CI_PERSONAL_SANITARIO = 15000008 AND F = '2026-08-08'), '2026-08-08', 10000.00),
	(9246, 6246, 1, (SELECT ID_REALIZA FROM REALIZA WHERE CI_MEDICO = 10000007 AND CI_PAC = 20364238 AND ID_DIAGN = 3 AND NUMBER_INGRESO = 5050 AND F_ELABORACION = '2026-08-09'), NULL, NULL, '2026-08-09', 5000.00),
	(9247, 6247, 2, NULL, (SELECT ID_PRESCRIPCION FROM PRESCRIBE WHERE CI_MEDICO = 10000007 AND CI_PAC = 20364238 AND ID_TRATAMIENTO = 4 AND NUMBER_INGRESO = 5050 AND F_ELABORACION = '2026-08-09'), NULL, '2026-08-09', 24000.00),
	(9248, 6248, 1, (SELECT ID_REALIZA FROM REALIZA WHERE CI_MEDICO = 10000007 AND CI_PAC = 20364238 AND ID_DIAGN = 11 AND NUMBER_INGRESO = 5050 AND F_ELABORACION = '2026-08-10'), NULL, NULL, '2026-08-10', 3500.00),
	(9249, 6249, 2, NULL, (SELECT ID_PRESCRIPCION FROM PRESCRIBE WHERE CI_MEDICO = 10000007 AND CI_PAC = 20364238 AND ID_TRATAMIENTO = 10 AND NUMBER_INGRESO = 5050 AND F_ELABORACION = '2026-08-10'), NULL, '2026-08-10', 9000.00),
	(9250, 6250, 3, NULL, NULL, (SELECT ID_PRACTICA FROM PRACTICA WHERE CI_MEDICO = 10000007 AND CI_PAC = 20364238 AND ID_INTERVENCION = 14 AND CI_PERSONAL_SANITARIO = 15000009 AND F = '2026-08-10'), '2026-08-10', 4500.00),
	(9251, 6251, 1, (SELECT ID_REALIZA FROM REALIZA WHERE CI_MEDICO = 10000002 AND CI_PAC = 20364206 AND ID_DIAGN = 17 AND NUMBER_INGRESO = 5051 AND F_ELABORACION = '2026-09-01'), NULL, NULL, '2026-09-01', 9000.00),
	(9252, 6252, 2, NULL, (SELECT ID_PRESCRIPCION FROM PRESCRIBE WHERE CI_MEDICO = 10000002 AND CI_PAC = 20364206 AND ID_TRATAMIENTO = 2 AND NUMBER_INGRESO = 5051 AND F_ELABORACION = '2026-09-01'), NULL, '2026-09-01', 32000.00),
	(9253, 6253, 1, (SELECT ID_REALIZA FROM REALIZA WHERE CI_MEDICO = 10000002 AND CI_PAC = 20364206 AND ID_DIAGN = 22 AND NUMBER_INGRESO = 5051 AND F_ELABORACION = '2026-09-02'), NULL, NULL, '2026-09-02', 6000.00),
	(9254, 6254, 2, NULL, (SELECT ID_PRESCRIPCION FROM PRESCRIBE WHERE CI_MEDICO = 10000002 AND CI_PAC = 20364206 AND ID_TRATAMIENTO = 2 AND NUMBER_INGRESO = 5051 AND F_ELABORACION = '2026-09-02'), NULL, '2026-09-02', 32000.00),
	(9255, 6255, 3, NULL, NULL, (SELECT ID_PRACTICA FROM PRACTICA WHERE CI_MEDICO = 10000002 AND CI_PAC = 20364206 AND ID_INTERVENCION = 3 AND CI_PERSONAL_SANITARIO = 15000003 AND F = '2026-09-02'), '2026-09-02', 35500.00),
	(9256, 6256, 1, (SELECT ID_REALIZA FROM REALIZA WHERE CI_MEDICO = 10000011 AND CI_PAC = 20364213 AND ID_DIAGN = 1 AND NUMBER_INGRESO = 5052 AND F_ELABORACION = '2026-09-03'), NULL, NULL, '2026-09-03', 6000.00),
	(9257, 6257, 2, NULL, (SELECT ID_PRESCRIPCION FROM PRESCRIBE WHERE CI_MEDICO = 10000011 AND CI_PAC = 20364213 AND ID_TRATAMIENTO = 1 AND NUMBER_INGRESO = 5052 AND F_ELABORACION = '2026-09-03'), NULL, '2026-09-03', 18000.00),
	(9258, 6258, 1, (SELECT ID_REALIZA FROM REALIZA WHERE CI_MEDICO = 10000011 AND CI_PAC = 20364213 AND ID_DIAGN = 20 AND NUMBER_INGRESO = 5052 AND F_ELABORACION = '2026-09-04'), NULL, NULL, '2026-09-04', 8500.00),
	(9259, 6259, 2, NULL, (SELECT ID_PRESCRIPCION FROM PRESCRIBE WHERE CI_MEDICO = 10000011 AND CI_PAC = 20364213 AND ID_TRATAMIENTO = 1 AND NUMBER_INGRESO = 5052 AND F_ELABORACION = '2026-09-04'), NULL, '2026-09-04', 18000.00),
	(9260, 6260, 3, NULL, NULL, (SELECT ID_PRACTICA FROM PRACTICA WHERE CI_MEDICO = 10000011 AND CI_PAC = 20364213 AND ID_INTERVENCION = 11 AND CI_PERSONAL_SANITARIO = 15000001 AND F = '2026-09-04'), '2026-09-04', 40000.00),
	(9261, 6261, 1, (SELECT ID_REALIZA FROM REALIZA WHERE CI_MEDICO = 10000009 AND CI_PAC = 20364220 AND ID_DIAGN = 15 AND NUMBER_INGRESO = 5053 AND F_ELABORACION = '2026-09-05'), NULL, NULL, '2026-09-05', 15000.00),
	(9262, 6262, 2, NULL, (SELECT ID_PRESCRIPCION FROM PRESCRIBE WHERE CI_MEDICO = 10000009 AND CI_PAC = 20364220 AND ID_TRATAMIENTO = 9 AND NUMBER_INGRESO = 5053 AND F_ELABORACION = '2026-09-05'), NULL, '2026-09-05', 78000.00),
	(9263, 6263, 1, (SELECT ID_REALIZA FROM REALIZA WHERE CI_MEDICO = 10000009 AND CI_PAC = 20364220 AND ID_DIAGN = 19 AND NUMBER_INGRESO = 5053 AND F_ELABORACION = '2026-09-06'), NULL, NULL, '2026-09-06', 14000.00),
	(9264, 6264, 2, NULL, (SELECT ID_PRESCRIPCION FROM PRESCRIBE WHERE CI_MEDICO = 10000009 AND CI_PAC = 20364220 AND ID_TRATAMIENTO = 9 AND NUMBER_INGRESO = 5053 AND F_ELABORACION = '2026-09-06'), NULL, '2026-09-06', 78000.00),
	(9265, 6265, 3, NULL, NULL, (SELECT ID_PRACTICA FROM PRACTICA WHERE CI_MEDICO = 10000009 AND CI_PAC = 20364220 AND ID_INTERVENCION = 8 AND CI_PERSONAL_SANITARIO = 15000011 AND F = '2026-09-06'), '2026-09-06', 56000.00),
	(9266, 6266, 1, (SELECT ID_REALIZA FROM REALIZA WHERE CI_MEDICO = 10000006 AND CI_PAC = 20364229 AND ID_DIAGN = 13 AND NUMBER_INGRESO = 5054 AND F_ELABORACION = '2026-09-07'), NULL, NULL, '2026-09-07', 11000.00),
	(9267, 6267, 2, NULL, (SELECT ID_PRESCRIPCION FROM PRESCRIBE WHERE CI_MEDICO = 10000006 AND CI_PAC = 20364229 AND ID_TRATAMIENTO = 12 AND NUMBER_INGRESO = 5054 AND F_ELABORACION = '2026-09-07'), NULL, '2026-09-07', 42000.00),
	(9268, 6268, 1, (SELECT ID_REALIZA FROM REALIZA WHERE CI_MEDICO = 10000006 AND CI_PAC = 20364229 AND ID_DIAGN = 6 AND NUMBER_INGRESO = 5054 AND F_ELABORACION = '2026-09-08'), NULL, NULL, '2026-09-08', 6500.00),
	(9269, 6269, 2, NULL, (SELECT ID_PRESCRIPCION FROM PRESCRIBE WHERE CI_MEDICO = 10000006 AND CI_PAC = 20364229 AND ID_TRATAMIENTO = 12 AND NUMBER_INGRESO = 5054 AND F_ELABORACION = '2026-09-08'), NULL, '2026-09-08', 42000.00),
	(9270, 6270, 3, NULL, NULL, (SELECT ID_PRACTICA FROM PRACTICA WHERE CI_MEDICO = 10000006 AND CI_PAC = 20364229 AND ID_INTERVENCION = 13 AND CI_PERSONAL_SANITARIO = 15000008 AND F = '2026-09-08'), '2026-09-08', 10000.00),
	(9271, 6271, 1, (SELECT ID_REALIZA FROM REALIZA WHERE CI_MEDICO = 10000008 AND CI_PAC = 20364239 AND ID_DIAGN = 14 AND NUMBER_INGRESO = 5055 AND F_ELABORACION = '2026-09-09'), NULL, NULL, '2026-09-09', 7500.00),
	(9272, 6272, 2, NULL, (SELECT ID_PRESCRIPCION FROM PRESCRIBE WHERE CI_MEDICO = 10000008 AND CI_PAC = 20364239 AND ID_TRATAMIENTO = 7 AND NUMBER_INGRESO = 5055 AND F_ELABORACION = '2026-09-09'), NULL, '2026-09-09', 38000.00),
	(9273, 6273, 1, (SELECT ID_REALIZA FROM REALIZA WHERE CI_MEDICO = 10000008 AND CI_PAC = 20364239 AND ID_DIAGN = 7 AND NUMBER_INGRESO = 5055 AND F_ELABORACION = '2026-09-10'), NULL, NULL, '2026-09-10', 8000.00),
	(9274, 6274, 2, NULL, (SELECT ID_PRESCRIPCION FROM PRESCRIBE WHERE CI_MEDICO = 10000008 AND CI_PAC = 20364239 AND ID_TRATAMIENTO = 7 AND NUMBER_INGRESO = 5055 AND F_ELABORACION = '2026-09-10'), NULL, '2026-09-10', 38000.00),
	(9275, 6275, 3, NULL, NULL, (SELECT ID_PRACTICA FROM PRACTICA WHERE CI_MEDICO = 10000008 AND CI_PAC = 20364239 AND ID_INTERVENCION = 15 AND CI_PERSONAL_SANITARIO = 15000010 AND F = '2026-09-10'), '2026-09-10', 19000.00),
	(9276, 6276, 1, (SELECT ID_REALIZA FROM REALIZA WHERE CI_MEDICO = 10000003 AND CI_PAC = 20364207 AND ID_DIAGN = 4 AND NUMBER_INGRESO = 5056 AND F_ELABORACION = '2026-10-05'), NULL, NULL, '2026-10-05', 4500.00),
	(9277, 6277, 2, NULL, (SELECT ID_PRESCRIPCION FROM PRESCRIBE WHERE CI_MEDICO = 10000003 AND CI_PAC = 20364207 AND ID_TRATAMIENTO = 5 AND NUMBER_INGRESO = 5056 AND F_ELABORACION = '2026-10-05'), NULL, '2026-10-05', 12000.00),
	(9278, 6278, 1, (SELECT ID_REALIZA FROM REALIZA WHERE CI_MEDICO = 10000003 AND CI_PAC = 20364207 AND ID_DIAGN = 21 AND NUMBER_INGRESO = 5056 AND F_ELABORACION = '2026-10-06'), NULL, NULL, '2026-10-06', 9500.00),
	(9279, 6279, 2, NULL, (SELECT ID_PRESCRIPCION FROM PRESCRIBE WHERE CI_MEDICO = 10000003 AND CI_PAC = 20364207 AND ID_TRATAMIENTO = 2 AND NUMBER_INGRESO = 5056 AND F_ELABORACION = '2026-10-06'), NULL, '2026-10-06', 32000.00),
	(9280, 6280, 3, NULL, NULL, (SELECT ID_PRACTICA FROM PRACTICA WHERE CI_MEDICO = 10000003 AND CI_PAC = 20364207 AND ID_INTERVENCION = 5 AND CI_PERSONAL_SANITARIO = 15000005 AND F = '2026-10-06'), '2026-10-06', 6500.00),
	(9281, 6281, 1, (SELECT ID_REALIZA FROM REALIZA WHERE CI_MEDICO = 10000008 AND CI_PAC = 20364214 AND ID_DIAGN = 7 AND NUMBER_INGRESO = 5057 AND F_ELABORACION = '2026-10-22'), NULL, NULL, '2026-10-22', 8000.00),
	(9282, 6282, 2, NULL, (SELECT ID_PRESCRIPCION FROM PRESCRIBE WHERE CI_MEDICO = 10000008 AND CI_PAC = 20364214 AND ID_TRATAMIENTO = 7 AND NUMBER_INGRESO = 5057 AND F_ELABORACION = '2026-10-22'), NULL, '2026-10-22', 38000.00),
	(9283, 6283, 1, (SELECT ID_REALIZA FROM REALIZA WHERE CI_MEDICO = 10000008 AND CI_PAC = 20364214 AND ID_DIAGN = 14 AND NUMBER_INGRESO = 5057 AND F_ELABORACION = '2026-10-23'), NULL, NULL, '2026-10-23', 7500.00),
	(9284, 6284, 2, NULL, (SELECT ID_PRESCRIPCION FROM PRESCRIBE WHERE CI_MEDICO = 10000008 AND CI_PAC = 20364214 AND ID_TRATAMIENTO = 7 AND NUMBER_INGRESO = 5057 AND F_ELABORACION = '2026-10-23'), NULL, '2026-10-23', 38000.00),
	(9285, 6285, 3, NULL, NULL, (SELECT ID_PRACTICA FROM PRACTICA WHERE CI_MEDICO = 10000008 AND CI_PAC = 20364214 AND ID_INTERVENCION = 15 AND CI_PERSONAL_SANITARIO = 15000010 AND F = '2026-10-23'), '2026-10-23', 18000.00),
	(9286, 6286, 1, (SELECT ID_REALIZA FROM REALIZA WHERE CI_MEDICO = 10000009 AND CI_PAC = 20364220 AND ID_DIAGN = 15 AND NUMBER_INGRESO = 5058 AND F_ELABORACION = '2026-10-24'), NULL, NULL, '2026-10-24', 15000.00),
	(9287, 6287, 2, NULL, (SELECT ID_PRESCRIPCION FROM PRESCRIBE WHERE CI_MEDICO = 10000009 AND CI_PAC = 20364220 AND ID_TRATAMIENTO = 9 AND NUMBER_INGRESO = 5058 AND F_ELABORACION = '2026-10-24'), NULL, '2026-10-24', 78000.00),
	(9288, 6288, 1, (SELECT ID_REALIZA FROM REALIZA WHERE CI_MEDICO = 10000009 AND CI_PAC = 20364220 AND ID_DIAGN = 19 AND NUMBER_INGRESO = 5058 AND F_ELABORACION = '2026-10-25'), NULL, NULL, '2026-10-25', 14000.00),
	(9289, 6289, 2, NULL, (SELECT ID_PRESCRIPCION FROM PRESCRIBE WHERE CI_MEDICO = 10000009 AND CI_PAC = 20364220 AND ID_TRATAMIENTO = 9 AND NUMBER_INGRESO = 5058 AND F_ELABORACION = '2026-10-25'), NULL, '2026-10-25', 78000.00),
	(9290, 6290, 3, NULL, NULL, (SELECT ID_PRACTICA FROM PRACTICA WHERE CI_MEDICO = 10000009 AND CI_PAC = 20364220 AND ID_INTERVENCION = 8 AND CI_PERSONAL_SANITARIO = 15000011 AND F = '2026-10-25'), '2026-10-25', 55500.00),
	(9291, 6291, 1, (SELECT ID_REALIZA FROM REALIZA WHERE CI_MEDICO = 10000012 AND CI_PAC = 20364230 AND ID_DIAGN = 3 AND NUMBER_INGRESO = 5059 AND F_ELABORACION = '2026-10-26'), NULL, NULL, '2026-10-26', 5000.00),
	(9292, 6292, 2, NULL, (SELECT ID_PRESCRIPCION FROM PRESCRIBE WHERE CI_MEDICO = 10000012 AND CI_PAC = 20364230 AND ID_TRATAMIENTO = 4 AND NUMBER_INGRESO = 5059 AND F_ELABORACION = '2026-10-26'), NULL, '2026-10-26', 24000.00),
	(9293, 6293, 1, (SELECT ID_REALIZA FROM REALIZA WHERE CI_MEDICO = 10000012 AND CI_PAC = 20364230 AND ID_DIAGN = 11 AND NUMBER_INGRESO = 5059 AND F_ELABORACION = '2026-10-27'), NULL, NULL, '2026-10-27', 3500.00),
	(9294, 6294, 2, NULL, (SELECT ID_PRESCRIPCION FROM PRESCRIBE WHERE CI_MEDICO = 10000012 AND CI_PAC = 20364230 AND ID_TRATAMIENTO = 10 AND NUMBER_INGRESO = 5059 AND F_ELABORACION = '2026-10-27'), NULL, '2026-10-27', 9000.00),
	(9295, 6295, 3, NULL, NULL, (SELECT ID_PRACTICA FROM PRACTICA WHERE CI_MEDICO = 10000012 AND CI_PAC = 20364230 AND ID_INTERVENCION = 14 AND CI_PERSONAL_SANITARIO = 15000009 AND F = '2026-10-27'), '2026-10-27', 3500.00),
	(9296, 6296, 1, (SELECT ID_REALIZA FROM REALIZA WHERE CI_MEDICO = 10000007 AND CI_PAC = 20364240 AND ID_DIAGN = 11 AND NUMBER_INGRESO = 5060 AND F_ELABORACION = '2026-10-28'), NULL, NULL, '2026-10-28', 3500.00),
	(9297, 6297, 2, NULL, (SELECT ID_PRESCRIPCION FROM PRESCRIBE WHERE CI_MEDICO = 10000007 AND CI_PAC = 20364240 AND ID_TRATAMIENTO = 10 AND NUMBER_INGRESO = 5060 AND F_ELABORACION = '2026-10-28'), NULL, '2026-10-28', 9000.00),
	(9298, 6298, 1, (SELECT ID_REALIZA FROM REALIZA WHERE CI_MEDICO = 10000007 AND CI_PAC = 20364240 AND ID_DIAGN = 3 AND NUMBER_INGRESO = 5060 AND F_ELABORACION = '2026-10-29'), NULL, NULL, '2026-10-29', 5000.00),
	(9299, 6299, 2, NULL, (SELECT ID_PRESCRIPCION FROM PRESCRIBE WHERE CI_MEDICO = 10000007 AND CI_PAC = 20364240 AND ID_TRATAMIENTO = 4 AND NUMBER_INGRESO = 5060 AND F_ELABORACION = '2026-10-29'), NULL, '2026-10-29', 24000.00),
	(9300, 6300, 3, NULL, NULL, (SELECT ID_PRACTICA FROM PRACTICA WHERE CI_MEDICO = 10000007 AND CI_PAC = 20364240 AND ID_INTERVENCION = 14 AND CI_PERSONAL_SANITARIO = 15000009 AND F = '2026-10-29'), '2026-10-29', 4500.00);

-- >>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
-- INICIO: 07_efectos_secundarios.sql
-- <<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
-- ============================================================================
-- Fase 7 - Efectos secundarios (PostgreSQL)
-- Esquema destino: "OLTP"
--
-- Generado por oltp/datos_prueba/generar_datos.py.
-- No editar a mano: los cambios deben hacerse en el generador.
--
-- Contenido: 20 efectos secundarios, 2 por area.
-- La fecha cae dentro del periodo de la prescripcion asociada.
--
-- Requiere: 01_catalogos.sql, 02_maestros.sql, 03_polizas.sql,
--           04_ingresos_ocupaciones.sql y 05_servicios.sql.
-- ============================================================================

SET search_path TO "OLTP";

TRUNCATE TABLE "OLTP".EFECTO_SECUNDARIO_PACIENTE CASCADE;

-- ============================================================================
-- Efectos secundarios por prescripcion
-- ============================================================================
INSERT INTO EFECTO_SECUNDARIO_PACIENTE (ID_EFECTO, ID_PRESCRIPCION, FECHA, DESCRIPCION, GRAVEDAD) VALUES
	(4001, (SELECT ID_PRESCRIPCION FROM PRESCRIBE WHERE CI_MEDICO = 10000001 AND CI_PAC = 20364201 AND ID_TRATAMIENTO = 1 AND NUMBER_INGRESO = 5001 AND F_ELABORACION = '2025-11-01'), '2025-11-01', 'MAREO LEVE AL INCORPORARSE', 'LEVE'),  -- ingreso 5001 area 1 tratamiento 1
	(4002, (SELECT ID_PRESCRIPCION FROM PRESCRIBE WHERE CI_MEDICO = 10000001 AND CI_PAC = 20364209 AND ID_TRATAMIENTO = 1 AND NUMBER_INGRESO = 5017 AND F_ELABORACION = '2026-02-03'), '2026-02-07', 'MAREO LEVE AL INCORPORARSE', 'GRAVE'),  -- ingreso 5017 area 1 tratamiento 1
	(4003, (SELECT ID_PRESCRIPCION FROM PRESCRIBE WHERE CI_MEDICO = 10000002 AND CI_PAC = 20364202 AND ID_TRATAMIENTO = 2 AND NUMBER_INGRESO = 5021 AND F_ELABORACION = '2026-03-02'), '2026-03-04', 'NAUSEAS Y DIARREA', 'MODERADO'),  -- ingreso 5021 area 2 tratamiento 2
	(4004, (SELECT ID_PRESCRIPCION FROM PRESCRIBE WHERE CI_MEDICO = 10000002 AND CI_PAC = 20364206 AND ID_TRATAMIENTO = 2 AND NUMBER_INGRESO = 5046 AND F_ELABORACION = '2026-08-02'), '2026-08-06', 'NAUSEAS Y DIARREA', 'MODERADO'),  -- ingreso 5046 area 2 tratamiento 2
	(4005, (SELECT ID_PRESCRIPCION FROM PRESCRIBE WHERE CI_MEDICO = 10000003 AND CI_PAC = 20364207 AND ID_TRATAMIENTO = 5 AND NUMBER_INGRESO = 5056 AND F_ELABORACION = '2026-10-05'), '2026-10-06', 'IRRITACION LOCAL EN LA PIEL', 'MODERADO'),  -- ingreso 5056 area 3 tratamiento 5
	(4006, (SELECT ID_PRESCRIPCION FROM PRESCRIBE WHERE CI_MEDICO = 10000003 AND CI_PAC = 20364203 AND ID_TRATAMIENTO = 5 AND NUMBER_INGRESO = 5026 AND F_ELABORACION = '2026-04-01'), '2026-04-02', 'IRRITACION LOCAL EN LA PIEL', 'GRAVE'),  -- ingreso 5026 area 3 tratamiento 5
	(4007, (SELECT ID_PRESCRIPCION FROM PRESCRIBE WHERE CI_MEDICO = 10000004 AND CI_PAC = 20364218 AND ID_TRATAMIENTO = 3 AND NUMBER_INGRESO = 5038 AND F_ELABORACION = '2026-06-06'), '2026-06-09', 'HIPOGLUCEMIA TRANSITORIA', 'MODERADO'),  -- ingreso 5038 area 4 tratamiento 3
	(4008, (SELECT ID_PRESCRIPCION FROM PRESCRIBE WHERE CI_MEDICO = 10000004 AND CI_PAC = 20364216 AND ID_TRATAMIENTO = 3 AND NUMBER_INGRESO = 5013 AND F_ELABORACION = '2026-01-05'), '2026-01-05', 'HIPOGLUCEMIA TRANSITORIA', 'LEVE'),  -- ingreso 5013 area 4 tratamiento 3
	(4009, (SELECT ID_PRESCRIPCION FROM PRESCRIBE WHERE CI_MEDICO = 10000005 AND CI_PAC = 20364217 AND ID_TRATAMIENTO = 6 AND NUMBER_INGRESO = 5023 AND F_ELABORACION = '2026-03-05'), '2026-03-05', 'DOLOR ABDOMINAL', 'GRAVE'),  -- ingreso 5023 area 5 tratamiento 6
	(4010, (SELECT ID_PRESCRIPCION FROM PRESCRIBE WHERE CI_MEDICO = 10000005 AND CI_PAC = 20364225 AND ID_TRATAMIENTO = 2 AND NUMBER_INGRESO = 5029 AND F_ELABORACION = '2026-04-08'), '2026-04-10', 'NAUSEAS Y DIARREA', 'GRAVE'),  -- ingreso 5029 area 5 tratamiento 2
	(4011, (SELECT ID_PRESCRIPCION FROM PRESCRIBE WHERE CI_MEDICO = 10000006 AND CI_PAC = 20364232 AND ID_TRATAMIENTO = 12 AND NUMBER_INGRESO = 5010 AND F_ELABORACION = '2025-12-10'), '2025-12-10', 'MAREO Y SOMNOLENCIA', 'MODERADO'),  -- ingreso 5010 area 6 tratamiento 12
	(4012, (SELECT ID_PRESCRIPCION FROM PRESCRIBE WHERE CI_MEDICO = 10000006 AND CI_PAC = 20364229 AND ID_TRATAMIENTO = 12 AND NUMBER_INGRESO = 5054 AND F_ELABORACION = '2026-09-08'), '2026-09-10', 'MAREO Y SOMNOLENCIA', 'MODERADO'),  -- ingreso 5054 area 6 tratamiento 12
	(4013, (SELECT ID_PRESCRIPCION FROM PRESCRIBE WHERE CI_MEDICO = 10000012 AND CI_PAC = 20364227 AND ID_TRATAMIENTO = 4 AND NUMBER_INGRESO = 5044 AND F_ELABORACION = '2026-07-07'), '2026-07-09', 'TOS SECA Y TEMBLOR', 'GRAVE'),  -- ingreso 5044 area 7 tratamiento 4
	(4014, (SELECT ID_PRESCRIPCION FROM PRESCRIBE WHERE CI_MEDICO = 10000012 AND CI_PAC = 20364230 AND ID_TRATAMIENTO = 10 AND NUMBER_INGRESO = 5059 AND F_ELABORACION = '2026-10-27'), '2026-10-28', 'SOMNOLENCIA E IRRITABILIDAD', 'MODERADO'),  -- ingreso 5059 area 7 tratamiento 10
	(4015, (SELECT ID_PRESCRIPCION FROM PRESCRIBE WHERE CI_MEDICO = 10000008 AND CI_PAC = 20364214 AND ID_TRATAMIENTO = 7 AND NUMBER_INGRESO = 5057 AND F_ELABORACION = '2026-10-23'), '2026-10-23', 'SOMNOLENCIA DIURNA', 'LEVE'),  -- ingreso 5057 area 8 tratamiento 7
	(4016, (SELECT ID_PRESCRIPCION FROM PRESCRIBE WHERE CI_MEDICO = 10000008 AND CI_PAC = 20364236 AND ID_TRATAMIENTO = 7 AND NUMBER_INGRESO = 5040 AND F_ELABORACION = '2026-06-09'), '2026-06-09', 'SOMNOLENCIA DIURNA', 'LEVE'),  -- ingreso 5040 area 8 tratamiento 7
	(4017, (SELECT ID_PRESCRIPCION FROM PRESCRIBE WHERE CI_MEDICO = 10000009 AND CI_PAC = 20364237 AND ID_TRATAMIENTO = 9 AND NUMBER_INGRESO = 5045 AND F_ELABORACION = '2026-07-09'), '2026-07-11', 'NAUSEAS Y CAIDA DEL CABELLO', 'GRAVE'),  -- ingreso 5045 area 9 tratamiento 9
	(4018, (SELECT ID_PRESCRIPCION FROM PRESCRIBE WHERE CI_MEDICO = 10000009 AND CI_PAC = 20364220 AND ID_TRATAMIENTO = 9 AND NUMBER_INGRESO = 5053 AND F_ELABORACION = '2026-09-05'), '2026-09-07', 'NAUSEAS Y CAIDA DEL CABELLO', 'LEVE'),  -- ingreso 5053 area 9 tratamiento 9
	(4019, (SELECT ID_PRESCRIPCION FROM PRESCRIBE WHERE CI_MEDICO = 10000010 AND CI_PAC = 20364222 AND ID_TRATAMIENTO = 2 AND NUMBER_INGRESO = 5009 AND F_ELABORACION = '2025-12-08'), '2025-12-10', 'NAUSEAS Y DIARREA', 'GRAVE'),  -- ingreso 5009 area 10 tratamiento 2
	(4020, (SELECT ID_PRESCRIPCION FROM PRESCRIBE WHERE CI_MEDICO = 10000010 AND CI_PAC = 20364233 AND ID_TRATAMIENTO = 2 AND NUMBER_INGRESO = 5020 AND F_ELABORACION = '2026-02-10'), '2026-02-12', 'NAUSEAS Y DIARREA', 'LEVE');  -- ingreso 5020 area 10 tratamiento 2
