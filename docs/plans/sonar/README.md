🏠 [**Inicio**](../../../README.md) · 🏗️ [**Arquitectura**](../../00-arquitectura-general.md) · 🗄️ [**Base de Datos**](../../01-base-de-datos/README.md) · 🔌 [**Contratos API**](../../02-contratos-api/README.md) · 📦 [**Proyectos**](../../04-proyectos/README.md) · 📐 [**ADRs**](../../05-decisiones-adr/README.md) · 📋 [**Planes**](../README.md) · 🛡️ [**SonarQube**](./README.md)

# 🛡️ Plan Maestro de Corrección SonarQube (`Cicloud_BE` + `Cicloud_Angular`)

<span style="background:#991b1b;color:#ffffff;padding:2px 9px;border-radius:12px;font-size:0.82em;font-weight:700">45 Planes Ejecutables</span> <span style="background:#047857;color:#ffffff;padding:2px 9px;border-radius:12px;font-size:0.82em;font-weight:700">287 Issues Backend</span> <span style="background:#be123c;color:#ffffff;padding:2px 9px;border-radius:12px;font-size:0.82em;font-weight:700">443 Issues Angular</span> <span style="background:#6d28d9;color:#ffffff;padding:2px 9px;border-radius:12px;font-size:0.82em;font-weight:700">730 Issues Totales</span>

Guía operativa para consultar los resultados de SonarQube (`http://localhost:9000`) y tablero maestro de los **45 planes de corrección**, diseñados por issue atómico o agrupados **End-to-End (`Backend ↔ Frontend`)** por funcionalidad para ejecutar, probar el flujo completo y eliminar cada archivo validado.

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
| **1** | **Cifrado en `UtilCripto.cs` (`S5344`)** | Implementar versión **`v2$`** (`PBKDF2-SHA256`, `100,000` iteraciones y salt aleatorio) con validación dual y migración transparente al iniciar sesión para no bloquear usuarios actuales. | [`SNR-01`](./SNR-01-e2e-seguridad-cripto-v2-login.md) |
| **2** | **Clases generadas en `DbModel/`** | **Sí corregir** tanto en `CicloudBE/DbModel/` como sincronizando en `CIcloudMapearDatabase` (`MotivoCese.cs` y `RrhhObtenerProgramacionHorarioConsolidadoExcelTotal_SP.cs`). | [`SNR-30`](./SNR-30-be-dbmodel-motivo-cese.md) · [`SNR-40`](./SNR-40-be-reportes-programacion-consolidada-y-sp-dbmodel.md) |
| **3** | **Orígenes CORS (`S5122`)** | Restringir exclusivamente a `http://localhost:4200` (Dev/QA), `https://cicloudghb.com` y `https://ghb.com.pe` (Producción). | [`SNR-02`](./SNR-02-e2e-seguridad-cors-origenes.md) |
| **4** | **Scripts SQL para Producción** | **El agente jamás ejecuta `DDL`/`DML` en SQL Server.** Si algún plan requiere ejecutar un query o ajuste en BD, se genera como archivo independiente en `docs/plans/sonar/sql/SNR-XX-<nombre>.sql` (especificando si va en `GhbClientes` o en cada tenant `CICLOUD_*`) y se pausa para que **el usuario lo ejecute manualmente** en local y en Producción. *(Nota: los 45 planes iniciales —incluido `SNR-01`— se resuelven en código sin requerir scripts SQL).* | Transversal (`SNR-01`..`SNR-45`) |

> [!WARNING]
> **Regla técnica transversal para `CA1862` en EF Core (`Repository/*.cs`):** nunca pasar `StringComparison.OrdinalIgnoreCase` dentro de `.Where(...)` sobre `IQueryable<T>` de EF Core SQL Server porque falla en tiempo de ejecución (`InvalidOperationException`). En consultas EF Core sobre columnas `CI`, basta quitar `.ToLower()` redundante o ajustar `.editorconfig`; usa `StringComparison.OrdinalIgnoreCase` solo en colecciones en memoria.

---

## 3. 🔄 Ciclo de Trabajo por cada Plan

```mermaid
flowchart LR
    A["1. Abrir SNR-XX.md"] --> B["2. Aplicar cambios BE / FE\n(+ entregar .sql en sql/ si aplica)"]
    B --> C["3. Usuario ejecuta .sql (si aplica)\ny valida pantalla"]
    C --> D["4. Ejecutar sonar.sh (total = 0)"]
    D --> E["5. rm SNR-XX.md (conservar .sql para Prod)"]
```

---

## 4. 🗂️ Índice de los 45 Planes (`730` Issues Cubiertos al 100 %)

| Plan | Alcance | Sev. Máx. | Issues (`BE`/`FE`) | Funcionalidad Impactada |
| :--- | :---: | :---: | :---: | :--- |
| [**`SNR-01`** — Seguridad Criptográfica AES/PBKDF2 v2 y Flujo de Autenticación](./SNR-01-e2e-seguridad-cripto-v2-login.md) | `E2E (BE ↔ FE)` | <span style="background:#be123c;color:#fff;padding:2px 8px;border-radius:10px;font-size:0.78em;font-weight:700">CRITICAL</span> | **5** (`2`/`3`) | Inicio de sesión Web (`POST /api/Auth`), login móvil (`POST /api/Auth/movil`), guard de rutas autenticadas, cambio de contraseña y desencriptación utilitaria (`/api/Util`). |
| [**`SNR-02`** — Restricción de Política CORS a Orígenes Confiables](./SNR-02-e2e-seguridad-cors-origenes.md) | `Backend (.NET 8)` | <span style="background:#b45309;color:#fff;padding:2px 8px;border-radius:10px;font-size:0.78em;font-weight:700">MAJOR</span> | **1** (`1`/`0`) | Comunicación transversal HTTP/CORS entre `CIcloudFEAngular` (`localhost:4200` y producción `https://cicloudghb.com/CicloudV3/#/`) hacia todos los endpoints de `CicloudBE`. |
| [**`SNR-03`** — Externalización de Secretos y Contraseñas en appsettings.json](./SNR-03-be-seguridad-credenciales-appsettings.md) | `Backend (.NET 8)` | <span style="background:#b45309;color:#fff;padding:2px 8px;border-radius:10px;font-size:0.78em;font-weight:700">MAJOR</span> | **3** (`3`/`0`) | Arranque de `CicloudBE`, conexión a `GhbClientes` / SQL Server multitenant y firma de tokens JWT. |
| [**`SNR-04`** — Propagación de CancellationToken en ErrorMidleware](./SNR-04-be-infra-error-middleware-cancellation.md) | `Backend (.NET 8)` | <span style="background:#b45309;color:#fff;padding:2px 8px;border-radius:10px;font-size:0.78em;font-weight:700">MAJOR</span> | **3** (`3`/`0`) | Captura transversal de excepciones no controladas, registro de errores en BD (`GhbClientes`) y respuesta JSON estandarizada de error en toda la API. |
| [**`SNR-05`** — Saneamiento de Dispose() en Clases Base CrudRepository y CrudGhbCliente](./SNR-05-be-infra-crud-base-dispose.md) | `Backend (.NET 8)` | <span style="background:#991b1b;color:#fff;padding:2px 8px;border-radius:10px;font-size:0.78em;font-weight:700">BLOCKER</span> | **4** (`4`/`0`) | Operaciones CRUD genéricas heredadas por todos los repositorios de `CICLOUD_*` (`CrudRepository<T>`) y `GhbClientes` (`CrudGhbCliente<T>`). |
| [**`SNR-06`** — Interfaces de Ciclo de Vida, Navegación y Estilos en Layout Principal](./SNR-06-fe-layout-cascaron-sakai.md) | `Frontend (Angular 20)` | <span style="background:#991b1b;color:#fff;padding:2px 8px;border-radius:10px;font-size:0.78em;font-weight:700">BLOCKER</span> | **8** (`0`/`8`) | Barra superior (`app.topbar`), menú lateral dinámico (`app.menu`, `app.menuitem`), contenedor principal (`app.layout`) y selector de tema claro/oscuro (`app.configurator`). |
| [**`SNR-07`** — Validaciones Nulas y ArgumentNullException en UtilDatatableToListObject](./SNR-07-be-util-datatable-mapeo.md) | `Backend (.NET 8)` | <span style="background:#b45309;color:#fff;padding:2px 8px;border-radius:10px;font-size:0.78em;font-weight:700">MAJOR</span> | **3** (`3`/`0`) | Conversión genérica de `DataTable` a listas tipadas usada en reportes dinámicos. |
| [**`SNR-08`** — Miembros Estáticos en UtilDiaMes y PeriodoMesBussnies](./SNR-08-be-util-calendario-dias-mes.md) | `Backend (.NET 8)` | <span style="background:#374151;color:#fff;padding:2px 8px;border-radius:10px;font-size:0.78em;font-weight:700">INFO</span> | **3** (`3`/`0`) | Cálculo de días del mes y nombres de meses en español para grillas y cabeceras de programación. |
| [**`SNR-09`** — Método Estático EliminarArchivoAsync en UtilFile](./SNR-09-be-util-archivos-temporales.md) | `Backend (.NET 8)` | <span style="background:#374151;color:#fff;padding:2px 8px;border-radius:10px;font-size:0.78em;font-weight:700">INFO</span> | **1** (`1`/`0`) | Eliminación asíncrona de archivos temporales tras generación/carga de plantillas. |
| [**`SNR-10`** — Selector de Instituciones (Multitenancy) y Filtro Organizacional](./SNR-10-e2e-instituciones-y-filtro-organizacion.md) | `E2E (BE ↔ FE)` | <span style="background:#b45309;color:#fff;padding:2px 8px;border-radius:10px;font-size:0.78em;font-weight:700">MAJOR</span> | **11** (`6`/`5`) | Consulta/autocompletado de Instituciones (`GhbClientes`) y componente compartido `filtro-organizacion` en Angular. |
| [**`SNR-11`** — Mantenimiento de Usuarios (BE + FE)](./SNR-11-e2e-usuarios-mantenimiento.md) | `E2E (BE ↔ FE)` | <span style="background:#b45309;color:#fff;padding:2px 8px;border-radius:10px;font-size:0.78em;font-weight:700">MAJOR</span> | **28** (`19`/`9`) | Listado paginado, búsqueda, creación y edición de Usuarios (`mant-user` ↔ `UserBussnies` / `UserRepository`). |
| [**`SNR-12`** — Asociación de Usuario con Establecimiento y Área (BE + FE)](./SNR-12-e2e-asociar-usuario-establecimiento-area.md) | `E2E (BE ↔ FE)` | <span style="background:#b45309;color:#fff;padding:2px 8px;border-radius:10px;font-size:0.78em;font-weight:700">MAJOR</span> | **28** (`1`/`27`) | Pantalla **Asociar** (`mant-asociar`) y controlador `UserEstablecimientoAreaController`. |
| [**`SNR-13`** — Mantenimiento de Roles (BE + FE)](./SNR-13-e2e-roles-mantenimiento.md) | `E2E (BE ↔ FE)` | <span style="background:#b45309;color:#fff;padding:2px 8px;border-radius:10px;font-size:0.78em;font-weight:700">MAJOR</span> | **16** (`8`/`8`) | Gestión de Roles del sistema (`RoleController` ➔ `IRoleRepository` / `RoleRepository` ↔ `mant-role`). |
| [**`SNR-14`** — Mantenimiento de Menús (BE + FE)](./SNR-14-e2e-menus-mantenimiento.md) | `E2E (BE ↔ FE)` | <span style="background:#b45309;color:#fff;padding:2px 8px;border-radius:10px;font-size:0.78em;font-weight:700">MAJOR</span> | **26** (`7`/`19`) | Administración del árbol de opciones de menú (`MenuRepository` ↔ `mant-menu`). |
| [**`SNR-15`** — Asignación de Permisos Menú por Rol (BE + FE)](./SNR-15-e2e-menu-role-permisos.md) | `E2E (BE ↔ FE)` | <span style="background:#b45309;color:#fff;padding:2px 8px;border-radius:10px;font-size:0.78em;font-weight:700">MAJOR</span> | **28** (`6`/`22`) | Matriz de asignación Menú–Rol (`MenuRoleRepository` ↔ `mant-menu-role`). |
| [**`SNR-16`** — Mantenimiento de MicroRedes (BE + FE)](./SNR-16-e2e-microred.md) | `E2E (BE ↔ FE)` | <span style="background:#b45309;color:#fff;padding:2px 8px;border-radius:10px;font-size:0.78em;font-weight:700">MAJOR</span> | **6** (`1`/`5`) | Bandeja y filtro de MicroRedes (`MicroRedRepository` ↔ `mant-microred`). |
| [**`SNR-17`** — Mantenimiento de Establecimientos, Categorías y Autocompletado por MicroRed (BE + FE)](./SNR-17-e2e-establecimientos.md) | `E2E (BE ↔ FE)` | <span style="background:#991b1b;color:#fff;padding:2px 8px;border-radius:10px;font-size:0.78em;font-weight:700">BLOCKER</span> | **15** (`5`/`10`) | Gestión de Establecimientos, Categorías, configuración Establecimiento–Área y autocompletado por MicroRed (`Establecimiento*` ↔ `mant-establecimiento`). |
| [**`SNR-18`** — Mantenimiento de Áreas / Servicios (BE + FE)](./SNR-18-e2e-areas.md) | `E2E (BE ↔ FE)` | <span style="background:#b45309;color:#fff;padding:2px 8px;border-radius:10px;font-size:0.78em;font-weight:700">MAJOR</span> | **11** (`1`/`10`) | Listado y formulario de creación/edición de Áreas (`AreaRepository` ↔ `mant-area` / `mant-area-edit`). |
| [**`SNR-19`** — Mantenimiento de Actividades Asistenciales/Administrativas (BE + FE)](./SNR-19-e2e-actividades.md) | `E2E (BE ↔ FE)` | <span style="background:#b45309;color:#fff;padding:2px 8px;border-radius:10px;font-size:0.78em;font-weight:700">MAJOR</span> | **10** (`6`/`4`) | CRUD y filtrado de Actividades (`ActividadRepository` ↔ `mant-actividad`). |
| [**`SNR-20`** — Filtro de Catálogo en OrganizacionTipoDocumentoRepository](./SNR-20-be-organizacion-tipo-documento.md) | `Backend (.NET 8)` | <span style="background:#374151;color:#fff;padding:2px 8px;border-radius:10px;font-size:0.78em;font-weight:700">INFO</span> | **2** (`2`/`0`) | Consulta y filtrado de Tipos de Documento de Organización (`/api/OrganizacionTipoDocumento`). |
| [**`SNR-21`** — Mantenimiento de Cargos (BE + FE)](./SNR-21-e2e-cargos.md) | `E2E (BE ↔ FE)` | <span style="background:#b45309;color:#fff;padding:2px 8px;border-radius:10px;font-size:0.78em;font-weight:700">MAJOR</span> | **11** (`1`/`10`) | Listado, búsqueda y formulario de Cargos (`CargoRepository` ↔ `mant-cargo` / `mant-cargo-edit`). |
| [**`SNR-22`** — Catálogo RR.HH. — EspecialidadRepository](./SNR-22-be-catalogo-especialidad.md) | `Backend (.NET 8)` | <span style="background:#b45309;color:#fff;padding:2px 8px;border-radius:10px;font-size:0.78em;font-weight:700">MAJOR</span> | **4** (`4`/`0`) | Filtro y autocompletado de Especialidades profesionales en contratos/empleados. |
| [**`SNR-23`** — Catálogo RR.HH. — NivelRepository](./SNR-23-be-catalogo-nivel.md) | `Backend (.NET 8)` | <span style="background:#b45309;color:#fff;padding:2px 8px;border-radius:10px;font-size:0.78em;font-weight:700">MAJOR</span> | **4** (`4`/`0`) | Filtro y autocompletado de Niveles remunerativos/asistenciales. |
| [**`SNR-24`** — Catálogo RR.HH. — ColegioProfesionalRepository](./SNR-24-be-catalogo-colegio-profesional.md) | `Backend (.NET 8)` | <span style="background:#b45309;color:#fff;padding:2px 8px;border-radius:10px;font-size:0.78em;font-weight:700">MAJOR</span> | **4** (`4`/`0`) | Filtro y autocompletado de Colegios Profesionales. |
| [**`SNR-25`** — Catálogo RR.HH. — CondicionHospitalRepository](./SNR-25-be-catalogo-condicion-hospital.md) | `Backend (.NET 8)` | <span style="background:#b45309;color:#fff;padding:2px 8px;border-radius:10px;font-size:0.78em;font-weight:700">MAJOR</span> | **2** (`2`/`0`) | Filtro y selección de Condición Laboral / Hospital. |
| [**`SNR-26`** — Catálogo RR.HH. — TipoPlanRepository](./SNR-26-be-catalogo-tipo-plan.md) | `Backend (.NET 8)` | <span style="background:#b45309;color:#fff;padding:2px 8px;border-radius:10px;font-size:0.78em;font-weight:700">MAJOR</span> | **3** (`3`/`0`) | Filtro y selección de Tipo de Planilla / Plan. |
| [**`SNR-27`** — Catálogo RR.HH. — RegimenRepository](./SNR-27-be-catalogo-regimen.md) | `Backend (.NET 8)` | <span style="background:#374151;color:#fff;padding:2px 8px;border-radius:10px;font-size:0.78em;font-weight:700">INFO</span> | **2** (`2`/`0`) | Filtro y selección de Régimen Laboral (D.L. 276, CAS 1057, 728, etc.). |
| [**`SNR-28`** — Catálogo RR.HH. — SistemaPensionRepository](./SNR-28-be-catalogo-sistema-pension.md) | `Backend (.NET 8)` | <span style="background:#374151;color:#fff;padding:2px 8px;border-radius:10px;font-size:0.78em;font-weight:700">INFO</span> | **1** (`1`/`0`) | Filtro y selección de Sistema de Pensión (AFP / ONP). |
| [**`SNR-29`** — Catálogo RR.HH. — ContratoEstadoRepository](./SNR-29-be-catalogo-contrato-estado.md) | `Backend (.NET 8)` | <span style="background:#374151;color:#fff;padding:2px 8px;border-radius:10px;font-size:0.78em;font-weight:700">INFO</span> | **2** (`2`/`0`) | Filtro y selección de Estados de Contrato. |
| [**`SNR-30`** — Namespace en Entidad DbModel MotivoCese (+ Sync MapearDatabase) y MotivoCeseRepository](./SNR-30-be-dbmodel-motivo-cese.md) | `Backend (.NET 8)` | <span style="background:#b45309;color:#fff;padding:2px 8px;border-radius:10px;font-size:0.78em;font-weight:700">MAJOR</span> | **4** (`4`/`0`) | Entidad EF Core `MotivoCese` en `_CicloudContext` y catálogo de Motivos de Cese de contrato. |
| [**`SNR-31`** — Namespaces en Dominio PersonType y Repositorios de Género / Tipo Documento](./SNR-31-be-persona-catalogos-tipo-genero-documento.md) | `Backend (.NET 8)` | <span style="background:#b45309;color:#fff;padding:2px 8px;border-radius:10px;font-size:0.78em;font-weight:700">MAJOR</span> | **15** (`15`/`0`) | Catálogos de Tipo de Persona, Género y Tipo de Documento de Identidad (DNI/CE/Pasaporte) usados en el formulario de Persona. |
| [**`SNR-32`** — Mantenimiento de Personas, Exportación y Carga Masiva Excel (BE + FE)](./SNR-32-e2e-personas-mantenimiento-y-carga-excel.md) | `E2E (BE ↔ FE)` | <span style="background:#b45309;color:#fff;padding:2px 8px;border-radius:10px;font-size:0.78em;font-weight:700">MAJOR</span> | **40** (`19`/`21`) | Bandeja de Personas (`mant-person`), modal Crear/Editar Persona (`mant-persona-edit`), exportación Excel de personas y carga masiva Excel. |
| [**`SNR-33`** — Mantenimiento de Empleados, Contratos y Reportes de Colaboradores (BE + FE)](./SNR-33-e2e-empleados-y-contratos.md) | `E2E (BE ↔ FE)` | <span style="background:#b45309;color:#fff;padding:2px 8px;border-radius:10px;font-size:0.78em;font-weight:700">MAJOR</span> | **45** (`20`/`25`) | Bandeja de Empleados (`mant-empleado`), Historial/Edición de Contratos (`mant-empleado-contract-history`), carga masiva y reportes Excel de colaboradores. |
| [**`SNR-34`** — Mantenimiento y Edición de Horarios / Turnos (BE + FE)](./SNR-34-e2e-horarios-mantenimiento.md) | `E2E (BE ↔ FE)` | <span style="background:#b45309;color:#fff;padding:2px 8px;border-radius:10px;font-size:0.78em;font-weight:700">MAJOR</span> | **50** (`7`/`43`) | Catálogo de Horarios (`HorarioController` / `HorarioRepository` ↔ `mant-horario` y modal `mant-horario-edit`). |
| [**`SNR-35`** — Configuración de Reglas de Programación (BE + FE)](./SNR-35-e2e-configuracion-reglas.md) | `E2E (BE ↔ FE)` | <span style="background:#b45309;color:#fff;padding:2px 8px;border-radius:10px;font-size:0.78em;font-weight:700">MAJOR</span> | **12** (`3`/`9`) | Pantalla **Configuración de Reglas** (`ConfiguracionReglaController` / `ReglaProgramacionRepository` ↔ `configuracion-reglas`). |
| [**`SNR-36`** — Gestión de Períodos de Programación (BE + FE)](./SNR-36-e2e-periodo-programacion.md) | `E2E (BE ↔ FE)` | <span style="background:#b45309;color:#fff;padding:2px 8px;border-radius:10px;font-size:0.78em;font-weight:700">MAJOR</span> | **9** (`3`/`6`) | Apertura, cierre, filtrado y detalle de Períodos de Programación (`PeriodoProgramacion*` ↔ `periodo-programacion-detalle`). |
| [**`SNR-37`** — Rol de Programación Mensual v2, Validaciones Pre-Carga y Solicitud de Aprobación (BE + FE)](./SNR-37-e2e-programacion-mensual-v2.md) | `E2E (BE ↔ FE)` | <span style="background:#991b1b;color:#fff;padding:2px 8px;border-radius:10px;font-size:0.78em;font-weight:700">BLOCKER</span> | **72** (`16`/`56`) | Grilla principal de Programación Mensual (`prog-mensual-v2`), carga de plantilla Excel, modal de validaciones (`validaciones-modal`), mover colaborador y bandeja de solicitud de aprobación mensual. |
| [**`SNR-38`** — Generación de PDF y Reportes Excel de Programación Mensual (Formato A-I-J y Costeo)](./SNR-38-be-reportes-programacion-mensual-pdf-excel.md) | `Backend (.NET 8)` | <span style="background:#b45309;color:#fff;padding:2px 8px;border-radius:10px;font-size:0.78em;font-weight:700">MAJOR</span> | **21** (`21`/`0`) | Exportación PDF de Programación Mensual (`UtilPdf`) y Excels de Formato A-I-J Programado y Costeo de Guardias Programado. |
| [**`SNR-39`** — Rol de Programación Consolidada y Récord / Edición por Colaborador (BE + FE)](./SNR-39-e2e-programacion-consolidada-y-record-persona.md) | `E2E (BE ↔ FE)` | <span style="background:#991b1b;color:#fff;padding:2px 8px;border-radius:10px;font-size:0.78em;font-weight:700">BLOCKER</span> | **60** (`4`/`56`) | Pantalla **Programación Consolidada** (`prog-consolidado`) y pantalla **Récord de Programación por Persona** (`prog-persona-record` + modal `editar-programacion`). |
| [**`SNR-40`** — Reportes de Programación Consolidada (TUA SUSALUD, PDF/Excel) y Modelo SP DbModel](./SNR-40-be-reportes-programacion-consolidada-y-sp-dbmodel.md) | `Backend (.NET 8)` | <span style="background:#b45309;color:#fff;padding:2px 8px;border-radius:10px;font-size:0.78em;font-weight:700">MAJOR</span> | **34** (`34`/`0`) | Exportaciones de TUA SUSALUD, Formato de Impresión Consolidado Excel/PDF, Consolidado Unificado, Formato A-I-J Consolidado y Costeo Guardias Consolidado. |
| [**`SNR-41`** — Mantenimiento de Conceptos de Asistencia (BE + FE)](./SNR-41-e2e-concepto-asistencia.md) | `E2E (BE ↔ FE)` | <span style="background:#b45309;color:#fff;padding:2px 8px;border-radius:10px;font-size:0.78em;font-weight:700">MAJOR</span> | **10** (`1`/`9`) | Catálogo y formulario de Conceptos de Asistencia (`ConceptoAsistenciaRepository` ↔ `mant-concepto-edit`). |
| [**`SNR-42`** — Carga de Marcaciones Biométricas (.dat / Excel), Log y Mis Datos de Asistencia (BE + FE)](./SNR-42-e2e-marcaciones-reloj-y-carga-asistencia.md) | `E2E (BE ↔ FE)` | <span style="background:#b45309;color:#fff;padding:2px 8px;border-radius:10px;font-size:0.78em;font-weight:700">MAJOR</span> | **23** (`10`/`13`) | Importación de archivos `.dat`/Excel de relojes biométricos (`carga-asistencia`), consulta de asistencia del trabajador (`mis-datos-asistencia`) y reporte de log de marcaciones. |
| [**`SNR-43`** — Seguridad SQL en Evaluación de Asistencia y Motor Central de Reportes](./SNR-43-be-motor-reportes-evaluacion-asistencia.md) | `Backend (.NET 8)` | <span style="background:#b45309;color:#fff;padding:2px 8px;border-radius:10px;font-size:0.78em;font-weight:700">MAJOR</span> | **20** (`20`/`0`) | Ejecución de SPs `[rrhh].[EvaluacionAsistencia_SP]` / `EvaluacionAsistenciaPorEmpleado_SP` (`ReporteCicloudRepository`), `ReporteController` y exportación Excel de Evaluación de Asistencia. |
| [**`SNR-44`** — Solicitudes y Aprobación de Cambios de Turno / Horario (BE + FE)](./SNR-44-e2e-solicitudes-cambio-turno.md) | `E2E (BE ↔ FE)` | <span style="background:#991b1b;color:#fff;padding:2px 8px;border-radius:10px;font-size:0.78em;font-weight:700">BLOCKER</span> | **38** (`1`/`37`) | Registro, visualización de detalle y aprobación de Solicitudes de Cambio de Turno (`SolicitudCambioRepository` ↔ `AprobarSolicitudCambios`, `ver-solicitudes-cambio` y `vista-cambio-horario`). |
| [**`SNR-45`** — Registro y Aprobación de Solicitudes de Licencias y Vacaciones (BE + FE)](./SNR-45-e2e-vacaciones-y-licencias.md) | `E2E (BE ↔ FE)` | <span style="background:#b45309;color:#fff;padding:2px 8px;border-radius:10px;font-size:0.78em;font-weight:700">MAJOR</span> | **32** (`4`/`28`) | Registro y aprobación de Solicitudes de Licencia / Vacaciones (`SolicitudLicenciaRequest`, `SolicitudLicenciaRepository` ↔ `registrar-solicitud-licencia-vacaciones` y `aprobar-solicitud-licencia-vacaciones`). |
