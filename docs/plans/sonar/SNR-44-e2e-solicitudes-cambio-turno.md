🏠 [**Inicio**](../../../README.md) · 🏗️ [**Arquitectura**](../../00-arquitectura-general.md) · 🗄️ [**Base de Datos**](../../01-base-de-datos/README.md) · 🔌 [**Contratos API**](../../02-contratos-api/README.md) · 📦 [**Proyectos**](../../04-proyectos/README.md) · 📐 [**ADRs**](../../05-decisiones-adr/README.md) · 📋 [**Planes**](../README.md) · 🛡️ [**SonarQube**](./README.md)

# 🛠️ SNR-44 — Solicitudes y Aprobación de Cambios de Turno / Horario (BE + FE)

<span style="background:#6d28d9;color:#fff;padding:2px 8px;border-radius:10px;font-size:0.78em;font-weight:700">E2E · BE ↔ FE</span> <span style="background:#991b1b;color:#fff;padding:2px 8px;border-radius:10px;font-size:0.78em;font-weight:700">BLOCKER</span> <span style="background:#1e40af;color:#fff;padding:2px 8px;border-radius:10px;font-size:0.78em;font-weight:700">38 Issues (1 BE / 37 FE)</span> <span style="background:#0f766e;color:#fff;padding:2px 8px;border-radius:10px;font-size:0.78em;font-weight:700">P1 · Bloqueante</span>

## 1. 🎯 Funcionalidad Impactada y Alcance

| Atributo | Detalle |
| :--- | :--- |
| **Dominio** | **Papeletas y Cambios de Turno** |
| **Funcionalidad a Validar** | Registro, visualización de detalle y aprobación de Solicitudes de Cambio de Turno (`SolicitudCambioRepository` ↔ `AprobarSolicitudCambios`, `ver-solicitudes-cambio` y `vista-cambio-horario`). |
| **Criterio de Agrupación** | Agrupa el Bug `S1764` de `SolicitudCambioRepository.cs` con el `BLOCKER` `S7647` de `AprobarSolicitudCambios.component.ts` y las 3 plantillas compartidas del flujo de cambio de turno. |
| **Resumen de Hallazgos** | **38 issues** (32 Bug · 6 Smell) |

### Archivos Involucrados
- 🛡️ **Backend:** [`CicloudBE/Repository/SolicitudCambioRepo/SolicitudCambioRepository.cs`](../../../../CicloudBE/Repository/SolicitudCambioRepo/SolicitudCambioRepository.cs)
- 💻 **Frontend:** [`CIcloudFEAngular/src/app/pages/dashboard/programacion/AprobarSolicitudCambios/AprobarSolicitudCambios.component.ts`](../../../../CIcloudFEAngular/src/app/pages/dashboard/programacion/AprobarSolicitudCambios/AprobarSolicitudCambios.component.ts)
- 💻 **Frontend:** [`CIcloudFEAngular/src/app/pages/shared/components/ver-solicitudes-cambio/ver-solicitudes-cambio.component.html`](../../../../CIcloudFEAngular/src/app/pages/shared/components/ver-solicitudes-cambio/ver-solicitudes-cambio.component.html)
- 💻 **Frontend:** [`CIcloudFEAngular/src/app/pages/shared/components/ver-solicitudes-cambio/ver-solicitudes-cambio-detalle/ver-solicitudes-cambio-detalle.component.html`](../../../../CIcloudFEAngular/src/app/pages/shared/components/ver-solicitudes-cambio/ver-solicitudes-cambio-detalle/ver-solicitudes-cambio-detalle.component.html)
- 💻 **Frontend:** [`CIcloudFEAngular/src/app/pages/shared/components/vista-cambio-horario/vista-cambio-horario.component.html`](../../../../CIcloudFEAngular/src/app/pages/shared/components/vista-cambio-horario/vista-cambio-horario.component.html)

---

## 2. 📋 Inventario Exacto de Issues SonarQube (38)

| # | Capa | Severidad / Tipo | Regla | Archivo y Línea | Mensaje SonarQube | Issue Key |
| :-: | :-: | :--- | :--- | :--- | :--- | :--- |
| 1 | **BE** | `MAJOR` · `BUG` | `csharpsquid:S1764` | [`SolicitudCambioRepository.cs:117`](../../../../CicloudBE/Repository/SolicitudCambioRepo/SolicitudCambioRepository.cs#L117) | Correct one of the identical expressions on both sides of operator '=='. | `c03aa21c-c86…` |
| 2 | **FE** | `MAJOR` · `BUG` | `Web:TableHeaderHasIdOrScopeCheck` | [`ver-solicitudes-cambio-detalle.component.html:50`](../../../../CIcloudFEAngular/src/app/pages/shared/components/ver-solicitudes-cambio/ver-solicitudes-cambio-detalle/ver-solicitudes-cambio-detalle.component.html#L50) | Add either an 'id' or a 'scope' attribute to this <th> tag. | `27dd2e68-6a9…` |
| 3 | **FE** | `MAJOR` · `BUG` | `Web:TableHeaderHasIdOrScopeCheck` | [`ver-solicitudes-cambio-detalle.component.html:51`](../../../../CIcloudFEAngular/src/app/pages/shared/components/ver-solicitudes-cambio/ver-solicitudes-cambio-detalle/ver-solicitudes-cambio-detalle.component.html#L51) | Add either an 'id' or a 'scope' attribute to this <th> tag. | `48ddee69-24f…` |
| 4 | **FE** | `MAJOR` · `BUG` | `Web:TableHeaderHasIdOrScopeCheck` | [`ver-solicitudes-cambio-detalle.component.html:52`](../../../../CIcloudFEAngular/src/app/pages/shared/components/ver-solicitudes-cambio/ver-solicitudes-cambio-detalle/ver-solicitudes-cambio-detalle.component.html#L52) | Add either an 'id' or a 'scope' attribute to this <th> tag. | `1197ce56-89d…` |
| 5 | **FE** | `MAJOR` · `BUG` | `Web:TableHeaderHasIdOrScopeCheck` | [`ver-solicitudes-cambio-detalle.component.html:53`](../../../../CIcloudFEAngular/src/app/pages/shared/components/ver-solicitudes-cambio/ver-solicitudes-cambio-detalle/ver-solicitudes-cambio-detalle.component.html#L53) | Add either an 'id' or a 'scope' attribute to this <th> tag. | `230c1787-4f7…` |
| 6 | **FE** | `MAJOR` · `BUG` | `Web:TableHeaderHasIdOrScopeCheck` | [`ver-solicitudes-cambio-detalle.component.html:79`](../../../../CIcloudFEAngular/src/app/pages/shared/components/ver-solicitudes-cambio/ver-solicitudes-cambio-detalle/ver-solicitudes-cambio-detalle.component.html#L79) | Add either an 'id' or a 'scope' attribute to this <th> tag. | `a8bb400b-0ca…` |
| 7 | **FE** | `MAJOR` · `BUG` | `Web:TableHeaderHasIdOrScopeCheck` | [`ver-solicitudes-cambio-detalle.component.html:80`](../../../../CIcloudFEAngular/src/app/pages/shared/components/ver-solicitudes-cambio/ver-solicitudes-cambio-detalle/ver-solicitudes-cambio-detalle.component.html#L80) | Add either an 'id' or a 'scope' attribute to this <th> tag. | `a4e52a25-88e…` |
| 8 | **FE** | `MAJOR` · `BUG` | `Web:TableHeaderHasIdOrScopeCheck` | [`ver-solicitudes-cambio-detalle.component.html:81`](../../../../CIcloudFEAngular/src/app/pages/shared/components/ver-solicitudes-cambio/ver-solicitudes-cambio-detalle/ver-solicitudes-cambio-detalle.component.html#L81) | Add either an 'id' or a 'scope' attribute to this <th> tag. | `60ad4ff9-cc6…` |
| 9 | **FE** | `MAJOR` · `BUG` | `Web:TableHeaderHasIdOrScopeCheck` | [`ver-solicitudes-cambio-detalle.component.html:82`](../../../../CIcloudFEAngular/src/app/pages/shared/components/ver-solicitudes-cambio/ver-solicitudes-cambio-detalle/ver-solicitudes-cambio-detalle.component.html#L82) | Add either an 'id' or a 'scope' attribute to this <th> tag. | `8db63d48-23d…` |
| 10 | **FE** | `MAJOR` · `BUG` | `Web:TableHeaderHasIdOrScopeCheck` | [`ver-solicitudes-cambio-detalle.component.html:83`](../../../../CIcloudFEAngular/src/app/pages/shared/components/ver-solicitudes-cambio/ver-solicitudes-cambio-detalle/ver-solicitudes-cambio-detalle.component.html#L83) | Add either an 'id' or a 'scope' attribute to this <th> tag. | `243185a3-299…` |
| 11 | **FE** | `MAJOR` · `BUG` | `Web:TableHeaderHasIdOrScopeCheck` | [`ver-solicitudes-cambio-detalle.component.html:84`](../../../../CIcloudFEAngular/src/app/pages/shared/components/ver-solicitudes-cambio/ver-solicitudes-cambio-detalle/ver-solicitudes-cambio-detalle.component.html#L84) | Add either an 'id' or a 'scope' attribute to this <th> tag. | `f0d8d1a4-a47…` |
| 12 | **FE** | `MAJOR` · `BUG` | `Web:TableHeaderHasIdOrScopeCheck` | [`ver-solicitudes-cambio-detalle.component.html:85`](../../../../CIcloudFEAngular/src/app/pages/shared/components/ver-solicitudes-cambio/ver-solicitudes-cambio-detalle/ver-solicitudes-cambio-detalle.component.html#L85) | Add either an 'id' or a 'scope' attribute to this <th> tag. | `8d4c48fc-5f0…` |
| 13 | **FE** | `MAJOR` · `BUG` | `Web:TableHeaderHasIdOrScopeCheck` | [`ver-solicitudes-cambio-detalle.component.html:86`](../../../../CIcloudFEAngular/src/app/pages/shared/components/ver-solicitudes-cambio/ver-solicitudes-cambio-detalle/ver-solicitudes-cambio-detalle.component.html#L86) | Add either an 'id' or a 'scope' attribute to this <th> tag. | `0fb54a0a-6fa…` |
| 14 | **FE** | `MAJOR` · `BUG` | `Web:TableHeaderHasIdOrScopeCheck` | [`ver-solicitudes-cambio-detalle.component.html:87`](../../../../CIcloudFEAngular/src/app/pages/shared/components/ver-solicitudes-cambio/ver-solicitudes-cambio-detalle/ver-solicitudes-cambio-detalle.component.html#L87) | Add either an 'id' or a 'scope' attribute to this <th> tag. | `8bd8d289-5b8…` |
| 15 | **FE** | `MAJOR` · `BUG` | `Web:TableHeaderHasIdOrScopeCheck` | [`ver-solicitudes-cambio.component.html:21`](../../../../CIcloudFEAngular/src/app/pages/shared/components/ver-solicitudes-cambio/ver-solicitudes-cambio.component.html#L21) | Add either an 'id' or a 'scope' attribute to this <th> tag. | `23070b48-97a…` |
| 16 | **FE** | `MAJOR` · `BUG` | `Web:TableHeaderHasIdOrScopeCheck` | [`ver-solicitudes-cambio.component.html:22`](../../../../CIcloudFEAngular/src/app/pages/shared/components/ver-solicitudes-cambio/ver-solicitudes-cambio.component.html#L22) | Add either an 'id' or a 'scope' attribute to this <th> tag. | `2bde1c1c-308…` |
| 17 | **FE** | `MAJOR` · `BUG` | `Web:TableHeaderHasIdOrScopeCheck` | [`ver-solicitudes-cambio.component.html:24`](../../../../CIcloudFEAngular/src/app/pages/shared/components/ver-solicitudes-cambio/ver-solicitudes-cambio.component.html#L24) | Add either an 'id' or a 'scope' attribute to this <th> tag. | `7104aebb-4ee…` |
| 18 | **FE** | `MAJOR` · `BUG` | `Web:TableHeaderHasIdOrScopeCheck` | [`ver-solicitudes-cambio.component.html:28`](../../../../CIcloudFEAngular/src/app/pages/shared/components/ver-solicitudes-cambio/ver-solicitudes-cambio.component.html#L28) | Add either an 'id' or a 'scope' attribute to this <th> tag. | `1f24914d-419…` |
| 19 | **FE** | `MAJOR` · `BUG` | `Web:TableHeaderHasIdOrScopeCheck` | [`ver-solicitudes-cambio.component.html:31`](../../../../CIcloudFEAngular/src/app/pages/shared/components/ver-solicitudes-cambio/ver-solicitudes-cambio.component.html#L31) | Add either an 'id' or a 'scope' attribute to this <th> tag. | `15b5061e-7e6…` |
| 20 | **FE** | `MAJOR` · `BUG` | `Web:TableHeaderHasIdOrScopeCheck` | [`ver-solicitudes-cambio.component.html:33`](../../../../CIcloudFEAngular/src/app/pages/shared/components/ver-solicitudes-cambio/ver-solicitudes-cambio.component.html#L33) | Add either an 'id' or a 'scope' attribute to this <th> tag. | `b251dae5-069…` |
| 21 | **FE** | `MAJOR` · `BUG` | `Web:TableHeaderHasIdOrScopeCheck` | [`ver-solicitudes-cambio.component.html:34`](../../../../CIcloudFEAngular/src/app/pages/shared/components/ver-solicitudes-cambio/ver-solicitudes-cambio.component.html#L34) | Add either an 'id' or a 'scope' attribute to this <th> tag. | `161d5353-2d6…` |
| 22 | **FE** | `MAJOR` · `BUG` | `Web:TableHeaderHasIdOrScopeCheck` | [`ver-solicitudes-cambio.component.html:35`](../../../../CIcloudFEAngular/src/app/pages/shared/components/ver-solicitudes-cambio/ver-solicitudes-cambio.component.html#L35) | Add either an 'id' or a 'scope' attribute to this <th> tag. | `f5e01fee-4db…` |
| 23 | **FE** | `MAJOR` · `BUG` | `Web:TableHeaderHasIdOrScopeCheck` | [`ver-solicitudes-cambio.component.html:36`](../../../../CIcloudFEAngular/src/app/pages/shared/components/ver-solicitudes-cambio/ver-solicitudes-cambio.component.html#L36) | Add either an 'id' or a 'scope' attribute to this <th> tag. | `f22f7706-208…` |
| 24 | **FE** | `MAJOR` · `BUG` | `Web:TableHeaderHasIdOrScopeCheck` | [`vista-cambio-horario.component.html:41`](../../../../CIcloudFEAngular/src/app/pages/shared/components/vista-cambio-horario/vista-cambio-horario.component.html#L41) | Add either an 'id' or a 'scope' attribute to this <th> tag. | `c17f3c43-2ef…` |
| 25 | **FE** | `MAJOR` · `BUG` | `Web:TableHeaderHasIdOrScopeCheck` | [`vista-cambio-horario.component.html:42`](../../../../CIcloudFEAngular/src/app/pages/shared/components/vista-cambio-horario/vista-cambio-horario.component.html#L42) | Add either an 'id' or a 'scope' attribute to this <th> tag. | `7606b5fc-798…` |
| 26 | **FE** | `MAJOR` · `BUG` | `Web:TableHeaderHasIdOrScopeCheck` | [`vista-cambio-horario.component.html:43`](../../../../CIcloudFEAngular/src/app/pages/shared/components/vista-cambio-horario/vista-cambio-horario.component.html#L43) | Add either an 'id' or a 'scope' attribute to this <th> tag. | `fa9ae05f-ce9…` |
| 27 | **FE** | `MAJOR` · `BUG` | `Web:TableHeaderHasIdOrScopeCheck` | [`vista-cambio-horario.component.html:44`](../../../../CIcloudFEAngular/src/app/pages/shared/components/vista-cambio-horario/vista-cambio-horario.component.html#L44) | Add either an 'id' or a 'scope' attribute to this <th> tag. | `71dcce33-16b…` |
| 28 | **FE** | `MAJOR` · `BUG` | `Web:TableHeaderHasIdOrScopeCheck` | [`vista-cambio-horario.component.html:45`](../../../../CIcloudFEAngular/src/app/pages/shared/components/vista-cambio-horario/vista-cambio-horario.component.html#L45) | Add either an 'id' or a 'scope' attribute to this <th> tag. | `3835c776-d96…` |
| 29 | **FE** | `MAJOR` · `BUG` | `Web:TableHeaderHasIdOrScopeCheck` | [`vista-cambio-horario.component.html:46`](../../../../CIcloudFEAngular/src/app/pages/shared/components/vista-cambio-horario/vista-cambio-horario.component.html#L46) | Add either an 'id' or a 'scope' attribute to this <th> tag. | `0b98fa1e-b66…` |
| 30 | **FE** | `MAJOR` · `BUG` | `Web:TableHeaderHasIdOrScopeCheck` | [`vista-cambio-horario.component.html:47`](../../../../CIcloudFEAngular/src/app/pages/shared/components/vista-cambio-horario/vista-cambio-horario.component.html#L47) | Add either an 'id' or a 'scope' attribute to this <th> tag. | `b2578640-f8d…` |
| 31 | **FE** | `MAJOR` · `BUG` | `Web:TableHeaderHasIdOrScopeCheck` | [`vista-cambio-horario.component.html:48`](../../../../CIcloudFEAngular/src/app/pages/shared/components/vista-cambio-horario/vista-cambio-horario.component.html#L48) | Add either an 'id' or a 'scope' attribute to this <th> tag. | `5787bf7c-ca0…` |
| 32 | **FE** | `MAJOR` · `BUG` | `Web:TableHeaderHasIdOrScopeCheck` | [`vista-cambio-horario.component.html:49`](../../../../CIcloudFEAngular/src/app/pages/shared/components/vista-cambio-horario/vista-cambio-horario.component.html#L49) | Add either an 'id' or a 'scope' attribute to this <th> tag. | `1000f6b8-16e…` |
| 33 | **FE** | `BLOCKER` · `CODE_SMELL` | `typescript:S7647` | [`AprobarSolicitudCambios.component.ts:21`](../../../../CIcloudFEAngular/src/app/pages/dashboard/programacion/AprobarSolicitudCambios/AprobarSolicitudCambios.component.ts#L21) | Lifecycle methods should not be empty | `048dda19-804…` |
| 34 | **FE** | `MAJOR` · `CODE_SMELL` | `Web:S6853` | [`ver-solicitudes-cambio-detalle.component.html:9`](../../../../CIcloudFEAngular/src/app/pages/shared/components/ver-solicitudes-cambio/ver-solicitudes-cambio-detalle/ver-solicitudes-cambio-detalle.component.html#L9) | A form label must be associated with a control and have accessible text. | `b0c24ebd-024…` |
| 35 | **FE** | `MAJOR` · `CODE_SMELL` | `Web:S6853` | [`ver-solicitudes-cambio-detalle.component.html:16`](../../../../CIcloudFEAngular/src/app/pages/shared/components/ver-solicitudes-cambio/ver-solicitudes-cambio-detalle/ver-solicitudes-cambio-detalle.component.html#L16) | A form label must be associated with a control and have accessible text. | `820a4e02-8f8…` |
| 36 | **FE** | `MAJOR` · `CODE_SMELL` | `Web:S6853` | [`ver-solicitudes-cambio-detalle.component.html:23`](../../../../CIcloudFEAngular/src/app/pages/shared/components/ver-solicitudes-cambio/ver-solicitudes-cambio-detalle/ver-solicitudes-cambio-detalle.component.html#L23) | A form label must be associated with a control and have accessible text. | `82241a8c-dea…` |
| 37 | **FE** | `MAJOR` · `CODE_SMELL` | `Web:S6853` | [`ver-solicitudes-cambio-detalle.component.html:30`](../../../../CIcloudFEAngular/src/app/pages/shared/components/ver-solicitudes-cambio/ver-solicitudes-cambio-detalle/ver-solicitudes-cambio-detalle.component.html#L30) | A form label must be associated with a control and have accessible text. | `55105ba0-789…` |
| 38 | **FE** | `MAJOR` · `CODE_SMELL` | `Web:S6853` | [`ver-solicitudes-cambio-detalle.component.html:37`](../../../../CIcloudFEAngular/src/app/pages/shared/components/ver-solicitudes-cambio/ver-solicitudes-cambio-detalle/ver-solicitudes-cambio-detalle.component.html#L37) | A form label must be associated with a control and have accessible text. | `ce2e234b-828…` |

---

## 3. 🔧 Plan de Corrección Paso a Paso

> [!IMPORTANT]
> Antes de editar, respeta las reglas locales del repositorio modificado ([`CicloudBE/AGENTS.md`](../../../../CicloudBE/AGENTS.md) y/o [`CIcloudFEAngular/AGENTS.md`](../../../../CIcloudFEAngular/AGENTS.md)): cero entidades `DbModel` expuestas en HTTP, cabecera `Institucion` intacta, textos nuevos en español y soporte modo claro/oscuro (`.app-dark`).

1. **`SolicitudCambioRepository.cs:117` (`S1764`):** reemplazar `.Where(x => x.Id == x.Id)` por `.AsQueryable()`.
2. **`AprobarSolicitudCambios.component.ts:21` (`BLOCKER S7647`):** eliminar el método vacío `ngOnInit()` (y su interfaz `OnInit` si no se requiere).
3. **Plantillas de Solicitudes de Cambio (36 issues):** añadir `scope="col"` en los 31 `<th>` (`ver-solicitudes-cambio` x9, `ver-solicitudes-cambio-detalle` x13, `vista-cambio-horario` x9) y reemplazar por `<span class="font-semibold">` (o vincular con `for`) los 5 `<label>` informativos de solo lectura en `ver-solicitudes-cambio-detalle.component.html` (`L9, 16, 23, 30, 37`).

---

## 4. ✅ Validación Funcional, Escáner y Cierre del Plan

### 4.1 Compilación Rápida
```bash
dotnet build /home/flehuar/Proyectos/CICLOUD/CicloudBE/CicloudBE.sln --no-restore -v minimal --nologo
npm --prefix /home/flehuar/Proyectos/CICLOUD/CIcloudFEAngular run build
```

### 4.2 Prueba Funcional de Regresión
- [ ] Ingresar a **Aprobar Solicitudes de Cambio**, listar solicitudes pendientes, abrir el modal de detalle / comparativa de horario y aprobar o rechazar una solicitud.

### 4.3 Verificación en SonarQube (`total == 0`)
```bash
bash /home/flehuar/Proyectos/CICLOUD/CicloudBE/.sonar/sonar.sh
source /home/flehuar/Proyectos/CICLOUD/CicloudBE/.sonar/.sonar.env
curl -sS -H "Authorization: Bearer $SONAR_TOKEN" "http://localhost:9000/api/issues/search?componentKeys=Cicloud_BE:Repository/SolicitudCambioRepo/SolicitudCambioRepository.cs&resolved=false" | jq '.total'
bash /home/flehuar/Proyectos/CICLOUD/CIcloudFEAngular/.sonar/sonar.sh
source /home/flehuar/Proyectos/CICLOUD/CIcloudFEAngular/.sonar/.sonar.env
curl -sS -H "Authorization: Bearer $SONAR_TOKEN" "http://localhost:9000/api/issues/search?componentKeys=Cicloud_Angular:src/app/pages/dashboard/programacion/AprobarSolicitudCambios/AprobarSolicitudCambios.component.ts,Cicloud_Angular:src/app/pages/shared/components/ver-solicitudes-cambio/ver-solicitudes-cambio.component.html,Cicloud_Angular:src/app/pages/shared/components/ver-solicitudes-cambio/ver-solicitudes-cambio-detalle/ver-solicitudes-cambio-detalle.component.html,Cicloud_Angular:src/app/pages/shared/components/vista-cambio-horario/vista-cambio-horario.component.html&resolved=false" | jq '.total'
```

### 4.4 Eliminación del Plan Completado
Una vez comprobada la funcionalidad y que el contador de SonarQube devuelve `0` para estos archivos, elimina este plan:
```bash
rm /home/flehuar/Proyectos/CICLOUD/cilcloudAgents/docs/plans/sonar/SNR-44-e2e-solicitudes-cambio-turno.md
```
