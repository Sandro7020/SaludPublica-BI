# I07. Demanda e Ingreso Total por Tipo de Diagnóstico

- **Pregunta de negocio:** ¿Qué tipos de diagnóstico generan mayor volumen de demanda clínica y mayor ingreso total para el hospital?
- **Proceso(s):** Diagnósticos
- **Fórmula:**
  $$\text{Ingreso Total por Diagnóstico (Bs)} = \sum \texttt{dim\_diagnostico.costo}$$
  $$\text{Cantidad de Diagnósticos} = \text{Conteo de registros en } \texttt{dwh.fact\_diagnostico}$$
  $$\text{Costo Promedio Unitario (Bs)} = \frac{\text{Ingreso Total por Diagnóstico}}{\text{Cantidad de Diagnósticos}}$$
- **Hechos y dimensiones:**
  - **Tabla de Hechos:** `dwh.fact_diagnostico` (conteo de registros = cantidad de diagnósticos realizados).
  - **Dimensiones:** `dwh.dim_diagnostico` (`tipo_diagnostico`, `nombre_diagnostico`, `costo`), `dwh.dim_tiempo` (`annio`, `trimestre` vía `sk_dim_fecha_elaboracion`).
- **Consulta SQL:**
  ```sql
  SELECT
      dd.tipo_diagnostico,
      t.annio,
      t.trimestre,
      COUNT(*) AS cantidad_diagnosticos,
      ROUND(SUM(dd.costo)::NUMERIC, 2) AS ingreso_total_bs,
      ROUND((SUM(dd.costo) / NULLIF(COUNT(*), 0))::NUMERIC, 2) AS costo_promedio_unitario_bs
  FROM dwh.fact_diagnostico fd
  JOIN dwh.dim_diagnostico dd
      ON fd.sk_dim_diagnostico = dd.sk_dim_diagnostico
  JOIN dwh.dim_tiempo t
      ON fd.sk_dim_fecha_elaboracion = t.sk_dim_tiempo
  GROUP BY dd.tipo_diagnostico, t.annio, t.trimestre
  ORDER BY ingreso_total_bs DESC;
  ```
- **Visualización:** Gráfico combinado de columnas agrupadas y línea ordenado descendentemente por ingreso total: columnas con **Ingreso Total (Bs)** por `tipo_diagnostico`, línea secundaria con **Cantidad de Diagnósticos**, y **Costo Promedio Unitario** en el tooltip. Filtros por año y trimestre.
- **Interpretación:** Permite distinguir qué categorías diagnósticas impulsan realmente la facturación y la carga operativa del hospital (alto volumen vs. alto costo unitario), orientando la compra de reactivos, la asignación de equipos de diagnóstico y la revisión de tarifas.
