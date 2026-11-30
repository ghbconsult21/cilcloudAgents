🏠 [**Inicio**](../../../README.md) · 🏗️ [**Arquitectura**](../../00-arquitectura-general.md) · 🗄️ [**Base de Datos**](../../01-base-de-datos/README.md) · 🔌 [**Contratos API**](../../02-contratos-api/README.md) · 📦 [**Proyectos**](../../04-proyectos/README.md) · 📐 [**ADRs**](../../05-decisiones-adr/README.md) · 📋 [**Planes**](../README.md) · 🛡️ [**SonarQube**](./README.md)

# 🛠️ SNR-21 — Mantenimiento de Cargos (BE + FE)

<span style="background:#6d28d9;color:#fff;padding:2px 8px;border-radius:10px;font-size:0.78em;font-weight:700">E2E · BE ↔ FE</span> <span style="background:#b45309;color:#fff;padding:2px 8px;border-radius:10px;font-size:0.78em;font-weight:700">MAJOR</span> <span style="background:#1e40af;color:#fff;padding:2px 8px;border-radius:10px;font-size:0.78em;font-weight:700">11 Issues (1 BE / 10 FE)</span> <span style="background:#0f766e;color:#fff;padding:2px 8px;border-radius:10px;font-size:0.78em;font-weight:700">P2 · Alta (Bug)</span>

## 1. 🎯 Funcionalidad Impactada y Alcance

| Atributo | Detalle |
| :--- | :--- |
| **Dominio** | **Catálogos Maestros RR.HH.** |
| **Funcionalidad a Validar** | Listado, búsqueda y formulario de Cargos (`CargoRepository` ↔ `mant-cargo` / `mant-cargo-edit`). |
| **Criterio de Agrupación** | Une el Bug `S1764` de `CargoRepository.cs` con la tabla y diálogo de Cargos en Angular. |
| **Resumen de Hallazgos** | **11 issues** (11 Bug) |

### Archivos Involucrados
- 🛡️ **Backend:** [`CicloudBE/Repository/CargoRepository.cs`](../../../../CicloudBE/Repository/CargoRepository.cs)
- 💻 **Frontend:** [`CIcloudFEAngular/src/app/pages/dashboard/mant/mant-cargo/mant-cargo.component.html`](../../../../CIcloudFEAngular/src/app/pages/dashboard/mant/mant-cargo/mant-cargo.component.html)
- 💻 **Frontend:** [`CIcloudFEAngular/src/app/pages/dashboard/mant/mant-cargo/mant-cargo-edit/mant-cargo-edit.component.html`](../../../../CIcloudFEAngular/src/app/pages/dashboard/mant/mant-cargo/mant-cargo-edit/mant-cargo-edit.component.html)

---

## 2. 📋 Inventario Exacto de Issues SonarQube (11)

| # | Capa | Severidad / Tipo | Regla | Archivo y Línea | Mensaje SonarQube | Issue Key |
| :-: | :-: | :--- | :--- | :--- | :--- | :--- |
| 1 | **BE** | `MAJOR` · `BUG` | `csharpsquid:S1764` | [`CargoRepository.cs:38`](../../../../CicloudBE/Repository/CargoRepository.cs#L38) | Correct one of the identical expressions on both sides of operator '=='. | `7b0738d7-dfe…` |
| 2 | **FE** | `MAJOR` · `BUG` | `Web:InputWithoutLabelCheck` | [`mant-cargo-edit.component.html:9`](../../../../CIcloudFEAngular/src/app/pages/dashboard/mant/mant-cargo/mant-cargo-edit/mant-cargo-edit.component.html#L9) | Add an "id" attribute to this input field and associate it with a label. | `2fbe773c-d9b…` |
| 3 | **FE** | `MAJOR` · `BUG` | `Web:InputWithoutLabelCheck` | [`mant-cargo-edit.component.html:17`](../../../../CIcloudFEAngular/src/app/pages/dashboard/mant/mant-cargo/mant-cargo-edit/mant-cargo-edit.component.html#L17) | Add an "id" attribute to this input field and associate it with a label. | `0d9ebad0-18c…` |
| 4 | **FE** | `MAJOR` · `BUG` | `Web:InputWithoutLabelCheck` | [`mant-cargo-edit.component.html:26`](../../../../CIcloudFEAngular/src/app/pages/dashboard/mant/mant-cargo/mant-cargo-edit/mant-cargo-edit.component.html#L26) | Add an "id" attribute to this input field and associate it with a label. | `25e7da2f-56b…` |
| 5 | **FE** | `MAJOR` · `BUG` | `Web:InputWithoutLabelCheck` | [`mant-cargo-edit.component.html:34`](../../../../CIcloudFEAngular/src/app/pages/dashboard/mant/mant-cargo/mant-cargo-edit/mant-cargo-edit.component.html#L34) | Add an "id" attribute to this input field and associate it with a label. | `80175d5b-b6b…` |
| 6 | **FE** | `MAJOR` · `BUG` | `Web:TableHeaderHasIdOrScopeCheck` | [`mant-cargo.component.html:42`](../../../../CIcloudFEAngular/src/app/pages/dashboard/mant/mant-cargo/mant-cargo.component.html#L42) | Add either an 'id' or a 'scope' attribute to this <th> tag. | `fc90cb23-fb0…` |
| 7 | **FE** | `MAJOR` · `BUG` | `Web:TableHeaderHasIdOrScopeCheck` | [`mant-cargo.component.html:43`](../../../../CIcloudFEAngular/src/app/pages/dashboard/mant/mant-cargo/mant-cargo.component.html#L43) | Add either an 'id' or a 'scope' attribute to this <th> tag. | `f7f3580f-384…` |
| 8 | **FE** | `MAJOR` · `BUG` | `Web:TableHeaderHasIdOrScopeCheck` | [`mant-cargo.component.html:44`](../../../../CIcloudFEAngular/src/app/pages/dashboard/mant/mant-cargo/mant-cargo.component.html#L44) | Add either an 'id' or a 'scope' attribute to this <th> tag. | `b65d53ad-45c…` |
| 9 | **FE** | `MAJOR` · `BUG` | `Web:TableHeaderHasIdOrScopeCheck` | [`mant-cargo.component.html:45`](../../../../CIcloudFEAngular/src/app/pages/dashboard/mant/mant-cargo/mant-cargo.component.html#L45) | Add either an 'id' or a 'scope' attribute to this <th> tag. | `54c63c46-24d…` |
| 10 | **FE** | `MAJOR` · `BUG` | `Web:TableHeaderHasIdOrScopeCheck` | [`mant-cargo.component.html:46`](../../../../CIcloudFEAngular/src/app/pages/dashboard/mant/mant-cargo/mant-cargo.component.html#L46) | Add either an 'id' or a 'scope' attribute to this <th> tag. | `4b77b0d1-2af…` |
| 11 | **FE** | `MAJOR` · `BUG` | `Web:TableHeaderHasIdOrScopeCheck` | [`mant-cargo.component.html:47`](../../../../CIcloudFEAngular/src/app/pages/dashboard/mant/mant-cargo/mant-cargo.component.html#L47) | Add either an 'id' or a 'scope' attribute to this <th> tag. | `84d4cc3c-739…` |

---

## 3. 🔧 Plan de Corrección Paso a Paso

> [!IMPORTANT]
> Antes de editar, respeta las reglas locales del repositorio modificado ([`CicloudBE/AGENTS.md`](../../../../CicloudBE/AGENTS.md) y/o [`CIcloudFEAngular/AGENTS.md`](../../../../CIcloudFEAngular/AGENTS.md)): cero entidades `DbModel` expuestas en HTTP, cabecera `Institucion` intacta, textos nuevos en español y soporte modo claro/oscuro (`.app-dark`).

1. **`CargoRepository.cs:38` (`S1764`):** reemplazar `.Where(x => x.Id == x.Id)` por `.AsQueryable()`.
2. **`mant-cargo.component.html`:** agregar `scope="col"` en los 6 `<th>` (`L42–47`).
3. **`mant-cargo-edit.component.html`:** añadir `id` en los 4 `<input>` (`L9, 17, 26, 34`) para asociarlos con sus `<label for="...">`.

---

## 4. ✅ Validación Funcional, Escáner y Cierre del Plan

### 4.1 Compilación Rápida
```bash
dotnet build /home/flehuar/Proyectos/CICLOUD/CicloudBE/CicloudBE.sln --no-restore -v minimal --nologo
npm --prefix /home/flehuar/Proyectos/CICLOUD/CIcloudFEAngular run build
```

### 4.2 Prueba Funcional de Regresión
- [ ] Abrir **Mantenimiento ➔ Cargos**, filtrar la grilla y abrir el modal Nuevo/Editar Cargo.

### 4.3 Verificación en SonarQube (`total == 0`)
```bash
bash /home/flehuar/Proyectos/CICLOUD/CicloudBE/.sonar/sonar.sh
source /home/flehuar/Proyectos/CICLOUD/CicloudBE/.sonar/.sonar.env
curl -sS -H "Authorization: Bearer $SONAR_TOKEN" "http://localhost:9000/api/issues/search?componentKeys=Cicloud_BE:Repository/CargoRepository.cs&resolved=false" | jq '.total'
bash /home/flehuar/Proyectos/CICLOUD/CIcloudFEAngular/.sonar/sonar.sh
source /home/flehuar/Proyectos/CICLOUD/CIcloudFEAngular/.sonar/.sonar.env
curl -sS -H "Authorization: Bearer $SONAR_TOKEN" "http://localhost:9000/api/issues/search?componentKeys=Cicloud_Angular:src/app/pages/dashboard/mant/mant-cargo/mant-cargo.component.html,Cicloud_Angular:src/app/pages/dashboard/mant/mant-cargo/mant-cargo-edit/mant-cargo-edit.component.html&resolved=false" | jq '.total'
```

### 4.4 Eliminación del Plan Completado
Una vez comprobada la funcionalidad y que el contador de SonarQube devuelve `0` para estos archivos, elimina este plan:
```bash
rm /home/flehuar/Proyectos/CICLOUD/cilcloudAgents/docs/plans/sonar/SNR-21-e2e-cargos.md
```
