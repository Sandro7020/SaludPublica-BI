# I05. Costo Promedio por Tratamiento según Laboratorio Proveedor

- **Pregunta de negocio:** ¿Cuál es el costo promedio de los tratamientos prescritos a los pacientes según el laboratorio farmacéutico que provee el medicamento?
- **Proceso(s):** Tratamientos
- **Fórmula:**
  $$\text{Costo Promedio por Tratamiento (Bs)} = \frac{\text{Costo Total de Tratamientos Prescritos}}{\text{Total de Prescripciones Únicas (}\texttt{id\_prescripcion}\text{)}}$$
- **Hechos y dimensiones:**
  - **Tabla de Hechos:** `dwh.fact_tratamiento` (Columnas: `id_prescripcion`, `sk_dim_tratamiento`, `sk_dim_medicamento`).
  - **Dimensiones:** `dwh.dim_tratamiento` (`costo`, `descripcion_tratamiento`), `dwh.dim_medicamento` (`nombre_medicina`, `id_proveedor`), `dwh.dim_proveedor` (`nombre`), `dwh.dim_tiempo` (`annio` vía `sk_dim_fecha_elaboracion_pres`).
- **Consulta SQL:**
  ```sql
  SELECT
      pr.nombre AS laboratorio_proveedor,
      t.annio,
      COUNT(DISTINCT ft.id_prescripcion) AS total_prescripciones,
      ROUND((SUM(tr.costo) / NULLIF(COUNT(DISTINCT ft.id_prescripcion), 0))::NUMERIC, 2) AS costo_promedio_tratamiento_bs
  FROM dwh.fact_tratamiento ft
  JOIN dwh.dim_tratamiento tr
      ON ft.sk_dim_tratamiento = tr.sk_dim_tratamiento
  JOIN dwh.dim_medicamento med
      ON ft.sk_dim_medicamento = med.sk_dim_medicina
  JOIN dwh.dim_proveedor pr
      ON med.id_proveedor = pr.sk_dim_proveedor
  JOIN dwh.dim_tiempo t
      ON ft.sk_dim_fecha_elaboracion_pres = t.sk_dim_tiempo
  GROUP BY pr.nombre, t.annio
  ORDER BY costo_promedio_tratamiento_bs DESC;
  ```
- **Visualización:** Gráfico de columnas que compare el costo promedio por tratamiento prescrito de cada laboratorio proveedor (`dim_proveedor.nombre`), con filtro por año.
- **Interpretación:** Permite al comité de farmacia hospitalaria identificar qué laboratorios encarecen la atención terapéutica y orientar compras institucionales hacia alternativas genéricas o convenios de descuento por volumen.
