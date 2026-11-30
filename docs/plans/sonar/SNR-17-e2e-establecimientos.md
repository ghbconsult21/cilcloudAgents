🏠 [**Inicio**](../../../README.md) · 🏗️ [**Arquitectura**](../../00-arquitectura-general.md) · 🗄️ [**Base de Datos**](../../01-base-de-datos/README.md) · 🔌 [**Contratos API**](../../02-contratos-api/README.md) · 📦 [**Proyectos**](../../04-proyectos/README.md) · 📐 [**ADRs**](../../05-decisiones-adr/README.md) · 📋 [**Planes**](../README.md) · 🛡️ [**SonarQube**](./README.md)

# 🛠️ SNR-17 — Mantenimiento de Establecimientos, Categorías y Autocompletado por MicroRed (BE + FE)

<span style="background:#6d28d9;color:#fff;padding:2px 8px;border-radius:10px;font-size:0.78em;font-weight:700">E2E · BE ↔ FE</span> <span style="background:#991b1b;color:#fff;padding:2px 8px;border-radius:10px;font-size:0.78em;font-weight:700">BLOCKER</span> <span style="background:#1e40af;color:#fff;padding:2px 8px;border-radius:10px;font-size:0.78em;font-weight:700">15 Issues (5 BE / 10 FE)</span> <span style="background:#0f766e;color:#fff;padding:2px 8px;border-radius:10px;font-size:0.78em;font-weight:700">P1 · Bloqueante</span>

## 1. 🎯 Funcionalidad Impactada y Alcance

| Atributo | Detalle |
| :--- | :--- |
| **Dominio** | **Estructura Organizacional** |
| **Funcionalidad a Validar** | Gestión de Establecimientos, Categorías, configuración Establecimiento–Área y autocompletado por MicroRed (`Establecimiento*` ↔ `mant-establecimiento`). |
| **Criterio de Agrupación** | Agrupa el `BLOCKER` `S3427` de `EstablecimientoController`, los 3 Bugs `S1764` de sus repositorios, `EstablecimientoAreaConfigController` y las plantillas `mant-establecimiento` + `mant-establecimiento-edit`. |
| **Resumen de Hallazgos** | **15 issues** (13 Bug · 2 Smell) |

### Archivos Involucrados
- 🛡️ **Backend:** [`CicloudBE/API/Controllers/Establecimiento/EstablecimientoController.cs`](../../../../CicloudBE/API/Controllers/Establecimiento/EstablecimientoController.cs)
- 🛡️ **Backend:** [`CicloudBE/API/Controllers/Establecimiento/EstablecimientoAreaConfigController.cs`](../../../../CicloudBE/API/Controllers/Establecimiento/EstablecimientoAreaConfigController.cs)
- 🛡️ **Backend:** [`CicloudBE/Repository/EstablecimientoRepository.cs`](../../../../CicloudBE/Repository/EstablecimientoRepository.cs)
- 🛡️ **Backend:** [`CicloudBE/Repository/EstablecimientoCategoriaRepository.cs`](../../../../CicloudBE/Repository/EstablecimientoCategoriaRepository.cs)
- 💻 **Frontend:** [`CIcloudFEAngular/src/app/pages/dashboard/mant/mant-establecimiento/mant-establecimiento.component.html`](../../../../CIcloudFEAngular/src/app/pages/dashboard/mant/mant-establecimiento/mant-establecimiento.component.html)
- 💻 **Frontend:** [`CIcloudFEAngular/src/app/pages/dashboard/mant/mant-establecimiento/mant-establecimiento-edit/mant-establecimiento-edit.component.html`](../../../../CIcloudFEAngular/src/app/pages/dashboard/mant/mant-establecimiento/mant-establecimiento-edit/mant-establecimiento-edit.component.html)

---

## 2. 📋 Inventario Exacto de Issues SonarQube (15)

| # | Capa | Severidad / Tipo | Regla | Archivo y Línea | Mensaje SonarQube | Issue Key |
| :-: | :-: | :--- | :--- | :--- | :--- | :--- |
| 1 | **BE** | `MAJOR` · `BUG` | `csharpsquid:S1764` | [`EstablecimientoCategoriaRepository.cs:43`](../../../../CicloudBE/Repository/EstablecimientoCategoriaRepository.cs#L43) | Correct one of the identical expressions on both sides of operator '=='. | `fa5042af-3dd…` |
| 2 | **BE** | `MAJOR` · `BUG` | `csharpsquid:S1764` | [`EstablecimientoRepository.cs:51`](../../../../CicloudBE/Repository/EstablecimientoRepository.cs#L51) | Correct one of the identical expressions on both sides of operator '=='. | `2150ff0a-705…` |
| 3 | **BE** | `MAJOR` · `BUG` | `csharpsquid:S1764` | [`EstablecimientoRepository.cs:126`](../../../../CicloudBE/Repository/EstablecimientoRepository.cs#L126) | Correct one of the identical expressions on both sides of operator '=='. | `9994ef56-4a7…` |
| 4 | **BE** | `BLOCKER` · `CODE_SMELL` | `csharpsquid:S3427` | [`EstablecimientoController.cs:107`](../../../../CicloudBE/API/Controllers/Establecimiento/EstablecimientoController.cs#L107) | This method signature overlaps the one defined on line 93, the default parameter value can't be used. | `f64ce84f-bd4…` |
| 5 | **BE** | `MAJOR` · `CODE_SMELL` | `external_roslyn:CS1591` | [`EstablecimientoAreaConfigController.cs:23`](../../../../CicloudBE/API/Controllers/Establecimiento/EstablecimientoAreaConfigController.cs#L23) | Falta el comentario XML para el tipo o miembro visible de forma pública 'EstablecimientoAreaConfigController.EstablecimientoAreaConf... | `0cbb209e-a18…` |
| 6 | **FE** | `MAJOR` · `BUG` | `Web:InputWithoutLabelCheck` | [`mant-establecimiento-edit.component.html:6`](../../../../CIcloudFEAngular/src/app/pages/dashboard/mant/mant-establecimiento/mant-establecimiento-edit/mant-establecimiento-edit.component.html#L6) | Add an "id" attribute to this input field and associate it with a label. | `79a98086-31a…` |
| 7 | **FE** | `MAJOR` · `BUG` | `Web:InputWithoutLabelCheck` | [`mant-establecimiento-edit.component.html:13`](../../../../CIcloudFEAngular/src/app/pages/dashboard/mant/mant-establecimiento/mant-establecimiento-edit/mant-establecimiento-edit.component.html#L13) | Add an "id" attribute to this input field and associate it with a label. | `8c6043a2-c1c…` |
| 8 | **FE** | `MAJOR` · `BUG` | `Web:TableHeaderHasIdOrScopeCheck` | [`mant-establecimiento.component.html:42`](../../../../CIcloudFEAngular/src/app/pages/dashboard/mant/mant-establecimiento/mant-establecimiento.component.html#L42) | Add either an 'id' or a 'scope' attribute to this <th> tag. | `76b1bc7d-367…` |
| 9 | **FE** | `MAJOR` · `BUG` | `Web:TableHeaderHasIdOrScopeCheck` | [`mant-establecimiento.component.html:43`](../../../../CIcloudFEAngular/src/app/pages/dashboard/mant/mant-establecimiento/mant-establecimiento.component.html#L43) | Add either an 'id' or a 'scope' attribute to this <th> tag. | `6a2b4038-2f4…` |
| 10 | **FE** | `MAJOR` · `BUG` | `Web:TableHeaderHasIdOrScopeCheck` | [`mant-establecimiento.component.html:44`](../../../../CIcloudFEAngular/src/app/pages/dashboard/mant/mant-establecimiento/mant-establecimiento.component.html#L44) | Add either an 'id' or a 'scope' attribute to this <th> tag. | `4f4bdd1b-258…` |
| 11 | **FE** | `MAJOR` · `BUG` | `Web:TableHeaderHasIdOrScopeCheck` | [`mant-establecimiento.component.html:45`](../../../../CIcloudFEAngular/src/app/pages/dashboard/mant/mant-establecimiento/mant-establecimiento.component.html#L45) | Add either an 'id' or a 'scope' attribute to this <th> tag. | `52f35c00-761…` |
| 12 | **FE** | `MAJOR` · `BUG` | `Web:TableHeaderHasIdOrScopeCheck` | [`mant-establecimiento.component.html:46`](../../../../CIcloudFEAngular/src/app/pages/dashboard/mant/mant-establecimiento/mant-establecimiento.component.html#L46) | Add either an 'id' or a 'scope' attribute to this <th> tag. | `33b37ba4-5a1…` |
| 13 | **FE** | `MAJOR` · `BUG` | `Web:TableHeaderHasIdOrScopeCheck` | [`mant-establecimiento.component.html:47`](../../../../CIcloudFEAngular/src/app/pages/dashboard/mant/mant-establecimiento/mant-establecimiento.component.html#L47) | Add either an 'id' or a 'scope' attribute to this <th> tag. | `54739ba6-0d7…` |
| 14 | **FE** | `MAJOR` · `BUG` | `Web:TableHeaderHasIdOrScopeCheck` | [`mant-establecimiento.component.html:48`](../../../../CIcloudFEAngular/src/app/pages/dashboard/mant/mant-establecimiento/mant-establecimiento.component.html#L48) | Add either an 'id' or a 'scope' attribute to this <th> tag. | `04724042-502…` |
| 15 | **FE** | `MAJOR` · `BUG` | `Web:TableHeaderHasIdOrScopeCheck` | [`mant-establecimiento.component.html:49`](../../../../CIcloudFEAngular/src/app/pages/dashboard/mant/mant-establecimiento/mant-establecimiento.component.html#L49) | Add either an 'id' or a 'scope' attribute to this <th> tag. | `c449da79-04d…` |

---

## 3. 🔧 Plan de Corrección Paso a Paso

> [!IMPORTANT]
> Antes de editar, respeta las reglas locales del repositorio modificado ([`CicloudBE/AGENTS.md`](../../../../CicloudBE/AGENTS.md) y/o [`CIcloudFEAngular/AGENTS.md`](../../../../CIcloudFEAngular/AGENTS.md)): cero entidades `DbModel` expuestas en HTTP, cabecera `Institucion` intacta, textos nuevos en español y soporte modo claro/oscuro (`.app-dark`).

1. **`EstablecimientoController.cs:107` (`BLOCKER S3427`):** renombrar el método C# `GetEstablecimientoByMicroRed(int id, string? query = "")` a `GetEstablecimientoByMicroRedAutocomplete(int id, string? query = "")` conservando intacto `[HttpGet("micro-red/{id}/autocomplete/{query?}")]`.
2. **`EstablecimientoAreaConfigController.cs:23` (`CS1591`):** añadir comentario XML `/// <summary>` en español al constructor.
3. **`EstablecimientoRepository.cs` (`L51`, `L126`) y `EstablecimientoCategoriaRepository.cs` (`L43`) (`S1764`):** sustituir `.Where(x => x.Id == x.Id)` por `.AsQueryable()`.
4. **`mant-establecimiento.component.html` y `mant-establecimiento-edit.component.html`:** añadir `scope="col"` en los 8 `<th>` y agregar `id` a los 2 `<input>` (`L6`, `L13`) para enlazarlos con su `<label for="...">`.

---

## 4. ✅ Validación Funcional, Escáner y Cierre del Plan

### 4.1 Compilación Rápida
```bash
dotnet build /home/flehuar/Proyectos/CICLOUD/CicloudBE/CicloudBE.sln --no-restore -v minimal --nologo
npm --prefix /home/flehuar/Proyectos/CICLOUD/CIcloudFEAngular run build
```

### 4.2 Prueba Funcional de Regresión
- [ ] Abrir **Mantenimiento ➔ Establecimientos**, filtrar la tabla, abrir el diálogo Crear/Editar Establecimiento y probar un combo dependiente MicroRed ➔ Establecimiento.

### 4.3 Verificación en SonarQube (`total == 0`)
```bash
bash /home/flehuar/Proyectos/CICLOUD/CicloudBE/.sonar/sonar.sh
source /home/flehuar/Proyectos/CICLOUD/CicloudBE/.sonar/.sonar.env
curl -sS -H "Authorization: Bearer $SONAR_TOKEN" "http://localhost:9000/api/issues/search?componentKeys=Cicloud_BE:API/Controllers/Establecimiento/EstablecimientoController.cs,Cicloud_BE:API/Controllers/Establecimiento/EstablecimientoAreaConfigController.cs,Cicloud_BE:Repository/EstablecimientoRepository.cs,Cicloud_BE:Repository/EstablecimientoCategoriaRepository.cs&resolved=false" | jq '.total'
bash /home/flehuar/Proyectos/CICLOUD/CIcloudFEAngular/.sonar/sonar.sh
source /home/flehuar/Proyectos/CICLOUD/CIcloudFEAngular/.sonar/.sonar.env
curl -sS -H "Authorization: Bearer $SONAR_TOKEN" "http://localhost:9000/api/issues/search?componentKeys=Cicloud_Angular:src/app/pages/dashboard/mant/mant-establecimiento/mant-establecimiento.component.html,Cicloud_Angular:src/app/pages/dashboard/mant/mant-establecimiento/mant-establecimiento-edit/mant-establecimiento-edit.component.html&resolved=false" | jq '.total'
```

### 4.4 Eliminación del Plan Completado
Una vez comprobada la funcionalidad y que el contador de SonarQube devuelve `0` para estos archivos, elimina este plan:
```bash
rm /home/flehuar/Proyectos/CICLOUD/cilcloudAgents/docs/plans/sonar/SNR-17-e2e-establecimientos.md
```
