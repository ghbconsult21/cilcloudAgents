🏠 [**Inicio**](../../../README.md) · 🏗️ [**Arquitectura**](../../00-arquitectura-general.md) · 🗄️ [**Base de Datos**](../../01-base-de-datos/README.md) · 🔌 [**Contratos API**](../../02-contratos-api/README.md) · 📦 [**Proyectos**](../../04-proyectos/README.md) · 📐 [**ADRs**](../../05-decisiones-adr/README.md) · 📋 [**Planes**](../README.md) · 🛡️ [**SonarQube**](./README.md)

# 🛠️ SNR-12 — Asociación de Usuario con Establecimiento y Área (BE + FE)

<span style="background:#6d28d9;color:#fff;padding:2px 8px;border-radius:10px;font-size:0.78em;font-weight:700">E2E · BE ↔ FE</span> <span style="background:#b45309;color:#fff;padding:2px 8px;border-radius:10px;font-size:0.78em;font-weight:700">MAJOR</span> <span style="background:#1e40af;color:#fff;padding:2px 8px;border-radius:10px;font-size:0.78em;font-weight:700">28 Issues (1 BE / 27 FE)</span> <span style="background:#0f766e;color:#fff;padding:2px 8px;border-radius:10px;font-size:0.78em;font-weight:700">P2 · Media</span>

## 1. 🎯 Funcionalidad Impactada y Alcance

| Atributo | Detalle |
| :--- | :--- |
| **Dominio** | **Seguridad y Alcance Organizacional** |
| **Funcionalidad a Validar** | Pantalla **Asociar** (`mant-asociar`) y controlador `UserEstablecimientoAreaController`. |
| **Criterio de Agrupación** | Une el issue de `UserEstablecimientoAreaController.cs` con los 27 issues de accesibilidad de su pantalla `mant-asociar.component.html`. |
| **Resumen de Hallazgos** | **28 issues** (17 Bug · 11 Smell) |

### Archivos Involucrados
- 🛡️ **Backend:** [`CicloudBE/API/Controllers/User/UserEstablecimientoAreaController.cs`](../../../../CicloudBE/API/Controllers/User/UserEstablecimientoAreaController.cs)
- 💻 **Frontend:** [`CIcloudFEAngular/src/app/pages/dashboard/mant/mant-asociar/mant-asociar.component.html`](../../../../CIcloudFEAngular/src/app/pages/dashboard/mant/mant-asociar/mant-asociar.component.html)

---

## 2. 📋 Inventario Exacto de Issues SonarQube (28)

| # | Capa | Severidad / Tipo | Regla | Archivo y Línea | Mensaje SonarQube | Issue Key |
| :-: | :-: | :--- | :--- | :--- | :--- | :--- |
| 1 | **BE** | `MAJOR` · `CODE_SMELL` | `external_roslyn:CS1591` | [`UserEstablecimientoAreaController.cs:23`](../../../../CicloudBE/API/Controllers/User/UserEstablecimientoAreaController.cs#L23) | Falta el comentario XML para el tipo o miembro visible de forma pública 'UserEstablecimientoAreaController.UserEstablecimientoAreaCo... | `91487fe1-61d…` |
| 2 | **FE** | `MAJOR` · `BUG` | `Web:TableHeaderHasIdOrScopeCheck` | [`mant-asociar.component.html:164`](../../../../CIcloudFEAngular/src/app/pages/dashboard/mant/mant-asociar/mant-asociar.component.html#L164) | Add either an 'id' or a 'scope' attribute to this <th> tag. | `59791eb3-f79…` |
| 3 | **FE** | `MAJOR` · `BUG` | `Web:TableHeaderHasIdOrScopeCheck` | [`mant-asociar.component.html:165`](../../../../CIcloudFEAngular/src/app/pages/dashboard/mant/mant-asociar/mant-asociar.component.html#L165) | Add either an 'id' or a 'scope' attribute to this <th> tag. | `fe922117-5b2…` |
| 4 | **FE** | `MAJOR` · `BUG` | `Web:TableHeaderHasIdOrScopeCheck` | [`mant-asociar.component.html:166`](../../../../CIcloudFEAngular/src/app/pages/dashboard/mant/mant-asociar/mant-asociar.component.html#L166) | Add either an 'id' or a 'scope' attribute to this <th> tag. | `4b57fb2e-3ab…` |
| 5 | **FE** | `MAJOR` · `BUG` | `Web:TableHeaderHasIdOrScopeCheck` | [`mant-asociar.component.html:167`](../../../../CIcloudFEAngular/src/app/pages/dashboard/mant/mant-asociar/mant-asociar.component.html#L167) | Add either an 'id' or a 'scope' attribute to this <th> tag. | `e7eba85c-e41…` |
| 6 | **FE** | `MAJOR` · `BUG` | `Web:TableHeaderHasIdOrScopeCheck` | [`mant-asociar.component.html:168`](../../../../CIcloudFEAngular/src/app/pages/dashboard/mant/mant-asociar/mant-asociar.component.html#L168) | Add either an 'id' or a 'scope' attribute to this <th> tag. | `4339ceca-997…` |
| 7 | **FE** | `MAJOR` · `BUG` | `Web:InputWithoutLabelCheck` | [`mant-asociar.component.html:269`](../../../../CIcloudFEAngular/src/app/pages/dashboard/mant/mant-asociar/mant-asociar.component.html#L269) | Add an "id" attribute to this input field and associate it with a label. | `b5c6c6e9-56f…` |
| 8 | **FE** | `MAJOR` · `BUG` | `Web:TableHeaderHasIdOrScopeCheck` | [`mant-asociar.component.html:281`](../../../../CIcloudFEAngular/src/app/pages/dashboard/mant/mant-asociar/mant-asociar.component.html#L281) | Add either an 'id' or a 'scope' attribute to this <th> tag. | `d6d8ecde-665…` |
| 9 | **FE** | `MAJOR` · `BUG` | `Web:TableHeaderHasIdOrScopeCheck` | [`mant-asociar.component.html:282`](../../../../CIcloudFEAngular/src/app/pages/dashboard/mant/mant-asociar/mant-asociar.component.html#L282) | Add either an 'id' or a 'scope' attribute to this <th> tag. | `2e6deea5-e4f…` |
| 10 | **FE** | `MAJOR` · `BUG` | `Web:TableHeaderHasIdOrScopeCheck` | [`mant-asociar.component.html:283`](../../../../CIcloudFEAngular/src/app/pages/dashboard/mant/mant-asociar/mant-asociar.component.html#L283) | Add either an 'id' or a 'scope' attribute to this <th> tag. | `de7b61ff-b76…` |
| 11 | **FE** | `MAJOR` · `BUG` | `Web:TableHeaderHasIdOrScopeCheck` | [`mant-asociar.component.html:454`](../../../../CIcloudFEAngular/src/app/pages/dashboard/mant/mant-asociar/mant-asociar.component.html#L454) | Add either an 'id' or a 'scope' attribute to this <th> tag. | `6927089a-b2f…` |
| 12 | **FE** | `MAJOR` · `BUG` | `Web:TableHeaderHasIdOrScopeCheck` | [`mant-asociar.component.html:455`](../../../../CIcloudFEAngular/src/app/pages/dashboard/mant/mant-asociar/mant-asociar.component.html#L455) | Add either an 'id' or a 'scope' attribute to this <th> tag. | `642a32cb-266…` |
| 13 | **FE** | `MAJOR` · `BUG` | `Web:TableHeaderHasIdOrScopeCheck` | [`mant-asociar.component.html:456`](../../../../CIcloudFEAngular/src/app/pages/dashboard/mant/mant-asociar/mant-asociar.component.html#L456) | Add either an 'id' or a 'scope' attribute to this <th> tag. | `e6f47a26-5aa…` |
| 14 | **FE** | `MAJOR` · `BUG` | `Web:TableHeaderHasIdOrScopeCheck` | [`mant-asociar.component.html:457`](../../../../CIcloudFEAngular/src/app/pages/dashboard/mant/mant-asociar/mant-asociar.component.html#L457) | Add either an 'id' or a 'scope' attribute to this <th> tag. | `1de0c4d6-14a…` |
| 15 | **FE** | `MAJOR` · `BUG` | `Web:TableHeaderHasIdOrScopeCheck` | [`mant-asociar.component.html:458`](../../../../CIcloudFEAngular/src/app/pages/dashboard/mant/mant-asociar/mant-asociar.component.html#L458) | Add either an 'id' or a 'scope' attribute to this <th> tag. | `389953f2-16c…` |
| 16 | **FE** | `MAJOR` · `BUG` | `Web:TableHeaderHasIdOrScopeCheck` | [`mant-asociar.component.html:557`](../../../../CIcloudFEAngular/src/app/pages/dashboard/mant/mant-asociar/mant-asociar.component.html#L557) | Add either an 'id' or a 'scope' attribute to this <th> tag. | `d9fb5157-6b5…` |
| 17 | **FE** | `MAJOR` · `BUG` | `Web:TableHeaderHasIdOrScopeCheck` | [`mant-asociar.component.html:558`](../../../../CIcloudFEAngular/src/app/pages/dashboard/mant/mant-asociar/mant-asociar.component.html#L558) | Add either an 'id' or a 'scope' attribute to this <th> tag. | `ef6980c8-665…` |
| 18 | **FE** | `MAJOR` · `BUG` | `Web:TableHeaderHasIdOrScopeCheck` | [`mant-asociar.component.html:559`](../../../../CIcloudFEAngular/src/app/pages/dashboard/mant/mant-asociar/mant-asociar.component.html#L559) | Add either an 'id' or a 'scope' attribute to this <th> tag. | `cd08b4b4-5c5…` |
| 19 | **FE** | `MAJOR` · `CODE_SMELL` | `Web:S6853` | [`mant-asociar.component.html:50`](../../../../CIcloudFEAngular/src/app/pages/dashboard/mant/mant-asociar/mant-asociar.component.html#L50) | A form label must be associated with a control and have accessible text. | `584e728c-102…` |
| 20 | **FE** | `MAJOR` · `CODE_SMELL` | `Web:S6853` | [`mant-asociar.component.html:61`](../../../../CIcloudFEAngular/src/app/pages/dashboard/mant/mant-asociar/mant-asociar.component.html#L61) | A form label must be associated with a control and have accessible text. | `b6330fc7-0de…` |
| 21 | **FE** | `MAJOR` · `CODE_SMELL` | `Web:S6853` | [`mant-asociar.component.html:71`](../../../../CIcloudFEAngular/src/app/pages/dashboard/mant/mant-asociar/mant-asociar.component.html#L71) | A form label must be associated with a control and have accessible text. | `ff6da410-ad6…` |
| 22 | **FE** | `MAJOR` · `CODE_SMELL` | `Web:S6853` | [`mant-asociar.component.html:140`](../../../../CIcloudFEAngular/src/app/pages/dashboard/mant/mant-asociar/mant-asociar.component.html#L140) | A form label must be associated with a control and have accessible text. | `ed45d6e3-295…` |
| 23 | **FE** | `MAJOR` · `CODE_SMELL` | `Web:S6853` | [`mant-asociar.component.html:148`](../../../../CIcloudFEAngular/src/app/pages/dashboard/mant/mant-asociar/mant-asociar.component.html#L148) | A form label must be associated with a control and have accessible text. | `264a221a-3fe…` |
| 24 | **FE** | `MAJOR` · `CODE_SMELL` | `Web:S6853` | [`mant-asociar.component.html:340`](../../../../CIcloudFEAngular/src/app/pages/dashboard/mant/mant-asociar/mant-asociar.component.html#L340) | A form label must be associated with a control and have accessible text. | `d90ff2d6-867…` |
| 25 | **FE** | `MAJOR` · `CODE_SMELL` | `Web:S6853` | [`mant-asociar.component.html:389`](../../../../CIcloudFEAngular/src/app/pages/dashboard/mant/mant-asociar/mant-asociar.component.html#L389) | A form label must be associated with a control and have accessible text. | `5f0394cd-87a…` |
| 26 | **FE** | `MAJOR` · `CODE_SMELL` | `Web:S6853` | [`mant-asociar.component.html:400`](../../../../CIcloudFEAngular/src/app/pages/dashboard/mant/mant-asociar/mant-asociar.component.html#L400) | A form label must be associated with a control and have accessible text. | `da2a8f64-ef4…` |
| 27 | **FE** | `MAJOR` · `CODE_SMELL` | `Web:S6853` | [`mant-asociar.component.html:411`](../../../../CIcloudFEAngular/src/app/pages/dashboard/mant/mant-asociar/mant-asociar.component.html#L411) | A form label must be associated with a control and have accessible text. | `8717cd94-1ee…` |
| 28 | **FE** | `MAJOR` · `CODE_SMELL` | `Web:S6853` | [`mant-asociar.component.html:538`](../../../../CIcloudFEAngular/src/app/pages/dashboard/mant/mant-asociar/mant-asociar.component.html#L538) | A form label must be associated with a control and have accessible text. | `91eaf1df-e30…` |

---

## 3. 🔧 Plan de Corrección Paso a Paso

> [!IMPORTANT]
> Antes de editar, respeta las reglas locales del repositorio modificado ([`CicloudBE/AGENTS.md`](../../../../CicloudBE/AGENTS.md) y/o [`CIcloudFEAngular/AGENTS.md`](../../../../CIcloudFEAngular/AGENTS.md)): cero entidades `DbModel` expuestas en HTTP, cabecera `Institucion` intacta, textos nuevos en español y soporte modo claro/oscuro (`.app-dark`).

1. **`UserEstablecimientoAreaController.cs:23` (`CS1591`):** documentar el constructor con `/// <summary>` en español.
2. **`mant-asociar.component.html` (27 issues):** añadir `scope="col"` en los 16 `<th>`; asociar con `for` / `inputId` (o convertir a `<span>` si son etiquetas estáticas informativas) los 10 `<label>` (`Web:S6853`); añadir `id` o `aria-label` al `<input>` de búsqueda en `L269` (`Web:InputWithoutLabelCheck`).

---

## 4. ✅ Validación Funcional, Escáner y Cierre del Plan

### 4.1 Compilación Rápida
```bash
dotnet build /home/flehuar/Proyectos/CICLOUD/CicloudBE/CicloudBE.sln --no-restore -v minimal --nologo
npm --prefix /home/flehuar/Proyectos/CICLOUD/CIcloudFEAngular run build
```

### 4.2 Prueba Funcional de Regresión
- [ ] Abrir **Mantenimiento ➔ Asociar**, buscar un usuario, asignar/quitar establecimientos y áreas y comprobar las tablas y buscadores.

### 4.3 Verificación en SonarQube (`total == 0`)
```bash
bash /home/flehuar/Proyectos/CICLOUD/CicloudBE/.sonar/sonar.sh
source /home/flehuar/Proyectos/CICLOUD/CicloudBE/.sonar/.sonar.env
curl -sS -H "Authorization: Bearer $SONAR_TOKEN" "http://localhost:9000/api/issues/search?componentKeys=Cicloud_BE:API/Controllers/User/UserEstablecimientoAreaController.cs&resolved=false" | jq '.total'
bash /home/flehuar/Proyectos/CICLOUD/CIcloudFEAngular/.sonar/sonar.sh
source /home/flehuar/Proyectos/CICLOUD/CIcloudFEAngular/.sonar/.sonar.env
curl -sS -H "Authorization: Bearer $SONAR_TOKEN" "http://localhost:9000/api/issues/search?componentKeys=Cicloud_Angular:src/app/pages/dashboard/mant/mant-asociar/mant-asociar.component.html&resolved=false" | jq '.total'
```

### 4.4 Eliminación del Plan Completado
Una vez comprobada la funcionalidad y que el contador de SonarQube devuelve `0` para estos archivos, elimina este plan:
```bash
rm /home/flehuar/Proyectos/CICLOUD/cilcloudAgents/docs/plans/sonar/SNR-12-e2e-asociar-usuario-establecimiento-area.md
```
