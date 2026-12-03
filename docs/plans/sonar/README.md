🏠 [**Inicio**](../../../README.md) · 🏗️ [**Arquitectura**](../../00-arquitectura-general.md) · 🗄️ [**Base de Datos**](../../01-base-de-datos/README.md) · 🔌 [**Contratos API**](../../02-contratos-api/README.md) · 📦 [**Proyectos**](../../04-proyectos/README.md) · 📐 [**ADRs**](../../05-decisiones-adr/README.md) · 📋 [**Planes**](../README.md) · 🛡️ [**SonarQube**](./README.md)

# 🛡️ Plan Maestro de Corrección SonarQube (`Cicloud_BE` + `Cicloud_Angular`)

<span style="background:#991b1b;color:#ffffff;padding:2px 9px;border-radius:12px;font-size:0.82em;font-weight:700">8 Planes Ejecutables</span> <span style="background:#047857;color:#ffffff;padding:2px 9px;border-radius:12px;font-size:0.82em;font-weight:700">77 Issues Backend</span> <span style="background:#be123c;color:#ffffff;padding:2px 9px;border-radius:12px;font-size:0.82em;font-weight:700">143 Issues Angular</span> <span style="background:#6d28d9;color:#ffffff;padding:2px 9px;border-radius:12px;font-size:0.82em;font-weight:700">220 Issues Totales</span>

Guía operativa para consultar los resultados de SonarQube (`http://localhost:9000`) y tablero maestro de los **8 planes de corrección**, diseñados por issue atómico o agrupados **End-to-End (`Backend ↔ Frontend`)** por funcionalidad para ejecutar, probar el flujo completo y eliminar cada archivo validado.

---

## 1. 📡 Cómo Ejecutar el Escáner y Obtener los Resultados

### 1.1 Ejecutar validación con `sonar.sh`
Cada proyecto lee su `SONAR_TOKEN` desde `.sonar/.sonar.env` y publica a `http://localhost:9000`:

```bash
# Escaneo de Backend (.NET 8 -> Project Key: Cicloud_BE)
bash /home/flehuar/Proyectos/CICLOUD/CicloudBE/.sonar/sonar.sh

# Escaneo de Frontend (Angular 20 -> Project Key: Cicloud_Angular)
bash /home/flehuar/Proyectos/CICLOUD/CIcloudFEAngular/.sonar/sonar.sh
```

### 1.2 Consultar resultados por Web UI o API REST (`curl` + `jq`)
- **Dashboard Web:** `http://localhost:9000/dashboard?id=Cicloud_BE` y `http://localhost:9000/dashboard?id=Cicloud_Angular`
- **Exportación directa por API REST usando `.sonar.env`:**

```bash
# Backend (para Frontend cambia la ruta del .sonar.env y usa Cicloud_Angular)
source /home/flehuar/Proyectos/CICLOUD/CicloudBE/.sonar/.sonar.env

# Estado del Quality Gate y métricas clave
curl -sS -H "Authorization: Bearer $SONAR_TOKEN" \
  "http://localhost:9000/api/measures/component?component=Cicloud_BE&metricKeys=bugs,vulnerabilities,code_smells,security_hotspots,duplicated_lines_density" | jq .

# Total e inventario de issues abiertos
curl -sS -H "Authorization: Bearer $SONAR_TOKEN" \
  "http://localhost:9000/api/issues/search?componentKeys=Cicloud_BE&resolved=false&ps=500&p=1" > /tmp/sonar_be.json
jq '.total' /tmp/sonar_be.json
```

---

## 2. 📐 Decisiones Arquitectónicas Aprobadas

| # | Tema | Decisión Aprobada | Plan Asociado |
| :-: | :--- | :--- | :---: |
| **1** | **Cifrado en `UtilCripto.cs` (`S5344`)** | Implementar versión **`v2$`** (`PBKDF2-SHA256`, `100,000` iteraciones y salt aleatorio) con validación dual y migración transparente al iniciar sesión para no bloquear usuarios actuales. | `SNR-01` (implementado) |
| **2** | **Clases generadas en `DbModel/`** | **Sí corregir** tanto en `CicloudBE/DbModel/` como sincronizando en `CIcloudMapearDatabase` (`MotivoCese.cs` ya corregido; `RrhhObtenerProgramacionHorarioConsolidadoExcelTotal_SP.cs` pendiente). | [`SNR-40`](./SNR-40-be-reportes-programacion-consolidada-y-sp-dbmodel.md) |
| **3** | **Orígenes CORS (`S5122`)** | Restringir exclusivamente a `http://localhost:4200` (Dev/QA), `https://cicloudghb.com` y `https://ghb.com.pe` (Producción). | `SNR-02` (implementado) |
| **4** | **Scripts SQL para Producción** | **El agente jamás ejecuta `DDL`/`DML` en SQL Server.** Si algún plan requiere ejecutar un query o ajuste en BD, se genera como archivo independiente en `docs/plans/sonar/sql/SNR-XX-<nombre>.sql` (especificando si va en `GhbClientes` o en cada tenant `CICLOUD_*`) y se pausa para que **el usuario lo ejecute manualmente** en local y en Producción. *(Nota: los 45 planes iniciales —incluido `SNR-01`— se resuelven en código sin requerir scripts SQL).* | Transversal (`SNR-07`..`SNR-45`) |

> [!WARNING]
> **Regla técnica transversal para `CA1862` en EF Core (`Repository/*.cs`):** nunca pasar `StringComparison.OrdinalIgnoreCase` dentro de `.Where(...)` sobre `IQueryable<T>` de EF Core SQL Server porque falla en tiempo de ejecución (`InvalidOperationException`). En consultas EF Core sobre columnas `CI`, basta quitar `.ToLower()` redundante o ajustar `.editorconfig`; usa `StringComparison.OrdinalIgnoreCase` solo en colecciones en memoria.

---

## 3. 🔄 Ciclo de Trabajo por cada Plan

```mermaid
flowchart LR
    A["1. Abrir SNR-XX.md"] --> B["2. Aplicar cambios BE / FE\n(+ entregar .sql en sql/ si aplica)"]
    B --> C["3. Usuario ejecuta .sql (si aplica)"]
    C --> D["4. Compilar + sonar.sh (total = 0)"]
    D --> E["5. Entregar checklist y esperar\nconfirmación de pruebas manuales"]
    E --> F["6. git commit + git push\nde los 3 proyectos"]
    F --> G["7. rm SNR-XX.md (conservar .sql para Prod)"]
```

---

## 4. 🗂️ Índice de los 8 Planes Pendientes (`220` Issues)

| Plan | Alcance | Sev. Máx. | Issues (`BE`/`FE`) | Funcionalidad Impactada |
| :--- | :---: | :---: | :---: | :--- |
| [**`SNR-07`** — Validaciones Nulas y ArgumentNullException en UtilDatatableToListObject](./Revision_posterior/SNR-07-be-util-datatable-mapeo.md) | `Backend (.NET 8)` | <span style="background:#b45309;color:#fff;padding:2px 8px;border-radius:10px;font-size:0.78em;font-weight:700">MAJOR</span> | **3** (`3`/`0`) | Conversión genérica de `DataTable` a listas tipadas usada en reportes dinámicos. |
| [**`SNR-39`** — Rol de Programación Consolidada y Récord / Edición por Colaborador (BE + FE)](./SNR-39-e2e-programacion-consolidada-y-record-persona.md) | `E2E (BE ↔ FE)` | <span style="background:#991b1b;color:#fff;padding:2px 8px;border-radius:10px;font-size:0.78em;font-weight:700">BLOCKER</span> | **60** (`4`/`56`) | Pantalla **Programación Consolidada** (`prog-consolidado`) y pantalla **Récord de Programación por Persona** (`prog-persona-record` + modal `editar-programacion`). |
| [**`SNR-40`** — Reportes de Programación Consolidada (TUA SUSALUD, PDF/Excel) y Modelo SP DbModel](./SNR-40-be-reportes-programacion-consolidada-y-sp-dbmodel.md) | `Backend (.NET 8)` | <span style="background:#b45309;color:#fff;padding:2px 8px;border-radius:10px;font-size:0.78em;font-weight:700">MAJOR</span> | **34** (`34`/`0`) | Exportaciones de TUA SUSALUD, Formato de Impresión Consolidado Excel/PDF, Consolidado Unificado, Formato A-I-J Consolidado y Costeo Guardias Consolidado. |
| [**`SNR-41`** — Mantenimiento de Conceptos de Asistencia (BE + FE)](./SNR-41-e2e-concepto-asistencia.md) | `E2E (BE ↔ FE)` | <span style="background:#b45309;color:#fff;padding:2px 8px;border-radius:10px;font-size:0.78em;font-weight:700">MAJOR</span> | **10** (`1`/`9`) | Catálogo y formulario de Conceptos de Asistencia (`ConceptoAsistenciaRepository` ↔ `mant-concepto-edit`). |
| [**`SNR-42`** — Carga de Marcaciones Biométricas (.dat / Excel), Log y Mis Datos de Asistencia (BE + FE)](./SNR-42-e2e-marcaciones-reloj-y-carga-asistencia.md) | `E2E (BE ↔ FE)` | <span style="background:#b45309;color:#fff;padding:2px 8px;border-radius:10px;font-size:0.78em;font-weight:700">MAJOR</span> | **23** (`10`/`13`) | Importación de archivos `.dat`/Excel de relojes biométricos (`carga-asistencia`), consulta de asistencia del trabajador (`mis-datos-asistencia`) y reporte de log de marcaciones. |
| [**`SNR-43`** — Seguridad SQL en Evaluación de Asistencia y Motor Central de Reportes](./SNR-43-be-motor-reportes-evaluacion-asistencia.md) | `Backend (.NET 8)` | <span style="background:#b45309;color:#fff;padding:2px 8px;border-radius:10px;font-size:0.78em;font-weight:700">MAJOR</span> | **20** (`20`/`0`) | Ejecución de SPs `[rrhh].[EvaluacionAsistencia_SP]` / `EvaluacionAsistenciaPorEmpleado_SP` (`ReporteCicloudRepository`), `ReporteController` y exportación Excel de Evaluación de Asistencia. |
| [**`SNR-44`** — Solicitudes y Aprobación de Cambios de Turno / Horario (BE + FE)](./SNR-44-e2e-solicitudes-cambio-turno.md) | `E2E (BE ↔ FE)` | <span style="background:#991b1b;color:#fff;padding:2px 8px;border-radius:10px;font-size:0.78em;font-weight:700">BLOCKER</span> | **38** (`1`/`37`) | Registro, visualización de detalle y aprobación de Solicitudes de Cambio de Turno (`SolicitudCambioRepository` ↔ `AprobarSolicitudCambios`, `ver-solicitudes-cambio` y `vista-cambio-horario`). |
| [**`SNR-45`** — Registro y Aprobación de Solicitudes de Licencias y Vacaciones (BE + FE)](./SNR-45-e2e-vacaciones-y-licencias.md) | `E2E (BE ↔ FE)` | <span style="background:#b45309;color:#fff;padding:2px 8px;border-radius:10px;font-size:0.78em;font-weight:700">MAJOR</span> | **32** (`4`/`28`) | Registro y aprobación de Solicitudes de Licencia / Vacaciones (`SolicitudLicenciaRequest`, `SolicitudLicenciaRepository` ↔ `registrar-solicitud-licencia-vacaciones` y `aprobar-solicitud-licencia-vacaciones`). |
