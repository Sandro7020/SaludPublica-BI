# I02. Ratio de Absorción y Efectividad de Cobertura por Tipo de Póliza y Servicio

- **Pregunta de negocio:** ¿Qué porcentaje del gasto hospitalario es efectivamente cubierto por las aseguradoras frente al copago directo del paciente, diferenciando pólizas principales, secundarias y atención particular (sin póliza) según el tipo de servicio?
- **Proceso(s):** Facturación
- **Fórmula:**
  $$\text{Tasa de Cobertura (\%)} = \left(\frac{\sum \texttt{monto\_cubierto}}{\sum \texttt{costo\_bolivares}}\right) \times 100$$
- **Hechos y dimensiones:**
  - **Tabla de Hechos:** `dwh.fact_facturacion` (Medidas/Columnas: `monto_cubierto`, `monto_paciente`, `costo_bolivares`, `monto_pagado`, `tipo_cliente`).
  - **Dimensiones:** `dwh.dim_poliza` (`tipo_poliza`, `aprobada`, `empresa`, `cobertura`), `dwh.dim_tipo_servicio` (`descripcion_tipo_servicio`), `dwh.dim_tiempo` (`annio`, `trimestre`).
- **Consulta SQL:**
  ```sql
  SELECT
      COALESCE(p.tipo_poliza, 'SIN PÓLIZA') AS tipo_poliza,
      ts.descripcion_tipo_servicio,
      t.annio,
      t.trimestre,
      SUM(f.monto_cubierto) AS monto_cubierto,
      SUM(f.monto_paciente) AS monto_paciente,
      SUM(f.costo_bolivares) AS monto_facturado,
      ROUND((SUM(f.monto_cubierto) / NULLIF(SUM(f.costo_bolivares), 0)) * 100, 2) AS tasa_cobertura_pct
  FROM dwh.fact_facturacion f
  LEFT JOIN dwh.dim_poliza p
      ON f.sk_dim_poliza = p.sk_dim_poliza
  JOIN dwh.dim_tipo_servicio ts
      ON f.sk_dim_tipo_servicio = ts.sk_dim_tipo_servicio
  JOIN dwh.dim_tiempo t
      ON f.sk_dim_fecha_facturacion = t.sk_dim_tiempo
  GROUP BY COALESCE(p.tipo_poliza, 'SIN PÓLIZA'), ts.descripcion_tipo_servicio, t.annio, t.trimestre
  ORDER BY t.annio, t.trimestre, tipo_poliza;
  ```
- **Visualización:** Gráfico de barras apiladas que muestre la porción cubierta por el seguro (`monto_cubierto`) frente al desembolso del paciente (`monto_paciente`), segmentado por modalidad de póliza (`PRINCIPAL`, `SECUNDARIA`, `SIN PÓLIZA`), con filtros por año, trimestre, aseguradora y tipo de servicio (`DIAGNOSTICO`, `TRATAMIENTO`, `INTERVENCION`).
- **Interpretación:** Permite dimensionar qué parte de la facturación depende del pago de bolsillo (pacientes particulares o copagos elevados) y detectar si las pólizas secundarias o ciertos tipos de servicio presentan topes de cobertura desactualizados frente a la inflación, ayudando a orientar a los pacientes en la preadmisión.
