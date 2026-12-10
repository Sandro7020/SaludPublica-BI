# Indicadores de Gestión — Hospital SanaSalud (DWH Actual)

## I01. Índice de Morosidad por Aseguradora
- **Pregunta de negocio:** ¿Qué proporción del monto facturado permanece sin cobrar por cada aseguradora y trimestre?
- **Proceso(s):** Facturación
- **Fórmula:**
  $$\text{Índice de Morosidad (\%)} = \left(\frac{\text{Monto Pendiente}}{\text{Monto Facturado}}\right) \times 100$$
  donde $\text{Monto Facturado} = \sum \texttt{costo\_bolivares}$ y $\text{Monto Pendiente} = \sum \texttt{costo\_bolivares} - \sum \texttt{monto\_pagado}$.
- **Hechos y dimensiones:**
  - **Tabla de Hechos:** `dwh.fact_facturacion` (Medidas/Columnas: `costo_bolivares`, `monto_pagado`, `id_factura`, `tipo_cliente`, `sk_dim_fecha_facturacion`, `sk_dim_fecha_pago`).
  - **Dimensiones:** `dwh.dim_poliza` (`empresa`, `tipo_poliza`), `dwh.dim_estado_factura` (`descripcion_estado_factura`), `dwh.dim_tiempo` (`annio`, `trimestre`).
- **Visualización:** Gráfico de columnas apiladas y de líneas (monto pagado vs. monto pendiente en columnas por aseguradora, acompañado de una línea secundaria con el índice de morosidad %). Filtros interactivos por año y trimestre.
- **Interpretación:** Un índice de morosidad superior al 15% o un tiempo de cobro que supere el límite contractual acordado activa alertas en el departamento de cobranzas para suspender cartas de garantía de admisión electiva, solicitar pagos de anticipos o renegociar plazos financieros.

---

## I02. Ratio de Absorción y Efectividad de Cobertura por Tipo de Póliza y Servicio
- **Pregunta de negocio:** ¿Qué porcentaje del gasto hospitalario es efectivamente cubierto por las aseguradoras frente al copago directo del paciente, diferenciando pólizas principales, secundarias y atención particular (sin póliza) según el tipo de servicio?
- **Proceso(s):** Facturación
- **Fórmula:**
  $$\text{Tasa de Cobertura (\%)} = \left(\frac{\sum \texttt{monto\_cubierto}}{\sum \texttt{costo\_bolivares}}\right) \times 100$$
- **Hechos y dimensiones:**
  - **Tabla de Hechos:** `dwh.fact_facturacion` (Medidas/Columnas: `monto_cubierto`, `monto_paciente`, `costo_bolivares`, `monto_pagado`, `tipo_cliente`).
  - **Dimensiones:** `dwh.dim_poliza` (`tipo_poliza`, `aprobada`, `empresa`, `cobertura`), `dwh.dim_tipo_servicio` (`descripcion_tipo_servicio`), `dwh.dim_tiempo` (`annio`, `trimestre`).
- **Visualización:** Gráfico de barras apiladas que muestre la porción cubierta por el seguro (`monto_cubierto`) frente al desembolso del paciente (`monto_paciente`), segmentado por modalidad de póliza (`PRINCIPAL`, `SECUNDARIA`, `SIN PÓLIZA`), con filtros por año, trimestre, aseguradora y tipo de servicio (`DIAGNOSTICO`, `TRATAMIENTO`, `INTERVENCION`).
- **Interpretación:** Permite dimensionar qué parte de la facturación depende del pago de bolsillo (pacientes particulares o copagos elevados) y detectar si las pólizas secundarias o ciertos tipos de servicio presentan topes de cobertura desactualizados frente a la inflación, ayudando a orientar a los pacientes en la preadmisión.

---

## I03. Costo Promedio por Minuto de Quirófano según Nivel de Riesgo y Especialidad
- **Pregunta de negocio:** ¿Cuánto le cuesta operativamente al hospital cada minuto de uso de quirófano (entre equipos e instrumental más honorarios médicos) según el nivel de riesgo de la cirugía y la especialidad del área donde se realiza?
- **Proceso(s):** Intervenciones Quirúrgicas
- **Fórmula:**
  $$\text{Costo Promedio por Minuto (Bs/min)} = \frac{\sum (\texttt{gastos\_equipos} + \texttt{honorario\_equipo})}{\sum \texttt{duracion}}$$
- **Hechos y dimensiones:**
  - **Tabla de Hechos:** `dwh.fact_intervencion` (Medidas/Columnas: `gastos_equipos`, `honorario_equipo`, `duracion`).
  - **Dimensiones:** `dwh.dim_riesgo` (`descripcion_riesgo`), `dwh.dim_intervencion` (`tipo_intervencion`, `descripcion_intervencion`), `dwh.dim_medico` (`descripcion_especialidad`, `piso`), `dwh.dim_tiempo` (`annio`, `trimestre` vía `sk_dim_fecha_practica`).
- **Visualización:** Gráfico de dispersión donde el eje horizontal (X) muestra la duración promedio en minutos, el eje vertical (Y) muestra el costo por minuto (Bs/min), el tamaño de cada burbuja representa el volumen total de intervenciones y el color identifica el nivel de riesgo quirúrgico (`descripcion_riesgo`). Incluye filtros temporales por año y trimestre.
- **Interpretación:** Las cirugías de alta duración combinada con un alto costo por minuto representan las operaciones más críticas para la capacidad instalada del hospital. Si un procedimiento de bajo riesgo presenta un costo por minuto anormalmente elevado respecto a su histórico, indica un uso ineficiente o subutilización de equipamiento médico especializado durante la intervención.

---

## I04. Tiempo Promedio de Cobro (DSO) por Aseguradora
- **Pregunta de negocio:** ¿Cuántos días transcurren en promedio desde la emisión de una factura hasta su cobro efectivo según la aseguradora o modalidad particular?
- **Proceso(s):** Facturación (Seguimiento de Cobro — RN-13)
- **Fórmula:**
  $$\text{Días Promedio de Cobro (DSO)} = \frac{\sum (\texttt{fecha\_pago} - \texttt{fecha\_facturacion})}{\text{Cantidad de Facturas Pagadas}}$$
- **Hechos y dimensiones:**
  - **Tabla de Hechos:** `dwh.fact_facturacion` (Columnas: `id_factura`, `sk_dim_fecha_facturacion`, `sk_dim_fecha_pago`, `tipo_cliente`).
  - **Dimensiones:** `dwh.dim_poliza` (`empresa`), `dwh.dim_estado_factura` (`descripcion_estado_factura`), `dwh.dim_tiempo` (`fecha_completa`, `annio`, `trimestre`).
- **Visualización:** Gráfico de barras horizontales ordenado descendentemente por días promedio de cobro por aseguradora, con una línea de referencia contractual (ej. `30` días) que destaque en rojo las aseguradoras por encima del plazo y en verde las que pagan a tiempo. Filtros por año y trimestre.
- **Interpretación:** Mide la velocidad real de conversión de facturación en flujo de caja. Aseguradoras que superen sistemáticamente el plazo contractual (por ejemplo, > 30 días) generan presión de liquidez al hospital y justifican la renegociación de plazos, aplicación de recargos por mora o exigencia de anticipos.

---

## I05. Costo Promedio por Tratamiento según Laboratorio Proveedor
- **Pregunta de negocio:** ¿Cuál es el costo promedio de los tratamientos prescritos a los pacientes según el laboratorio farmacéutico que provee el medicamento?
- **Proceso(s):** Tratamientos
- **Fórmula:**
  $$\text{Costo Promedio por Tratamiento (Bs)} = \frac{\text{Costo Total de Tratamientos Prescritos}}{\text{Total de Prescripciones Únicas (}\texttt{id\_prescripcion}\text{)}}$$
- **Hechos y dimensiones:**
  - **Tabla de Hechos:** `dwh.fact_tratamiento` (Columnas: `id_prescripcion`, `sk_dim_tratamiento`, `sk_dim_medicamento`).
  - **Dimensiones:** `dwh.dim_tratamiento` (`costo`, `descripcion_tratamiento`), `dwh.dim_medicamento` (`nombre_medicina`, `id_proveedor`), `dwh.dim_proveedor` (`nombre`), `dwh.dim_tiempo` (`annio` vía `sk_dim_fecha_elaboracion_pres`).
- **Visualización:** Gráfico de columnas que compare el costo promedio por tratamiento prescrito de cada laboratorio proveedor (`dim_proveedor.nombre`), con filtro por año.
- **Interpretación:** Permite al comité de farmacia hospitalaria identificar qué laboratorios encarecen la atención terapéutica y orientar compras institucionales hacia alternativas genéricas o convenios de descuento por volumen.

---

## I06. Estancia Hospitalaria Promedio vs. Días Cubiertos por Seguro según Área
- **Pregunta de negocio:** ¿Cuál es la duración promedio de la hospitalización en cada área del hospital y cuántos de esos días son cubiertos por el seguro del paciente?
- **Proceso(s):** Hospitalización y Facturación (RN-04)
- **Fórmula:**
  $$\text{Estancia Promedio (días)} = \text{Promedio de } \texttt{cant\_dias} \text{ por } \texttt{num\_ingreso}$$
  $$\text{Días Cubiertos Promedio} = \text{Promedio de } \texttt{dias\_cubiertos\_seguro} \text{ por } \texttt{num\_ingreso}$$
  $$\text{Brecha de Estancia No Cubierta (días)} = \text{Estancia Promedio} - \text{Días Cubiertos Promedio}$$
- **Hechos y dimensiones:**
  - **Tabla de Hechos:** `dwh.fact_facturacion` (Medidas/Columnas: `num_ingreso`, `cant_dias`, `dias_cubiertos_seguro`).
  - **Dimensiones:** `dwh.dim_area` (`descripcion_especialidad`, `piso`), `dwh.dim_tiempo` (`annio`, `trimestre` vía `sk_dim_fecha_facturacion`).
- **Visualización:** Gráfico de barras agrupadas (o columnas agrupadas) por área/especialidad comparando **Estancia Promedio (días)** frente a **Días Cubiertos por Seguro**, acompañado de la brecha de días no cubiertos en el tooltip y filtros por año y trimestre.
- **Interpretación:** Permite a la dirección médica y administrativa identificar las áreas con mayor rotación o estancias prolongadas y detectar dónde existe mayor brecha entre los días reales de cama y los días reconocidos por las aseguradoras, facilitando la gestión de capacidad de camas y la prevención de cuentas incobrables por excedentes de hospitalización.

---

## I07. Demanda e Ingreso Total por Tipo de Diagnóstico
- **Pregunta de negocio:** ¿Qué tipos de diagnóstico generan mayor volumen de demanda clínica y mayor ingreso total para el hospital?
- **Proceso(s):** Diagnósticos
- **Fórmula:**
  $$\text{Ingreso Total por Diagnóstico (Bs)} = \sum \texttt{dim\_diagnostico.costo}$$
  $$\text{Cantidad de Diagnósticos} = \text{Conteo de registros en } \texttt{dwh.fact\_diagnostico}$$
  $$\text{Costo Promedio Unitario (Bs)} = \frac{\text{Ingreso Total por Diagnóstico}}{\text{Cantidad de Diagnósticos}}$$
- **Hechos y dimensiones:**
  - **Tabla de Hechos:** `dwh.fact_diagnostico` (conteo de registros = cantidad de diagnósticos realizados).
  - **Dimensiones:** `dwh.dim_diagnostico` (`tipo_diagnostico`, `nombre_diagnostico`, `costo`), `dwh.dim_tiempo` (`annio`, `trimestre` vía `sk_dim_fecha_elaboracion`).
- **Visualización:** Gráfico combinado de columnas agrupadas y línea ordenado descendentemente por ingreso total: columnas con **Ingreso Total (Bs)** por `tipo_diagnostico`, línea secundaria con **Cantidad de Diagnósticos**, y **Costo Promedio Unitario** en el tooltip. Filtros por año y trimestre.
- **Interpretación:** Permite distinguir qué categorías diagnósticas impulsan realmente la facturación y la carga operativa del hospital (alto volumen vs. alto costo unitario), orientando la compra de reactivos, la asignación de equipos de diagnóstico y la revisión de tarifas.

---

## I08. Tasa de Incidencia Epidemiológica por Estado y Enfermedad
- **Pregunta de negocio:** ¿Cuál es la tasa de incidencia de enfermedades de vigilancia epidemiológica por cada 100,000 habitantes según estado y cuál es su nivel de alerta actual (`ALARMA`, `CONTROLADO`, `EXITO`)?
- **Proceso(s):** Vigilancia Epidemiológica
- **Fórmula:**
  $$\text{Tasa de Incidencia (por 100,000 hab.)} = \left(\frac{\sum \texttt{cant\_casos}}{\sum \texttt{cantidad\_habi}}\right) \times 100{,}000$$
- **Hechos y dimensiones:**
  - **Tabla Analítica (Dimensión Aislada):** `dwh.dim_registro_epidemiologico` (Columnas: `estado`, `enfermedad`, `cant_casos`, `cantidad_habi`, `situacion_actual`).
- **Visualización:** Gráfico de barras horizontales por `estado` y `enfermedad`, mostrando la tasa de incidencia por 100,000 habitantes y coloreado por `situacion_actual` (`ALARMA` en rojo, `CONTROLADO` en amarillo/naranja, `EXITO` en verde), con segmentador por `situacion_actual` y `enfermedad`.
- **Interpretación:** Permite al equipo de epidemiología y dirección médica monitorear de forma normalizada (sin sesgo por tamaño poblacional) los focos sanitarios en situación de `ALARMA`, anticipando picos de demanda en urgencias, protocolos de aislamiento y abastecimiento de insumos específicos.
