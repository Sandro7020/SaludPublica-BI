# I04. Tiempo Promedio de Cobro (DSO) por Aseguradora

- **Pregunta de negocio:** ¿Cuántos días transcurren en promedio desde la emisión de una factura hasta su cobro efectivo según la aseguradora o modalidad particular?
- **Proceso(s):** Facturación (Seguimiento de Cobro — RN-13)
- **Fórmula:**
  $$\text{Días Promedio de Cobro (DSO)} = \frac{\sum (\texttt{fecha\_pago} - \texttt{fecha\_facturacion})}{\text{Cantidad de Facturas Pagadas}}$$
- **Hechos y dimensiones:**
  - **Tabla de Hechos:** `dwh.fact_facturacion` (Columnas: `id_factura`, `sk_dim_fecha_facturacion`, `sk_dim_fecha_pago`, `tipo_cliente`).
  - **Dimensiones:** `dwh.dim_poliza` (`empresa`), `dwh.dim_estado_factura` (`descripcion_estado_factura`), `dwh.dim_tiempo` (`fecha_completa`, `annio`, `trimestre`).
- **Consulta SQL:**
  ```sql
  SELECT
      COALESCE(p.empresa, f.tipo_cliente) AS aseguradora,
      tf.annio,
      tf.trimestre,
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
  GROUP BY COALESCE(p.empresa, f.tipo_cliente), tf.annio, tf.trimestre
  ORDER BY dso_dias DESC;
  ```
- **Visualización:** Gráfico de barras horizontales ordenado descendentemente por días promedio de cobro por aseguradora, con una línea de referencia contractual (ej. `30` días) que destaque en rojo las aseguradoras por encima del plazo y en verde las que pagan a tiempo. Filtros por año y trimestre.
- **Interpretación:** Mide la velocidad real de conversión de facturación en flujo de caja. Aseguradoras que superen sistemáticamente el plazo contractual (por ejemplo, > 30 días) generan presión de liquidez al hospital y justifican la renegociación de plazos, aplicación de recargos por mora o exigencia de anticipos.
