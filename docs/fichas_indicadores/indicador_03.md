# I03. Costo Promedio por Minuto de Quirófano según Nivel de Riesgo y Especialidad

- **Pregunta de negocio:** ¿Cuánto le cuesta operativamente al hospital cada minuto de uso de quirófano (entre equipos e instrumental más honorarios médicos) según el nivel de riesgo de la cirugía y la especialidad del área donde se realiza?
- **Proceso(s):** Intervenciones Quirúrgicas
- **Fórmula:**
  $$\text{Costo Promedio por Minuto (Bs/min)} = \frac{\sum (\texttt{gastos\_equipos} + \texttt{honorario\_equipo})}{\sum \texttt{duracion}}$$
- **Hechos y dimensiones:**
  - **Tabla de Hechos:** `dwh.fact_intervencion` (Medidas/Columnas: `gastos_equipos`, `honorario_equipo`, `duracion`).
  - **Dimensiones:** `dwh.dim_riesgo` (`descripcion_riesgo`), `dwh.dim_intervencion` (`tipo_intervencion`, `descripcion_intervencion`), `dwh.dim_medico` (`descripcion_especialidad`, `piso`), `dwh.dim_tiempo` (`annio`, `trimestre` vía `sk_dim_fecha_practica`).
- **Consulta SQL:**
  ```sql
  SELECT
      r.descripcion_riesgo,
      m.descripcion_especialidad,
      t.annio,
      t.trimestre,
      COUNT(*) AS total_intervenciones,
      ROUND(AVG(fi.duracion)::NUMERIC, 2) AS duracion_promedio_min,
      ROUND((SUM(fi.gastos_equipos + fi.honorario_equipo) / NULLIF(SUM(fi.duracion), 0))::NUMERIC, 2) AS costo_promedio_minuto_bs
  FROM dwh.fact_intervencion fi
  LEFT JOIN dwh.dim_riesgo r
      ON fi.sk_dim_riesgo = r.sk_dim_riesgo
  JOIN dwh.dim_medico m
      ON fi.sk_dim_medico = m.sk_dim_medico
  JOIN dwh.dim_tiempo t
      ON fi.sk_dim_fecha_practica = t.sk_dim_tiempo
  GROUP BY r.descripcion_riesgo, m.descripcion_especialidad, t.annio, t.trimestre
  ORDER BY costo_promedio_minuto_bs DESC;
  ```
- **Visualización:** Gráfico de dispersión donde el eje horizontal (X) muestra la duración promedio en minutos, el eje vertical (Y) muestra el costo por minuto (Bs/min), el tamaño de cada burbuja representa el volumen total de intervenciones y el color identifica el nivel de riesgo quirúrgico (`descripcion_riesgo`). Incluye filtros temporales por año y trimestre.
- **Interpretación:** Las cirugías de alta duración combinada con un alto costo por minuto representan las operaciones más críticas para la capacidad instalada del hospital. Si un procedimiento de bajo riesgo presenta un costo por minuto anormalmente elevado respecto a su histórico, indica un uso ineficiente o subutilización de equipamiento médico especializado durante la intervención.
