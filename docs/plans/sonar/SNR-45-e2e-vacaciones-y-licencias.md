🏠 [**Inicio**](../../../README.md) · 🏗️ [**Arquitectura**](../../00-arquitectura-general.md) · 🗄️ [**Base de Datos**](../../01-base-de-datos/README.md) · 🔌 [**Contratos API**](../../02-contratos-api/README.md) · 📦 [**Proyectos**](../../04-proyectos/README.md) · 📐 [**ADRs**](../../05-decisiones-adr/README.md) · 📋 [**Planes**](../README.md) · 🛡️ [**SonarQube**](./README.md)

# 🛠️ SNR-45 — Registro y Aprobación de Solicitudes de Licencias y Vacaciones (BE + FE)

<span style="background:#6d28d9;color:#fff;padding:2px 8px;border-radius:10px;font-size:0.78em;font-weight:700">E2E · BE ↔ FE</span> <span style="background:#b45309;color:#fff;padding:2px 8px;border-radius:10px;font-size:0.78em;font-weight:700">MAJOR</span> <span style="background:#1e40af;color:#fff;padding:2px 8px;border-radius:10px;font-size:0.78em;font-weight:700">32 Issues (4 BE / 28 FE)</span> <span style="background:#0f766e;color:#fff;padding:2px 8px;border-radius:10px;font-size:0.78em;font-weight:700">P2 · Alta (Bug)</span>

## 1. 🎯 Funcionalidad Impactada y Alcance

| Atributo | Detalle |
| :--- | :--- |
| **Dominio** | **Papeletas, Licencias y Vacaciones** |
| **Funcionalidad a Validar** | Registro y aprobación de Solicitudes de Licencia / Vacaciones (`SolicitudLicenciaRequest`, `SolicitudLicenciaRepository` ↔ `registrar-solicitud-licencia-vacaciones` y `aprobar-solicitud-licencia-vacaciones`). |
| **Criterio de Agrupación** | Une los 4 issues de Backend de Solicitud de Licencia con los 28 issues de las dos pantallas Angular de Vacaciones/Licencias. |
| **Resumen de Hallazgos** | **32 issues** (28 Bug · 4 Smell) |

### Archivos Involucrados
- 🛡️ **Backend:** [`CicloudBE/Model/RequestResponse/SolicitudLicencia/SolicitudLicenciaRequest.cs`](../../../../CicloudBE/Model/RequestResponse/SolicitudLicencia/SolicitudLicenciaRequest.cs)
- 🛡️ **Backend:** [`CicloudBE/Repository/SolicitudLicenciaRepo/SolicitudLicenciaRepository.cs`](../../../../CicloudBE/Repository/SolicitudLicenciaRepo/SolicitudLicenciaRepository.cs)
- 💻 **Frontend:** [`CIcloudFEAngular/src/app/pages/dashboard/vacaciones/registrar-solicitud-licencia-vacaciones/registrar-solicitud-licencia-vacaciones.component.ts`](../../../../CIcloudFEAngular/src/app/pages/dashboard/vacaciones/registrar-solicitud-licencia-vacaciones/registrar-solicitud-licencia-vacaciones.component.ts)
- 💻 **Frontend:** [`CIcloudFEAngular/src/app/pages/dashboard/vacaciones/registrar-solicitud-licencia-vacaciones/registrar-solicitud-licencia-vacaciones.component.html`](../../../../CIcloudFEAngular/src/app/pages/dashboard/vacaciones/registrar-solicitud-licencia-vacaciones/registrar-solicitud-licencia-vacaciones.component.html)
- 💻 **Frontend:** [`CIcloudFEAngular/src/app/pages/dashboard/vacaciones/aprobar-solicitud-licencia-vacaciones/aprobar-solicitud-licencia-vacaciones.component.html`](../../../../CIcloudFEAngular/src/app/pages/dashboard/vacaciones/aprobar-solicitud-licencia-vacaciones/aprobar-solicitud-licencia-vacaciones.component.html)

---

## 2. 📋 Inventario Exacto de Issues SonarQube (32)

| # | Capa | Severidad / Tipo | Regla | Archivo y Línea | Mensaje SonarQube | Issue Key |
| :-: | :-: | :--- | :--- | :--- | :--- | :--- |
| 1 | **BE** | `MAJOR` · `BUG` | `csharpsquid:S1764` | [`SolicitudLicenciaRepository.cs:48`](../../../../CicloudBE/Repository/SolicitudLicenciaRepo/SolicitudLicenciaRepository.cs#L48) | Correct one of the identical expressions on both sides of operator '=='. | `42500295-e2c…` |
| 2 | **BE** | `MAJOR` · `CODE_SMELL` | `external_roslyn:CS8618` | [`SolicitudLicenciaRequest.cs:16`](../../../../CicloudBE/Model/RequestResponse/SolicitudLicencia/SolicitudLicenciaRequest.cs#L16) | El elemento propiedad "CodigoDocumento" que no acepta valores NULL debe contener un valor distinto de NULL al salir del constructor.... | `112fc56a-dda…` |
| 3 | **BE** | `MAJOR` · `CODE_SMELL` | `external_roslyn:CS8602` | [`SolicitudLicenciaRepository.cs:67`](../../../../CicloudBE/Repository/SolicitudLicenciaRepo/SolicitudLicenciaRepository.cs#L67) | Desreferencia de una referencia posiblemente NULL. | `107f50f5-49b…` |
| 4 | **BE** | `INFO` · `CODE_SMELL` | `external_roslyn:CA1862` | [`SolicitudLicenciaRepository.cs:67`](../../../../CicloudBE/Repository/SolicitudLicenciaRepo/SolicitudLicenciaRepository.cs#L67) | Prefiera la sobrecarga de método de comparación de cadenas de "string.Contains(string)" que toma un valor de enumeración "StringComp... | `19f28a1e-f03…` |
| 5 | **FE** | `MAJOR` · `BUG` | `Web:TableHeaderHasIdOrScopeCheck` | [`aprobar-solicitud-licencia-vacaciones.component.html:74`](../../../../CIcloudFEAngular/src/app/pages/dashboard/vacaciones/aprobar-solicitud-licencia-vacaciones/aprobar-solicitud-licencia-vacaciones.component.html#L74) | Add either an 'id' or a 'scope' attribute to this <th> tag. | `78eef883-fc3…` |
| 6 | **FE** | `MAJOR` · `BUG` | `Web:TableHeaderHasIdOrScopeCheck` | [`aprobar-solicitud-licencia-vacaciones.component.html:75`](../../../../CIcloudFEAngular/src/app/pages/dashboard/vacaciones/aprobar-solicitud-licencia-vacaciones/aprobar-solicitud-licencia-vacaciones.component.html#L75) | Add either an 'id' or a 'scope' attribute to this <th> tag. | `42c32316-f48…` |
| 7 | **FE** | `MAJOR` · `BUG` | `Web:TableHeaderHasIdOrScopeCheck` | [`aprobar-solicitud-licencia-vacaciones.component.html:76`](../../../../CIcloudFEAngular/src/app/pages/dashboard/vacaciones/aprobar-solicitud-licencia-vacaciones/aprobar-solicitud-licencia-vacaciones.component.html#L76) | Add either an 'id' or a 'scope' attribute to this <th> tag. | `da29b00d-bed…` |
| 8 | **FE** | `MAJOR` · `BUG` | `Web:TableHeaderHasIdOrScopeCheck` | [`aprobar-solicitud-licencia-vacaciones.component.html:77`](../../../../CIcloudFEAngular/src/app/pages/dashboard/vacaciones/aprobar-solicitud-licencia-vacaciones/aprobar-solicitud-licencia-vacaciones.component.html#L77) | Add either an 'id' or a 'scope' attribute to this <th> tag. | `5c577553-a49…` |
| 9 | **FE** | `MAJOR` · `BUG` | `Web:TableHeaderHasIdOrScopeCheck` | [`aprobar-solicitud-licencia-vacaciones.component.html:78`](../../../../CIcloudFEAngular/src/app/pages/dashboard/vacaciones/aprobar-solicitud-licencia-vacaciones/aprobar-solicitud-licencia-vacaciones.component.html#L78) | Add either an 'id' or a 'scope' attribute to this <th> tag. | `2a1fe394-579…` |
| 10 | **FE** | `MAJOR` · `BUG` | `Web:TableHeaderHasIdOrScopeCheck` | [`aprobar-solicitud-licencia-vacaciones.component.html:79`](../../../../CIcloudFEAngular/src/app/pages/dashboard/vacaciones/aprobar-solicitud-licencia-vacaciones/aprobar-solicitud-licencia-vacaciones.component.html#L79) | Add either an 'id' or a 'scope' attribute to this <th> tag. | `acd134ab-622…` |
| 11 | **FE** | `MAJOR` · `BUG` | `Web:TableHeaderHasIdOrScopeCheck` | [`aprobar-solicitud-licencia-vacaciones.component.html:80`](../../../../CIcloudFEAngular/src/app/pages/dashboard/vacaciones/aprobar-solicitud-licencia-vacaciones/aprobar-solicitud-licencia-vacaciones.component.html#L80) | Add either an 'id' or a 'scope' attribute to this <th> tag. | `f3a2b350-477…` |
| 12 | **FE** | `MAJOR` · `BUG` | `Web:TableHeaderHasIdOrScopeCheck` | [`aprobar-solicitud-licencia-vacaciones.component.html:81`](../../../../CIcloudFEAngular/src/app/pages/dashboard/vacaciones/aprobar-solicitud-licencia-vacaciones/aprobar-solicitud-licencia-vacaciones.component.html#L81) | Add either an 'id' or a 'scope' attribute to this <th> tag. | `8b507cfe-3e7…` |
| 13 | **FE** | `MAJOR` · `BUG` | `Web:TableHeaderHasIdOrScopeCheck` | [`aprobar-solicitud-licencia-vacaciones.component.html:82`](../../../../CIcloudFEAngular/src/app/pages/dashboard/vacaciones/aprobar-solicitud-licencia-vacaciones/aprobar-solicitud-licencia-vacaciones.component.html#L82) | Add either an 'id' or a 'scope' attribute to this <th> tag. | `268062d6-2e7…` |
| 14 | **FE** | `MAJOR` · `BUG` | `Web:TableHeaderHasIdOrScopeCheck` | [`aprobar-solicitud-licencia-vacaciones.component.html:83`](../../../../CIcloudFEAngular/src/app/pages/dashboard/vacaciones/aprobar-solicitud-licencia-vacaciones/aprobar-solicitud-licencia-vacaciones.component.html#L83) | Add either an 'id' or a 'scope' attribute to this <th> tag. | `8dfc4dce-8b0…` |
| 15 | **FE** | `MAJOR` · `BUG` | `Web:TableHeaderHasIdOrScopeCheck` | [`aprobar-solicitud-licencia-vacaciones.component.html:84`](../../../../CIcloudFEAngular/src/app/pages/dashboard/vacaciones/aprobar-solicitud-licencia-vacaciones/aprobar-solicitud-licencia-vacaciones.component.html#L84) | Add either an 'id' or a 'scope' attribute to this <th> tag. | `0dde14fe-70a…` |
| 16 | **FE** | `MAJOR` · `BUG` | `Web:TableHeaderHasIdOrScopeCheck` | [`aprobar-solicitud-licencia-vacaciones.component.html:224`](../../../../CIcloudFEAngular/src/app/pages/dashboard/vacaciones/aprobar-solicitud-licencia-vacaciones/aprobar-solicitud-licencia-vacaciones.component.html#L224) | Add either an 'id' or a 'scope' attribute to this <th> tag. | `6b860d17-ff5…` |
| 17 | **FE** | `MAJOR` · `BUG` | `Web:TableHeaderHasIdOrScopeCheck` | [`aprobar-solicitud-licencia-vacaciones.component.html:225`](../../../../CIcloudFEAngular/src/app/pages/dashboard/vacaciones/aprobar-solicitud-licencia-vacaciones/aprobar-solicitud-licencia-vacaciones.component.html#L225) | Add either an 'id' or a 'scope' attribute to this <th> tag. | `73c436e2-4f9…` |
| 18 | **FE** | `MAJOR` · `BUG` | `Web:TableHeaderHasIdOrScopeCheck` | [`aprobar-solicitud-licencia-vacaciones.component.html:226`](../../../../CIcloudFEAngular/src/app/pages/dashboard/vacaciones/aprobar-solicitud-licencia-vacaciones/aprobar-solicitud-licencia-vacaciones.component.html#L226) | Add either an 'id' or a 'scope' attribute to this <th> tag. | `7d9b67c6-0ea…` |
| 19 | **FE** | `MAJOR` · `BUG` | `Web:TableHeaderHasIdOrScopeCheck` | [`registrar-solicitud-licencia-vacaciones.component.html:66`](../../../../CIcloudFEAngular/src/app/pages/dashboard/vacaciones/registrar-solicitud-licencia-vacaciones/registrar-solicitud-licencia-vacaciones.component.html#L66) | Add either an 'id' or a 'scope' attribute to this <th> tag. | `87f1f0c2-217…` |
| 20 | **FE** | `MAJOR` · `BUG` | `Web:TableHeaderHasIdOrScopeCheck` | [`registrar-solicitud-licencia-vacaciones.component.html:67`](../../../../CIcloudFEAngular/src/app/pages/dashboard/vacaciones/registrar-solicitud-licencia-vacaciones/registrar-solicitud-licencia-vacaciones.component.html#L67) | Add either an 'id' or a 'scope' attribute to this <th> tag. | `8146bc6d-3a2…` |
| 21 | **FE** | `MAJOR` · `BUG` | `Web:TableHeaderHasIdOrScopeCheck` | [`registrar-solicitud-licencia-vacaciones.component.html:68`](../../../../CIcloudFEAngular/src/app/pages/dashboard/vacaciones/registrar-solicitud-licencia-vacaciones/registrar-solicitud-licencia-vacaciones.component.html#L68) | Add either an 'id' or a 'scope' attribute to this <th> tag. | `5028ee26-c66…` |
| 22 | **FE** | `MAJOR` · `BUG` | `Web:TableHeaderHasIdOrScopeCheck` | [`registrar-solicitud-licencia-vacaciones.component.html:69`](../../../../CIcloudFEAngular/src/app/pages/dashboard/vacaciones/registrar-solicitud-licencia-vacaciones/registrar-solicitud-licencia-vacaciones.component.html#L69) | Add either an 'id' or a 'scope' attribute to this <th> tag. | `dff14c8d-998…` |
| 23 | **FE** | `MAJOR` · `BUG` | `Web:TableHeaderHasIdOrScopeCheck` | [`registrar-solicitud-licencia-vacaciones.component.html:70`](../../../../CIcloudFEAngular/src/app/pages/dashboard/vacaciones/registrar-solicitud-licencia-vacaciones/registrar-solicitud-licencia-vacaciones.component.html#L70) | Add either an 'id' or a 'scope' attribute to this <th> tag. | `482ea091-b60…` |
| 24 | **FE** | `MAJOR` · `BUG` | `Web:TableHeaderHasIdOrScopeCheck` | [`registrar-solicitud-licencia-vacaciones.component.html:71`](../../../../CIcloudFEAngular/src/app/pages/dashboard/vacaciones/registrar-solicitud-licencia-vacaciones/registrar-solicitud-licencia-vacaciones.component.html#L71) | Add either an 'id' or a 'scope' attribute to this <th> tag. | `416bf78c-629…` |
| 25 | **FE** | `MAJOR` · `BUG` | `Web:TableHeaderHasIdOrScopeCheck` | [`registrar-solicitud-licencia-vacaciones.component.html:72`](../../../../CIcloudFEAngular/src/app/pages/dashboard/vacaciones/registrar-solicitud-licencia-vacaciones/registrar-solicitud-licencia-vacaciones.component.html#L72) | Add either an 'id' or a 'scope' attribute to this <th> tag. | `eae9cd2e-7e8…` |
| 26 | **FE** | `MAJOR` · `BUG` | `Web:TableHeaderHasIdOrScopeCheck` | [`registrar-solicitud-licencia-vacaciones.component.html:73`](../../../../CIcloudFEAngular/src/app/pages/dashboard/vacaciones/registrar-solicitud-licencia-vacaciones/registrar-solicitud-licencia-vacaciones.component.html#L73) | Add either an 'id' or a 'scope' attribute to this <th> tag. | `64064bf8-c1a…` |
| 27 | **FE** | `MAJOR` · `BUG` | `Web:TableHeaderHasIdOrScopeCheck` | [`registrar-solicitud-licencia-vacaciones.component.html:74`](../../../../CIcloudFEAngular/src/app/pages/dashboard/vacaciones/registrar-solicitud-licencia-vacaciones/registrar-solicitud-licencia-vacaciones.component.html#L74) | Add either an 'id' or a 'scope' attribute to this <th> tag. | `cfee7fe7-da1…` |
| 28 | **FE** | `MAJOR` · `BUG` | `Web:TableHeaderHasIdOrScopeCheck` | [`registrar-solicitud-licencia-vacaciones.component.html:75`](../../../../CIcloudFEAngular/src/app/pages/dashboard/vacaciones/registrar-solicitud-licencia-vacaciones/registrar-solicitud-licencia-vacaciones.component.html#L75) | Add either an 'id' or a 'scope' attribute to this <th> tag. | `cff66bfc-e32…` |
| 29 | **FE** | `MAJOR` · `BUG` | `Web:TableHeaderHasIdOrScopeCheck` | [`registrar-solicitud-licencia-vacaciones.component.html:238`](../../../../CIcloudFEAngular/src/app/pages/dashboard/vacaciones/registrar-solicitud-licencia-vacaciones/registrar-solicitud-licencia-vacaciones.component.html#L238) | Add either an 'id' or a 'scope' attribute to this <th> tag. | `4a9d495c-318…` |
| 30 | **FE** | `MAJOR` · `BUG` | `Web:TableHeaderHasIdOrScopeCheck` | [`registrar-solicitud-licencia-vacaciones.component.html:239`](../../../../CIcloudFEAngular/src/app/pages/dashboard/vacaciones/registrar-solicitud-licencia-vacaciones/registrar-solicitud-licencia-vacaciones.component.html#L239) | Add either an 'id' or a 'scope' attribute to this <th> tag. | `3d7e7fa5-e53…` |
| 31 | **FE** | `MAJOR` · `BUG` | `Web:TableHeaderHasIdOrScopeCheck` | [`registrar-solicitud-licencia-vacaciones.component.html:240`](../../../../CIcloudFEAngular/src/app/pages/dashboard/vacaciones/registrar-solicitud-licencia-vacaciones/registrar-solicitud-licencia-vacaciones.component.html#L240) | Add either an 'id' or a 'scope' attribute to this <th> tag. | `2114e86b-d78…` |
| 32 | **FE** | `MINOR` · `CODE_SMELL` | `typescript:S7773` | [`registrar-solicitud-licencia-vacaciones.component.ts:287`](../../../../CIcloudFEAngular/src/app/pages/dashboard/vacaciones/registrar-solicitud-licencia-vacaciones/registrar-solicitud-licencia-vacaciones.component.ts#L287) | Prefer `Number.parseInt` over `parseInt`. | `d7bee5ea-d57…` |

---

## 3. 🔧 Plan de Corrección Paso a Paso

> [!IMPORTANT]
> Antes de editar, respeta las reglas locales del repositorio modificado ([`CicloudBE/AGENTS.md`](../../../../CicloudBE/AGENTS.md) y/o [`CIcloudFEAngular/AGENTS.md`](../../../../CIcloudFEAngular/AGENTS.md)): cero entidades `DbModel` expuestas en HTTP, cabecera `Institucion` intacta, textos nuevos en español y soporte modo claro/oscuro (`.app-dark`).

1. **`SolicitudLicenciaRequest.cs:16` (`CS8618`):** inicializar `CodigoDocumento = string.Empty;` (o marcar `string?` si es opcional).
2. **`SolicitudLicenciaRepository.cs`:** en `L48` cambiar `.Where(x => x.Id == x.Id)` por `.AsQueryable()` (`S1764`); en `L67` proteger posible nulo (`CS8602`) y limpiar `.ToLower()` (`CA1862`).
3. **`registrar-solicitud-licencia-vacaciones.component.ts:287` (`S7773`):** cambiar `parseInt(...)` por `Number.parseInt(...)`.
4. **Plantillas HTML de Vacaciones/Licencias:** agregar `scope="col"` en los 13 `<th>` de `registrar-solicitud-licencia-vacaciones.component.html` y en los 14 `<th>` de `aprobar-solicitud-licencia-vacaciones.component.html`.

---

## 4. ✅ Validación Funcional, Escáner y Cierre del Plan

### 4.1 Compilación Rápida
```bash
dotnet build /home/flehuar/Proyectos/CICLOUD/CicloudBE/CicloudBE.sln --no-restore -v minimal --nologo
npm --prefix /home/flehuar/Proyectos/CICLOUD/CIcloudFEAngular run build
```

### 4.2 Prueba Funcional de Regresión
- [ ] Abrir **Vacaciones / Licencias ➔ Registrar Solicitud**, filtrar registros, crear una solicitud de prueba y verificarla en **Aprobar Solicitud de Licencia/Vacaciones**.

### 4.3 Verificación en SonarQube (`total == 0`)
```bash
bash /home/flehuar/Proyectos/CICLOUD/CicloudBE/.sonar/sonar.sh
source /home/flehuar/Proyectos/CICLOUD/CicloudBE/.sonar/.sonar.env
curl -sS -H "Authorization: Bearer $SONAR_TOKEN" "http://localhost:9000/api/issues/search?componentKeys=Cicloud_BE:Model/RequestResponse/SolicitudLicencia/SolicitudLicenciaRequest.cs,Cicloud_BE:Repository/SolicitudLicenciaRepo/SolicitudLicenciaRepository.cs&resolved=false" | jq '.total'
bash /home/flehuar/Proyectos/CICLOUD/CIcloudFEAngular/.sonar/sonar.sh
source /home/flehuar/Proyectos/CICLOUD/CIcloudFEAngular/.sonar/.sonar.env
curl -sS -H "Authorization: Bearer $SONAR_TOKEN" "http://localhost:9000/api/issues/search?componentKeys=Cicloud_Angular:src/app/pages/dashboard/vacaciones/registrar-solicitud-licencia-vacaciones/registrar-solicitud-licencia-vacaciones.component.ts,Cicloud_Angular:src/app/pages/dashboard/vacaciones/registrar-solicitud-licencia-vacaciones/registrar-solicitud-licencia-vacaciones.component.html,Cicloud_Angular:src/app/pages/dashboard/vacaciones/aprobar-solicitud-licencia-vacaciones/aprobar-solicitud-licencia-vacaciones.component.html&resolved=false" | jq '.total'
```

### 4.4 Eliminación del Plan Completado
Una vez comprobada la funcionalidad y que el contador de SonarQube devuelve `0` para estos archivos, elimina este plan:
```bash
rm /home/flehuar/Proyectos/CICLOUD/cilcloudAgents/docs/plans/sonar/SNR-45-e2e-vacaciones-y-licencias.md
```
