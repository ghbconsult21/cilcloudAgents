# Plan Fase 2 — Cierre de Issues y Duplicados Restantes en `CicloudBE`

- **Proyecto SonarQube:** `Cicloud_BE`
- **Estado previo (2026-12-05):** `1` Vulnerability (`S2077`), `3` Code Smells (`CA1861`), `2.1%` duplicación global (`42` archivos).
- **Objetivo:** `0` Vulnerabilities, `0` Code Smells, reducir duplicación global por debajo de `1.0%` y `0` violaciones en New Code.

---

## 1. Cierre de Issues SonarQube (Prioridad Crítica)

1. **`csharpsquid:S2077` (Vulnerability / MAJOR)** — `Repository/Extensions/ProgramacionConsultaExtensions.cs:62`:
   - Reemplazar `FromSqlRaw($"EXEC {nombreSp} ...", ...)` por un `switch (nombreSp)` que seleccione una cadena SQL literal constante (sin interpolación ni concatenación) y lance `ArgumentOutOfRangeException` para nombres no permitidos.
   - Eliminar `#pragma warning disable EF1002`.
2. **`external_roslyn:CA1861` (3 Code Smells / INFO)**:
   - `Bussnies/ReporteB/ReporteEvaluacionAsistenciaBaseExcelBussnies.cs` (líneas `171` y `226`): extraer los arrays constantes a campos `private static readonly string[]`.
   - `Bussnies/ReporteB/ReporteLogMarcacionesExcelBussnies.cs` (línea `76`): extraer el array constante a campo `private static readonly string[]`.

## 2. Reducción de Duplicados Restantes

1. **Repositorios de catálogo (`Repository/`):**
   - Extender `Repository/Extensions/QueryableFilterExtensions.cs` con helpers genéricos para aplicar `GenericFilterRequest` (`ApplyFilters`) y autocompletado por `Codigo`/`Descripcion`.
   - Refactorizar `ContratoEstadoRepository`, `MotivoCeseRepository`, `EspecialidadRepository`, `CargoRepository`, `ConceptoAsistenciaRepository`, `EstablecimientoCategoriaRepository`, `MicroRedRepository`, `AreaRepository`, `ColegioProfesionalRepository`, `NivelRepository`, `RegimenRepository`, `TipoPlanRepository`, `RoleRepository`, `MenuRepository`, `OrganizacionTipoDocumentoRepository` para eliminar los bloques `switch` repetidos.
2. **DTOs con propiedades duplicadas (`Model/RequestResponse/`):**
   - Aplicar herencia base en pares exactos (`PersonaRequest`/`PersonaResponse`, `ProgramacionHorariaEmpleadoRequest`/`ProgramacionHorariaEmpleadoResponse`, `HorarioRequest`/`HorarioResponse`) manteniendo idéntico el esquema JSON.

## 3. Verificación

- `dotnet build /home/flehuar/Proyectos/CICLOUD/CicloudBE/CicloudBE.sln --no-restore -v minimal --nologo` (`0` errores).
- Re-ejecutar `CicloudBE/.sonar/sonar.sh` para confirmar `0` Security, `0` Reliability, `0` Maintainability y `< 1.0%` Duplications.
