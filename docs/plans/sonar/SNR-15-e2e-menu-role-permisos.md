🏠 [**Inicio**](../../../README.md) · 🏗️ [**Arquitectura**](../../00-arquitectura-general.md) · 🗄️ [**Base de Datos**](../../01-base-de-datos/README.md) · 🔌 [**Contratos API**](../../02-contratos-api/README.md) · 📦 [**Proyectos**](../../04-proyectos/README.md) · 📐 [**ADRs**](../../05-decisiones-adr/README.md) · 📋 [**Planes**](../README.md) · 🛡️ [**SonarQube**](./README.md)

# 🛠️ SNR-15 — Asignación de Permisos Menú por Rol (BE + FE)

<span style="background:#6d28d9;color:#fff;padding:2px 8px;border-radius:10px;font-size:0.78em;font-weight:700">E2E · BE ↔ FE</span> <span style="background:#b45309;color:#fff;padding:2px 8px;border-radius:10px;font-size:0.78em;font-weight:700">MAJOR</span> <span style="background:#1e40af;color:#fff;padding:2px 8px;border-radius:10px;font-size:0.78em;font-weight:700">28 Issues (6 BE / 22 FE)</span> <span style="background:#0f766e;color:#fff;padding:2px 8px;border-radius:10px;font-size:0.78em;font-weight:700">P2 · Media</span>

## 1. 🎯 Funcionalidad Impactada y Alcance

| Atributo | Detalle |
| :--- | :--- |
| **Dominio** | **Seguridad y Autorización** |
| **Funcionalidad a Validar** | Matriz de asignación Menú–Rol (`MenuRoleRepository` ↔ `mant-menu-role`). |
| **Criterio de Agrupación** | Une los 6 issues de `MenuRoleRepository.cs` con los 22 issues de `mant-menu-role.component.html`. |
| **Resumen de Hallazgos** | **28 issues** (17 Bug · 11 Smell) |

### Archivos Involucrados
- 🛡️ **Backend:** [`CicloudBE/Repository/MenuRoleRepo/MenuRoleRepository.cs`](../../../../CicloudBE/Repository/MenuRoleRepo/MenuRoleRepository.cs)
- 💻 **Frontend:** [`CIcloudFEAngular/src/app/pages/dashboard/mant/mant-menu-role/mant-menu-role.component.html`](../../../../CIcloudFEAngular/src/app/pages/dashboard/mant/mant-menu-role/mant-menu-role.component.html)

---

## 2. 📋 Inventario Exacto de Issues SonarQube (28)

| # | Capa | Severidad / Tipo | Regla | Archivo y Línea | Mensaje SonarQube | Issue Key |
| :-: | :-: | :--- | :--- | :--- | :--- | :--- |
| 1 | **BE** | `MAJOR` · `CODE_SMELL` | `external_roslyn:CS8602` | [`MenuRoleRepository.cs:62`](../../../../CicloudBE/Repository/MenuRoleRepo/MenuRoleRepository.cs#L62) | Desreferencia de una referencia posiblemente NULL. | `77650749-7d8…` |
| 2 | **BE** | `INFO` · `CODE_SMELL` | `external_roslyn:CA1862` | [`MenuRoleRepository.cs:34`](../../../../CicloudBE/Repository/MenuRoleRepo/MenuRoleRepository.cs#L34) | Prefiera la sobrecarga de método de comparación de cadenas de "string.Contains(string)" que toma un valor de enumeración "StringComp... | `c5e8902b-225…` |
| 3 | **BE** | `INFO` · `CODE_SMELL` | `external_roslyn:CA1862` | [`MenuRoleRepository.cs:35`](../../../../CicloudBE/Repository/MenuRoleRepo/MenuRoleRepository.cs#L35) | Prefiera la sobrecarga de método de comparación de cadenas de "string.Contains(string)" que toma un valor de enumeración "StringComp... | `ba34f195-dc0…` |
| 4 | **BE** | `INFO` · `CODE_SMELL` | `external_roslyn:CA1860` | [`MenuRoleRepository.cs:55`](../../../../CicloudBE/Repository/MenuRoleRepo/MenuRoleRepository.cs#L55) | Es preferible comparar "Count" con 0 en lugar de usar "Any()", tanto por claridad como por rendimiento. | `a084eb97-9c1…` |
| 5 | **BE** | `INFO` · `CODE_SMELL` | `external_roslyn:CA1862` | [`MenuRoleRepository.cs:89`](../../../../CicloudBE/Repository/MenuRoleRepo/MenuRoleRepository.cs#L89) | Prefiera la sobrecarga de método de comparación de cadenas de "string.Contains(string)" que toma un valor de enumeración "StringComp... | `e6045139-f39…` |
| 6 | **BE** | `INFO` · `CODE_SMELL` | `external_roslyn:CA1862` | [`MenuRoleRepository.cs:95`](../../../../CicloudBE/Repository/MenuRoleRepo/MenuRoleRepository.cs#L95) | Prefiera la sobrecarga de método de comparación de cadenas de "string.Contains(string)" que toma un valor de enumeración "StringComp... | `08ad6c0f-9ea…` |
| 7 | **FE** | `MAJOR` · `BUG` | `Web:TableHeaderHasIdOrScopeCheck` | [`mant-menu-role.component.html:148`](../../../../CIcloudFEAngular/src/app/pages/dashboard/mant/mant-menu-role/mant-menu-role.component.html#L148) | Add either an 'id' or a 'scope' attribute to this <th> tag. | `2c76c4e2-cfa…` |
| 8 | **FE** | `MAJOR` · `BUG` | `Web:TableHeaderHasIdOrScopeCheck` | [`mant-menu-role.component.html:149`](../../../../CIcloudFEAngular/src/app/pages/dashboard/mant/mant-menu-role/mant-menu-role.component.html#L149) | Add either an 'id' or a 'scope' attribute to this <th> tag. | `ff284b64-2f5…` |
| 9 | **FE** | `MAJOR` · `BUG` | `Web:TableHeaderHasIdOrScopeCheck` | [`mant-menu-role.component.html:150`](../../../../CIcloudFEAngular/src/app/pages/dashboard/mant/mant-menu-role/mant-menu-role.component.html#L150) | Add either an 'id' or a 'scope' attribute to this <th> tag. | `91b325b7-435…` |
| 10 | **FE** | `MAJOR` · `BUG` | `Web:TableHeaderHasIdOrScopeCheck` | [`mant-menu-role.component.html:151`](../../../../CIcloudFEAngular/src/app/pages/dashboard/mant/mant-menu-role/mant-menu-role.component.html#L151) | Add either an 'id' or a 'scope' attribute to this <th> tag. | `9e53f23f-b40…` |
| 11 | **FE** | `MAJOR` · `BUG` | `Web:TableHeaderHasIdOrScopeCheck` | [`mant-menu-role.component.html:152`](../../../../CIcloudFEAngular/src/app/pages/dashboard/mant/mant-menu-role/mant-menu-role.component.html#L152) | Add either an 'id' or a 'scope' attribute to this <th> tag. | `42017271-d2d…` |
| 12 | **FE** | `MAJOR` · `BUG` | `Web:TableHeaderHasIdOrScopeCheck` | [`mant-menu-role.component.html:153`](../../../../CIcloudFEAngular/src/app/pages/dashboard/mant/mant-menu-role/mant-menu-role.component.html#L153) | Add either an 'id' or a 'scope' attribute to this <th> tag. | `ba7d0f38-d9e…` |
| 13 | **FE** | `MAJOR` · `BUG` | `Web:TableHeaderHasIdOrScopeCheck` | [`mant-menu-role.component.html:277`](../../../../CIcloudFEAngular/src/app/pages/dashboard/mant/mant-menu-role/mant-menu-role.component.html#L277) | Add either an 'id' or a 'scope' attribute to this <th> tag. | `bb8d4fde-6d0…` |
| 14 | **FE** | `MAJOR` · `BUG` | `Web:TableHeaderHasIdOrScopeCheck` | [`mant-menu-role.component.html:278`](../../../../CIcloudFEAngular/src/app/pages/dashboard/mant/mant-menu-role/mant-menu-role.component.html#L278) | Add either an 'id' or a 'scope' attribute to this <th> tag. | `70d0c03c-e13…` |
| 15 | **FE** | `MAJOR` · `BUG` | `Web:TableHeaderHasIdOrScopeCheck` | [`mant-menu-role.component.html:279`](../../../../CIcloudFEAngular/src/app/pages/dashboard/mant/mant-menu-role/mant-menu-role.component.html#L279) | Add either an 'id' or a 'scope' attribute to this <th> tag. | `565430fd-129…` |
| 16 | **FE** | `MAJOR` · `BUG` | `Web:TableHeaderHasIdOrScopeCheck` | [`mant-menu-role.component.html:280`](../../../../CIcloudFEAngular/src/app/pages/dashboard/mant/mant-menu-role/mant-menu-role.component.html#L280) | Add either an 'id' or a 'scope' attribute to this <th> tag. | `d9bf5de0-c84…` |
| 17 | **FE** | `MAJOR` · `BUG` | `Web:TableHeaderHasIdOrScopeCheck` | [`mant-menu-role.component.html:281`](../../../../CIcloudFEAngular/src/app/pages/dashboard/mant/mant-menu-role/mant-menu-role.component.html#L281) | Add either an 'id' or a 'scope' attribute to this <th> tag. | `e5d476b0-3d9…` |
| 18 | **FE** | `MAJOR` · `BUG` | `Web:TableHeaderHasIdOrScopeCheck` | [`mant-menu-role.component.html:461`](../../../../CIcloudFEAngular/src/app/pages/dashboard/mant/mant-menu-role/mant-menu-role.component.html#L461) | Add either an 'id' or a 'scope' attribute to this <th> tag. | `3f977133-b5b…` |
| 19 | **FE** | `MAJOR` · `BUG` | `Web:TableHeaderHasIdOrScopeCheck` | [`mant-menu-role.component.html:462`](../../../../CIcloudFEAngular/src/app/pages/dashboard/mant/mant-menu-role/mant-menu-role.component.html#L462) | Add either an 'id' or a 'scope' attribute to this <th> tag. | `c1ca9a4e-09b…` |
| 20 | **FE** | `MAJOR` · `BUG` | `Web:TableHeaderHasIdOrScopeCheck` | [`mant-menu-role.component.html:463`](../../../../CIcloudFEAngular/src/app/pages/dashboard/mant/mant-menu-role/mant-menu-role.component.html#L463) | Add either an 'id' or a 'scope' attribute to this <th> tag. | `38bc2df2-75a…` |
| 21 | **FE** | `MAJOR` · `BUG` | `Web:TableHeaderHasIdOrScopeCheck` | [`mant-menu-role.component.html:464`](../../../../CIcloudFEAngular/src/app/pages/dashboard/mant/mant-menu-role/mant-menu-role.component.html#L464) | Add either an 'id' or a 'scope' attribute to this <th> tag. | `a7e76e64-953…` |
| 22 | **FE** | `MAJOR` · `BUG` | `Web:TableHeaderHasIdOrScopeCheck` | [`mant-menu-role.component.html:465`](../../../../CIcloudFEAngular/src/app/pages/dashboard/mant/mant-menu-role/mant-menu-role.component.html#L465) | Add either an 'id' or a 'scope' attribute to this <th> tag. | `c82e4bb9-b58…` |
| 23 | **FE** | `MAJOR` · `BUG` | `Web:TableHeaderHasIdOrScopeCheck` | [`mant-menu-role.component.html:466`](../../../../CIcloudFEAngular/src/app/pages/dashboard/mant/mant-menu-role/mant-menu-role.component.html#L466) | Add either an 'id' or a 'scope' attribute to this <th> tag. | `3e34045b-f28…` |
| 24 | **FE** | `MAJOR` · `CODE_SMELL` | `Web:S6853` | [`mant-menu-role.component.html:49`](../../../../CIcloudFEAngular/src/app/pages/dashboard/mant/mant-menu-role/mant-menu-role.component.html#L49) | A form label must be associated with a control and have accessible text. | `11c7fb92-5db…` |
| 25 | **FE** | `MAJOR` · `CODE_SMELL` | `Web:S6853` | [`mant-menu-role.component.html:400`](../../../../CIcloudFEAngular/src/app/pages/dashboard/mant/mant-menu-role/mant-menu-role.component.html#L400) | A form label must be associated with a control and have accessible text. | `9e4cf1d3-a44…` |
| 26 | **FE** | `MAJOR` · `CODE_SMELL` | `Web:S6853` | [`mant-menu-role.component.html:557`](../../../../CIcloudFEAngular/src/app/pages/dashboard/mant/mant-menu-role/mant-menu-role.component.html#L557) | A form label must be associated with a control and have accessible text. | `d9788b8b-1ce…` |
| 27 | **FE** | `MAJOR` · `CODE_SMELL` | `Web:S6853` | [`mant-menu-role.component.html:574`](../../../../CIcloudFEAngular/src/app/pages/dashboard/mant/mant-menu-role/mant-menu-role.component.html#L574) | A form label must be associated with a control and have accessible text. | `c0a9dba8-607…` |
| 28 | **FE** | `MAJOR` · `CODE_SMELL` | `Web:S6853` | [`mant-menu-role.component.html:581`](../../../../CIcloudFEAngular/src/app/pages/dashboard/mant/mant-menu-role/mant-menu-role.component.html#L581) | A form label must be associated with a control and have accessible text. | `d4065c79-e0f…` |

---

## 3. 🔧 Plan de Corrección Paso a Paso

> [!IMPORTANT]
> Antes de editar, respeta las reglas locales del repositorio modificado ([`CicloudBE/AGENTS.md`](../../../../CicloudBE/AGENTS.md) y/o [`CIcloudFEAngular/AGENTS.md`](../../../../CIcloudFEAngular/AGENTS.md)): cero entidades `DbModel` expuestas en HTTP, cabecera `Institucion` intacta, textos nuevos en español y soporte modo claro/oscuro (`.app-dark`).

1. **`MenuRoleRepository.cs`:** proteger posible nulo en `L62` (`CS8602`), usar `.Count > 0` en `L55` (`CA1860`) y limpiar `.ToLower()` en `IQueryable` (`CA1862` x4).
2. **`mant-menu-role.component.html`:** añadir `scope="col"` en los 17 `<th>` y asociar (o cambiar a `<span>` si son encabezados visuales) los 5 `<label>` (`L49, 400, 557, 574, 581`).

---

## 4. ✅ Validación Funcional, Escáner y Cierre del Plan

### 4.1 Compilación Rápida
```bash
dotnet build /home/flehuar/Proyectos/CICLOUD/CicloudBE/CicloudBE.sln --no-restore -v minimal --nologo
npm --prefix /home/flehuar/Proyectos/CICLOUD/CIcloudFEAngular run build
```

### 4.2 Prueba Funcional de Regresión
- [ ] Entrar a **Mantenimiento ➔ Menú Rol**, filtrar por rol y probar la asignación de menús.

### 4.3 Verificación en SonarQube (`total == 0`)
```bash
bash /home/flehuar/Proyectos/CICLOUD/CicloudBE/.sonar/sonar.sh
source /home/flehuar/Proyectos/CICLOUD/CicloudBE/.sonar/.sonar.env
curl -sS -H "Authorization: Bearer $SONAR_TOKEN" "http://localhost:9000/api/issues/search?componentKeys=Cicloud_BE:Repository/MenuRoleRepo/MenuRoleRepository.cs&resolved=false" | jq '.total'
bash /home/flehuar/Proyectos/CICLOUD/CIcloudFEAngular/.sonar/sonar.sh
source /home/flehuar/Proyectos/CICLOUD/CIcloudFEAngular/.sonar/.sonar.env
curl -sS -H "Authorization: Bearer $SONAR_TOKEN" "http://localhost:9000/api/issues/search?componentKeys=Cicloud_Angular:src/app/pages/dashboard/mant/mant-menu-role/mant-menu-role.component.html&resolved=false" | jq '.total'
```

### 4.4 Eliminación del Plan Completado
Una vez comprobada la funcionalidad y que el contador de SonarQube devuelve `0` para estos archivos, elimina este plan:
```bash
rm /home/flehuar/Proyectos/CICLOUD/cilcloudAgents/docs/plans/sonar/SNR-15-e2e-menu-role-permisos.md
```
