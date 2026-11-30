🏠 [**Inicio**](../../../README.md) · 🏗️ [**Arquitectura**](../../00-arquitectura-general.md) · 🗄️ [**Base de Datos**](../../01-base-de-datos/README.md) · 🔌 [**Contratos API**](../../02-contratos-api/README.md) · 📦 [**Proyectos**](../../04-proyectos/README.md) · 📐 [**ADRs**](../../05-decisiones-adr/README.md) · 📋 [**Planes**](../README.md) · 🛡️ [**SonarQube**](./README.md)

# 🛠️ SNR-18 — Mantenimiento de Áreas / Servicios (BE + FE)

<span style="background:#6d28d9;color:#fff;padding:2px 8px;border-radius:10px;font-size:0.78em;font-weight:700">E2E · BE ↔ FE</span> <span style="background:#b45309;color:#fff;padding:2px 8px;border-radius:10px;font-size:0.78em;font-weight:700">MAJOR</span> <span style="background:#1e40af;color:#fff;padding:2px 8px;border-radius:10px;font-size:0.78em;font-weight:700">11 Issues (1 BE / 10 FE)</span> <span style="background:#0f766e;color:#fff;padding:2px 8px;border-radius:10px;font-size:0.78em;font-weight:700">P2 · Alta (Bug)</span>

## 1. 🎯 Funcionalidad Impactada y Alcance

| Atributo | Detalle |
| :--- | :--- |
| **Dominio** | **Estructura Organizacional** |
| **Funcionalidad a Validar** | Listado y formulario de creación/edición de Áreas (`AreaRepository` ↔ `mant-area` / `mant-area-edit`). |
| **Criterio de Agrupación** | Une el Bug `S1764` de `AreaRepository.cs` con la tabla y formulario de Áreas en Angular. |
| **Resumen de Hallazgos** | **11 issues** (11 Bug) |

### Archivos Involucrados
- 🛡️ **Backend:** [`CicloudBE/Repository/AreaRepository.cs`](../../../../CicloudBE/Repository/AreaRepository.cs)
- 💻 **Frontend:** [`CIcloudFEAngular/src/app/pages/dashboard/mant/mant-area/mant-area.component.html`](../../../../CIcloudFEAngular/src/app/pages/dashboard/mant/mant-area/mant-area.component.html)
- 💻 **Frontend:** [`CIcloudFEAngular/src/app/pages/dashboard/mant/mant-area/mant-area-edit/mant-area-edit.component.html`](../../../../CIcloudFEAngular/src/app/pages/dashboard/mant/mant-area/mant-area-edit/mant-area-edit.component.html)

---

## 2. 📋 Inventario Exacto de Issues SonarQube (11)

| # | Capa | Severidad / Tipo | Regla | Archivo y Línea | Mensaje SonarQube | Issue Key |
| :-: | :-: | :--- | :--- | :--- | :--- | :--- |
| 1 | **BE** | `MAJOR` · `BUG` | `csharpsquid:S1764` | [`AreaRepository.cs:47`](../../../../CicloudBE/Repository/AreaRepository.cs#L47) | Correct one of the identical expressions on both sides of operator '=='. | `25abd8c9-c66…` |
| 2 | **FE** | `MAJOR` · `BUG` | `Web:InputWithoutLabelCheck` | [`mant-area-edit.component.html:8`](../../../../CIcloudFEAngular/src/app/pages/dashboard/mant/mant-area/mant-area-edit/mant-area-edit.component.html#L8) | Add an "id" attribute to this input field and associate it with a label. | `5dd03cbf-3bb…` |
| 3 | **FE** | `MAJOR` · `BUG` | `Web:InputWithoutLabelCheck` | [`mant-area-edit.component.html:23`](../../../../CIcloudFEAngular/src/app/pages/dashboard/mant/mant-area/mant-area-edit/mant-area-edit.component.html#L23) | Add an "id" attribute to this input field and associate it with a label. | `a07cb2af-9f9…` |
| 4 | **FE** | `MAJOR` · `BUG` | `Web:InputWithoutLabelCheck` | [`mant-area-edit.component.html:31`](../../../../CIcloudFEAngular/src/app/pages/dashboard/mant/mant-area/mant-area-edit/mant-area-edit.component.html#L31) | Add an "id" attribute to this input field and associate it with a label. | `e4e3074b-c93…` |
| 5 | **FE** | `MAJOR` · `BUG` | `Web:InputWithoutLabelCheck` | [`mant-area-edit.component.html:39`](../../../../CIcloudFEAngular/src/app/pages/dashboard/mant/mant-area/mant-area-edit/mant-area-edit.component.html#L39) | Add an "id" attribute to this input field and associate it with a label. | `6ef98015-86d…` |
| 6 | **FE** | `MAJOR` · `BUG` | `Web:TableHeaderHasIdOrScopeCheck` | [`mant-area.component.html:80`](../../../../CIcloudFEAngular/src/app/pages/dashboard/mant/mant-area/mant-area.component.html#L80) | Add either an 'id' or a 'scope' attribute to this <th> tag. | `6fa37bcd-487…` |
| 7 | **FE** | `MAJOR` · `BUG` | `Web:TableHeaderHasIdOrScopeCheck` | [`mant-area.component.html:81`](../../../../CIcloudFEAngular/src/app/pages/dashboard/mant/mant-area/mant-area.component.html#L81) | Add either an 'id' or a 'scope' attribute to this <th> tag. | `79a2de60-b47…` |
| 8 | **FE** | `MAJOR` · `BUG` | `Web:TableHeaderHasIdOrScopeCheck` | [`mant-area.component.html:82`](../../../../CIcloudFEAngular/src/app/pages/dashboard/mant/mant-area/mant-area.component.html#L82) | Add either an 'id' or a 'scope' attribute to this <th> tag. | `3f6e9fe0-164…` |
| 9 | **FE** | `MAJOR` · `BUG` | `Web:TableHeaderHasIdOrScopeCheck` | [`mant-area.component.html:83`](../../../../CIcloudFEAngular/src/app/pages/dashboard/mant/mant-area/mant-area.component.html#L83) | Add either an 'id' or a 'scope' attribute to this <th> tag. | `d49b996d-3c0…` |
| 10 | **FE** | `MAJOR` · `BUG` | `Web:TableHeaderHasIdOrScopeCheck` | [`mant-area.component.html:84`](../../../../CIcloudFEAngular/src/app/pages/dashboard/mant/mant-area/mant-area.component.html#L84) | Add either an 'id' or a 'scope' attribute to this <th> tag. | `a0a63489-b4c…` |
| 11 | **FE** | `MAJOR` · `BUG` | `Web:TableHeaderHasIdOrScopeCheck` | [`mant-area.component.html:85`](../../../../CIcloudFEAngular/src/app/pages/dashboard/mant/mant-area/mant-area.component.html#L85) | Add either an 'id' or a 'scope' attribute to this <th> tag. | `669fa64d-37d…` |

---

## 3. 🔧 Plan de Corrección Paso a Paso

> [!IMPORTANT]
> Antes de editar, respeta las reglas locales del repositorio modificado ([`CicloudBE/AGENTS.md`](../../../../CicloudBE/AGENTS.md) y/o [`CIcloudFEAngular/AGENTS.md`](../../../../CIcloudFEAngular/AGENTS.md)): cero entidades `DbModel` expuestas en HTTP, cabecera `Institucion` intacta, textos nuevos en español y soporte modo claro/oscuro (`.app-dark`).

1. **`AreaRepository.cs:47` (`S1764`):** reemplazar `.Where(x => x.Id == x.Id)` por `.AsQueryable()`.
2. **`mant-area.component.html`:** añadir `scope="col"` a los 6 `<th>` (`L80–85`).
3. **`mant-area-edit.component.html`:** añadir atributo `id` coincidente con `<label for="...">` en los 4 `<input>` (`L8, 23, 31, 39`).

---

## 4. ✅ Validación Funcional, Escáner y Cierre del Plan

### 4.1 Compilación Rápida
```bash
dotnet build /home/flehuar/Proyectos/CICLOUD/CicloudBE/CicloudBE.sln --no-restore -v minimal --nologo
npm --prefix /home/flehuar/Proyectos/CICLOUD/CIcloudFEAngular run build
```

### 4.2 Prueba Funcional de Regresión
- [ ] Entrar a **Mantenimiento ➔ Áreas**, filtrar registros y abrir el modal de edición verificando etiquetas flotantes.

### 4.3 Verificación en SonarQube (`total == 0`)
```bash
bash /home/flehuar/Proyectos/CICLOUD/CicloudBE/.sonar/sonar.sh
source /home/flehuar/Proyectos/CICLOUD/CicloudBE/.sonar/.sonar.env
curl -sS -H "Authorization: Bearer $SONAR_TOKEN" "http://localhost:9000/api/issues/search?componentKeys=Cicloud_BE:Repository/AreaRepository.cs&resolved=false" | jq '.total'
bash /home/flehuar/Proyectos/CICLOUD/CIcloudFEAngular/.sonar/sonar.sh
source /home/flehuar/Proyectos/CICLOUD/CIcloudFEAngular/.sonar/.sonar.env
curl -sS -H "Authorization: Bearer $SONAR_TOKEN" "http://localhost:9000/api/issues/search?componentKeys=Cicloud_Angular:src/app/pages/dashboard/mant/mant-area/mant-area.component.html,Cicloud_Angular:src/app/pages/dashboard/mant/mant-area/mant-area-edit/mant-area-edit.component.html&resolved=false" | jq '.total'
```

### 4.4 Eliminación del Plan Completado
Una vez comprobada la funcionalidad y que el contador de SonarQube devuelve `0` para estos archivos, elimina este plan:
```bash
rm /home/flehuar/Proyectos/CICLOUD/cilcloudAgents/docs/plans/sonar/SNR-18-e2e-areas.md
```
