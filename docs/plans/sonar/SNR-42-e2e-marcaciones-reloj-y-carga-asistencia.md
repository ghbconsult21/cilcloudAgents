🏠 [**Inicio**](../../../README.md) · 🏗️ [**Arquitectura**](../../00-arquitectura-general.md) · 🗄️ [**Base de Datos**](../../01-base-de-datos/README.md) · 🔌 [**Contratos API**](../../02-contratos-api/README.md) · 📦 [**Proyectos**](../../04-proyectos/README.md) · 📐 [**ADRs**](../../05-decisiones-adr/README.md) · 📋 [**Planes**](../README.md) · 🛡️ [**SonarQube**](./README.md)

# 🛠️ SNR-42 — Carga de Marcaciones Biométricas (.dat / Excel), Log y Mis Datos de Asistencia (BE + FE)

<span style="background:#6d28d9;color:#fff;padding:2px 8px;border-radius:10px;font-size:0.78em;font-weight:700">E2E · BE ↔ FE</span> <span style="background:#b45309;color:#fff;padding:2px 8px;border-radius:10px;font-size:0.78em;font-weight:700">MAJOR</span> <span style="background:#1e40af;color:#fff;padding:2px 8px;border-radius:10px;font-size:0.78em;font-weight:700">23 Issues (10 BE / 13 FE)</span> <span style="background:#0f766e;color:#fff;padding:2px 8px;border-radius:10px;font-size:0.78em;font-weight:700">P1 · Alta (Vulnerabilidad Regex + Model Binding)</span>

## 1. 🎯 Funcionalidad Impactada y Alcance

| Atributo | Detalle |
| :--- | :--- |
| **Dominio** | **Asistencia y Relojes Biométricos** |
| **Funcionalidad a Validar** | Importación de archivos `.dat`/Excel de relojes biométricos (`carga-asistencia`), consulta de asistencia del trabajador (`mis-datos-asistencia`) y reporte de log de marcaciones. |
| **Criterio de Agrupación** | Agrupa de extremo a extremo la ingesta de marcaciones (`MarcacionController`, `MarcacionRelojController`, `ExtensibleDatAsistenciaStrategy`, `MarcacionBussnies`, `ReporteLogMarcacionesExcelBussnies`) con las pantallas `carga-asistencia` y `mis-datos-asistencia`. |
| **Resumen de Hallazgos** | **23 issues** (1 Vuln · 13 Bug · 9 Smell) |

### Archivos Involucrados
- 🛡️ **Backend:** [`CicloudBE/API/Controllers/Marcacion/MarcacionController.cs`](../../../../CicloudBE/API/Controllers/Marcacion/MarcacionController.cs)
- 🛡️ **Backend:** [`CicloudBE/API/Controllers/Marcacion/MarcacionRelojController.cs`](../../../../CicloudBE/API/Controllers/Marcacion/MarcacionRelojController.cs)
- 🛡️ **Backend:** [`CicloudBE/Bussnies/MarcacionBussnies.cs`](../../../../CicloudBE/Bussnies/MarcacionBussnies.cs)
- 🛡️ **Backend:** [`CicloudBE/Bussnies/MarcacionRelojB/Strategies/ExtensibleDatAsistenciaStrategy.cs`](../../../../CicloudBE/Bussnies/MarcacionRelojB/Strategies/ExtensibleDatAsistenciaStrategy.cs)
- 🛡️ **Backend:** [`CicloudBE/Bussnies/ReporteB/ReporteLogMarcacionesExcelBussnies.cs`](../../../../CicloudBE/Bussnies/ReporteB/ReporteLogMarcacionesExcelBussnies.cs)
- 💻 **Frontend:** [`CIcloudFEAngular/src/app/pages/dashboard/evaluacion/carga-asistencia/carga-asistencia.component.ts`](../../../../CIcloudFEAngular/src/app/pages/dashboard/evaluacion/carga-asistencia/carga-asistencia.component.ts)
- 💻 **Frontend:** [`CIcloudFEAngular/src/app/pages/dashboard/evaluacion/carga-asistencia/carga-asistencia.component.html`](../../../../CIcloudFEAngular/src/app/pages/dashboard/evaluacion/carga-asistencia/carga-asistencia.component.html)
- 💻 **Frontend:** [`CIcloudFEAngular/src/app/pages/dashboard/mis-datos/mis-datos-asistencia/mis-datos-asistencia.component.html`](../../../../CIcloudFEAngular/src/app/pages/dashboard/mis-datos/mis-datos-asistencia/mis-datos-asistencia.component.html)

---

## 2. 📋 Inventario Exacto de Issues SonarQube (23)

| # | Capa | Severidad / Tipo | Regla | Archivo y Línea | Mensaje SonarQube | Issue Key |
| :-: | :-: | :--- | :--- | :--- | :--- | :--- |
| 1 | **BE** | `MINOR` · `VULNERABILITY` | `csharpsquid:S6444` | [`ExtensibleDatAsistenciaStrategy.cs:141`](../../../../CicloudBE/Bussnies/MarcacionRelojB/Strategies/ExtensibleDatAsistenciaStrategy.cs#L141) | Pass a timeout to limit the execution time. | `aae9bfdd-b1a…` |
| 2 | **BE** | `MAJOR` · `CODE_SMELL` | `csharpsquid:S6932` | [`MarcacionController.cs:39`](../../../../CicloudBE/API/Controllers/Marcacion/MarcacionController.cs#L39) | Use model binding instead of accessing the raw request data | `db2f4612-a28…` |
| 3 | **BE** | `MAJOR` · `CODE_SMELL` | `csharpsquid:S6932` | [`MarcacionRelojController.cs:47`](../../../../CicloudBE/API/Controllers/Marcacion/MarcacionRelojController.cs#L47) | Use model binding instead of accessing the raw request data | `48fb4c2f-a8c…` |
| 4 | **BE** | `MAJOR` · `CODE_SMELL` | `csharpsquid:S6932` | [`MarcacionRelojController.cs:48`](../../../../CicloudBE/API/Controllers/Marcacion/MarcacionRelojController.cs#L48) | Use model binding instead of accessing the raw request data | `ff8f1d4e-567…` |
| 5 | **BE** | `MAJOR` · `CODE_SMELL` | `csharpsquid:S6966` | [`MarcacionBussnies.cs:89`](../../../../CicloudBE/Bussnies/MarcacionBussnies.cs#L89) | Await LoadAsync instead. | `441cc21b-646…` |
| 6 | **BE** | `MAJOR` · `CODE_SMELL` | `csharpsquid:S6966` | [`MarcacionBussnies.cs:101`](../../../../CicloudBE/Bussnies/MarcacionBussnies.cs#L101) | Await SaveAsAsync instead. | `2aad1d74-033…` |
| 7 | **BE** | `MAJOR` · `CODE_SMELL` | `csharpsquid:S6966` | [`ReporteLogMarcacionesExcelBussnies.cs:143`](../../../../CicloudBE/Bussnies/ReporteB/ReporteLogMarcacionesExcelBussnies.cs#L143) | Await SaveAsAsync instead. | `47b9237e-ee1…` |
| 8 | **BE** | `INFO` · `CODE_SMELL` | `external_roslyn:CA1862` | [`MarcacionRelojController.cs:53`](../../../../CicloudBE/API/Controllers/Marcacion/MarcacionRelojController.cs#L53) | Prefiera usar "string.Equals(string, StringComparison)" para realizar una comparación sin distinción de mayúsculas y minúsculas, per... | `f32153d3-08d…` |
| 9 | **BE** | `INFO` · `CODE_SMELL` | `external_roslyn:CA1860` | [`MarcacionBussnies.cs:49`](../../../../CicloudBE/Bussnies/MarcacionBussnies.cs#L49) | Es preferible comparar "Count" con 0 en lugar de usar "Any()", tanto por claridad como por rendimiento. | `754fd44c-634…` |
| 10 | **BE** | `INFO` · `CODE_SMELL` | `external_roslyn:SYSLIB1045` | [`ExtensibleDatAsistenciaStrategy.cs:141`](../../../../CicloudBE/Bussnies/MarcacionRelojB/Strategies/ExtensibleDatAsistenciaStrategy.cs#L141) | Use 'GeneratedRegexAttribute' para generar la implementación de expresiones regulares en tiempo de compilación. | `1d7864ca-157…` |
| 11 | **FE** | `MAJOR` · `BUG` | `Web:InputWithoutLabelCheck` | [`carga-asistencia.component.html:89`](../../../../CIcloudFEAngular/src/app/pages/dashboard/evaluacion/carga-asistencia/carga-asistencia.component.html#L89) | Add an "id" attribute to this input field and associate it with a label. | `4cc37f81-56b…` |
| 12 | **FE** | `MAJOR` · `BUG` | `typescript:S9383` | [`carga-asistencia.component.ts:274`](../../../../CIcloudFEAngular/src/app/pages/dashboard/evaluacion/carga-asistencia/carga-asistencia.component.ts#L274) | Promises must be awaited, end with a call to .catch, end with a call to .then with a rejection handler or be explicitly marked as ig... | `316d6fb4-9a9…` |
| 13 | **FE** | `MAJOR` · `BUG` | `Web:S5256` | [`mis-datos-asistencia.component.html:34`](../../../../CIcloudFEAngular/src/app/pages/dashboard/mis-datos/mis-datos-asistencia/mis-datos-asistencia.component.html#L34) | Add "<th>" headers to this "<table>". | `1c78c467-b50…` |
| 14 | **FE** | `MAJOR` · `BUG` | `Web:TableHeaderHasIdOrScopeCheck` | [`mis-datos-asistencia.component.html:64`](../../../../CIcloudFEAngular/src/app/pages/dashboard/mis-datos/mis-datos-asistencia/mis-datos-asistencia.component.html#L64) | Add either an 'id' or a 'scope' attribute to this <th> tag. | `1252d897-405…` |
| 15 | **FE** | `MAJOR` · `BUG` | `Web:TableHeaderHasIdOrScopeCheck` | [`mis-datos-asistencia.component.html:65`](../../../../CIcloudFEAngular/src/app/pages/dashboard/mis-datos/mis-datos-asistencia/mis-datos-asistencia.component.html#L65) | Add either an 'id' or a 'scope' attribute to this <th> tag. | `6e23c051-3db…` |
| 16 | **FE** | `MAJOR` · `BUG` | `Web:TableHeaderHasIdOrScopeCheck` | [`mis-datos-asistencia.component.html:66`](../../../../CIcloudFEAngular/src/app/pages/dashboard/mis-datos/mis-datos-asistencia/mis-datos-asistencia.component.html#L66) | Add either an 'id' or a 'scope' attribute to this <th> tag. | `e2b8a6bc-725…` |
| 17 | **FE** | `MAJOR` · `BUG` | `Web:TableHeaderHasIdOrScopeCheck` | [`mis-datos-asistencia.component.html:67`](../../../../CIcloudFEAngular/src/app/pages/dashboard/mis-datos/mis-datos-asistencia/mis-datos-asistencia.component.html#L67) | Add either an 'id' or a 'scope' attribute to this <th> tag. | `9786a68f-d02…` |
| 18 | **FE** | `MAJOR` · `BUG` | `Web:TableHeaderHasIdOrScopeCheck` | [`mis-datos-asistencia.component.html:68`](../../../../CIcloudFEAngular/src/app/pages/dashboard/mis-datos/mis-datos-asistencia/mis-datos-asistencia.component.html#L68) | Add either an 'id' or a 'scope' attribute to this <th> tag. | `330fa00b-323…` |
| 19 | **FE** | `MAJOR` · `BUG` | `Web:TableHeaderHasIdOrScopeCheck` | [`mis-datos-asistencia.component.html:69`](../../../../CIcloudFEAngular/src/app/pages/dashboard/mis-datos/mis-datos-asistencia/mis-datos-asistencia.component.html#L69) | Add either an 'id' or a 'scope' attribute to this <th> tag. | `ad215fa0-858…` |
| 20 | **FE** | `MAJOR` · `BUG` | `Web:TableHeaderHasIdOrScopeCheck` | [`mis-datos-asistencia.component.html:70`](../../../../CIcloudFEAngular/src/app/pages/dashboard/mis-datos/mis-datos-asistencia/mis-datos-asistencia.component.html#L70) | Add either an 'id' or a 'scope' attribute to this <th> tag. | `482dbf59-3b8…` |
| 21 | **FE** | `MAJOR` · `BUG` | `Web:TableHeaderHasIdOrScopeCheck` | [`mis-datos-asistencia.component.html:71`](../../../../CIcloudFEAngular/src/app/pages/dashboard/mis-datos/mis-datos-asistencia/mis-datos-asistencia.component.html#L71) | Add either an 'id' or a 'scope' attribute to this <th> tag. | `4d48d593-e37…` |
| 22 | **FE** | `MAJOR` · `BUG` | `Web:TableHeaderHasIdOrScopeCheck` | [`mis-datos-asistencia.component.html:75`](../../../../CIcloudFEAngular/src/app/pages/dashboard/mis-datos/mis-datos-asistencia/mis-datos-asistencia.component.html#L75) | Add either an 'id' or a 'scope' attribute to this <th> tag. | `6f22a9f1-916…` |
| 23 | **FE** | `MAJOR` · `BUG` | `Web:TableHeaderHasIdOrScopeCheck` | [`mis-datos-asistencia.component.html:76`](../../../../CIcloudFEAngular/src/app/pages/dashboard/mis-datos/mis-datos-asistencia/mis-datos-asistencia.component.html#L76) | Add either an 'id' or a 'scope' attribute to this <th> tag. | `e66df36b-693…` |

---

## 3. 🔧 Plan de Corrección Paso a Paso

> [!IMPORTANT]
> Antes de editar, respeta las reglas locales del repositorio modificado ([`CicloudBE/AGENTS.md`](../../../../CicloudBE/AGENTS.md) y/o [`CIcloudFEAngular/AGENTS.md`](../../../../CIcloudFEAngular/AGENTS.md)): cero entidades `DbModel` expuestas en HTTP, cabecera `Institucion` intacta, textos nuevos en español y soporte modo claro/oscuro (`.app-dark`).

1. **`ExtensibleDatAsistenciaStrategy.cs:141` (`VULNERABILITY S6444` + `SYSLIB1045`):** convertir la clase en `partial` y declarar `[GeneratedRegex(..., RegexOptions.None, matchTimeoutMilliseconds: 1000)]` para eliminar el riesgo de ReDoS al parsear líneas `.dat`.
2. **`MarcacionController.cs:39` y `MarcacionRelojController.cs` (`L47, 48, 53`):** usar `[FromHeader(Name = "Institucion")]` / `[FromForm]` (`S6932`) y en `L53` (comparación de extensión en memoria) usar `.Contains(..., StringComparison.OrdinalIgnoreCase)` (`CA1862`).
3. **`MarcacionBussnies.cs` y `ReporteLogMarcacionesExcelBussnies.cs:143`:** usar `await LoadAsync` / `await SaveAsAsync` (`S6966`) y `.Count > 0` en `MarcacionBussnies.cs:49` (`CA1860`).
4. **Angular (`carga-asistencia` y `mis-datos-asistencia`):** anteponer `void` a `router.navigate` en `carga-asistencia.component.ts:274` (`S9383`); añadir `id`/`aria-label` al input en `carga-asistencia.component.html:89`; añadir `scope="col"` a los 10 `<th>` y cabeceras `<th scope="row">` (o `role="presentation"`) a la tabla resumen en `mis-datos-asistencia.component.html:34` (`Web:S5256`).

---

## 4. ✅ Validación Funcional, Escáner y Cierre del Plan

### 4.1 Compilación Rápida
```bash
dotnet build /home/flehuar/Proyectos/CICLOUD/CicloudBE/CicloudBE.sln --no-restore -v minimal --nologo
npm --prefix /home/flehuar/Proyectos/CICLOUD/CIcloudFEAngular run build
```

### 4.2 Prueba Funcional de Regresión
- [ ] Probar en **Evaluación ➔ Carga de Asistencia** la subida de un archivo de marcaciones `.dat` / Excel, descargar el **Log de Marcaciones** y abrir **Mis Datos ➔ Mi Asistencia**.

### 4.3 Verificación en SonarQube (`total == 0`)
```bash
bash /home/flehuar/Proyectos/CICLOUD/CicloudBE/.sonar/sonar.sh
source /home/flehuar/Proyectos/CICLOUD/CicloudBE/.sonar/.sonar.env
curl -sS -H "Authorization: Bearer $SONAR_TOKEN" "http://localhost:9000/api/issues/search?componentKeys=Cicloud_BE:API/Controllers/Marcacion/MarcacionController.cs,Cicloud_BE:API/Controllers/Marcacion/MarcacionRelojController.cs,Cicloud_BE:Bussnies/MarcacionBussnies.cs,Cicloud_BE:Bussnies/MarcacionRelojB/Strategies/ExtensibleDatAsistenciaStrategy.cs,Cicloud_BE:Bussnies/ReporteB/ReporteLogMarcacionesExcelBussnies.cs&resolved=false" | jq '.total'
bash /home/flehuar/Proyectos/CICLOUD/CIcloudFEAngular/.sonar/sonar.sh
source /home/flehuar/Proyectos/CICLOUD/CIcloudFEAngular/.sonar/.sonar.env
curl -sS -H "Authorization: Bearer $SONAR_TOKEN" "http://localhost:9000/api/issues/search?componentKeys=Cicloud_Angular:src/app/pages/dashboard/evaluacion/carga-asistencia/carga-asistencia.component.ts,Cicloud_Angular:src/app/pages/dashboard/evaluacion/carga-asistencia/carga-asistencia.component.html,Cicloud_Angular:src/app/pages/dashboard/mis-datos/mis-datos-asistencia/mis-datos-asistencia.component.html&resolved=false" | jq '.total'
```

### 4.4 Eliminación del Plan Completado
Una vez comprobada la funcionalidad y que el contador de SonarQube devuelve `0` para estos archivos, elimina este plan:
```bash
rm /home/flehuar/Proyectos/CICLOUD/cilcloudAgents/docs/plans/sonar/SNR-42-e2e-marcaciones-reloj-y-carga-asistencia.md
```
