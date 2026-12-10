# I06. Estancia Hospitalaria Promedio vs. Días Cubiertos por Seguro según Área

- **Pregunta de negocio:** ¿Cuál es la duración promedio de la hospitalización en cada área del hospital y cuántos de esos días son cubiertos por el seguro del paciente?
- **Proceso(s):** Hospitalización y Facturación (RN-04)
- **Fórmula:**
  $$\text{Estancia Promedio (días)} = \text{Promedio de } \texttt{cant\_dias} \text{ por } \texttt{num\_ingreso}$$
  $$\text{Días Cubiertos Promedio} = \text{Promedio de } \texttt{dias\_cubiertos\_seguro} \text{ por } \texttt{num\_ingreso}$$
  $$\text{Brecha de Estancia No Cubierta (días)} = \text{Estancia Promedio} - \text{Días Cubiertos Promedio}$$
- **Hechos y dimensiones:**
  - **Tabla de Hechos:** `dwh.fact_facturacion` (Medidas/Columnas: `num_ingreso`, `cant_dias`, `dias_cubiertos_seguro`).
  - **Dimensiones:** `dwh.dim_area` (`descripcion_especialidad`, `piso`), `dwh.dim_tiempo` (`annio`, `trimestre` vía `sk_dim_fecha_facturacion`).
- **Consulta SQL:**
  ```sql
  SELECT
      descripcion_especialidad,
      annio,
      trimestre,
      ROUND(AVG(cant_dias), 2) AS estancia_promedio_dias,
      ROUND(AVG(dias_cubiertos_seguro), 2) AS dias_cubiertos_promedio,
      ROUND(AVG(cant_dias) - AVG(dias_cubiertos_seguro), 2) AS brecha_estancia_no_cubierta
  FROM (
      SELECT DISTINCT
          f.num_ingreso,
          a.descripcion_especialidad,
          t.annio,
          t.trimestre,
          f.cant_dias,
          f.dias_cubiertos_seguro
      FROM dwh.fact_facturacion f
      JOIN dwh.dim_area a
          ON f.sk_dim_area = a.sk_dim_area
      JOIN dwh.dim_tiempo t
          ON f.sk_dim_fecha_facturacion = t.sk_dim_tiempo
      WHERE f.cant_dias IS NOT NULL
  ) estancias
  GROUP BY descripcion_especialidad, annio, trimestre
  ORDER BY estancia_promedio_dias DESC;
  ```
- **Visualización:** Gráfico de barras agrupadas (o columnas agrupadas) por área/especialidad comparando **Estancia Promedio (días)** frente a **Días Cubiertos por Seguro**, acompañado de la brecha de días no cubiertos en el tooltip y filtros por año y trimestre.
- **Interpretación:** Permite a la dirección médica y administrativa identificar las áreas con mayor rotación o estancias prolongadas y detectar dónde existe mayor brecha entre los días reales de cama y los días reconocidos por las aseguradoras, facilitando la gestión de capacidad de camas y la prevención de cuentas incobrables por excedentes de hospitalización.
