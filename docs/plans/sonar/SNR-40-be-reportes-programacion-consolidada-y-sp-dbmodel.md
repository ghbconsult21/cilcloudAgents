🏠 [**Inicio**](../../../README.md) · 🏗️ [**Arquitectura**](../../00-arquitectura-general.md) · 🗄️ [**Base de Datos**](../../01-base-de-datos/README.md) · 🔌 [**Contratos API**](../../02-contratos-api/README.md) · 📦 [**Proyectos**](../../04-proyectos/README.md) · 📐 [**ADRs**](../../05-decisiones-adr/README.md) · 📋 [**Planes**](../README.md) · 🛡️ [**SonarQube**](./README.md)

# 🛠️ SNR-40 — Reportes de Programación Consolidada (TUA SUSALUD, PDF/Excel) y Modelo SP DbModel

<span style="background:#047857;color:#fff;padding:2px 8px;border-radius:10px;font-size:0.78em;font-weight:700">Backend · .NET 8</span> <span style="background:#b45309;color:#fff;padding:2px 8px;border-radius:10px;font-size:0.78em;font-weight:700">MAJOR</span> <span style="background:#1e40af;color:#fff;padding:2px 8px;border-radius:10px;font-size:0.78em;font-weight:700">34 Issues (34 BE / 0 FE)</span> <span style="background:#0f766e;color:#fff;padding:2px 8px;border-radius:10px;font-size:0.78em;font-weight:700">P2 · Alta (Bug S3923 + DbModel SP)</span>

## 1. 🎯 Funcionalidad Impactada y Alcance

| Atributo | Detalle |
| :--- | :--- |
| **Dominio** | **Reportería de Programación Consolidada y Base de Datos** |
| **Funcionalidad a Validar** | Exportaciones de TUA SUSALUD, Formato de Impresión Consolidado Excel/PDF, Consolidado Unificado, Formato A-I-J Consolidado y Costeo Guardias Consolidado. |
| **Criterio de Agrupación** | Agrupa todos los artefactos del pipeline de reportería consolidada incluyendo su DTO de procedimiento almacenado `RrhhObtenerProgramacionHorarioConsolidadoExcelTotal_SP.cs` en `DbModel` (decisión #2). |
| **Resumen de Hallazgos** | **34 issues** (1 Bug · 33 Smell) |

### Archivos Involucrados
- 🛡️ **Backend:** [`CicloudBE/API/Controllers/ProgramacionConsolidado/ProgramacionConsolidadoReporteController.cs`](../../../../CicloudBE/API/Controllers/ProgramacionConsolidado/ProgramacionConsolidadoReporteController.cs)
- 🛡️ **Backend:** [`CicloudBE/Bussnies/ProgramacionConsolidadoB/ProgramacionConsolidadoReporteBussnies.cs`](../../../../CicloudBE/Bussnies/ProgramacionConsolidadoB/ProgramacionConsolidadoReporteBussnies.cs)
- 🛡️ **Backend:** [`CicloudBE/DbModel/CICLOUD/SP/RrhhObtenerProgramacionHorarioConsolidadoExcelTotal_SP.cs`](../../../../CicloudBE/DbModel/CICLOUD/SP/RrhhObtenerProgramacionHorarioConsolidadoExcelTotal_SP.cs)
- 🛡️ **Backend:** [`CicloudBE/Bussnies/ReporteB/ReporteProgramacionConsolidadoExcelBussnies.cs`](../../../../CicloudBE/Bussnies/ReporteB/ReporteProgramacionConsolidadoExcelBussnies.cs)
- 🛡️ **Backend:** [`CicloudBE/Bussnies/ReporteB/ReporteProgramacionConsolidadoUnificadoExcelBussnies.cs`](../../../../CicloudBE/Bussnies/ReporteB/ReporteProgramacionConsolidadoUnificadoExcelBussnies.cs)
- 🛡️ **Backend:** [`CicloudBE/Bussnies/ReporteB/ReporteFormatoAIJConsolidadoExcelBussnies.cs`](../../../../CicloudBE/Bussnies/ReporteB/ReporteFormatoAIJConsolidadoExcelBussnies.cs)
- 🛡️ **Backend:** [`CicloudBE/Bussnies/ReporteB/ReporteCosteoGuardiasConsolidadoExcelBussnies.cs`](../../../../CicloudBE/Bussnies/ReporteB/ReporteCosteoGuardiasConsolidadoExcelBussnies.cs)

---

## 2. 📋 Inventario Exacto de Issues SonarQube (34)

| # | Capa | Severidad / Tipo | Regla | Archivo y Línea | Mensaje SonarQube | Issue Key |
| :-: | :-: | :--- | :--- | :--- | :--- | :--- |
| 1 | **BE** | `MAJOR` · `BUG` | `csharpsquid:S3923` | [`ProgramacionConsolidadoReporteBussnies.cs:726`](../../../../CicloudBE/Bussnies/ProgramacionConsolidadoB/ProgramacionConsolidadoReporteBussnies.cs#L726) | This conditional operation returns the same value whether the condition is "true" or "false". | `49b0350e-cf7…` |
| 2 | **BE** | `MAJOR` · `CODE_SMELL` | `csharpsquid:S6932` | [`ProgramacionConsolidadoReporteController.cs:37`](../../../../CicloudBE/API/Controllers/ProgramacionConsolidado/ProgramacionConsolidadoReporteController.cs#L37) | Use model binding instead of accessing the raw request data | `fb069fe0-fac…` |
| 3 | **BE** | `MAJOR` · `CODE_SMELL` | `csharpsquid:S6932` | [`ProgramacionConsolidadoReporteController.cs:53`](../../../../CicloudBE/API/Controllers/ProgramacionConsolidado/ProgramacionConsolidadoReporteController.cs#L53) | Use model binding instead of accessing the raw request data | `60dcb5a6-eb8…` |
| 4 | **BE** | `MAJOR` · `CODE_SMELL` | `csharpsquid:S6932` | [`ProgramacionConsolidadoReporteController.cs:70`](../../../../CicloudBE/API/Controllers/ProgramacionConsolidado/ProgramacionConsolidadoReporteController.cs#L70) | Use model binding instead of accessing the raw request data | `456428bd-fbf…` |
| 5 | **BE** | `MAJOR` · `CODE_SMELL` | `csharpsquid:S6932` | [`ProgramacionConsolidadoReporteController.cs:85`](../../../../CicloudBE/API/Controllers/ProgramacionConsolidado/ProgramacionConsolidadoReporteController.cs#L85) | Use model binding instead of accessing the raw request data | `c0aa7998-6da…` |
| 6 | **BE** | `MAJOR` · `CODE_SMELL` | `external_roslyn:CS0168` | [`ProgramacionConsolidadoReporteBussnies.cs:838`](../../../../CicloudBE/Bussnies/ProgramacionConsolidadoB/ProgramacionConsolidadoReporteBussnies.cs#L838) | La variable 'ex' se ha declarado pero nunca se usa | `b491b551-e6b…` |
| 7 | **BE** | `MAJOR` · `CODE_SMELL` | `external_roslyn:CS8600` | [`ProgramacionConsolidadoReporteBussnies.cs:859`](../../../../CicloudBE/Bussnies/ProgramacionConsolidadoB/ProgramacionConsolidadoReporteBussnies.cs#L859) | Se va a convertir un literal nulo o un posible valor nulo en un tipo que no acepta valores NULL | `a3494f03-fcb…` |
| 8 | **BE** | `MAJOR` · `CODE_SMELL` | `external_roslyn:CS0168` | [`ProgramacionConsolidadoReporteBussnies.cs:910`](../../../../CicloudBE/Bussnies/ProgramacionConsolidadoB/ProgramacionConsolidadoReporteBussnies.cs#L910) | La variable 'ex' se ha declarado pero nunca se usa | `6a0c351c-8e0…` |
| 9 | **BE** | `MAJOR` · `CODE_SMELL` | `csharpsquid:S6966` | [`ReporteCosteoGuardiasConsolidadoExcelBussnies.cs:96`](../../../../CicloudBE/Bussnies/ReporteB/ReporteCosteoGuardiasConsolidadoExcelBussnies.cs#L96) | Await SaveAsAsync instead. | `13f9f757-522…` |
| 10 | **BE** | `MAJOR` · `CODE_SMELL` | `external_roslyn:CS0168` | [`ReporteCosteoGuardiasConsolidadoExcelBussnies.cs:109`](../../../../CicloudBE/Bussnies/ReporteB/ReporteCosteoGuardiasConsolidadoExcelBussnies.cs#L109) | La variable 'ex' se ha declarado pero nunca se usa | `37909f76-95f…` |
| 11 | **BE** | `MAJOR` · `CODE_SMELL` | `external_roslyn:CS8604` | [`ReporteFormatoAIJConsolidadoExcelBussnies.cs:79`](../../../../CicloudBE/Bussnies/ReporteB/ReporteFormatoAIJConsolidadoExcelBussnies.cs#L79) | Posible argumento de referencia nulo para el parámetro "source" en "IEnumerable<string> Enumerable.SelectMany<Rrhh_ReporteConteoHora... | `73336ed2-334…` |
| 12 | **BE** | `MAJOR` · `CODE_SMELL` | `csharpsquid:S6966` | [`ReporteFormatoAIJConsolidadoExcelBussnies.cs:121`](../../../../CicloudBE/Bussnies/ReporteB/ReporteFormatoAIJConsolidadoExcelBussnies.cs#L121) | Await SaveAsAsync instead. | `a2b5f07f-37b…` |
| 13 | **BE** | `MAJOR` · `CODE_SMELL` | `csharpsquid:S6966` | [`ReporteProgramacionConsolidadoExcelBussnies.cs:76`](../../../../CicloudBE/Bussnies/ReporteB/ReporteProgramacionConsolidadoExcelBussnies.cs#L76) | Await SaveAsAsync instead. | `5c834a9c-14e…` |
| 14 | **BE** | `MAJOR` · `CODE_SMELL` | `csharpsquid:S6966` | [`ReporteProgramacionConsolidadoUnificadoExcelBussnies.cs:76`](../../../../CicloudBE/Bussnies/ReporteB/ReporteProgramacionConsolidadoUnificadoExcelBussnies.cs#L76) | Await SaveAsAsync instead. | `1cd46f67-c6f…` |
| 15 | **BE** | `MAJOR` · `CODE_SMELL` | `external_roslyn:CS8618` | [`RrhhObtenerProgramacionHorarioConsolidadoExcelTotal_SP.cs:15`](../../../../CicloudBE/DbModel/CICLOUD/SP/RrhhObtenerProgramacionHorarioConsolidadoExcelTotal_SP.cs#L15) | El elemento propiedad "PeriodoProgramacion" que no acepta valores NULL debe contener un valor distinto de NULL al salir del construc... | `7ece3f81-509…` |
| 16 | **BE** | `MAJOR` · `CODE_SMELL` | `external_roslyn:CS8618` | [`RrhhObtenerProgramacionHorarioConsolidadoExcelTotal_SP.cs:25`](../../../../CicloudBE/DbModel/CICLOUD/SP/RrhhObtenerProgramacionHorarioConsolidadoExcelTotal_SP.cs#L25) | El elemento propiedad "Documento" que no acepta valores NULL debe contener un valor distinto de NULL al salir del constructor. Consi... | `49afdade-c86…` |
| 17 | **BE** | `MAJOR` · `CODE_SMELL` | `external_roslyn:CS8618` | [`RrhhObtenerProgramacionHorarioConsolidadoExcelTotal_SP.cs:28`](../../../../CicloudBE/DbModel/CICLOUD/SP/RrhhObtenerProgramacionHorarioConsolidadoExcelTotal_SP.cs#L28) | El elemento propiedad "Fullname" que no acepta valores NULL debe contener un valor distinto de NULL al salir del constructor. Consid... | `4aeab910-10d…` |
| 18 | **BE** | `MAJOR` · `CODE_SMELL` | `external_roslyn:CS8618` | [`RrhhObtenerProgramacionHorarioConsolidadoExcelTotal_SP.cs:31`](../../../../CicloudBE/DbModel/CICLOUD/SP/RrhhObtenerProgramacionHorarioConsolidadoExcelTotal_SP.cs#L31) | El elemento propiedad "Cargo" que no acepta valores NULL debe contener un valor distinto de NULL al salir del constructor. Considere... | `3e667db7-cb2…` |
| 19 | **BE** | `MAJOR` · `CODE_SMELL` | `external_roslyn:CS8618` | [`RrhhObtenerProgramacionHorarioConsolidadoExcelTotal_SP.cs:34`](../../../../CicloudBE/DbModel/CICLOUD/SP/RrhhObtenerProgramacionHorarioConsolidadoExcelTotal_SP.cs#L34) | El elemento propiedad "Regimen" que no acepta valores NULL debe contener un valor distinto de NULL al salir del constructor. Conside... | `b090101c-f1f…` |
| 20 | **BE** | `MAJOR` · `CODE_SMELL` | `external_roslyn:CS8618` | [`RrhhObtenerProgramacionHorarioConsolidadoExcelTotal_SP.cs:37`](../../../../CicloudBE/DbModel/CICLOUD/SP/RrhhObtenerProgramacionHorarioConsolidadoExcelTotal_SP.cs#L37) | El elemento propiedad "Nivel" que no acepta valores NULL debe contener un valor distinto de NULL al salir del constructor. Considere... | `0dbfd57a-36d…` |
| 21 | **BE** | `MAJOR` · `CODE_SMELL` | `external_roslyn:CS8618` | [`RrhhObtenerProgramacionHorarioConsolidadoExcelTotal_SP.cs:40`](../../../../CicloudBE/DbModel/CICLOUD/SP/RrhhObtenerProgramacionHorarioConsolidadoExcelTotal_SP.cs#L40) | El elemento propiedad "Condicion" que no acepta valores NULL debe contener un valor distinto de NULL al salir del constructor. Consi... | `65091e54-e0d…` |
| 22 | **BE** | `MAJOR` · `CODE_SMELL` | `external_roslyn:CS8618` | [`RrhhObtenerProgramacionHorarioConsolidadoExcelTotal_SP.cs:43`](../../../../CicloudBE/DbModel/CICLOUD/SP/RrhhObtenerProgramacionHorarioConsolidadoExcelTotal_SP.cs#L43) | El elemento propiedad "Establecimiento" que no acepta valores NULL debe contener un valor distinto de NULL al salir del constructor.... | `c53d648e-231…` |
| 23 | **BE** | `MAJOR` · `CODE_SMELL` | `external_roslyn:CS8618` | [`RrhhObtenerProgramacionHorarioConsolidadoExcelTotal_SP.cs:46`](../../../../CicloudBE/DbModel/CICLOUD/SP/RrhhObtenerProgramacionHorarioConsolidadoExcelTotal_SP.cs#L46) | El elemento propiedad "Area" que no acepta valores NULL debe contener un valor distinto de NULL al salir del constructor. Considere ... | `2e0ac006-c60…` |
| 24 | **BE** | `MAJOR` · `CODE_SMELL` | `external_roslyn:CS8618` | [`RrhhObtenerProgramacionHorarioConsolidadoExcelTotal_SP.cs:63`](../../../../CicloudBE/DbModel/CICLOUD/SP/RrhhObtenerProgramacionHorarioConsolidadoExcelTotal_SP.cs#L63) | El elemento propiedad "Actividad" que no acepta valores NULL debe contener un valor distinto de NULL al salir del constructor. Consi... | `291eb8a5-5cf…` |
| 25 | **BE** | `INFO` · `CODE_SMELL` | `external_roslyn:CA1822` | [`ProgramacionConsolidadoReporteBussnies.cs:218`](../../../../CicloudBE/Bussnies/ProgramacionConsolidadoB/ProgramacionConsolidadoReporteBussnies.cs#L218) | El miembro "UnirCodigosDia" no tiene acceso a los datos de la instancia y se puede marcar como static. | `4ca85128-069…` |
| 26 | **BE** | `INFO` · `CODE_SMELL` | `external_roslyn:CA1822` | [`ProgramacionConsolidadoReporteBussnies.cs:416`](../../../../CicloudBE/Bussnies/ProgramacionConsolidadoB/ProgramacionConsolidadoReporteBussnies.cs#L416) | El miembro "AgregarLeyendaHorarios6Cols" no tiene acceso a los datos de la instancia y se puede marcar como static. | `7073de85-a8e…` |
| 27 | **BE** | `INFO` · `CODE_SMELL` | `external_roslyn:CA1822` | [`ProgramacionConsolidadoReporteBussnies.cs:461`](../../../../CicloudBE/Bussnies/ProgramacionConsolidadoB/ProgramacionConsolidadoReporteBussnies.cs#L461) | El miembro "AgregarCabecera" no tiene acceso a los datos de la instancia y se puede marcar como static. | `7909c600-a26…` |
| 28 | **BE** | `INFO` · `CODE_SMELL` | `external_roslyn:CA1822` | [`ProgramacionConsolidadoReporteBussnies.cs:685`](../../../../CicloudBE/Bussnies/ProgramacionConsolidadoB/ProgramacionConsolidadoReporteBussnies.cs#L685) | El miembro "CrearCeldaCabecera" no tiene acceso a los datos de la instancia y se puede marcar como static. | `ce612bf4-0c2…` |
| 29 | **BE** | `INFO` · `CODE_SMELL` | `external_roslyn:CA1822` | [`ProgramacionConsolidadoReporteBussnies.cs:699`](../../../../CicloudBE/Bussnies/ProgramacionConsolidadoB/ProgramacionConsolidadoReporteBussnies.cs#L699) | El miembro "CrearCeldaDato" no tiene acceso a los datos de la instancia y se puede marcar como static. | `5beb64f3-9bc…` |
| 30 | **BE** | `INFO` · `CODE_SMELL` | `external_roslyn:CA1822` | [`ProgramacionConsolidadoReporteBussnies.cs:738`](../../../../CicloudBE/Bussnies/ProgramacionConsolidadoB/ProgramacionConsolidadoReporteBussnies.cs#L738) | El miembro "ObtenerValorDia" no tiene acceso a los datos de la instancia y se puede marcar como static. | `384b9275-169…` |
| 31 | **BE** | `INFO` · `CODE_SMELL` | `external_roslyn:CA1822` | [`ProgramacionConsolidadoReporteBussnies.cs:770`](../../../../CicloudBE/Bussnies/ProgramacionConsolidadoB/ProgramacionConsolidadoReporteBussnies.cs#L770) | El miembro "AgregarNumeroPagina" no tiene acceso a los datos de la instancia y se puede marcar como static. | `2de78356-6b1…` |
| 32 | **BE** | `INFO` · `CODE_SMELL` | `external_roslyn:CA1822` | [`ProgramacionConsolidadoReporteBussnies.cs:808`](../../../../CicloudBE/Bussnies/ProgramacionConsolidadoB/ProgramacionConsolidadoReporteBussnies.cs#L808) | El miembro "RellenarFormatoImpresionExcel" no tiene acceso a los datos de la instancia y se puede marcar como static. | `190bd239-6bb…` |
| 33 | **BE** | `INFO` · `CODE_SMELL` | `external_roslyn:CA1822` | [`ProgramacionConsolidadoReporteBussnies.cs:880`](../../../../CicloudBE/Bussnies/ProgramacionConsolidadoB/ProgramacionConsolidadoReporteBussnies.cs#L880) | El miembro "RellenarFormatoSusalud" no tiene acceso a los datos de la instancia y se puede marcar como static. | `4bd77d17-cd3…` |
| 34 | **BE** | `INFO` · `CODE_SMELL` | `external_roslyn:CA1854` | [`ReporteFormatoAIJConsolidadoExcelBussnies.cs:117`](../../../../CicloudBE/Bussnies/ReporteB/ReporteFormatoAIJConsolidadoExcelBussnies.cs#L117) | Preferir una llamada "TryGetValue" en lugar de un acceso al indexador del diccionario protegido por una comprobación "ContainsKey" p... | `d3d383d2-bce…` |

---

## 3. 🔧 Plan de Corrección Paso a Paso

> [!IMPORTANT]
> Antes de editar, respeta las reglas locales del repositorio modificado ([`CicloudBE/AGENTS.md`](../../../../CicloudBE/AGENTS.md) y/o [`CIcloudFEAngular/AGENTS.md`](../../../../CIcloudFEAngular/AGENTS.md)): cero entidades `DbModel` expuestas en HTTP, cabecera `Institucion` intacta, textos nuevos en español y soporte modo claro/oscuro (`.app-dark`).

1. **`ProgramacionConsolidadoReporteController.cs` (`L37, 53, 70, 85`, `S6932`):** sustituir lectura manual de `HttpContext.Request.Headers["Institucion"]` por `[FromHeader(Name = "Institucion")] string? institucionHeader = null`.
2. **`ProgramacionConsolidadoReporteBussnies.cs` (13 issues):** revisar y simplificar el ternario idéntico en `L726` (`BUG S3923`), proteger `CS8600` en `L859`, limpiar `catch (Exception)` en `L838, 910` (`CS0168`) y marcar como `static` los 9 métodos privados de celdas/leyendas PDF-Excel (`CA1822`).
3. **`DbModel/CICLOUD/SP/RrhhObtenerProgramacionHorarioConsolidadoExcelTotal_SP.cs` (`CS8618` x10, decisión #2):** inicializar las 10 propiedades `string` no anulables con `= string.Empty;` (o marcarlas `string?` si el SP retorna `NULL`). *(Nota: este archivo reside en `DbModel/CICLOUD/SP/` como resultado custom de SP)*.
4. **4 clases `Reporte*Consolidado*ExcelBussnies.cs`:** usar `await SaveAsAsync` (`S6966` x4), `TryGetValue` (`CA1854` x1), guarda nula antes de `SelectMany` (`CS8604` x1) y limpiar `catch (Exception)` (`CS0168` x1).

---

## 4. ✅ Validación Funcional, Escáner y Cierre del Plan

### 4.1 Compilación Rápida
```bash
dotnet build /home/flehuar/Proyectos/CICLOUD/CicloudBE/CicloudBE.sln --no-restore -v minimal --nologo
```

### 4.2 Prueba Funcional de Regresión
- [ ] En **Programación Consolidada** y **Reportes**, descargar: **Excel TUA SUSALUD**, **Excel Formato Impresión**, **PDF Consolidado**, **PDF Consolidado por Bloque**, **Formato A-I-J Consolidado** y **Costeo Guardias Consolidado**.

### 4.3 Verificación en SonarQube (`total == 0`)
```bash
bash /home/flehuar/Proyectos/CICLOUD/CicloudBE/.sonar/sonar.sh
source /home/flehuar/Proyectos/CICLOUD/CicloudBE/.sonar/.sonar.env
curl -sS -H "Authorization: Bearer $SONAR_TOKEN" "http://localhost:9000/api/issues/search?componentKeys=Cicloud_BE:API/Controllers/ProgramacionConsolidado/ProgramacionConsolidadoReporteController.cs,Cicloud_BE:Bussnies/ProgramacionConsolidadoB/ProgramacionConsolidadoReporteBussnies.cs,Cicloud_BE:DbModel/CICLOUD/SP/RrhhObtenerProgramacionHorarioConsolidadoExcelTotal_SP.cs,Cicloud_BE:Bussnies/ReporteB/ReporteProgramacionConsolidadoExcelBussnies.cs,Cicloud_BE:Bussnies/ReporteB/ReporteProgramacionConsolidadoUnificadoExcelBussnies.cs,Cicloud_BE:Bussnies/ReporteB/ReporteFormatoAIJConsolidadoExcelBussnies.cs,Cicloud_BE:Bussnies/ReporteB/ReporteCosteoGuardiasConsolidadoExcelBussnies.cs&resolved=false" | jq '.total'
```

### 4.4 Eliminación del Plan Completado
Una vez comprobada la funcionalidad y que el contador de SonarQube devuelve `0` para estos archivos, elimina este plan:
```bash
rm /home/flehuar/Proyectos/CICLOUD/cilcloudAgents/docs/plans/sonar/SNR-40-be-reportes-programacion-consolidada-y-sp-dbmodel.md
```
