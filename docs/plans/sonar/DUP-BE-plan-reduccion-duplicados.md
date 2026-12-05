🏠 [**Inicio**](../../../README.md) · 🏗️ [**Arquitectura**](../../00-arquitectura-general.md) · 🗄️ [**Base de Datos**](../../01-base-de-datos/README.md) · 🔌 [**Contratos API**](../../02-contratos-api/README.md) · 📦 [**Proyectos**](../../04-proyectos/README.md) · 📐 [**ADRs**](../../05-decisiones-adr/README.md) · 📋 [**Planes**](../README.md) · 🛡️ [**SonarQube**](./README.md)

# 🛡️ `DUP-BE` — Plan de Reducción de Código Duplicado en `CicloudBE` (.NET 8)

<span style="background:#991b1b;color:#ffffff;padding:2px 9px;border-radius:12px;font-size:0.82em;font-weight:700">Actual: 13.3% (6,385 L)</span> <span style="background:#b45309;color:#ffffff;padding:2px 9px;border-radius:12px;font-size:0.82em;font-weight:700">Nuevo: 10.88% (87 L)</span> <span style="background:#047857;color:#ffffff;padding:2px 9px;border-radius:12px;font-size:0.82em;font-weight:700">Meta: &lt; 1.5% · Nuevo: 0%</span> <span style="background:#1d4ed8;color:#ffffff;padding:2px 9px;border-radius:12px;font-size:0.82em;font-weight:700">5 Fases Incrementales</span>

Plan arquitectónico y ejecutable por fases para reducir la duplicación de código en **`CicloudBE`** (`Project Key: Cicloud_BE`), atacando primero el código generado por scaffold y el código nuevo que bloquea el Quality Gate, y luego consolidando la lógica repetida en `Bussnies/`, `Repository/` y `Model/RequestResponse/`.

---

## 1. 📊 Diagnóstico por Capa (`127` Archivos · `310` Bloques · `6,385` Líneas)

| Capa | Archivos | Líneas Duplicadas | % del Total | Bloques | Líneas Nuevas Duplicadas | Estrategia Principal |
| :--- | :---: | :---: | :---: | :---: | :---: | :--- |
| **`DbModel/`** | `46` | `2,298` | `36.0%` | `89` | `0` | Excluir de CPD (`sonar.cpd.exclusions`) por ser scaffold EF Core |
| **`Bussnies/`** | `20` | `1,797` | `28.1%` | `114` | **`50`** | Extraer helpers de programación, base de reportes Excel y auth |
| **`Model/RequestResponse/`** | `34` | `1,238` | `19.4%` | `54` | `0` | Herencia de DTOs base preservando el contrato JSON exacto |
| **`Repository/`** | `27` | `1,052` | `16.5%` | `53` | **`37`** | `CrudRepositoryBase<TEntity, TContext>` + paginación genérica |
| **Total** | **`127`** | **`6,385`** | **`100%`** | **`310`** | **`87`** | **Reducción proyectada: > 88% de líneas duplicadas** |

> [!IMPORTANT]
> **Invariantes obligatorias de `CicloudBE` durante todas las fases:**
> - **Multitenancy intacto:** conservar la resolución dinámica por header `Institucion` (`_CicloudContext` vs `_GhbClientesContext`).
> - **Sin breaking changes en API:** mantener exactos los nombres de propiedades JSON, rutas de controladores y contratos `GeneralResponse<T>`.
> - **Regla EF Core (`CA1862`):** nunca pasar `StringComparison` dentro de `.Where(...Contains(...))` sobre `IQueryable<T>`.
> - **Cero SQL directo:** no modificar tablas ni SPs; toda mejora es exclusivamente en C# y configuración del escáner.

---

## 2. 🚀 Fase 1 — Exclusión de `DbModel/` en CPD y Consolidación de `AuthBussnies`

**Impacto estimado:** `-2,333` líneas globales (`13.3%` → `~8.4%`) · `-16` líneas nuevas (`10.88%` → `~8.9%`).

### 2.1 Exclusión CPD para código autogenerado (`DbModel/`)
- **Archivo:** `CicloudBE/.sonar/sonar.sh`
- **Justificación arquitectónica:** Las `46` clases en `DbModel/CICLOUD/` y `DbModel/CICLOUD/SP/` (`VEmpleadoCompleto`, `VProgramacionHorariaEmpleadoConsolidado`, `VRegistroMarcaciones`, `VHorario`, `VSolicitudCambioDetalle`, etc.) provienen de scaffold EF Core Database-First (`CIcloudMapearDatabase`). Las vistas repiten por diseño las columnas de sus tablas base y cualquier herencia manual se perdería al re-mapear la BD.
- **Acción:** Agregar el parámetro `/d:sonar.cpd.exclusions="**/DbModel/**"` al comando `dotnet sonarscanner begin` en `CicloudBE/.sonar/sonar.sh`.
  - *(Mantiene activos bugs, vulnerabilidades y code smells sobre `DbModel/`; solo excluye detección de copias CPD).*

### 2.2 Consolidar flujo de autenticación en `AuthBussnies.cs` (`71L` dup · `16L` nuevas — #1 en código nuevo)
- **Archivo:** `CicloudBE/Bussnies/Auth/AuthBussnies.cs`
- **Bloques duplicados:** `L81-L116` (`Login`) ↔ `L144-L178` (`LoginMobile`).
- **Acción:**
  1. Extraer el método privado `private async Task<GeneralResponse<LoginResponse>> AutenticarYConstruirSesionAsync(UserResponse user, string password)` con:
     - Validación `user.IdStatus != 1`.
     - Verificación `UtilCripto.VerificarPassword(password, user.Password, out bool requiereMigracionV2)` y migración transparente `v2$`.
     - Construcción de `LoginResponse` + `CreateToken(user)` + `ResponseConstants.Ok`.
  2. Hacer que `Login` llame a `AutenticarYConstruirSesionAsync` tras validar `user == null`, y `LoginMobile` haga lo mismo tras validar `IdentificadorCelular`.

---

## 3. 🚀 Fase 2 — Capa `Bussnies/` de Programación Horaria y Consolidada

**Impacto estimado:** `-864` líneas globales (`~8.4%` → `~6.6%`) · `-20` líneas nuevas (`~8.9%` → `~6.4%`).

### 3.1 `ProgramacionHorariaEmpleadoBussnies.cs` + `ProgramacionHorariaEmpleadoConsolidadoBussnies.cs` (`551L` dup · `6L` nuevas)
- **Archivos:**
  - `CicloudBE/Bussnies/ProgramacionMensualB/ProgramacionHorariaEmpleadoBussnies.cs` (`507L` dup · `70` bloques)
  - `CicloudBE/Bussnies/ProgramacionConsolidadoB/ProgramacionHorariaEmpleadoConsolidadoBussnies.cs` (`44L` dup)
- **Bloques duplicados:**
  - **Intra-archivo (`L208-L854`):** 31 copias casi idénticas de parseo `Split("&/(")` + `Split("¿?")` para `tmp.Dia_01`..`tmp.Dia_31` hacia `x.ProgDia_01`..`x.ProgDia_31`.
  - **Intra-archivo y cross-archivo (`L1158-L1378` ↔ Consolidado `L192-L235`):** Validación y armado de programación / totales por colaborador.
- **Acción:**
  1. Crear helper privado `ProcesarDiaProgramado(string? diaRaw, List<DiaProgramado> destino, ProgramacionHorariaEmpleadoMatrizResponse fila, bool usarIdCero = false)` y reemplazar los 31 bloques repetidos por llamadas compactas de 1 línea.
     - *Nota de seguridad:* `Dia_01` asigna actualmente `Id = 0` mientras `Dia_02..31` usan `int.Parse(itemsplit[0])`; conservar ese comportamiento mediante `usarIdCero: true` en `Dia_01` (o validar con negocio antes de cambiarlo).
  2. Extraer el bloque compartido entre `L1158-L1378` y `ProgramacionHorariaEmpleadoConsolidadoBussnies.cs:L192-L235` a un helper común `Bussnies/ProgramacionMensualB/ProgramacionHorariaHelper.cs` (o en `UtilGeneral/`).

### 3.2 `ProgramacionMensualReporteBussnies.cs` (`188L` dup · `12L` nuevas)
- **Archivo:** `CicloudBE/Bussnies/ProgramacionMensualB/ProgramacionMensualReporteBussnies.cs`
- **Bloques duplicados:** `L163-L205` ↔ `L264-L306` (`43L`) y `L210-L259` ↔ `L317-L368` (`50-52L`).
- **Acción:** Extraer métodos privados parametrizados para la generación repetida de encabezados/tablas/celdas del reporte mensual.

### 3.3 `ProgramacionConsolidadoReporteBussnies.cs` (`125L` dup · `2L` nuevas)
- **Archivo:** `CicloudBE/Bussnies/ProgramacionConsolidadoB/ProgramacionConsolidadoReporteBussnies.cs`
- **Bloques duplicados:** `L269-L292` ↔ `L329-L352` (`24L`) y `L809-L845` ↔ `L881-L920` (`37-40L`).
- **Acción:** Extraer métodos privados para la construcción repetida de secciones del reporte consolidado (encabezado/filas/totales).

---

## 4. 🚀 Fase 3 — Motor Base de Reportes Excel (`Bussnies/ReporteB/`) y `MarcacionReloj`

**Impacto estimado:** `-862` líneas globales (`~6.6%` → `~4.8%`) · `-14` líneas nuevas (`~6.4%` → `~4.6%`).

### 4.1 Crear `ReporteExcelBaseBussnies` / `UtilReporteExcel` (`807L` dup en `13` archivos)
- **Archivos involucrados:**
  - **Grupo A (`565L`, `12L` nuevas):** `ReporteCosteoGuardiasConsolidadoExcelBussnies.cs`, `ReporteCosteoGuardiasProgramadoExcelBussnies.cs`, `ReporteFormatoAIJProgramadoExcelBussnies.cs`, `ReporteFormatoAIJConsolidadoExcelBussnies.cs`, `ReporteProgramacionConsolidadoUnificadoExcelBussnies.cs`, `ReporteProgramacionConsolidadoExcelBussnies.cs`, `ReporteColaboradoresExcel.cs`, `ReporteCargaMasivaPersona.cs`.
  - **Grupo B (`149L`, `2L` nuevas):** `ReporteEmpleadosBussnies.cs`, `ReporteCargaMasivaEmpleado.cs`, `ReportePersonasBussnies.cs`.
  - **Grupo C (`93L`):** `ReporteEvaluacionAsistenciaBaseExcelBussnies.cs`, `ReporteLogMarcacionesExcelBussnies.cs`.
- **Patrón duplicado detectado:**
  1. Extracción de `year`/`month` y rango `[fechaInicio, fechaFin)` desde `GenericFilterRequest`.
  2. Consulta de `VReporte` por `idInstitucion` + `ReporteId`, validando `reporte == null` y `string.IsNullOrEmpty(reporte.RutaOrigen)`.
  3. Apertura de `ExcelPackage` (`LicenseContext.NonCommercial`), llenado de hojas `Data`/`Horario`, guardado en `rutaDestino`, armado de `fileUrl` y `Task.Run` diferido (5 min) para borrar el archivo temporal.
- **Acción:**
  1. Crear clase base abstracta `CicloudBE/Bussnies/ReporteB/ReporteExcelBaseBussnies.cs` con:
     - `ObtenerPeriodoMensual(GenericFilterRequest request)` → `(int Anio, int Mes, DateTime FechaInicio, DateTime FechaFin)`.
     - `ValidarPlantillaReporteAsync(int idInstitucion, int reporteId)` → devuelve `VReporte` o `GeneralResponse<string>` de advertencia.
     - `GenerarArchivoDesdePlantillaAsync(VReporte reporte, string prefijoArchivo, string extension, Action<ExcelPackage> poblarHojas, string mensajeOk)` (incluye `ProgramarEliminacionTemporal(rutaDestino)`).
     - `PoblarHojasCosteoGuardias(...)` y `PoblarHojasFormatoAIJ(...)` para eliminar los bloques `GRP2`/`GRP4`/`GRP6` entre versiones *Programado* vs *Consolidado*.
  2. Migrar los 13 reportes a heredar/consumir la base, conservando inyección DI actual (`IReporteCicloudRepository`, `IReporteRepository`, etc.).

### 4.2 `MarcacionRelojBussnies.cs` ↔ `ExcelAsistenciaStrategy.cs` (`55L` dup)
- **Archivos:** `CicloudBE/Bussnies/MarcacionRelojBussnies.cs` (`L581-L608`) ↔ `CicloudBE/Bussnies/MarcacionRelojB/Strategies/ExcelAsistenciaStrategy.cs` (`L153-L179`).
- **Acción:** Mover la lógica compartida de parseo/normalización de marcaciones a un helper `UtilMarcacionReloj` o método reutilizable en la estrategia.

---

## 5. 🚀 Fase 4 — Capa `Repository/` (`CrudRepositoryBase`, Paginación y Reportes)

**Impacto estimado:** `-1,052` líneas globales (`~4.8%` → `~2.6%`) · `-37` líneas nuevas (`~4.6%` → **`0.0%`** ✅).

### 5.1 Unificar `CrudRepository<TEntity>` y `CrudGhbCliente<TEntity>` (`159L` dup · `8L` nuevas)
- **Archivos:** `CicloudBE/Repository/CrudRepository.cs` (`L31-L109`) ↔ `CicloudBE/Repository/CrudGhbCliente.cs` (`L32-L111`).
- **Acción:**
  1. Crear `CicloudBE/Repository/CrudRepositoryBase.cs` como `public abstract class CrudRepositoryBase<TEntity, TContext> : ICrudRepository<TEntity> where TEntity : class where TContext : DbContext` conteniendo toda la implementación común (`Dispose`, `GetAll`, `GetById`, `Create`, `Update`, `Delete`, `CreateMultipleItems`, `UpdateMultiple`, `DeleteMultipleItems`).
  2. Hacer que `CrudRepository<TEntity> : CrudRepositoryBase<TEntity, _CicloudContext>` y `CrudGhbCliente<TEntity> : CrudRepositoryBase<TEntity, _GhbClientesContext>` solo expongan su constructor.

### 5.2 Helper genérico de Paginación y Autocomplete para Repositorios de Catálogos (`395L` dup · `26L` nuevas)
- **Archivos involucrados (`18` repositorios):**
  - **Grupo C19 (`119L`, `6L` nuevas):** `ContratoEstadoRepository.cs`, `MotivoCeseRepository.cs`, `OrganizacionTipoDocumentoRepository.cs`.
  - **Grupo C33 (`52L`, `9L` nuevas):** `MenuRoleRepository.cs`, `MenuRepository.cs`, `RoleRepository.cs`.
  - **Grupo C34 (`51L`, `9L` nuevas):** `EspecialidadRepository.cs`, `ColegioProfesionalRepository.cs`, `NivelRepository.cs`.
  - **Grupo C32 (`53L`, `2L` nuevas):** `CargoRepository.cs`, `ConceptoAsistenciaRepository.cs`, `HorarioRepository.cs`.
  - **Grupos C38/C40/C41 (`120L`):** `RegimenRepository.cs`, `TipoPlanRepository.cs`, `AreaRepository.cs`, `EstablecimientoRepository.cs`, `EstablecimientoCategoriaRepository.cs`, `MicroRedRepository.cs`.
- **Acción:**
  1. Crear `CicloudBE/Repository/Extensions/QueryableFilterExtensions.cs` con:
     - `ToGenericFilterResponseAsync<T>(this IQueryable<T> query, GenericFilterRequest filter, Func<IQueryable<T>, IOrderedQueryable<T>> orderBy)` (encapsula `CountAsync` + `OrderBy` + `Skip`/`Take`).
     - `ToAutocompleteListAsync<T>(this IQueryable<T> query, Expression<Func<T, AutocompleteResponse>> selector, int take = 10)`.
  2. Reemplazar los bloques repetitivos de paginación y mapeo `AutocompleteResponse` en los 18 repositorios.

### 5.3 Duplicación interna en repositorios especializados (`498L` dup · `3L` nuevas)
- **`ReporteCicloudRepository.cs` (`205L`):** `L90-L110`, `L154-L249` ↔ `L252-L343`. Extraer método privado común para preparación de parámetros SQL y ejecución de SPs de evaluación de asistencia (`EvaluacionAsistencia_SP` vs `EvaluacionAsistenciaPorEmpleado_SP`).
- **`EmpleadoRepository.cs` (`102L`, `2L` nuevas) ↔ `PersonaRepository.cs` (`17L`, `1L` nueva):** Extraer helpers privados para filtros repetidos (`L83-L110` ↔ `L128-L155`, `L520-L542` ↔ `L559-L581`).
- **`ProgramacionHorariaEmpleadoRepository.cs` (`67L`) ↔ `ProgramacionHorariaEmpleadoConsolidadoRepository.cs` (`33L`) ↔ `ProgramacionMensualRepository.cs` (`18L`):** Extraer helper de ejecución/mapeo de consultas repetidas (`L112-L186` ↔ `L70-L105`).
- **`CallStoredProcedureRepository.cs` (`56L`):** Unificar `L33-L60` ↔ `L80-L107` en un método privado genérico de apertura/lectura de `SqlCommand`/`DataTable`.

---

## 6. 🚀 Fase 5 — Consolidación de DTOs en `Model/RequestResponse/` (Opcional / Baja Prioridad)

**Impacto estimado:** `-1,238` líneas globales (`~2.6%` → **`< 1.5%`**) · `0` líneas nuevas.

> [!TIP]
> Al finalizar la **Fase 4**, `Cicloud_BE` ya estará por debajo del umbral del `3.0%` global y en `0.0%` en código nuevo. Ejecuta la Fase 5 solo para llevar la deuda técnica al mínimo, manteniendo **exactamente el mismo esquema JSON** mediante herencia de clases DTO.

| Clúster | Archivos DTO (`Model/RequestResponse/`) | Líneas | Refactorización Recomendada |
| :---: | :--- | :---: | :--- |
| **C05 / C10** | `DataProgramacionConsolidadoResponse`, `DataProgramacionMensualResponse`, `DataProgramacionConsolidadoImpresion`, `DataProgramacionMensualExcelResponse`, `ProgramacionMensualExcelRowRequest`, `ProgramacionHorariaEmpleadoConsolidadoResponse`, `VProgramacionHorariaConsolidadoResponse` | `~420L` | Extraer `ProgramacionDiasBaseDto` (propiedades `Dia01`..`Dia31` / cabecera común) y heredar en cada DTO |
| **C14 / C26 / C35** | `EmpleadoContratoFilterResponse`, `VistaEmpleadoCompletoDto`, `VEmpleadoContratoDto`, `EmpleadoRequest`/`Response`, `EmpleadoContratoRequest`/`Response` | `~257L` | Extraer `EmpleadoBaseDto` y `EmpleadoContratoBaseDto` |
| **C27 / C36 / C44 / C45 / C48 / C50** | Pares `*Request.cs` ↔ `*Response.cs` (`MarcarionReloj`, `Persona`, `Establecimiento`, `ProgramacionHorariaEmpleado`, `Institucion`, `Horario`) | `~228L` | Hacer que `*Response` herede de `*Request` (o ambos de un `*BaseDto`) solo cuando compartan el mismo conjunto exacto de propiedades |
| **C06 / C12 / C37 / C39 / C46** | DTOs espejo de SPs (`DataTuaSusalud`, `ReporteEvaluacionMarcacion`, `ProgramacionHorariaEmpleadoMatrizResponse`, `MarcacionResponse`, `SolicitudCambioPrevioResponse`) | `~333L` | Al excluir `DbModel/` en Fase 1, las duplicaciones cruzadas contra `DbModel/CICLOUD/SP/*` desaparecen automáticamente en SonarQube; solo consolidar las que queden entre archivos dentro de `Model/RequestResponse/` |

---

## 7. ✅ Checklist de Verificación por Fase

- [ ] **Compilación limpia:** `dotnet build /home/flehuar/Proyectos/CICLOUD/CicloudBE/CicloudBE.sln --no-restore -v minimal --nologo` (`0` errores, sin nuevos warnings).
- [ ] **Pruebas funcionales manuales (por fase ejecutada):**
  - Fase 1: Login Web y Login Móvil (incluyendo migración `v2$` y validación de `IdentificadorCelular`).
  - Fase 2: Pantalla de Programación Mensual, Programación Consolidada y sus reportes.
  - Fase 3: Descarga de al menos 1 reporte de Costeo Guardias, Formato AIJ, Consolidado Unificado y Evaluación de Asistencia.
  - Fase 4: CRUD + paginación + autocomplete en mantenimientos (Cargos, Menús, Roles, Especialidades, Empleados) y consulta a `GhbClientes`.
  - Fase 5: Verificar en Swagger / Angular que los payloads JSON no cambiaron de estructura.
- [ ] **SonarQube:** ejecutar `bash /home/flehuar/Proyectos/CICLOUD/CicloudBE/.sonar/sonar.sh` y confirmar `bugs=0`, `vulnerabilities=0`, `code_smells=0`, `new_duplicated_lines_density ≤ 3.0%` y `duplicated_lines_density ≤ 3.0%`.
