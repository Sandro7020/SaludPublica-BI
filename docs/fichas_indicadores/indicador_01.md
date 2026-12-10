# I01. Índice de Morosidad por Aseguradora

- **Pregunta de negocio:** ¿Qué proporción del monto facturado permanece sin cobrar por cada aseguradora y trimestre?
- **Proceso(s):** Facturación
- **Fórmula:**
  $$\text{Índice de Morosidad (\%)} = \left(\frac{\text{Monto Pendiente}}{\text{Monto Facturado}}\right) \times 100$$
  donde $\text{Monto Facturado} = \sum \texttt{costo\_bolivares}$ y $\text{Monto Pendiente} = \sum \texttt{costo\_bolivares} - \sum \texttt{monto\_pagado}$.
- **Hechos y dimensiones:**
  - **Tabla de Hechos:** `dwh.fact_facturacion` (Medidas/Columnas: `costo_bolivares`, `monto_pagado`, `id_factura`, `tipo_cliente`, `sk_dim_fecha_facturacion`, `sk_dim_fecha_pago`).
  - **Dimensiones:** `dwh.dim_poliza` (`empresa`, `tipo_poliza`), `dwh.dim_estado_factura` (`descripcion_estado_factura`), `dwh.dim_tiempo` (`annio`, `trimestre`).
- **Consulta SQL:**
  ```sql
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
  GROUP BY COALESCE(p.empresa, f.tipo_cliente), t.annio, t.trimestre
  ORDER BY t.annio, t.trimestre, indice_morosidad_pct DESC;
  ```
- **Visualización:** Gráfico de columnas apiladas y de líneas (monto pagado vs. monto pendiente en columnas por aseguradora, acompañado de una línea secundaria con el índice de morosidad %). Filtros interactivos por año y trimestre.
- **Interpretación:** Un índice de morosidad superior al 15% o un tiempo de cobro que supere el límite contractual acordado activa alertas en el departamento de cobranzas para suspender cartas de garantía de admisión electiva, solicitar pagos de anticipos o renegociar plazos financieros.
