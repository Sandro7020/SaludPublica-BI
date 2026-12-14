# Pruebas SQL de Validación End-to-End (`OLTP → ETL → DWH → Power BI`)

Suite de scripts SQL idempotentes y reversibles para validar de fin a fin la propagación de datos desde el esquema transaccional `"OLTP"`, pasando por Pentaho Kettle (`etl/JB_MASTER_ETL.kjb`), hasta el almacén `dwh` y los indicadores en `dashboard/SanaSaludDashboard.pbix`.

Todos los scripts usan SQL estándar de PostgreSQL (compatibles con **pgAdmin, DBeaver, DataGrip y `psql`**) y utilizan **IDs reservados altos** (`91`, `901`, `1101`, `90001..90002`, `96001..96006`, `99001..99006`, `10000091`, `15000091`, `20364901`) para no interferir con los datos base (`01`–`07`).

## Archivos incluidos

| Archivo | Propósito |
| --- | --- |
| `00_verificar_dwh_indicadores.sql` | Consultas de solo lectura sobre `dwh` (resumen de conteos + indicadores **I01–I08**) para ejecutar **antes y después** de cada escenario. |
| `01_escenario_dimensiones_oltp.sql` | **Escenario 1**: Inserta únicamente nuevas dimensiones en `"OLTP"` (área `OFTALMOLOGIA`, aseguradora `SEGUROS HORIZONTE` + póliza, proveedor `LABORATORIOS BIOTECH` + medicina + tratamiento, diagnóstico `OFTALMOLOGICO`, intervención `OFTALMOLOGIA`, médico, personal sanitario, cama y paciente). |
| `02_escenario_hechos_oltp.sql` | **Escenario 2**: Inserta 2 ingresos completos (`90001` sobre dimensiones nuevas y `90002` sobre dimensiones existentes) con hospitalizaciones, diagnósticos, prescripciones, intervenciones y 6 facturas para impactar las 4 tablas `fact_*` y los indicadores **I01–I07**. |
| `03_escenario_actualizacion_oltp.sql` | **Escenario 3**: Ejecuta `UPDATE` sobre los registros de prueba (renombre de aseguradora, cambio de piso, incremento de costo del tratamiento y pago de factura pendiente) para validar SCD Tipo 1 (`InsertUpdate`) y recálculo de métricas. |
| `04_escenario_eliminacion_dimension_oltp.sql` | **Escenario 4**: Ejecuta `DELETE` únicamente en `"OLTP"` sobre las dimensiones nuevas (y los hechos del ingreso `90001`), demostrando que `TR_SYNC_DELETES_DIMENSIONES.ktr` sincroniza las bajas hacia `dwh.dim_*` sin corromper el histórico ni el ingreso `90002`. |
| `99_revertir_pruebas_e2e.sql` | Elimina todos los registros de prueba restantes (`90002` y cualquier residuo) en `"OLTP"` y `dwh` para restaurar la base al estado original. |

## Secuencia de ejecución paso a paso

### Paso 0 — Línea base
1. Con la carga base y el ETL ya ejecutados, corre `00_verificar_dwh_indicadores.sql`.
2. Toma captura o nota de los conteos iniciales (`10` áreas, `42` pólizas, `300` facturas, `120` diagnósticos, `60` intervenciones, `186` filas en `fact_tratamiento`) y de las vistas de `SanaSaludDashboard.pbix`.

### Paso 1 — Validar alta de Dimensiones (`OLTP → ETL → DWH`)
1. Ejecuta `01_escenario_dimensiones_oltp.sql` en `sanasalud_bi`.
2. Ejecuta `etl/JB_MASTER_ETL.kjb` en Pentaho Kettle.
3. Ejecuta `00_verificar_dwh_indicadores.sql` y comprueba:
   - Cada dimensión nueva aumentó en `+1`: `dim_area` (`10 → 11`, `OFTALMOLOGIA` Piso `11`), `dim_poliza` (`42 → 43`, `SEGUROS HORIZONTE`), `dim_proveedor` (`6 → 7`, `LABORATORIOS BIOTECH`), `dim_medicamento` (`16 → 17`), `dim_tratamiento` (`12 → 13`, `120.000 Bs`), `dim_diagnostico` (`22 → 23`, `OFTALMOLOGICO`), `dim_intervencion` (`15 → 16`, `OFTALMOLOGIA`), `dim_medico` (`12 → 13`), `dim_personal_sanit` (`12 → 13`), `dim_paciente` (`40 → 41`).
   - Las 4 tablas de hechos (`fact_*`) siguen intactas (`300`, `120`, `60`, `186`).

> **Nota sobre Power BI en el Paso 1:** Las nuevas dimensiones ya existen en el DWH (visibles en filtros/tablas dimensionales), pero no aparecerán como barras en los gráficos agregados hasta que tengan hechos asociados en el Paso 2.

### Paso 2 — Validar alta de Hechos e Impacto en Indicadores (`OLTP → ETL → DWH → Power BI`)
1. Ejecuta `02_escenario_hechos_oltp.sql` en `sanasalud_bi`.
2. Ejecuta `etl/JB_MASTER_ETL.kjb` en Pentaho Kettle.
3. Ejecuta `00_verificar_dwh_indicadores.sql` y pulsa **Actualizar (Refresh)** en `dashboard/SanaSaludDashboard.pbix`.
4. Verifica los siguientes cambios exactos:

| Indicador | Página Power BI | Cambio esperado (Nuevas dimensiones — Ingreso `90001`) | Cambio esperado (Dimensiones existentes — Ingreso `90002`) |
| --- | --- | --- | --- |
| **I01 Morosidad** | Costos y Póliza | Nueva barra `SEGUROS HORIZONTE`: Facturado `270.000`, Pagado `50.000`, Pendiente `220.000`, Morosidad **`81,48%`**. | Aumenta facturación (`+262.000`), pendiente (`+250.000`) y morosidad de `QUALITAS`; aumenta facturado y pagado (`+32.000`) de `CONSTITUCION`. |
| **I02 Cobertura** | Costos y Póliza | Aumenta `PRINCIPAL` en los 3 tipos de servicio (`+210.000` cubierto / `+60.000` paciente). | Aumenta copago en `PRINCIPAL / INTERVENCION` (`+240.000`) y cobertura en `SECUNDARIA / TRATAMIENTO` (`+32.000`). |
| **I03 Costo/min Quirófano** | Demanda y Especialidad | Nueva burbuja `OFTALMOLOGIA` / `ALTO`: **`2.500,00 Bs/min`** (`40 min`). | Sube el costo/min de `CIRUGIA` / `ALTO` (nueva cirugía de `5.000 Bs/min`, `50 min`). |
| **I04 DSO** | Costos y Póliza | Nueva barra `SEGUROS HORIZONTE`: **`60,00 días`** (supera umbral de 30 días). | Varía DSO de `QUALITAS` (`+1` factura pagada en `45` días) y `CONSTITUCION` (`+1` factura pagada en `5` días). |
| **I05 Costo Tratamiento** | Costos y Póliza | Nueva barra líder `LABORATORIOS BIOTECH`: **`120.000,00 Bs`** (`1` prescripción). | Aumenta prescripciones de `LABORATORIOS FARMACIA CENTRAL` (`+1` prescripción de `TRATAMIENTO 2`). |
| **I06 Estancia vs. Cubiertos** | Costos y Póliza | Nueva barra `OFTALMOLOGIA`: **`15,00 días`** estancia vs. **`10,00 días`** cubiertos (brecha **`5,00 días`**). | Eleva estancia promedio y brecha en `CIRUGIA` (`+1` ingreso de `15` días / `10` cubiertos). |
| **I07 Diagnósticos** | Demanda y Especialidad | Nueva barra `OFTALMOLOGICO`: **`1`** diagnóstico, **`50.000,00 Bs`**. | Aumenta `QUIRURGICO` en `+1` diagnóstico y `+12.000,00 Bs`. |

> **Nota sobre I08 (`dim_registro_epidemiologico`):** Este indicador se carga exclusivamente desde el archivo plano `EPIDEMIOLOGIA.txt` (solo consulta `"OLTP".ESTADO` para el `id_estado`), por lo que no varía al insertar transacciones en `"OLTP"`.

### Paso 3 — Validar Modificaciones (`UPDATE` / SCD Tipo 1 y Cobro)
1. Ejecuta `03_escenario_actualizacion_oltp.sql` en `sanasalud_bi`.
2. Ejecuta `etl/JB_MASTER_ETL.kjb` en Pentaho Kettle.
3. Ejecuta `00_verificar_dwh_indicadores.sql` y pulsa **Actualizar (Refresh)** en Power BI.
4. Verifica:
   - `dwh.dim_poliza` (`id_poliza = 901`): cambia a **`SEGUROS HORIZONTE CA`** sin duplicar fila (`43` filas).
   - `dwh.dim_area` (`id_area = 91`): cambia a **Piso `12`** (`11` filas).
   - **I05**: `LABORATORIOS BIOTECH` sube de **`120.000,00 Bs`** a **`180.000,00 Bs`**.
   - **I01**: Morosidad de `SEGUROS HORIZONTE CA` baja de **`81,48%`** a **`44,44%`** (`150.000` pagado / `120.000` pendiente).
   - **I04**: DSO de `SEGUROS HORIZONTE CA` baja de **`60,00 días`** a **`35,00 días`** (promedio de `60` y `10` días).

### Paso 4 — Validar Eliminación (`DELETE` en dimensión: `OLTP → ETL → DWH → Power BI`)
1. Ejecuta `04_escenario_eliminacion_dimension_oltp.sql` en `sanasalud_bi` (solo borra en `"OLTP"`, sin tocar `dwh`).
2. Ejecuta `etl/JB_MASTER_ETL.kjb` en Pentaho Kettle.
   - Al final del job, `TR_SYNC_DELETES_DIMENSIONES.ktr` elimina de `dwh.dim_*` únicamente las filas ausentes en `"OLTP"` que ya no están referenciadas por ninguna tabla `dwh.fact_*`, protegiendo así el histórico y las llaves foráneas.
3. Ejecuta `00_verificar_dwh_indicadores.sql` y pulsa **Actualizar (Refresh)** en Power BI.
4. Verifica:
   - Las 10 dimensiones de prueba desaparecen de `dwh.dim_*` (vuelven a sus conteos base: `10` áreas, `42` pólizas, `6` proveedores, `16` medicamentos, `12` tratamientos, `22` diagnósticos, `15` intervenciones, `12` médicos, `12` personal sanitario, `40` pacientes).
   - Las 4 tablas de hechos pasan de `(306, 122, 62, 189)` a **`(303, 121, 61, 188)`** (salen los registros del ingreso `90001`, pero se preservan los `300` base + el ingreso `90002`).
   - En Power BI desaparecen limpiamente **`SEGUROS HORIZONTE CA`** (**I01/I04**), **`OFTALMOLOGIA`** (**I03/I06**), **`LABORATORIOS BIOTECH`** (**I05**) y **`OFTALMOLOGICO`** (**I07**), mientras el resto del histórico permanece intacto y sin duplicados.

### Paso 5 — Reversión al Estado Base
1. Ejecuta `99_revertir_pruebas_e2e.sql` en `sanasalud_bi` (elimina el ingreso restante `90002` y cualquier registro de prueba).
2. Re-ejecuta `etl/JB_MASTER_ETL.kjb` y actualiza Power BI.
3. Ejecuta `validacion/validar_minimos.sql` para comprobar que la base volvió exactamente al estado base validado.
