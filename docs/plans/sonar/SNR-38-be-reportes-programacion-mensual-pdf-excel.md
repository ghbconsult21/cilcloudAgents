🏠 [**Inicio**](../../../README.md) · 🏗️ [**Arquitectura**](../../00-arquitectura-general.md) · 🗄️ [**Base de Datos**](../../01-base-de-datos/README.md) · 🔌 [**Contratos API**](../../02-contratos-api/README.md) · 📦 [**Proyectos**](../../04-proyectos/README.md) · 📐 [**ADRs**](../../05-decisiones-adr/README.md) · 📋 [**Planes**](../README.md) · 🛡️ [**SonarQube**](./README.md)

# 🛠️ SNR-38 — Generación de PDF y Reportes Excel de Programación Mensual (Formato A-I-J y Costeo)

<span style="background:#047857;color:#fff;padding:2px 8px;border-radius:10px;font-size:0.78em;font-weight:700">Backend · .NET 8</span> <span style="background:#b45309;color:#fff;padding:2px 8px;border-radius:10px;font-size:0.78em;font-weight:700">MAJOR</span> <span style="background:#1e40af;color:#fff;padding:2px 8px;border-radius:10px;font-size:0.78em;font-weight:700">21 Issues (21 BE / 0 FE)</span> <span style="background:#0f766e;color:#fff;padding:2px 8px;border-radius:10px;font-size:0.78em;font-weight:700">P2 · Alta (Bugs Namespace en UtilPdf + Async)</span>

## 1. 🎯 Funcionalidad Impactada y Alcance

| Atributo | Detalle |
| :--- | :--- |
| **Dominio** | **Reportería de Programación Mensual** |
| **Funcionalidad a Validar** | Exportación PDF de Programación Mensual (`UtilPdf`) y Excels de Formato A-I-J Programado y Costeo de Guardias Programado. |
| **Criterio de Agrupación** | Agrupa el controlador, servicio, generador PDF y reportes Excel del flujo Programado Mensual para probar todas las descargas del rol mensual en un bloque. |
| **Resumen de Hallazgos** | **21 issues** (2 Bug · 19 Smell) |

### Archivos Involucrados
- 🛡️ **Backend:** [`CicloudBE/API/Controllers/ProgramacionMensual/ProgramacionMensualReporteController.cs`](../../../../CicloudBE/API/Controllers/ProgramacionMensual/ProgramacionMensualReporteController.cs)
- 🛡️ **Backend:** [`CicloudBE/Bussnies/ProgramacionMensualB/ProgramacionMensualReporteBussnies.cs`](../../../../CicloudBE/Bussnies/ProgramacionMensualB/ProgramacionMensualReporteBussnies.cs)
- 🛡️ **Backend:** [`CicloudBE/UtilPdf/ProgramacionMensualPdf.cs`](../../../../CicloudBE/UtilPdf/ProgramacionMensualPdf.cs)
- 🛡️ **Backend:** [`CicloudBE/Bussnies/ReporteB/ReporteFormatoAIJProgramadoExcelBussnies.cs`](../../../../CicloudBE/Bussnies/ReporteB/ReporteFormatoAIJProgramadoExcelBussnies.cs)
- 🛡️ **Backend:** [`CicloudBE/Bussnies/ReporteB/ReporteCosteoGuardiasProgramadoExcelBussnies.cs`](../../../../CicloudBE/Bussnies/ReporteB/ReporteCosteoGuardiasProgramadoExcelBussnies.cs)

---

## 2. 📋 Inventario Exacto de Issues SonarQube (21)

| # | Capa | Severidad / Tipo | Regla | Archivo y Línea | Mensaje SonarQube | Issue Key |
| :-: | :-: | :--- | :--- | :--- | :--- | :--- |
| 1 | **BE** | `MAJOR` · `BUG` | `csharpsquid:S3903` | [`ProgramacionMensualPdf.cs:7`](../../../../CicloudBE/UtilPdf/ProgramacionMensualPdf.cs#L7) | Move 'CustomAssemblyLoadContext' into a named namespace. | `02fb91af-6ee…` |
| 2 | **BE** | `MAJOR` · `BUG` | `csharpsquid:S3903` | [`ProgramacionMensualPdf.cs:25`](../../../../CicloudBE/UtilPdf/ProgramacionMensualPdf.cs#L25) | Move 'PdfGenerator' into a named namespace. | `678f7c8e-61d…` |
| 3 | **BE** | `MAJOR` · `CODE_SMELL` | `csharpsquid:S6932` | [`ProgramacionMensualReporteController.cs:40`](../../../../CicloudBE/API/Controllers/ProgramacionMensual/ProgramacionMensualReporteController.cs#L40) | Use model binding instead of accessing the raw request data | `79c58e45-eeb…` |
| 4 | **BE** | `MAJOR` · `CODE_SMELL` | `csharpsquid:S6932` | [`ProgramacionMensualReporteController.cs:56`](../../../../CicloudBE/API/Controllers/ProgramacionMensual/ProgramacionMensualReporteController.cs#L56) | Use model binding instead of accessing the raw request data | `9437d5ae-f67…` |
| 5 | **BE** | `MAJOR` · `CODE_SMELL` | `external_roslyn:CS8602` | [`ProgramacionMensualReporteBussnies.cs:56`](../../../../CicloudBE/Bussnies/ProgramacionMensualB/ProgramacionMensualReporteBussnies.cs#L56) | Desreferencia de una referencia posiblemente NULL. | `2cde431e-936…` |
| 6 | **BE** | `MAJOR` · `CODE_SMELL` | `external_roslyn:CS8602` | [`ProgramacionMensualReporteBussnies.cs:72`](../../../../CicloudBE/Bussnies/ProgramacionMensualB/ProgramacionMensualReporteBussnies.cs#L72) | Desreferencia de una referencia posiblemente NULL. | `c489ebc5-5b2…` |
| 7 | **BE** | `MAJOR` · `CODE_SMELL` | `external_roslyn:CS8602` | [`ProgramacionMensualReporteBussnies.cs:146`](../../../../CicloudBE/Bussnies/ProgramacionMensualB/ProgramacionMensualReporteBussnies.cs#L146) | Desreferencia de una referencia posiblemente NULL. | `0ed5caf6-0bc…` |
| 8 | **BE** | `MAJOR` · `CODE_SMELL` | `external_roslyn:CS0168` | [`ProgramacionMensualReporteBussnies.cs:229`](../../../../CicloudBE/Bussnies/ProgramacionMensualB/ProgramacionMensualReporteBussnies.cs#L229) | La variable 'ex' se ha declarado pero nunca se usa | `00ac0a33-f28…` |
| 9 | **BE** | `MAJOR` · `CODE_SMELL` | `external_roslyn:CS8602` | [`ProgramacionMensualReporteBussnies.cs:244`](../../../../CicloudBE/Bussnies/ProgramacionMensualB/ProgramacionMensualReporteBussnies.cs#L244) | Desreferencia de una referencia posiblemente NULL. | `22a83234-e96…` |
| 10 | **BE** | `MAJOR` · `CODE_SMELL` | `external_roslyn:CS0168` | [`ProgramacionMensualReporteBussnies.cs:333`](../../../../CicloudBE/Bussnies/ProgramacionMensualB/ProgramacionMensualReporteBussnies.cs#L333) | La variable 'ex' se ha declarado pero nunca se usa | `17a087ce-d17…` |
| 11 | **BE** | `MAJOR` · `CODE_SMELL` | `csharpsquid:S6966` | [`ReporteCosteoGuardiasProgramadoExcelBussnies.cs:91`](../../../../CicloudBE/Bussnies/ReporteB/ReporteCosteoGuardiasProgramadoExcelBussnies.cs#L91) | Await SaveAsAsync instead. | `5222aa50-c7a…` |
| 12 | **BE** | `MAJOR` · `CODE_SMELL` | `external_roslyn:CS0168` | [`ReporteCosteoGuardiasProgramadoExcelBussnies.cs:104`](../../../../CicloudBE/Bussnies/ReporteB/ReporteCosteoGuardiasProgramadoExcelBussnies.cs#L104) | La variable 'ex' se ha declarado pero nunca se usa | `71899b3f-28c…` |
| 13 | **BE** | `MAJOR` · `CODE_SMELL` | `external_roslyn:CS8604` | [`ReporteFormatoAIJProgramadoExcelBussnies.cs:78`](../../../../CicloudBE/Bussnies/ReporteB/ReporteFormatoAIJProgramadoExcelBussnies.cs#L78) | Posible argumento de referencia nulo para el parámetro "source" en "IEnumerable<string> Enumerable.SelectMany<Rrhh_ReporteConteoHora... | `8fb321c6-3af…` |
| 14 | **BE** | `MAJOR` · `CODE_SMELL` | `csharpsquid:S6966` | [`ReporteFormatoAIJProgramadoExcelBussnies.cs:120`](../../../../CicloudBE/Bussnies/ReporteB/ReporteFormatoAIJProgramadoExcelBussnies.cs#L120) | Await SaveAsAsync instead. | `8498e1e8-ebe…` |
| 15 | **BE** | `MAJOR` · `CODE_SMELL` | `external_roslyn:CS8603` | [`ProgramacionMensualPdf.cs:21`](../../../../CicloudBE/UtilPdf/ProgramacionMensualPdf.cs#L21) | Posible tipo de valor devuelto de referencia nulo. | `3437959e-a54…` |
| 16 | **BE** | `INFO` · `CODE_SMELL` | `external_roslyn:CA1822` | [`ProgramacionMensualReporteBussnies.cs:141`](../../../../CicloudBE/Bussnies/ProgramacionMensualB/ProgramacionMensualReporteBussnies.cs#L141) | El miembro "RellenarPlantillaExcelConProgramacion" no tiene acceso a los datos de la instancia y se puede marcar como static. | `5b6dcfc3-cda…` |
| 17 | **BE** | `INFO` · `CODE_SMELL` | `external_roslyn:CA1822` | [`ProgramacionMensualReporteBussnies.cs:239`](../../../../CicloudBE/Bussnies/ProgramacionMensualB/ProgramacionMensualReporteBussnies.cs#L239) | El miembro "RellenarPlantillaExcel" no tiene acceso a los datos de la instancia y se puede marcar como static. | `ed3946e6-196…` |
| 18 | **BE** | `INFO` · `CODE_SMELL` | `external_roslyn:CA1854` | [`ReporteFormatoAIJProgramadoExcelBussnies.cs:116`](../../../../CicloudBE/Bussnies/ReporteB/ReporteFormatoAIJProgramadoExcelBussnies.cs#L116) | Preferir una llamada "TryGetValue" en lugar de un acceso al indexador del diccionario protegido por una comprobación "ContainsKey" p... | `8a75f485-bfb…` |
| 19 | **BE** | `INFO` · `CODE_SMELL` | `external_roslyn:CA1050` | [`ProgramacionMensualPdf.cs:7`](../../../../CicloudBE/UtilPdf/ProgramacionMensualPdf.cs#L7) | Declarar tipos en espacios de nombres | `dfe207db-a54…` |
| 20 | **BE** | `INFO` · `CODE_SMELL` | `external_roslyn:CA1050` | [`ProgramacionMensualPdf.cs:25`](../../../../CicloudBE/UtilPdf/ProgramacionMensualPdf.cs#L25) | Declarar tipos en espacios de nombres | `622186c8-94f…` |
| 21 | **BE** | `INFO` · `CODE_SMELL` | `external_roslyn:CA1859` | [`ProgramacionMensualPdf.cs:27`](../../../../CicloudBE/UtilPdf/ProgramacionMensualPdf.cs#L27) | Cambiar el tipo de campo '_converter' de 'DinkToPdf.Contracts.IConverter' a 'DinkToPdf.SynchronizedConverter' para mejorar el rendim... | `11392a4f-dd8…` |

---

## 3. 🔧 Plan de Corrección Paso a Paso

> [!IMPORTANT]
> Antes de editar, respeta las reglas locales del repositorio modificado ([`CicloudBE/AGENTS.md`](../../../../CicloudBE/AGENTS.md) y/o [`CIcloudFEAngular/AGENTS.md`](../../../../CIcloudFEAngular/AGENTS.md)): cero entidades `DbModel` expuestas en HTTP, cabecera `Institucion` intacta, textos nuevos en español y soporte modo claro/oscuro (`.app-dark`).

1. **`ProgramacionMensualReporteController.cs` (`L40, L56`, `S6932`):** usar `[FromHeader(Name = "Institucion")] string? institucionHeader = null`.
2. **`UtilPdf/ProgramacionMensualPdf.cs` (6 issues):** mover `CustomAssemblyLoadContext` (`L7`) y `PdfGenerator` (`L25`) dentro de `namespace UtilPdf` (`S3903` + `CA1050`) actualizando los `using` en `API` y `Bussnies`; ajustar firma anulable en `L21` (`CS8603`); evaluar tipado `SynchronizedConverter` si no rompe DI (`CA1859`).
3. **`ProgramacionMensualReporteBussnies.cs` (8 issues):** proteger las 4 desreferencias nulas (`CS8602`), limpiar `catch (Exception)` sin uso (`L229, L333`, `CS0168`) y marcar como `static` los 2 helpers privados de plantillas (`L141, L239`, `CA1822`).
4. **`ReporteFormatoAIJProgramadoExcelBussnies.cs` y `ReporteCosteoGuardiasProgramadoExcelBussnies.cs`:** usar `await SaveAsAsync` (`S6966`), `TryGetValue` en lugar de `ContainsKey` (`CA1854`), validar lista nula antes de `SelectMany` (`CS8604`) y limpiar `catch (Exception)` (`CS0168`).

---

## 4. ✅ Validación Funcional, Escáner y Cierre del Plan

### 4.1 Compilación Rápida
```bash
dotnet build /home/flehuar/Proyectos/CICLOUD/CicloudBE/CicloudBE.sln --no-restore -v minimal --nologo
```

### 4.2 Prueba Funcional de Regresión
- [ ] Desde **Programación Mensual** y el módulo de **Reportes**, descargar el PDF de impresión mensual, el Excel de Programación Mensual, el **Formato A-I-J Programado** y el **Costeo de Guardias Programado**, comprobando que abran sin corrupción.

### 4.3 Verificación en SonarQube (`total == 0`)
```bash
bash /home/flehuar/Proyectos/CICLOUD/CicloudBE/.sonar/sonar.sh
source /home/flehuar/Proyectos/CICLOUD/CicloudBE/.sonar/.sonar.env
curl -sS -H "Authorization: Bearer $SONAR_TOKEN" "http://localhost:9000/api/issues/search?componentKeys=Cicloud_BE:API/Controllers/ProgramacionMensual/ProgramacionMensualReporteController.cs,Cicloud_BE:Bussnies/ProgramacionMensualB/ProgramacionMensualReporteBussnies.cs,Cicloud_BE:UtilPdf/ProgramacionMensualPdf.cs,Cicloud_BE:Bussnies/ReporteB/ReporteFormatoAIJProgramadoExcelBussnies.cs,Cicloud_BE:Bussnies/ReporteB/ReporteCosteoGuardiasProgramadoExcelBussnies.cs&resolved=false" | jq '.total'
```

### 4.4 Eliminación del Plan Completado
Una vez comprobada la funcionalidad y que el contador de SonarQube devuelve `0` para estos archivos, elimina este plan:
```bash
rm /home/flehuar/Proyectos/CICLOUD/cilcloudAgents/docs/plans/sonar/SNR-38-be-reportes-programacion-mensual-pdf-excel.md
```
