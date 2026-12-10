-- ============================================================================
-- 00. Verificacion y Snapshot del DWH e Indicadores (I01 - I08)
-- Esquema consultado: dwh (solo lectura)
--
-- Proposito:
--   Ejecutar ANTES y DESPUES de cada escenario (01, 02, 03, 99) + corrida de
--   etl/JB_MASTER_ETL.kjb para evidenciar los cambios exactos en dimensiones,
--   tablas de hechos e indicadores de Power BI.
--
-- Compatible con pgAdmin, DBeaver, DataGrip y psql.
-- Nota: En pgAdmin, si deseas ver una seccion especifica, selecciona el bloque
--       de consulta y presiona F5. El bloque 1 ofrece un resumen unificado.
-- ============================================================================

-- ============================================================================
-- 1. RESUMEN EJECUTIVO UNIFICADO (conteos DWH + presencia de registros E2E)
-- ============================================================================
SELECT 'DIM: dim_area'                AS objeto, COUNT(*)::TEXT AS valor_actual, 'Base: 10 | Con E2E: 11'  AS referencia FROM dwh.dim_area
UNION ALL
SELECT 'DIM: dim_poliza',                        COUNT(*)::TEXT,                 'Base: 42 | Con E2E: 43'                FROM dwh.dim_poliza
UNION ALL
SELECT 'DIM: dim_proveedor',                     COUNT(*)::TEXT,                 'Base: 6  | Con E2E: 7'                 FROM dwh.dim_proveedor
UNION ALL
SELECT 'DIM: dim_medicamento',                   COUNT(*)::TEXT,                 'Base: 16 | Con E2E: 17'                FROM dwh.dim_medicamento
UNION ALL
SELECT 'DIM: dim_tratamiento',                   COUNT(*)::TEXT,                 'Base: 12 | Con E2E: 13'                FROM dwh.dim_tratamiento
UNION ALL
SELECT 'DIM: dim_diagnostico',                   COUNT(*)::TEXT,                 'Base: 22 | Con E2E: 23'                FROM dwh.dim_diagnostico
UNION ALL
SELECT 'DIM: dim_intervencion',                  COUNT(*)::TEXT,                 'Base: 15 | Con E2E: 16'                FROM dwh.dim_intervencion
UNION ALL
SELECT 'DIM: dim_medico',                        COUNT(*)::TEXT,                 'Base: 12 | Con E2E: 13'                FROM dwh.dim_medico
UNION ALL
SELECT 'DIM: dim_personal_sanit',                COUNT(*)::TEXT,                 'Base: 12 | Con E2E: 13'                FROM dwh.dim_personal_sanit
UNION ALL
SELECT 'DIM: dim_paciente',                      COUNT(*)::TEXT,                 'Base: 40 | Con E2E: 41'                FROM dwh.dim_paciente
UNION ALL
SELECT 'FACT: fact_facturacion',                 COUNT(*)::TEXT,                 'Base: 300 | Esc.01: 300 | Esc.02/03: 306' FROM dwh.fact_facturacion
UNION ALL
SELECT 'FACT: fact_diagnostico',                 COUNT(*)::TEXT,                 'Base: 120 | Esc.01: 120 | Esc.02/03: 122' FROM dwh.fact_diagnostico
UNION ALL
SELECT 'FACT: fact_intervencion',                COUNT(*)::TEXT,                 'Base: 60  | Esc.01: 60  | Esc.02/03: 62'  FROM dwh.fact_intervencion
UNION ALL
SELECT 'FACT: fact_tratamiento',                 COUNT(*)::TEXT,                 'Base: 186 | Esc.01: 186 | Esc.02/03: 189' FROM dwh.fact_tratamiento
UNION ALL
SELECT 'E2E: dim_area (id=91)',
       COALESCE((SELECT descripcion_especialidad || ' (Piso ' || piso || ')' FROM dwh.dim_area WHERE id_area = 91), 'NO EXISTE'),
       'Esc.01/02: Piso 11 | Esc.03: Piso 12'
UNION ALL
SELECT 'E2E: dim_poliza (id=901)',
       COALESCE((SELECT empresa || ' (' || tipo_poliza || ')' FROM dwh.dim_poliza WHERE id_poliza = 901), 'NO EXISTE'),
       'Esc.01/02: SEGUROS HORIZONTE | Esc.03: SEGUROS HORIZONTE CA'
UNION ALL
SELECT 'E2E: dim_tratamiento (id=91)',
       COALESCE((SELECT descripcion_tratamiento || ' (' || costo || ' Bs)' FROM dwh.dim_tratamiento WHERE id_tratamiento = 91), 'NO EXISTE'),
       'Esc.01/02: 120000 Bs | Esc.03: 180000 Bs';

-- ============================================================================
-- 2. INSPECCION DE DIMENSIONES DE PRUEBA (Escenario 01 y Escenario 03)
-- ============================================================================
SELECT id_area, piso, pasillo, id_especialidad, descripcion_especialidad
FROM dwh.dim_area
WHERE id_area >= 90
ORDER BY id_area;

SELECT id_poliza, empresa, tipo_poliza, cobertura, dias_cobertura, aprobada
FROM dwh.dim_poliza
WHERE id_poliza >= 900
ORDER BY id_poliza;

SELECT pr.id_proveedor, pr.nombre AS proveedor, m.id_medicina, m.nombre_medicina,
       tr.id_tratamiento, tr.descripcion_tratamiento, tr.costo
FROM dwh.dim_proveedor pr
LEFT JOIN dwh.dim_medicamento m ON m.id_proveedor = pr.sk_dim_proveedor
LEFT JOIN dwh.dim_tratamiento tr ON tr.id_tratamiento = 91
WHERE pr.id_proveedor >= 90;

SELECT id_diagnostico, tipo_diagnostico, nombre_diagnostico, costo
FROM dwh.dim_diagnostico
WHERE id_diagnostico >= 90;

SELECT id_intervencion, tipo_intervencion, descripcion_intervencion
FROM dwh.dim_intervencion
WHERE id_intervencion >= 90;

-- ============================================================================
-- 3. I01 - Indice de Morosidad por Aseguradora (Resumen general y por trimestre)
--    Ficha: docs/fichas_indicadores/indicador_01.md
-- ============================================================================
-- 3a. Vista consolidada por aseguradora (como el grafico principal de Power BI sin filtro temporal)
SELECT
    COALESCE(p.empresa, f.tipo_cliente) AS aseguradora,
    COUNT(f.id_factura) AS total_facturas,
    SUM(f.costo_bolivares) AS monto_facturado,
    COALESCE(SUM(f.monto_pagado), 0) AS monto_pagado,
    SUM(f.costo_bolivares) - COALESCE(SUM(f.monto_pagado), 0) AS monto_pendiente,
    ROUND(
        ((SUM(f.costo_bolivares) - COALESCE(SUM(f.monto_pagado), 0))
         / NULLIF(SUM(f.costo_bolivares), 0)) * 100,
        2
    ) AS indice_morosidad_pct
FROM dwh.fact_facturacion f
LEFT JOIN dwh.dim_poliza p
    ON f.sk_dim_poliza = p.sk_dim_poliza
GROUP BY COALESCE(p.empresa, f.tipo_cliente)
ORDER BY indice_morosidad_pct DESC, aseguradora;

-- 3b. Consulta exacta de la ficha I01 (desglosada por anio y trimestre)
SELECT
    COALESCE(p.empresa, f.tipo_cliente) AS aseguradora,
    t.annio,
    t.trimestre,
    SUM(f.costo_bolivares) AS monto_facturado,
    SUM(f.monto_pagado) AS monto_pagado,
    SUM(f.costo_bolivares) - SUM(f.monto_pagado) AS monto_pendiente,
    ROUND(((SUM(f.costo_bolivares) - SUM(f.monto_pagado)) / NULLIF(SUM(f.costo_bolivares), 0)) * 100, 2) AS indice_morosidad_pct
FROM dwh.fact_facturacion f
LEFT JOIN dwh.dim_poliza p
    ON f.sk_dim_poliza = p.sk_dim_poliza
JOIN dwh.dim_tiempo t
    ON f.sk_dim_fecha_facturacion = t.sk_dim_tiempo
WHERE t.annio = 2026 AND t.trimestre = 3
GROUP BY COALESCE(p.empresa, f.tipo_cliente), t.annio, t.trimestre
ORDER BY t.annio, t.trimestre, indice_morosidad_pct DESC;

-- ============================================================================
-- 4. I02 - Ratio de Absorcion y Efectividad de Cobertura por Poliza y Servicio
--    Ficha: docs/fichas_indicadores/indicador_02.md
-- ============================================================================
SELECT
    COALESCE(p.tipo_poliza, 'SIN PÓLIZA') AS tipo_poliza,
    ts.descripcion_tipo_servicio,
    SUM(f.monto_cubierto) AS monto_cubierto,
    SUM(f.monto_paciente) AS monto_paciente,
    SUM(f.costo_bolivares) AS monto_facturado,
    ROUND((SUM(f.monto_cubierto) / NULLIF(SUM(f.costo_bolivares), 0)) * 100, 2) AS tasa_cobertura_pct
FROM dwh.fact_facturacion f
LEFT JOIN dwh.dim_poliza p
    ON f.sk_dim_poliza = p.sk_dim_poliza
JOIN dwh.dim_tipo_servicio ts
    ON f.sk_dim_tipo_servicio = ts.sk_dim_tipo_servicio
GROUP BY COALESCE(p.tipo_poliza, 'SIN PÓLIZA'), ts.descripcion_tipo_servicio
ORDER BY tipo_poliza, ts.descripcion_tipo_servicio;

-- ============================================================================
-- 5. I03 - Costo Promedio por Minuto de Quirofano segun Riesgo y Especialidad
--    Ficha: docs/fichas_indicadores/indicador_03.md
-- ============================================================================
-- 5a. Agrupado por riesgo y especialidad del medico (segun ficha I03)
SELECT
    r.descripcion_riesgo,
    m.descripcion_especialidad,
    COUNT(*) AS total_intervenciones,
    ROUND(AVG(fi.duracion)::NUMERIC, 2) AS duracion_promedio_min,
    ROUND(SUM(fi.duracion)::NUMERIC, 2) AS duracion_total_min,
    ROUND((SUM(fi.gastos_equipos + fi.honorario_equipo) / NULLIF(SUM(fi.duracion), 0))::NUMERIC, 2) AS costo_promedio_minuto_bs
FROM dwh.fact_intervencion fi
LEFT JOIN dwh.dim_riesgo r
    ON fi.sk_dim_riesgo = r.sk_dim_riesgo
JOIN dwh.dim_medico m
    ON fi.sk_dim_medico = m.sk_dim_medico
GROUP BY r.descripcion_riesgo, m.descripcion_especialidad
ORDER BY costo_promedio_minuto_bs DESC;

-- 5b. Agrupado por riesgo y tipo de intervencion (eje usado en el scatter de Power BI)
SELECT
    r.descripcion_riesgo,
    di.tipo_intervencion,
    COUNT(*) AS total_intervenciones,
    ROUND(SUM(fi.duracion)::NUMERIC, 2) AS duracion_total_min,
    ROUND((SUM(fi.gastos_equipos + fi.honorario_equipo) / NULLIF(SUM(fi.duracion), 0))::NUMERIC, 2) AS costo_promedio_minuto_bs
FROM dwh.fact_intervencion fi
LEFT JOIN dwh.dim_riesgo r
    ON fi.sk_dim_riesgo = r.sk_dim_riesgo
JOIN dwh.dim_intervencion di
    ON fi.sk_dim_intervencion = di.sk_dim_intervencion
GROUP BY r.descripcion_riesgo, di.tipo_intervencion
ORDER BY costo_promedio_minuto_bs DESC;

-- ============================================================================
-- 6. I04 - Tiempo Promedio de Cobro (DSO) por Aseguradora
--    Ficha: docs/fichas_indicadores/indicador_04.md
-- ============================================================================
SELECT
    COALESCE(p.empresa, f.tipo_cliente) AS aseguradora,
    COUNT(f.id_factura) AS facturas_pagadas,
    ROUND(AVG(tp.fecha_completa - tf.fecha_completa), 2) AS dso_dias
FROM dwh.fact_facturacion f
LEFT JOIN dwh.dim_poliza p
    ON f.sk_dim_poliza = p.sk_dim_poliza
JOIN dwh.dim_estado_factura ef
    ON f.sk_dim_estado_factura = ef.sk_dim_estado_factura
JOIN dwh.dim_tiempo tf
    ON f.sk_dim_fecha_facturacion = tf.sk_dim_tiempo
JOIN dwh.dim_tiempo tp
    ON f.sk_dim_fecha_pago = tp.sk_dim_tiempo
WHERE f.sk_dim_fecha_pago IS NOT NULL
GROUP BY COALESCE(p.empresa, f.tipo_cliente)
ORDER BY dso_dias DESC;

-- ============================================================================
-- 7. I05 - Costo Promedio por Tratamiento segun Laboratorio Proveedor
--    Ficha: docs/fichas_indicadores/indicador_05.md
-- ============================================================================
SELECT
    pr.nombre AS laboratorio_proveedor,
    COUNT(DISTINCT ft.id_prescripcion) AS total_prescripciones,
    ROUND((SUM(tr.costo) / NULLIF(COUNT(DISTINCT ft.id_prescripcion), 0))::NUMERIC, 2) AS costo_promedio_tratamiento_bs
FROM dwh.fact_tratamiento ft
JOIN dwh.dim_tratamiento tr
    ON ft.sk_dim_tratamiento = tr.sk_dim_tratamiento
JOIN dwh.dim_medicamento med
    ON ft.sk_dim_medicamento = med.sk_dim_medicina
JOIN dwh.dim_proveedor pr
    ON med.id_proveedor = pr.sk_dim_proveedor
GROUP BY pr.nombre
ORDER BY costo_promedio_tratamiento_bs DESC;

-- ============================================================================
-- 8. I06 - Estancia Hospitalaria Promedio vs. Dias Cubiertos por Seguro por Area
--    Ficha: docs/fichas_indicadores/indicador_06.md
-- ============================================================================
SELECT
    descripcion_especialidad,
    COUNT(*) AS total_ingresos,
    ROUND(AVG(cant_dias), 2) AS estancia_promedio_dias,
    ROUND(AVG(dias_cubiertos_seguro), 2) AS dias_cubiertos_promedio,
    ROUND(AVG(cant_dias) - AVG(dias_cubiertos_seguro), 2) AS brecha_estancia_no_cubierta
FROM (
    SELECT DISTINCT
        f.num_ingreso,
        a.descripcion_especialidad,
        f.cant_dias,
        f.dias_cubiertos_seguro
    FROM dwh.fact_facturacion f
    JOIN dwh.dim_area a
        ON f.sk_dim_area = a.sk_dim_area
    WHERE f.cant_dias IS NOT NULL
) estancias
GROUP BY descripcion_especialidad
ORDER BY estancia_promedio_dias DESC;

-- ============================================================================
-- 9. I07 - Demanda e Ingreso Total por Tipo de Diagnostico
--    Ficha: docs/fichas_indicadores/indicador_07.md
-- ============================================================================
SELECT
    dd.tipo_diagnostico,
    COUNT(*) AS cantidad_diagnosticos,
    ROUND(SUM(dd.costo)::NUMERIC, 2) AS ingreso_total_bs,
    ROUND((SUM(dd.costo) / NULLIF(COUNT(*), 0))::NUMERIC, 2) AS costo_promedio_unitario_bs
FROM dwh.fact_diagnostico fd
JOIN dwh.dim_diagnostico dd
    ON fd.sk_dim_diagnostico = dd.sk_dim_diagnostico
GROUP BY dd.tipo_diagnostico
ORDER BY ingreso_total_bs DESC;

-- ============================================================================
-- 10. I08 - Tasa de Incidencia Epidemiologica (Referencia: fuente EPIDEMIOLOGIA.txt)
--     Ficha: docs/fichas_indicadores/indicador_08.md
--     Nota: Esta tabla se alimenta del archivo plano EPIDEMIOLOGIA.txt, por lo
--           que permanece invariable ante inserciones transaccionales en OLTP.
-- ============================================================================
SELECT
    estado,
    enfermedad,
    situacion_actual,
    SUM(cant_casos) AS total_casos,
    SUM(cantidad_habi) AS poblacion_total,
    ROUND((SUM(cant_casos)::NUMERIC / NULLIF(SUM(cantidad_habi), 0)) * 100000, 2) AS tasa_incidencia_100k
FROM dwh.dim_registro_epidemiologico
GROUP BY estado, enfermedad, situacion_actual
ORDER BY tasa_incidencia_100k DESC;
