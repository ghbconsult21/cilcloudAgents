🏠 [**Inicio**](../../../README.md) · 🏗️ [**Arquitectura**](../../00-arquitectura-general.md) · 🗄️ [**Base de Datos**](../../01-base-de-datos/README.md) · 🔌 [**Contratos API**](../../02-contratos-api/README.md) · 📦 [**Proyectos**](../../04-proyectos/README.md) · 📐 [**ADRs**](../../05-decisiones-adr/README.md) · 📋 [**Planes**](../README.md) · 🛡️ [**SonarQube**](./README.md)

# 🛠️ SNR-43 — Seguridad SQL en Evaluación de Asistencia y Motor Central de Reportes

<span style="background:#047857;color:#fff;padding:2px 8px;border-radius:10px;font-size:0.78em;font-weight:700">Backend · .NET 8</span> <span style="background:#b45309;color:#fff;padding:2px 8px;border-radius:10px;font-size:0.78em;font-weight:700">MAJOR</span> <span style="background:#1e40af;color:#fff;padding:2px 8px;border-radius:10px;font-size:0.78em;font-weight:700">20 Issues (20 BE / 0 FE)</span> <span style="background:#0f766e;color:#fff;padding:2px 8px;border-radius:10px;font-size:0.78em;font-weight:700">P1 · Alta (Vulnerabilidad SQL S2077 / EF1002)</span>

## 1. 🎯 Funcionalidad Impactada y Alcance

| Atributo | Detalle |
| :--- | :--- |
| **Dominio** | **Reportería Oficial y Evaluación de Asistencia** |
| **Funcionalidad a Validar** | Ejecución de SPs `[rrhh].[EvaluacionAsistencia_SP]` / `EvaluacionAsistenciaPorEmpleado_SP` (`ReporteCicloudRepository`), `ReporteController` y exportación Excel de Evaluación de Asistencia. |
| **Criterio de Agrupación** | Agrupa la vulnerabilidad `S2077` + `EF1002` y los mapeos nulos de `ReporteCicloudRepository` junto con `ReporteController` y `ReporteEvaluacionAsistenciaBaseExcelBussnies`. |
| **Resumen de Hallazgos** | **20 issues** (1 Vuln · 19 Smell) |

### Archivos Involucrados
- 🛡️ **Backend:** [`CicloudBE/API/Controllers/Reporte/ReporteController.cs`](../../../../CicloudBE/API/Controllers/Reporte/ReporteController.cs)
- 🛡️ **Backend:** [`CicloudBE/Repository/ReporteRepo/ReporteCicloudRepository.cs`](../../../../CicloudBE/Repository/ReporteRepo/ReporteCicloudRepository.cs)
- 🛡️ **Backend:** [`CicloudBE/Bussnies/ReporteB/ReporteEvaluacionAsistenciaBaseExcelBussnies.cs`](../../../../CicloudBE/Bussnies/ReporteB/ReporteEvaluacionAsistenciaBaseExcelBussnies.cs)

---

## 2. 📋 Inventario Exacto de Issues SonarQube (20)

| # | Capa | Severidad / Tipo | Regla | Archivo y Línea | Mensaje SonarQube | Issue Key |
| :-: | :-: | :--- | :--- | :--- | :--- | :--- |
| 1 | **BE** | `MAJOR` · `VULNERABILITY` | `csharpsquid:S2077` | [`ReporteCicloudRepository.cs:373`](../../../../CicloudBE/Repository/ReporteRepo/ReporteCicloudRepository.cs#L373) | Use a parameterized query instead of string formatting. | `92c9433c-869…` |
| 2 | **BE** | `MAJOR` · `CODE_SMELL` | `csharpsquid:S6932` | [`ReporteController.cs:49`](../../../../CicloudBE/API/Controllers/Reporte/ReporteController.cs#L49) | Use model binding instead of accessing the raw request data | `05bf44d9-98b…` |
| 3 | **BE** | `MAJOR` · `CODE_SMELL` | `csharpsquid:S6932` | [`ReporteController.cs:67`](../../../../CicloudBE/API/Controllers/Reporte/ReporteController.cs#L67) | Use model binding instead of accessing the raw request data | `2037858c-6ee…` |
| 4 | **BE** | `MAJOR` · `CODE_SMELL` | `csharpsquid:S6966` | [`ReporteEvaluacionAsistenciaBaseExcelBussnies.cs:286`](../../../../CicloudBE/Bussnies/ReporteB/ReporteEvaluacionAsistenciaBaseExcelBussnies.cs#L286) | Await SaveAsAsync instead. | `fe1f3c9a-698…` |
| 5 | **BE** | `MAJOR` · `CODE_SMELL` | `external_roslyn:CS8601` | [`ReporteCicloudRepository.cs:113`](../../../../CicloudBE/Repository/ReporteRepo/ReporteCicloudRepository.cs#L113) | Posible asignación de referencia nula. | `3ccc2e54-78f…` |
| 6 | **BE** | `MAJOR` · `CODE_SMELL` | `external_roslyn:CS8601` | [`ReporteCicloudRepository.cs:114`](../../../../CicloudBE/Repository/ReporteRepo/ReporteCicloudRepository.cs#L114) | Posible asignación de referencia nula. | `59c281c2-57f…` |
| 7 | **BE** | `MAJOR` · `CODE_SMELL` | `external_roslyn:CS8601` | [`ReporteCicloudRepository.cs:115`](../../../../CicloudBE/Repository/ReporteRepo/ReporteCicloudRepository.cs#L115) | Posible asignación de referencia nula. | `a4019782-05c…` |
| 8 | **BE** | `MAJOR` · `CODE_SMELL` | `external_roslyn:CS8601` | [`ReporteCicloudRepository.cs:116`](../../../../CicloudBE/Repository/ReporteRepo/ReporteCicloudRepository.cs#L116) | Posible asignación de referencia nula. | `fcec722f-b1f…` |
| 9 | **BE** | `MAJOR` · `CODE_SMELL` | `external_roslyn:CS8601` | [`ReporteCicloudRepository.cs:117`](../../../../CicloudBE/Repository/ReporteRepo/ReporteCicloudRepository.cs#L117) | Posible asignación de referencia nula. | `6e0c7d8e-490…` |
| 10 | **BE** | `MAJOR` · `CODE_SMELL` | `external_roslyn:CS8601` | [`ReporteCicloudRepository.cs:118`](../../../../CicloudBE/Repository/ReporteRepo/ReporteCicloudRepository.cs#L118) | Posible asignación de referencia nula. | `d1e32b0f-273…` |
| 11 | **BE** | `MAJOR` · `CODE_SMELL` | `external_roslyn:CS8601` | [`ReporteCicloudRepository.cs:119`](../../../../CicloudBE/Repository/ReporteRepo/ReporteCicloudRepository.cs#L119) | Posible asignación de referencia nula. | `5bbdbef9-3b3…` |
| 12 | **BE** | `MAJOR` · `CODE_SMELL` | `external_roslyn:CS8601` | [`ReporteCicloudRepository.cs:120`](../../../../CicloudBE/Repository/ReporteRepo/ReporteCicloudRepository.cs#L120) | Posible asignación de referencia nula. | `dd70cfba-513…` |
| 13 | **BE** | `MAJOR` · `CODE_SMELL` | `external_roslyn:CS8601` | [`ReporteCicloudRepository.cs:121`](../../../../CicloudBE/Repository/ReporteRepo/ReporteCicloudRepository.cs#L121) | Posible asignación de referencia nula. | `942fb22a-366…` |
| 14 | **BE** | `MAJOR` · `CODE_SMELL` | `external_roslyn:CS8601` | [`ReporteCicloudRepository.cs:122`](../../../../CicloudBE/Repository/ReporteRepo/ReporteCicloudRepository.cs#L122) | Posible asignación de referencia nula. | `e5f687a9-980…` |
| 15 | **BE** | `MAJOR` · `CODE_SMELL` | `external_roslyn:CS8601` | [`ReporteCicloudRepository.cs:123`](../../../../CicloudBE/Repository/ReporteRepo/ReporteCicloudRepository.cs#L123) | Posible asignación de referencia nula. | `c5789929-c3f…` |
| 16 | **BE** | `MAJOR` · `CODE_SMELL` | `external_roslyn:CS8601` | [`ReporteCicloudRepository.cs:124`](../../../../CicloudBE/Repository/ReporteRepo/ReporteCicloudRepository.cs#L124) | Posible asignación de referencia nula. | `6c192004-0e4…` |
| 17 | **BE** | `MAJOR` · `CODE_SMELL` | `external_roslyn:CS8601` | [`ReporteCicloudRepository.cs:125`](../../../../CicloudBE/Repository/ReporteRepo/ReporteCicloudRepository.cs#L125) | Posible asignación de referencia nula. | `86d193a5-4ce…` |
| 18 | **BE** | `MAJOR` · `CODE_SMELL` | `external_roslyn:CS8601` | [`ReporteCicloudRepository.cs:126`](../../../../CicloudBE/Repository/ReporteRepo/ReporteCicloudRepository.cs#L126) | Posible asignación de referencia nula. | `46a3ad74-617…` |
| 19 | **BE** | `MAJOR` · `CODE_SMELL` | `external_roslyn:EF1002` | [`ReporteCicloudRepository.cs:374`](../../../../CicloudBE/Repository/ReporteRepo/ReporteCicloudRepository.cs#L374) | Method 'FromSqlRaw' inserts interpolated strings directly into the SQL, without any protection against SQL injection. Consider using... | `9e8e3f84-668…` |
| 20 | **BE** | `INFO` · `CODE_SMELL` | `external_roslyn:CA1822` | [`ReporteCicloudRepository.cs:73`](../../../../CicloudBE/Repository/ReporteRepo/ReporteCicloudRepository.cs#L73) | El miembro "EsColumnFija" no tiene acceso a los datos de la instancia y se puede marcar como static. | `dcbb6447-f9b…` |

---

## 3. 🔧 Plan de Corrección Paso a Paso

> [!IMPORTANT]
> Antes de editar, respeta las reglas locales del repositorio modificado ([`CicloudBE/AGENTS.md`](../../../../CicloudBE/AGENTS.md) y/o [`CIcloudFEAngular/AGENTS.md`](../../../../CIcloudFEAngular/AGENTS.md)): cero entidades `DbModel` expuestas en HTTP, cabecera `Institucion` intacta, textos nuevos en español y soporte modo claro/oscuro (`.app-dark`).

1. **`ReporteCicloudRepository.cs:373–375` (`VULNERABILITY S2077` + `EF1002`):** eliminar el string interpolado `$"EXEC {spName} ..."` dentro de `FromSqlRaw`. Seleccionar entre dos `const string` literales (`const string sqlGeneral = "EXEC [rrhh].[EvaluacionAsistencia_SP] @fechaInicio, @fechaFin, @IdUsuario, @IdMicroRed, @IdEstablecimiento, @IdArea";` y su equivalente `PorEmpleado`) y pasar la constante a `FromSqlRaw(sql, parametros)`. Cierra ambos hallazgos de inmediato.
2. **`ReporteCicloudRepository.cs` (`L73`, `L113–126`):** marcar `EsColumnFija` como `static` (`CA1822`) y agregar `?? string.Empty` en las 14 asignaciones de columnas de reporte (`CS8601`).
3. **`ReporteController.cs` (`L49, L67`, `S6932`) y `ReporteEvaluacionAsistenciaBaseExcelBussnies.cs:286` (`S6966`):** usar `[FromHeader(Name = "Institucion")]` y `await package.SaveAsAsync(...)`.

---

## 4. ✅ Validación Funcional, Escáner y Cierre del Plan

### 4.1 Compilación Rápida
```bash
dotnet build /home/flehuar/Proyectos/CICLOUD/CicloudBE/CicloudBE.sln --no-restore -v minimal --nologo
```

### 4.2 Prueba Funcional de Regresión
- [ ] Generar y descargar desde Angular el reporte **Evaluación de Asistencia** (general y por empleado) verificando los datos calculados por el SP.

### 4.3 Verificación en SonarQube (`total == 0`)
```bash
bash /home/flehuar/Proyectos/CICLOUD/CicloudBE/.sonar/sonar.sh
source /home/flehuar/Proyectos/CICLOUD/CicloudBE/.sonar/.sonar.env
curl -sS -H "Authorization: Bearer $SONAR_TOKEN" "http://localhost:9000/api/issues/search?componentKeys=Cicloud_BE:API/Controllers/Reporte/ReporteController.cs,Cicloud_BE:Repository/ReporteRepo/ReporteCicloudRepository.cs,Cicloud_BE:Bussnies/ReporteB/ReporteEvaluacionAsistenciaBaseExcelBussnies.cs&resolved=false" | jq '.total'
```

### 4.4 Eliminación del Plan Completado
Una vez comprobada la funcionalidad y que el contador de SonarQube devuelve `0` para estos archivos, elimina este plan:
```bash
rm /home/flehuar/Proyectos/CICLOUD/cilcloudAgents/docs/plans/sonar/SNR-43-be-motor-reportes-evaluacion-asistencia.md
```
