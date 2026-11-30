🏠 [**Inicio**](../../../README.md) · 🏗️ [**Arquitectura**](../../00-arquitectura-general.md) · 🗄️ [**Base de Datos**](../../01-base-de-datos/README.md) · 🔌 [**Contratos API**](../../02-contratos-api/README.md) · 📦 [**Proyectos**](../../04-proyectos/README.md) · 📐 [**ADRs**](../../05-decisiones-adr/README.md) · 📋 [**Planes**](../README.md) · 🛡️ [**SonarQube**](./README.md)

# 🛠️ SNR-13 — Mantenimiento de Roles (BE + FE)

<span style="background:#6d28d9;color:#fff;padding:2px 8px;border-radius:10px;font-size:0.78em;font-weight:700">E2E · BE ↔ FE</span> <span style="background:#b45309;color:#fff;padding:2px 8px;border-radius:10px;font-size:0.78em;font-weight:700">MAJOR</span> <span style="background:#1e40af;color:#fff;padding:2px 8px;border-radius:10px;font-size:0.78em;font-weight:700">16 Issues (8 BE / 8 FE)</span> <span style="background:#0f766e;color:#fff;padding:2px 8px;border-radius:10px;font-size:0.78em;font-weight:700">P2 · Media</span>

## 1. 🎯 Funcionalidad Impactada y Alcance

| Atributo | Detalle |
| :--- | :--- |
| **Dominio** | **Seguridad y Perfiles** |
| **Funcionalidad a Validar** | Gestión de Roles del sistema (`RoleController` ➔ `IRoleRepository` / `RoleRepository` ↔ `mant-role`). |
| **Criterio de Agrupación** | Agrupa de extremo a extremo todos los issues de la entidad `Role` desde su Controller e Interfaz hasta la bandeja `mant-role`. |
| **Resumen de Hallazgos** | **16 issues** (7 Bug · 9 Smell) |

### Archivos Involucrados
- 🛡️ **Backend:** [`CicloudBE/API/Controllers/Role/RoleController.cs`](../../../../CicloudBE/API/Controllers/Role/RoleController.cs)
- 🛡️ **Backend:** [`CicloudBE/IRepository/IRoleRepository.cs`](../../../../CicloudBE/IRepository/IRoleRepository.cs)
- 🛡️ **Backend:** [`CicloudBE/Repository/RoleRepository.cs`](../../../../CicloudBE/Repository/RoleRepository.cs)
- 💻 **Frontend:** [`CIcloudFEAngular/src/app/pages/dashboard/mant/mant-role/mant-role.component.html`](../../../../CIcloudFEAngular/src/app/pages/dashboard/mant/mant-role/mant-role.component.html)

---

## 2. 📋 Inventario Exacto de Issues SonarQube (16)

| # | Capa | Severidad / Tipo | Regla | Archivo y Línea | Mensaje SonarQube | Issue Key |
| :-: | :-: | :--- | :--- | :--- | :--- | :--- |
| 1 | **BE** | `MAJOR` · `CODE_SMELL` | `external_roslyn:CS1591` | [`RoleController.cs:19`](../../../../CicloudBE/API/Controllers/Role/RoleController.cs#L19) | Falta el comentario XML para el tipo o miembro visible de forma pública 'RoleController.RoleController(IRoleBussnies)' | `fa608ed1-d2e…` |
| 2 | **BE** | `MAJOR` · `CODE_SMELL` | `external_roslyn:CS0108` | [`IRoleRepository.cs:10`](../../../../CicloudBE/IRepository/IRoleRepository.cs#L10) | 'IRoleRepository.GetAutoComplete(string)' oculta el miembro heredado 'ICRUDRepository<Role>.GetAutoComplete(string)'. Use la palabra... | `9eb386a7-204…` |
| 3 | **BE** | `MAJOR` · `CODE_SMELL` | `external_roslyn:CS8602` | [`RoleRepository.cs:41`](../../../../CicloudBE/Repository/RoleRepository.cs#L41) | Desreferencia de una referencia posiblemente NULL. | `dae5a9c9-d0c…` |
| 4 | **BE** | `INFO` · `CODE_SMELL` | `external_roslyn:CA1860` | [`RoleRepository.cs:34`](../../../../CicloudBE/Repository/RoleRepository.cs#L34) | Es preferible comparar "Count" con 0 en lugar de usar "Any()", tanto por claridad como por rendimiento. | `0c041228-c6e…` |
| 5 | **BE** | `INFO` · `CODE_SMELL` | `external_roslyn:CA1862` | [`RoleRepository.cs:49`](../../../../CicloudBE/Repository/RoleRepository.cs#L49) | Prefiera la sobrecarga de método de comparación de cadenas de "string.Contains(string)" que toma un valor de enumeración "StringComp... | `30bdf62e-7b3…` |
| 6 | **BE** | `INFO` · `CODE_SMELL` | `external_roslyn:CA1862` | [`RoleRepository.cs:53`](../../../../CicloudBE/Repository/RoleRepository.cs#L53) | Prefiera la sobrecarga de método de comparación de cadenas de "string.Contains(string)" que toma un valor de enumeración "StringComp... | `e2e0c40b-053…` |
| 7 | **BE** | `INFO` · `CODE_SMELL` | `external_roslyn:CA1862` | [`RoleRepository.cs:89`](../../../../CicloudBE/Repository/RoleRepository.cs#L89) | Prefiera la sobrecarga de método de comparación de cadenas de "string.Contains(string)" que toma un valor de enumeración "StringComp... | `0b848705-0c7…` |
| 8 | **BE** | `INFO` · `CODE_SMELL` | `external_roslyn:CA1862` | [`RoleRepository.cs:106`](../../../../CicloudBE/Repository/RoleRepository.cs#L106) | Prefiera usar "string.Equals(string, StringComparison)" para realizar una comparación sin distinción de mayúsculas y minúsculas, per... | `5ab5aea2-39d…` |
| 9 | **FE** | `MAJOR` · `BUG` | `Web:TableHeaderHasIdOrScopeCheck` | [`mant-role.component.html:120`](../../../../CIcloudFEAngular/src/app/pages/dashboard/mant/mant-role/mant-role.component.html#L120) | Add either an 'id' or a 'scope' attribute to this <th> tag. | `ee292f36-8f3…` |
| 10 | **FE** | `MAJOR` · `BUG` | `Web:TableHeaderHasIdOrScopeCheck` | [`mant-role.component.html:121`](../../../../CIcloudFEAngular/src/app/pages/dashboard/mant/mant-role/mant-role.component.html#L121) | Add either an 'id' or a 'scope' attribute to this <th> tag. | `25624ce8-fca…` |
| 11 | **FE** | `MAJOR` · `BUG` | `Web:TableHeaderHasIdOrScopeCheck` | [`mant-role.component.html:122`](../../../../CIcloudFEAngular/src/app/pages/dashboard/mant/mant-role/mant-role.component.html#L122) | Add either an 'id' or a 'scope' attribute to this <th> tag. | `87da4639-cf6…` |
| 12 | **FE** | `MAJOR` · `BUG` | `Web:TableHeaderHasIdOrScopeCheck` | [`mant-role.component.html:123`](../../../../CIcloudFEAngular/src/app/pages/dashboard/mant/mant-role/mant-role.component.html#L123) | Add either an 'id' or a 'scope' attribute to this <th> tag. | `82e5894e-162…` |
| 13 | **FE** | `MAJOR` · `BUG` | `Web:TableHeaderHasIdOrScopeCheck` | [`mant-role.component.html:124`](../../../../CIcloudFEAngular/src/app/pages/dashboard/mant/mant-role/mant-role.component.html#L124) | Add either an 'id' or a 'scope' attribute to this <th> tag. | `25291592-089…` |
| 14 | **FE** | `MAJOR` · `BUG` | `Web:TableHeaderHasIdOrScopeCheck` | [`mant-role.component.html:125`](../../../../CIcloudFEAngular/src/app/pages/dashboard/mant/mant-role/mant-role.component.html#L125) | Add either an 'id' or a 'scope' attribute to this <th> tag. | `29768bb5-001…` |
| 15 | **FE** | `MAJOR` · `BUG` | `Web:TableHeaderHasIdOrScopeCheck` | [`mant-role.component.html:126`](../../../../CIcloudFEAngular/src/app/pages/dashboard/mant/mant-role/mant-role.component.html#L126) | Add either an 'id' or a 'scope' attribute to this <th> tag. | `bd0c15b9-adf…` |
| 16 | **FE** | `MAJOR` · `CODE_SMELL` | `Web:S6853` | [`mant-role.component.html:61`](../../../../CIcloudFEAngular/src/app/pages/dashboard/mant/mant-role/mant-role.component.html#L61) | A form label must be associated with a control and have accessible text. | `32457131-41e…` |

---

## 3. 🔧 Plan de Corrección Paso a Paso

> [!IMPORTANT]
> Antes de editar, respeta las reglas locales del repositorio modificado ([`CicloudBE/AGENTS.md`](../../../../CicloudBE/AGENTS.md) y/o [`CIcloudFEAngular/AGENTS.md`](../../../../CIcloudFEAngular/AGENTS.md)): cero entidades `DbModel` expuestas en HTTP, cabecera `Institucion` intacta, textos nuevos en español y soporte modo claro/oscuro (`.app-dark`).

1. **`RoleController.cs:19` (`CS1591`):** agregar comentario XML `/// <summary>` en español al constructor.
2. **`IRoleRepository.cs:10` (`CS0108`):** eliminar la declaración duplicada `GetAutoComplete(string)` que oculta el miembro heredado de `ICRUDRepository<Role>` (o usar `new` solo si difiere intencionalmente).
3. **`RoleRepository.cs` (`CS8602`, `CA1860`, `CA1862` x4):** validar `filter.Filters` nulo en `L41`, usar `.Count > 0` en lista en memoria (`L34`) y limpiar comparaciones `.ToLower()` en `IQueryable`.
4. **`mant-role.component.html`:** añadir `scope="col"` a los 7 `<th>` (`L120–126`) y vincular el `<label>` de `L61` con su control (`for`/`inputId`).

---

## 4. ✅ Validación Funcional, Escáner y Cierre del Plan

### 4.1 Compilación Rápida
```bash
dotnet build /home/flehuar/Proyectos/CICLOUD/CicloudBE/CicloudBE.sln --no-restore -v minimal --nologo
npm --prefix /home/flehuar/Proyectos/CICLOUD/CIcloudFEAngular run build
```

### 4.2 Prueba Funcional de Regresión
- [ ] Ingresar a **Mantenimiento ➔ Roles**, listar, filtrar y editar un rol verificando autocompletado y grilla.

### 4.3 Verificación en SonarQube (`total == 0`)
```bash
bash /home/flehuar/Proyectos/CICLOUD/CicloudBE/.sonar/sonar.sh
source /home/flehuar/Proyectos/CICLOUD/CicloudBE/.sonar/.sonar.env
curl -sS -H "Authorization: Bearer $SONAR_TOKEN" "http://localhost:9000/api/issues/search?componentKeys=Cicloud_BE:API/Controllers/Role/RoleController.cs,Cicloud_BE:IRepository/IRoleRepository.cs,Cicloud_BE:Repository/RoleRepository.cs&resolved=false" | jq '.total'
bash /home/flehuar/Proyectos/CICLOUD/CIcloudFEAngular/.sonar/sonar.sh
source /home/flehuar/Proyectos/CICLOUD/CIcloudFEAngular/.sonar/.sonar.env
curl -sS -H "Authorization: Bearer $SONAR_TOKEN" "http://localhost:9000/api/issues/search?componentKeys=Cicloud_Angular:src/app/pages/dashboard/mant/mant-role/mant-role.component.html&resolved=false" | jq '.total'
```

### 4.4 Eliminación del Plan Completado
Una vez comprobada la funcionalidad y que el contador de SonarQube devuelve `0` para estos archivos, elimina este plan:
```bash
rm /home/flehuar/Proyectos/CICLOUD/cilcloudAgents/docs/plans/sonar/SNR-13-e2e-roles-mantenimiento.md
```
