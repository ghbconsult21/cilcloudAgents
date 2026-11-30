🏠 [**Inicio**](../../../README.md) · 🏗️ [**Arquitectura**](../../00-arquitectura-general.md) · 🗄️ [**Base de Datos**](../../01-base-de-datos/README.md) · 🔌 [**Contratos API**](../../02-contratos-api/README.md) · 📦 [**Proyectos**](../../04-proyectos/README.md) · 📐 [**ADRs**](../../05-decisiones-adr/README.md) · 📋 [**Planes**](../README.md) · 🛡️ [**SonarQube**](./README.md)

# 🛠️ SNR-14 — Mantenimiento de Menús (BE + FE)

<span style="background:#6d28d9;color:#fff;padding:2px 8px;border-radius:10px;font-size:0.78em;font-weight:700">E2E · BE ↔ FE</span> <span style="background:#b45309;color:#fff;padding:2px 8px;border-radius:10px;font-size:0.78em;font-weight:700">MAJOR</span> <span style="background:#1e40af;color:#fff;padding:2px 8px;border-radius:10px;font-size:0.78em;font-weight:700">26 Issues (7 BE / 19 FE)</span> <span style="background:#0f766e;color:#fff;padding:2px 8px;border-radius:10px;font-size:0.78em;font-weight:700">P2 · Media</span>

## 1. 🎯 Funcionalidad Impactada y Alcance

| Atributo | Detalle |
| :--- | :--- |
| **Dominio** | **Seguridad y Navegación** |
| **Funcionalidad a Validar** | Administración del árbol de opciones de menú (`MenuRepository` ↔ `mant-menu`). |
| **Criterio de Agrupación** | Une los 7 issues de `MenuRepository.cs` con los 19 issues de su pantalla `mant-menu.component.html`. |
| **Resumen de Hallazgos** | **26 issues** (19 Bug · 7 Smell) |

### Archivos Involucrados
- 🛡️ **Backend:** [`CicloudBE/Repository/MenuRepository.cs`](../../../../CicloudBE/Repository/MenuRepository.cs)
- 💻 **Frontend:** [`CIcloudFEAngular/src/app/pages/dashboard/mant/mant-menu/mant-menu.component.html`](../../../../CIcloudFEAngular/src/app/pages/dashboard/mant/mant-menu/mant-menu.component.html)

---

## 2. 📋 Inventario Exacto de Issues SonarQube (26)

| # | Capa | Severidad / Tipo | Regla | Archivo y Línea | Mensaje SonarQube | Issue Key |
| :-: | :-: | :--- | :--- | :--- | :--- | :--- |
| 1 | **BE** | `MAJOR` · `CODE_SMELL` | `external_roslyn:CS8602` | [`MenuRepository.cs:40`](../../../../CicloudBE/Repository/MenuRepository.cs#L40) | Desreferencia de una referencia posiblemente NULL. | `d790e78f-413…` |
| 2 | **BE** | `INFO` · `CODE_SMELL` | `external_roslyn:CA1860` | [`MenuRepository.cs:33`](../../../../CicloudBE/Repository/MenuRepository.cs#L33) | Es preferible comparar "Count" con 0 en lugar de usar "Any()", tanto por claridad como por rendimiento. | `10496e3e-f30…` |
| 3 | **BE** | `INFO` · `CODE_SMELL` | `external_roslyn:CA1862` | [`MenuRepository.cs:48`](../../../../CicloudBE/Repository/MenuRepository.cs#L48) | Prefiera la sobrecarga de método de comparación de cadenas de "string.Contains(string)" que toma un valor de enumeración "StringComp... | `cc8bf495-538…` |
| 4 | **BE** | `INFO` · `CODE_SMELL` | `external_roslyn:CA1862` | [`MenuRepository.cs:52`](../../../../CicloudBE/Repository/MenuRepository.cs#L52) | Prefiera la sobrecarga de método de comparación de cadenas de "string.Contains(string)" que toma un valor de enumeración "StringComp... | `c6a63cd2-d31…` |
| 5 | **BE** | `INFO` · `CODE_SMELL` | `external_roslyn:CA1862` | [`MenuRepository.cs:55`](../../../../CicloudBE/Repository/MenuRepository.cs#L55) | Prefiera la sobrecarga de método de comparación de cadenas de "string.Contains(string)" que toma un valor de enumeración "StringComp... | `989763c5-de2…` |
| 6 | **BE** | `INFO` · `CODE_SMELL` | `external_roslyn:CA1862` | [`MenuRepository.cs:91`](../../../../CicloudBE/Repository/MenuRepository.cs#L91) | Prefiera la sobrecarga de método de comparación de cadenas de "string.Contains(string)" que toma un valor de enumeración "StringComp... | `8f4c54f9-c0c…` |
| 7 | **BE** | `INFO` · `CODE_SMELL` | `external_roslyn:CA1862` | [`MenuRepository.cs:91`](../../../../CicloudBE/Repository/MenuRepository.cs#L91) | Prefiera la sobrecarga de método de comparación de cadenas de "string.Contains(string)" que toma un valor de enumeración "StringComp... | `9c781e51-78e…` |
| 8 | **FE** | `MAJOR` · `BUG` | `Web:TableHeaderHasIdOrScopeCheck` | [`mant-menu.component.html:119`](../../../../CIcloudFEAngular/src/app/pages/dashboard/mant/mant-menu/mant-menu.component.html#L119) | Add either an 'id' or a 'scope' attribute to this <th> tag. | `f01f14b7-01a…` |
| 9 | **FE** | `MAJOR` · `BUG` | `Web:TableHeaderHasIdOrScopeCheck` | [`mant-menu.component.html:120`](../../../../CIcloudFEAngular/src/app/pages/dashboard/mant/mant-menu/mant-menu.component.html#L120) | Add either an 'id' or a 'scope' attribute to this <th> tag. | `a518e42c-77a…` |
| 10 | **FE** | `MAJOR` · `BUG` | `Web:TableHeaderHasIdOrScopeCheck` | [`mant-menu.component.html:121`](../../../../CIcloudFEAngular/src/app/pages/dashboard/mant/mant-menu/mant-menu.component.html#L121) | Add either an 'id' or a 'scope' attribute to this <th> tag. | `0863c6b1-00c…` |
| 11 | **FE** | `MAJOR` · `BUG` | `Web:TableHeaderHasIdOrScopeCheck` | [`mant-menu.component.html:122`](../../../../CIcloudFEAngular/src/app/pages/dashboard/mant/mant-menu/mant-menu.component.html#L122) | Add either an 'id' or a 'scope' attribute to this <th> tag. | `a36a2165-a09…` |
| 12 | **FE** | `MAJOR` · `BUG` | `Web:TableHeaderHasIdOrScopeCheck` | [`mant-menu.component.html:123`](../../../../CIcloudFEAngular/src/app/pages/dashboard/mant/mant-menu/mant-menu.component.html#L123) | Add either an 'id' or a 'scope' attribute to this <th> tag. | `582dc0d2-6b8…` |
| 13 | **FE** | `MAJOR` · `BUG` | `Web:TableHeaderHasIdOrScopeCheck` | [`mant-menu.component.html:124`](../../../../CIcloudFEAngular/src/app/pages/dashboard/mant/mant-menu/mant-menu.component.html#L124) | Add either an 'id' or a 'scope' attribute to this <th> tag. | `ed9c8097-f23…` |
| 14 | **FE** | `MAJOR` · `BUG` | `Web:TableHeaderHasIdOrScopeCheck` | [`mant-menu.component.html:125`](../../../../CIcloudFEAngular/src/app/pages/dashboard/mant/mant-menu/mant-menu.component.html#L125) | Add either an 'id' or a 'scope' attribute to this <th> tag. | `c9c59013-c9f…` |
| 15 | **FE** | `MAJOR` · `BUG` | `Web:TableHeaderHasIdOrScopeCheck` | [`mant-menu.component.html:126`](../../../../CIcloudFEAngular/src/app/pages/dashboard/mant/mant-menu/mant-menu.component.html#L126) | Add either an 'id' or a 'scope' attribute to this <th> tag. | `d6a06d11-86a…` |
| 16 | **FE** | `MAJOR` · `BUG` | `Web:TableHeaderHasIdOrScopeCheck` | [`mant-menu.component.html:127`](../../../../CIcloudFEAngular/src/app/pages/dashboard/mant/mant-menu/mant-menu.component.html#L127) | Add either an 'id' or a 'scope' attribute to this <th> tag. | `94436074-178…` |
| 17 | **FE** | `MAJOR` · `BUG` | `Web:TableHeaderHasIdOrScopeCheck` | [`mant-menu.component.html:128`](../../../../CIcloudFEAngular/src/app/pages/dashboard/mant/mant-menu/mant-menu.component.html#L128) | Add either an 'id' or a 'scope' attribute to this <th> tag. | `c1662179-6b9…` |
| 18 | **FE** | `MAJOR` · `BUG` | `Web:TableHeaderHasIdOrScopeCheck` | [`mant-menu.component.html:315`](../../../../CIcloudFEAngular/src/app/pages/dashboard/mant/mant-menu/mant-menu.component.html#L315) | Add either an 'id' or a 'scope' attribute to this <th> tag. | `efbd2834-150…` |
| 19 | **FE** | `MAJOR` · `BUG` | `Web:TableHeaderHasIdOrScopeCheck` | [`mant-menu.component.html:316`](../../../../CIcloudFEAngular/src/app/pages/dashboard/mant/mant-menu/mant-menu.component.html#L316) | Add either an 'id' or a 'scope' attribute to this <th> tag. | `9c8a7db7-8e1…` |
| 20 | **FE** | `MAJOR` · `BUG` | `Web:TableHeaderHasIdOrScopeCheck` | [`mant-menu.component.html:317`](../../../../CIcloudFEAngular/src/app/pages/dashboard/mant/mant-menu/mant-menu.component.html#L317) | Add either an 'id' or a 'scope' attribute to this <th> tag. | `83e1dcef-264…` |
| 21 | **FE** | `MAJOR` · `BUG` | `Web:TableHeaderHasIdOrScopeCheck` | [`mant-menu.component.html:318`](../../../../CIcloudFEAngular/src/app/pages/dashboard/mant/mant-menu/mant-menu.component.html#L318) | Add either an 'id' or a 'scope' attribute to this <th> tag. | `e21726f9-468…` |
| 22 | **FE** | `MAJOR` · `BUG` | `Web:TableHeaderHasIdOrScopeCheck` | [`mant-menu.component.html:319`](../../../../CIcloudFEAngular/src/app/pages/dashboard/mant/mant-menu/mant-menu.component.html#L319) | Add either an 'id' or a 'scope' attribute to this <th> tag. | `281a7ac7-bc0…` |
| 23 | **FE** | `MAJOR` · `BUG` | `Web:TableHeaderHasIdOrScopeCheck` | [`mant-menu.component.html:320`](../../../../CIcloudFEAngular/src/app/pages/dashboard/mant/mant-menu/mant-menu.component.html#L320) | Add either an 'id' or a 'scope' attribute to this <th> tag. | `184b0793-7a5…` |
| 24 | **FE** | `MAJOR` · `BUG` | `Web:TableHeaderHasIdOrScopeCheck` | [`mant-menu.component.html:321`](../../../../CIcloudFEAngular/src/app/pages/dashboard/mant/mant-menu/mant-menu.component.html#L321) | Add either an 'id' or a 'scope' attribute to this <th> tag. | `a2f8bad0-e72…` |
| 25 | **FE** | `MAJOR` · `BUG` | `Web:TableHeaderHasIdOrScopeCheck` | [`mant-menu.component.html:322`](../../../../CIcloudFEAngular/src/app/pages/dashboard/mant/mant-menu/mant-menu.component.html#L322) | Add either an 'id' or a 'scope' attribute to this <th> tag. | `321ed96a-70d…` |
| 26 | **FE** | `MAJOR` · `BUG` | `Web:InputWithoutLabelCheck` | [`mant-menu.component.html:331`](../../../../CIcloudFEAngular/src/app/pages/dashboard/mant/mant-menu/mant-menu.component.html#L331) | Add an "id" attribute to this input field and associate it with a label. | `73cb1339-9e3…` |

---

## 3. 🔧 Plan de Corrección Paso a Paso

> [!IMPORTANT]
> Antes de editar, respeta las reglas locales del repositorio modificado ([`CicloudBE/AGENTS.md`](../../../../CicloudBE/AGENTS.md) y/o [`CIcloudFEAngular/AGENTS.md`](../../../../CIcloudFEAngular/AGENTS.md)): cero entidades `DbModel` expuestas en HTTP, cabecera `Institucion` intacta, textos nuevos en español y soporte modo claro/oscuro (`.app-dark`).

1. **`MenuRepository.cs`:** proteger desreferencia nula en `L40` (`CS8602`), cambiar `.Any()` en lista materializada `L33` por `.Count > 0` (`CA1860`) y limpiar `.ToLower()` en `IQueryable` (`CA1862` x5).
2. **`mant-menu.component.html`:** añadir `scope="col"` en los 18 `<th>` y agregar `id` / `aria-label` al `<input>` de `L331` (`Web:InputWithoutLabelCheck`).

---

## 4. ✅ Validación Funcional, Escáner y Cierre del Plan

### 4.1 Compilación Rápida
```bash
dotnet build /home/flehuar/Proyectos/CICLOUD/CicloudBE/CicloudBE.sln --no-restore -v minimal --nologo
npm --prefix /home/flehuar/Proyectos/CICLOUD/CIcloudFEAngular run build
```

### 4.2 Prueba Funcional de Regresión
- [ ] Abrir **Mantenimiento ➔ Menús**, buscar ítems de menú y verificar las tablas principales y modales.

### 4.3 Verificación en SonarQube (`total == 0`)
```bash
bash /home/flehuar/Proyectos/CICLOUD/CicloudBE/.sonar/sonar.sh
source /home/flehuar/Proyectos/CICLOUD/CicloudBE/.sonar/.sonar.env
curl -sS -H "Authorization: Bearer $SONAR_TOKEN" "http://localhost:9000/api/issues/search?componentKeys=Cicloud_BE:Repository/MenuRepository.cs&resolved=false" | jq '.total'
bash /home/flehuar/Proyectos/CICLOUD/CIcloudFEAngular/.sonar/sonar.sh
source /home/flehuar/Proyectos/CICLOUD/CIcloudFEAngular/.sonar/.sonar.env
curl -sS -H "Authorization: Bearer $SONAR_TOKEN" "http://localhost:9000/api/issues/search?componentKeys=Cicloud_Angular:src/app/pages/dashboard/mant/mant-menu/mant-menu.component.html&resolved=false" | jq '.total'
```

### 4.4 Eliminación del Plan Completado
Una vez comprobada la funcionalidad y que el contador de SonarQube devuelve `0` para estos archivos, elimina este plan:
```bash
rm /home/flehuar/Proyectos/CICLOUD/cilcloudAgents/docs/plans/sonar/SNR-14-e2e-menus-mantenimiento.md
```
