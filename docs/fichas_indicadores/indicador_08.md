# I08. Tasa de Incidencia Epidemiológica por Estado y Enfermedad

- **Pregunta de negocio:** ¿Cuál es la tasa de incidencia de enfermedades de vigilancia epidemiológica por cada 100,000 habitantes según estado y cuál es su nivel de alerta actual (`ALARMA`, `CONTROLADO`, `EXITO`)?
- **Proceso(s):** Vigilancia Epidemiológica
- **Fórmula:**
  $$\text{Tasa de Incidencia (por 100,000 hab.)} = \left(\frac{\sum \texttt{cant\_casos}}{\sum \texttt{cantidad\_habi}}\right) \times 100{,}000$$
- **Hechos y dimensiones:**
  - **Tabla Analítica (Dimensión Aislada):** `dwh.dim_registro_epidemiologico` (Columnas: `estado`, `enfermedad`, `cant_casos`, `cantidad_habi`, `situacion_actual`).
- **Consulta SQL:**
  ```sql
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
  ```
- **Visualización:** Gráfico de barras horizontales por `estado` y `enfermedad`, mostrando la tasa de incidencia por 100,000 habitantes y coloreado por `situacion_actual` (`ALARMA` en rojo, `CONTROLADO` en amarillo/naranja, `EXITO` en verde), con segmentador por `situacion_actual` y `enfermedad`.
- **Interpretación:** Permite al equipo de epidemiología y dirección médica monitorear de forma normalizada (sin sesgo por tamaño poblacional) los focos sanitarios en situación de `ALARMA`, anticipando picos de demanda en urgencias, protocolos de aislamiento y abastecimiento de insumos específicos.
