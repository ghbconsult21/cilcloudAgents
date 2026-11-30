🏠 [**Inicio**](../../../README.md) · 🏗️ [**Arquitectura**](../../00-arquitectura-general.md) · 🗄️ [**Base de Datos**](../../01-base-de-datos/README.md) · 🔌 [**Contratos API**](../../02-contratos-api/README.md) · 📦 [**Proyectos**](../../04-proyectos/README.md) · 📐 [**ADRs**](../../05-decisiones-adr/README.md) · 📋 [**Planes**](../README.md) · 🛡️ [**SonarQube**](./README.md)

# 🛠️ SNR-32 — Mantenimiento de Personas, Exportación y Carga Masiva Excel (BE + FE)

<span style="background:#6d28d9;color:#fff;padding:2px 8px;border-radius:10px;font-size:0.78em;font-weight:700">E2E · BE ↔ FE</span> <span style="background:#b45309;color:#fff;padding:2px 8px;border-radius:10px;font-size:0.78em;font-weight:700">MAJOR</span> <span style="background:#1e40af;color:#fff;padding:2px 8px;border-radius:10px;font-size:0.78em;font-weight:700">40 Issues (19 BE / 21 FE)</span> <span style="background:#0f766e;color:#fff;padding:2px 8px;border-radius:10px;font-size:0.78em;font-weight:700">P2 · Alta (Bug + Nulabilidad + Async)</span>

## 1. 🎯 Funcionalidad Impactada y Alcance

| Atributo | Detalle |
| :--- | :--- |
| **Dominio** | **Personas y Vínculo Laboral** |
| **Funcionalidad a Validar** | Bandeja de Personas (`mant-person`), modal Crear/Editar Persona (`mant-persona-edit`), exportación Excel de personas y carga masiva Excel. |
| **Criterio de Agrupación** | Agrupa de punta a punta `PersonaBussnies`, `PersonaRepository`, `ReportePersonasBussnies`, `ReporteCargaMasivaPersona` y las vistas `mant-person` / `mant-persona-edit`. |
| **Resumen de Hallazgos** | **40 issues** (22 Bug · 18 Smell) |

### Archivos Involucrados
- 🛡️ **Backend:** [`CicloudBE/Bussnies/PersonaB/PersonaBussnies.cs`](../../../../CicloudBE/Bussnies/PersonaB/PersonaBussnies.cs)
- 🛡️ **Backend:** [`CicloudBE/Repository/Persona/PersonaRepository.cs`](../../../../CicloudBE/Repository/Persona/PersonaRepository.cs)
- 🛡️ **Backend:** [`CicloudBE/Bussnies/ReporteB/ReportePersonasBussnies.cs`](../../../../CicloudBE/Bussnies/ReporteB/ReportePersonasBussnies.cs)
- 🛡️ **Backend:** [`CicloudBE/Bussnies/ReporteB/ReporteCargaMasivaPersona.cs`](../../../../CicloudBE/Bussnies/ReporteB/ReporteCargaMasivaPersona.cs)
- 💻 **Frontend:** [`CIcloudFEAngular/src/app/pages/dashboard/mant/mant-person/mant-person.component.html`](../../../../CIcloudFEAngular/src/app/pages/dashboard/mant/mant-person/mant-person.component.html)
- 💻 **Frontend:** [`CIcloudFEAngular/src/app/pages/dashboard/mant/mant-person/mant-persona-edit/mant-persona-edit.component.html`](../../../../CIcloudFEAngular/src/app/pages/dashboard/mant/mant-person/mant-persona-edit/mant-persona-edit.component.html)

---

## 2. 📋 Inventario Exacto de Issues SonarQube (40)

| # | Capa | Severidad / Tipo | Regla | Archivo y Línea | Mensaje SonarQube | Issue Key |
| :-: | :-: | :--- | :--- | :--- | :--- | :--- |
| 1 | **BE** | `MAJOR` · `BUG` | `csharpsquid:S1764` | [`PersonaRepository.cs:59`](../../../../CicloudBE/Repository/Persona/PersonaRepository.cs#L59) | Correct one of the identical expressions on both sides of operator '=='. | `dcdaf7ce-70b…` |
| 2 | **BE** | `MAJOR` · `CODE_SMELL` | `external_roslyn:CS8602` | [`PersonaBussnies.cs:151`](../../../../CicloudBE/Bussnies/PersonaB/PersonaBussnies.cs#L151) | Desreferencia de una referencia posiblemente NULL. | `c7096175-8fe…` |
| 3 | **BE** | `MAJOR` · `CODE_SMELL` | `external_roslyn:CS8602` | [`PersonaBussnies.cs:162`](../../../../CicloudBE/Bussnies/PersonaB/PersonaBussnies.cs#L162) | Desreferencia de una referencia posiblemente NULL. | `f6212ff9-19e…` |
| 4 | **BE** | `MAJOR` · `CODE_SMELL` | `external_roslyn:CS8602` | [`PersonaBussnies.cs:163`](../../../../CicloudBE/Bussnies/PersonaB/PersonaBussnies.cs#L163) | Desreferencia de una referencia posiblemente NULL. | `a9130ba2-3ad…` |
| 5 | **BE** | `MAJOR` · `CODE_SMELL` | `external_roslyn:CS8602` | [`PersonaBussnies.cs:165`](../../../../CicloudBE/Bussnies/PersonaB/PersonaBussnies.cs#L165) | Desreferencia de una referencia posiblemente NULL. | `861c12a5-46b…` |
| 6 | **BE** | `MAJOR` · `CODE_SMELL` | `external_roslyn:CS8602` | [`PersonaBussnies.cs:166`](../../../../CicloudBE/Bussnies/PersonaB/PersonaBussnies.cs#L166) | Desreferencia de una referencia posiblemente NULL. | `1fa1417b-92f…` |
| 7 | **BE** | `MAJOR` · `CODE_SMELL` | `external_roslyn:CS8602` | [`PersonaBussnies.cs:167`](../../../../CicloudBE/Bussnies/PersonaB/PersonaBussnies.cs#L167) | Desreferencia de una referencia posiblemente NULL. | `1e0e6128-ffe…` |
| 8 | **BE** | `MAJOR` · `CODE_SMELL` | `external_roslyn:CS8602` | [`PersonaBussnies.cs:170`](../../../../CicloudBE/Bussnies/PersonaB/PersonaBussnies.cs#L170) | Desreferencia de una referencia posiblemente NULL. | `45dfa3c3-466…` |
| 9 | **BE** | `MAJOR` · `CODE_SMELL` | `external_roslyn:CS8602` | [`PersonaBussnies.cs:171`](../../../../CicloudBE/Bussnies/PersonaB/PersonaBussnies.cs#L171) | Desreferencia de una referencia posiblemente NULL. | `1b0769a3-ea7…` |
| 10 | **BE** | `MAJOR` · `CODE_SMELL` | `external_roslyn:CS8604` | [`ReporteCargaMasivaPersona.cs:61`](../../../../CicloudBE/Bussnies/ReporteB/ReporteCargaMasivaPersona.cs#L61) | Posible argumento de referencia nulo para el parámetro "reporte" en "GeneralResponse<string> ReporteValidacion.ValidarReporte(VRepor... | `853fd296-d36…` |
| 11 | **BE** | `MAJOR` · `CODE_SMELL` | `csharpsquid:S6966` | [`ReporteCargaMasivaPersona.cs:151`](../../../../CicloudBE/Bussnies/ReporteB/ReporteCargaMasivaPersona.cs#L151) | Await SaveAsAsync instead. | `3eea6784-e5f…` |
| 12 | **BE** | `MAJOR` · `CODE_SMELL` | `external_roslyn:CS0168` | [`ReporteCargaMasivaPersona.cs:164`](../../../../CicloudBE/Bussnies/ReporteB/ReporteCargaMasivaPersona.cs#L164) | La variable 'ex' se ha declarado pero nunca se usa | `a6f62af9-27a…` |
| 13 | **BE** | `MAJOR` · `CODE_SMELL` | `csharpsquid:S6966` | [`ReportePersonasBussnies.cs:154`](../../../../CicloudBE/Bussnies/ReporteB/ReportePersonasBussnies.cs#L154) | Await SaveAsAsync instead. | `28e96771-55e…` |
| 14 | **BE** | `INFO` · `CODE_SMELL` | `external_roslyn:CA1822` | [`PersonaBussnies.cs:100`](../../../../CicloudBE/Bussnies/PersonaB/PersonaBussnies.cs#L100) | El miembro "LeerDatosExcelCargaMadivaPersona" no tiene acceso a los datos de la instancia y se puede marcar como static. | `dde1466d-8f0…` |
| 15 | **BE** | `INFO` · `CODE_SMELL` | `external_roslyn:CA1860` | [`PersonaBussnies.cs:508`](../../../../CicloudBE/Bussnies/PersonaB/PersonaBussnies.cs#L508) | Es preferible comparar "Count" con 0 en lugar de usar "Any()", tanto por claridad como por rendimiento. | `a1268dba-988…` |
| 16 | **BE** | `INFO` · `CODE_SMELL` | `external_roslyn:CA1860` | [`PersonaBussnies.cs:513`](../../../../CicloudBE/Bussnies/PersonaB/PersonaBussnies.cs#L513) | Es preferible comparar "Count" con 0 en lugar de usar "Any()", tanto por claridad como por rendimiento. | `11d278d7-fb7…` |
| 17 | **BE** | `INFO` · `CODE_SMELL` | `external_roslyn:CA1862` | [`PersonaRepository.cs:71`](../../../../CicloudBE/Repository/Persona/PersonaRepository.cs#L71) | Prefiera la sobrecarga de método de comparación de cadenas de "string.Contains(string)" que toma un valor de enumeración "StringComp... | `29f6b870-93e…` |
| 18 | **BE** | `INFO` · `CODE_SMELL` | `external_roslyn:CA1860` | [`PersonaRepository.cs:103`](../../../../CicloudBE/Repository/Persona/PersonaRepository.cs#L103) | Es preferible comparar "Count" con 0 en lugar de usar "Any()", tanto por claridad como por rendimiento. | `829b01d5-d46…` |
| 19 | **BE** | `INFO` · `CODE_SMELL` | `external_roslyn:CA1860` | [`PersonaRepository.cs:114`](../../../../CicloudBE/Repository/Persona/PersonaRepository.cs#L114) | Es preferible comparar "Count" con 0 en lugar de usar "Any()", tanto por claridad como por rendimiento. | `afc158db-f76…` |
| 20 | **FE** | `MAJOR` · `BUG` | `Web:TableHeaderHasIdOrScopeCheck` | [`mant-person.component.html:100`](../../../../CIcloudFEAngular/src/app/pages/dashboard/mant/mant-person/mant-person.component.html#L100) | Add either an 'id' or a 'scope' attribute to this <th> tag. | `a6aebc70-4e8…` |
| 21 | **FE** | `MAJOR` · `BUG` | `Web:TableHeaderHasIdOrScopeCheck` | [`mant-person.component.html:101`](../../../../CIcloudFEAngular/src/app/pages/dashboard/mant/mant-person/mant-person.component.html#L101) | Add either an 'id' or a 'scope' attribute to this <th> tag. | `ba24a8b8-ba4…` |
| 22 | **FE** | `MAJOR` · `BUG` | `Web:TableHeaderHasIdOrScopeCheck` | [`mant-person.component.html:102`](../../../../CIcloudFEAngular/src/app/pages/dashboard/mant/mant-person/mant-person.component.html#L102) | Add either an 'id' or a 'scope' attribute to this <th> tag. | `6852a7f4-bdc…` |
| 23 | **FE** | `MAJOR` · `BUG` | `Web:TableHeaderHasIdOrScopeCheck` | [`mant-person.component.html:103`](../../../../CIcloudFEAngular/src/app/pages/dashboard/mant/mant-person/mant-person.component.html#L103) | Add either an 'id' or a 'scope' attribute to this <th> tag. | `8761ae43-7ba…` |
| 24 | **FE** | `MAJOR` · `BUG` | `Web:TableHeaderHasIdOrScopeCheck` | [`mant-person.component.html:104`](../../../../CIcloudFEAngular/src/app/pages/dashboard/mant/mant-person/mant-person.component.html#L104) | Add either an 'id' or a 'scope' attribute to this <th> tag. | `369e7824-98c…` |
| 25 | **FE** | `MAJOR` · `BUG` | `Web:TableHeaderHasIdOrScopeCheck` | [`mant-person.component.html:105`](../../../../CIcloudFEAngular/src/app/pages/dashboard/mant/mant-person/mant-person.component.html#L105) | Add either an 'id' or a 'scope' attribute to this <th> tag. | `d2137156-335…` |
| 26 | **FE** | `MAJOR` · `BUG` | `Web:TableHeaderHasIdOrScopeCheck` | [`mant-person.component.html:106`](../../../../CIcloudFEAngular/src/app/pages/dashboard/mant/mant-person/mant-person.component.html#L106) | Add either an 'id' or a 'scope' attribute to this <th> tag. | `5a1768c3-bf5…` |
| 27 | **FE** | `MAJOR` · `BUG` | `Web:TableHeaderHasIdOrScopeCheck` | [`mant-person.component.html:107`](../../../../CIcloudFEAngular/src/app/pages/dashboard/mant/mant-person/mant-person.component.html#L107) | Add either an 'id' or a 'scope' attribute to this <th> tag. | `76df68e3-23f…` |
| 28 | **FE** | `MAJOR` · `BUG` | `Web:TableHeaderHasIdOrScopeCheck` | [`mant-person.component.html:108`](../../../../CIcloudFEAngular/src/app/pages/dashboard/mant/mant-person/mant-person.component.html#L108) | Add either an 'id' or a 'scope' attribute to this <th> tag. | `973982f3-46c…` |
| 29 | **FE** | `MAJOR` · `BUG` | `Web:TableHeaderHasIdOrScopeCheck` | [`mant-person.component.html:109`](../../../../CIcloudFEAngular/src/app/pages/dashboard/mant/mant-person/mant-person.component.html#L109) | Add either an 'id' or a 'scope' attribute to this <th> tag. | `487993e8-856…` |
| 30 | **FE** | `MAJOR` · `BUG` | `Web:TableHeaderHasIdOrScopeCheck` | [`mant-person.component.html:110`](../../../../CIcloudFEAngular/src/app/pages/dashboard/mant/mant-person/mant-person.component.html#L110) | Add either an 'id' or a 'scope' attribute to this <th> tag. | `8c8b7a45-1f4…` |
| 31 | **FE** | `MAJOR` · `BUG` | `Web:TableHeaderHasIdOrScopeCheck` | [`mant-person.component.html:111`](../../../../CIcloudFEAngular/src/app/pages/dashboard/mant/mant-person/mant-person.component.html#L111) | Add either an 'id' or a 'scope' attribute to this <th> tag. | `af6b49d5-340…` |
| 32 | **FE** | `MAJOR` · `BUG` | `Web:TableHeaderHasIdOrScopeCheck` | [`mant-person.component.html:154`](../../../../CIcloudFEAngular/src/app/pages/dashboard/mant/mant-person/mant-person.component.html#L154) | Add either an 'id' or a 'scope' attribute to this <th> tag. | `ad31e565-a15…` |
| 33 | **FE** | `MAJOR` · `BUG` | `Web:TableHeaderHasIdOrScopeCheck` | [`mant-person.component.html:155`](../../../../CIcloudFEAngular/src/app/pages/dashboard/mant/mant-person/mant-person.component.html#L155) | Add either an 'id' or a 'scope' attribute to this <th> tag. | `c8b0f9f7-f6f…` |
| 34 | **FE** | `MAJOR` · `BUG` | `Web:TableHeaderHasIdOrScopeCheck` | [`mant-person.component.html:156`](../../../../CIcloudFEAngular/src/app/pages/dashboard/mant/mant-person/mant-person.component.html#L156) | Add either an 'id' or a 'scope' attribute to this <th> tag. | `8c8b71a3-045…` |
| 35 | **FE** | `MAJOR` · `BUG` | `Web:InputWithoutLabelCheck` | [`mant-persona-edit.component.html:37`](../../../../CIcloudFEAngular/src/app/pages/dashboard/mant/mant-person/mant-persona-edit/mant-persona-edit.component.html#L37) | Add an "id" attribute to this input field and associate it with a label. | `4622cc36-686…` |
| 36 | **FE** | `MAJOR` · `BUG` | `Web:InputWithoutLabelCheck` | [`mant-persona-edit.component.html:45`](../../../../CIcloudFEAngular/src/app/pages/dashboard/mant/mant-person/mant-persona-edit/mant-persona-edit.component.html#L45) | Add an "id" attribute to this input field and associate it with a label. | `a2080e35-026…` |
| 37 | **FE** | `MAJOR` · `BUG` | `Web:InputWithoutLabelCheck` | [`mant-persona-edit.component.html:53`](../../../../CIcloudFEAngular/src/app/pages/dashboard/mant/mant-person/mant-persona-edit/mant-persona-edit.component.html#L53) | Add an "id" attribute to this input field and associate it with a label. | `d30351fb-3fa…` |
| 38 | **FE** | `MAJOR` · `BUG` | `Web:InputWithoutLabelCheck` | [`mant-persona-edit.component.html:61`](../../../../CIcloudFEAngular/src/app/pages/dashboard/mant/mant-person/mant-persona-edit/mant-persona-edit.component.html#L61) | Add an "id" attribute to this input field and associate it with a label. | `39654aec-90a…` |
| 39 | **FE** | `MAJOR` · `BUG` | `Web:InputWithoutLabelCheck` | [`mant-persona-edit.component.html:69`](../../../../CIcloudFEAngular/src/app/pages/dashboard/mant/mant-person/mant-persona-edit/mant-persona-edit.component.html#L69) | Add an "id" attribute to this input field and associate it with a label. | `b6bf5393-a31…` |
| 40 | **FE** | `MAJOR` · `BUG` | `Web:InputWithoutLabelCheck` | [`mant-persona-edit.component.html:95`](../../../../CIcloudFEAngular/src/app/pages/dashboard/mant/mant-person/mant-persona-edit/mant-persona-edit.component.html#L95) | Add an "id" attribute to this input field and associate it with a label. | `0870d085-310…` |

---

## 3. 🔧 Plan de Corrección Paso a Paso

> [!IMPORTANT]
> Antes de editar, respeta las reglas locales del repositorio modificado ([`CicloudBE/AGENTS.md`](../../../../CicloudBE/AGENTS.md) y/o [`CIcloudFEAngular/AGENTS.md`](../../../../CIcloudFEAngular/AGENTS.md)): cero entidades `DbModel` expuestas en HTTP, cabecera `Institucion` intacta, textos nuevos en español y soporte modo claro/oscuro (`.app-dark`).

1. **`PersonaRepository.cs`:** reemplazar `.Where(x => x.Id == x.Id)` en `L59` por `.AsQueryable()` (`S1764`), cambiar `.Any()` en memoria (`L103, 114`) por `.Count > 0` (`CA1860`) y limpiar `CA1862` en `L71`.
2. **`PersonaBussnies.cs`:** proteger las 8 posibles desreferencias nulas al leer celdas Excel / DTOs (`L151–171`, `CS8602`), cambiar `.Any()` por `.Count > 0` (`L508, 513`, `CA1860`) y marcar `LeerDatosExcelCargaMadivaPersona` como `static` (`L100`, `CA1822`).
3. **`ReportePersonasBussnies.cs:154` y `ReporteCargaMasivaPersona.cs` (`L61, 151, 164`):** usar `await package.SaveAsAsync(...)` (`S6966`), validar `reporte is null` antes de `ValidarReporte` (`CS8604`) y cambiar `catch (Exception ex)` sin uso por `catch (Exception)` (`CS0168`).
4. **`mant-person.component.html` y `mant-persona-edit.component.html`:** añadir `scope="col"` en los 15 `<th>` y añadir atributo `id` en los 6 `<input>` (`L37, 45, 53, 61, 69, 95`) enlazados con sus `<label for="...">`.

---

## 4. ✅ Validación Funcional, Escáner y Cierre del Plan

### 4.1 Compilación Rápida
```bash
dotnet build /home/flehuar/Proyectos/CICLOUD/CicloudBE/CicloudBE.sln --no-restore -v minimal --nologo
npm --prefix /home/flehuar/Proyectos/CICLOUD/CIcloudFEAngular run build
```

### 4.2 Prueba Funcional de Regresión
- [ ] En **Mantenimiento ➔ Personas**: listar, filtrar, crear/editar una persona, descargar el reporte Excel de personas y descargar/validar plantilla de carga masiva.

### 4.3 Verificación en SonarQube (`total == 0`)
```bash
bash /home/flehuar/Proyectos/CICLOUD/CicloudBE/.sonar/sonar.sh
source /home/flehuar/Proyectos/CICLOUD/CicloudBE/.sonar/.sonar.env
curl -sS -H "Authorization: Bearer $SONAR_TOKEN" "http://localhost:9000/api/issues/search?componentKeys=Cicloud_BE:Bussnies/PersonaB/PersonaBussnies.cs,Cicloud_BE:Repository/Persona/PersonaRepository.cs,Cicloud_BE:Bussnies/ReporteB/ReportePersonasBussnies.cs,Cicloud_BE:Bussnies/ReporteB/ReporteCargaMasivaPersona.cs&resolved=false" | jq '.total'
bash /home/flehuar/Proyectos/CICLOUD/CIcloudFEAngular/.sonar/sonar.sh
source /home/flehuar/Proyectos/CICLOUD/CIcloudFEAngular/.sonar/.sonar.env
curl -sS -H "Authorization: Bearer $SONAR_TOKEN" "http://localhost:9000/api/issues/search?componentKeys=Cicloud_Angular:src/app/pages/dashboard/mant/mant-person/mant-person.component.html,Cicloud_Angular:src/app/pages/dashboard/mant/mant-person/mant-persona-edit/mant-persona-edit.component.html&resolved=false" | jq '.total'
```

### 4.4 Eliminación del Plan Completado
Una vez comprobada la funcionalidad y que el contador de SonarQube devuelve `0` para estos archivos, elimina este plan:
```bash
rm /home/flehuar/Proyectos/CICLOUD/cilcloudAgents/docs/plans/sonar/SNR-32-e2e-personas-mantenimiento-y-carga-excel.md
```
