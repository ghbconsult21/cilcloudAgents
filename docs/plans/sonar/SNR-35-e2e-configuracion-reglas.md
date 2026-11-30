🏠 [**Inicio**](../../../README.md) · 🏗️ [**Arquitectura**](../../00-arquitectura-general.md) · 🗄️ [**Base de Datos**](../../01-base-de-datos/README.md) · 🔌 [**Contratos API**](../../02-contratos-api/README.md) · 📦 [**Proyectos**](../../04-proyectos/README.md) · 📐 [**ADRs**](../../05-decisiones-adr/README.md) · 📋 [**Planes**](../README.md) · 🛡️ [**SonarQube**](./README.md)

# 🛠️ SNR-35 — Configuración de Reglas de Programación (BE + FE)

<span style="background:#6d28d9;color:#fff;padding:2px 8px;border-radius:10px;font-size:0.78em;font-weight:700">E2E · BE ↔ FE</span> <span style="background:#b45309;color:#fff;padding:2px 8px;border-radius:10px;font-size:0.78em;font-weight:700">MAJOR</span> <span style="background:#1e40af;color:#fff;padding:2px 8px;border-radius:10px;font-size:0.78em;font-weight:700">12 Issues (3 BE / 9 FE)</span> <span style="background:#0f766e;color:#fff;padding:2px 8px;border-radius:10px;font-size:0.78em;font-weight:700">P3 · Media</span>

## 1. 🎯 Funcionalidad Impactada y Alcance

| Atributo | Detalle |
| :--- | :--- |
| **Dominio** | **Horarios y Programación** |
| **Funcionalidad a Validar** | Pantalla **Configuración de Reglas** (`ConfiguracionReglaController` / `ReglaProgramacionRepository` ↔ `configuracion-reglas`). |
| **Criterio de Agrupación** | Agrupa los 3 issues de Backend de reglas con los 9 issues de su componente Angular `configuracion-reglas`. |
| **Resumen de Hallazgos** | **12 issues** (7 Bug · 5 Smell) |

### Archivos Involucrados
- 🛡️ **Backend:** [`CicloudBE/API/Controllers/ConfiguracionRegla/ConfiguracionReglaController.cs`](../../../../CicloudBE/API/Controllers/ConfiguracionRegla/ConfiguracionReglaController.cs)
- 🛡️ **Backend:** [`CicloudBE/Repository/ConfiguracionReglaRepo/ReglaProgramacionRepository.cs`](../../../../CicloudBE/Repository/ConfiguracionReglaRepo/ReglaProgramacionRepository.cs)
- 💻 **Frontend:** [`CIcloudFEAngular/src/app/pages/dashboard/configuracion/configuracion-reglas/configuracion-reglas.component.html`](../../../../CIcloudFEAngular/src/app/pages/dashboard/configuracion/configuracion-reglas/configuracion-reglas.component.html)
- 💻 **Frontend:** [`CIcloudFEAngular/src/app/pages/dashboard/configuracion/configuracion-reglas/configuracion-reglas.component.ts`](../../../../CIcloudFEAngular/src/app/pages/dashboard/configuracion/configuracion-reglas/configuracion-reglas.component.ts)

---

## 2. 📋 Inventario Exacto de Issues SonarQube (12)

| # | Capa | Severidad / Tipo | Regla | Archivo y Línea | Mensaje SonarQube | Issue Key |
| :-: | :-: | :--- | :--- | :--- | :--- | :--- |
| 1 | **BE** | `MAJOR` · `CODE_SMELL` | `external_roslyn:CS1591` | [`ConfiguracionReglaController.cs:15`](../../../../CicloudBE/API/Controllers/ConfiguracionRegla/ConfiguracionReglaController.cs#L15) | Falta el comentario XML para el tipo o miembro visible de forma pública 'ConfiguracionReglaController' | `c9dec773-d2e…` |
| 2 | **BE** | `MAJOR` · `CODE_SMELL` | `external_roslyn:CS1591` | [`ConfiguracionReglaController.cs:19`](../../../../CicloudBE/API/Controllers/ConfiguracionRegla/ConfiguracionReglaController.cs#L19) | Falta el comentario XML para el tipo o miembro visible de forma pública 'ConfiguracionReglaController.ConfiguracionReglaController(I... | `d831a9cc-312…` |
| 3 | **BE** | `INFO` · `CODE_SMELL` | `external_roslyn:CA1510` | [`ReglaProgramacionRepository.cs:127`](../../../../CicloudBE/Repository/ConfiguracionReglaRepo/ReglaProgramacionRepository.cs#L127) | Use 'ArgumentNullException.ThrowIfNull' en lugar de iniciar explícitamente una nueva instancia de excepción | `34ea9a4a-aab…` |
| 4 | **FE** | `MAJOR` · `BUG` | `Web:TableHeaderHasIdOrScopeCheck` | [`configuracion-reglas.component.html:44`](../../../../CIcloudFEAngular/src/app/pages/dashboard/configuracion/configuracion-reglas/configuracion-reglas.component.html#L44) | Add either an 'id' or a 'scope' attribute to this <th> tag. | `d41c58e0-8a2…` |
| 5 | **FE** | `MAJOR` · `BUG` | `Web:TableHeaderHasIdOrScopeCheck` | [`configuracion-reglas.component.html:45`](../../../../CIcloudFEAngular/src/app/pages/dashboard/configuracion/configuracion-reglas/configuracion-reglas.component.html#L45) | Add either an 'id' or a 'scope' attribute to this <th> tag. | `34319129-fc7…` |
| 6 | **FE** | `MAJOR` · `BUG` | `Web:TableHeaderHasIdOrScopeCheck` | [`configuracion-reglas.component.html:46`](../../../../CIcloudFEAngular/src/app/pages/dashboard/configuracion/configuracion-reglas/configuracion-reglas.component.html#L46) | Add either an 'id' or a 'scope' attribute to this <th> tag. | `bf55d618-015…` |
| 7 | **FE** | `MAJOR` · `BUG` | `Web:TableHeaderHasIdOrScopeCheck` | [`configuracion-reglas.component.html:47`](../../../../CIcloudFEAngular/src/app/pages/dashboard/configuracion/configuracion-reglas/configuracion-reglas.component.html#L47) | Add either an 'id' or a 'scope' attribute to this <th> tag. | `46485232-589…` |
| 8 | **FE** | `MAJOR` · `BUG` | `Web:TableHeaderHasIdOrScopeCheck` | [`configuracion-reglas.component.html:48`](../../../../CIcloudFEAngular/src/app/pages/dashboard/configuracion/configuracion-reglas/configuracion-reglas.component.html#L48) | Add either an 'id' or a 'scope' attribute to this <th> tag. | `6e97b205-bbc…` |
| 9 | **FE** | `MAJOR` · `BUG` | `Web:TableHeaderHasIdOrScopeCheck` | [`configuracion-reglas.component.html:49`](../../../../CIcloudFEAngular/src/app/pages/dashboard/configuracion/configuracion-reglas/configuracion-reglas.component.html#L49) | Add either an 'id' or a 'scope' attribute to this <th> tag. | `34dbeb89-976…` |
| 10 | **FE** | `MAJOR` · `BUG` | `Web:TableHeaderHasIdOrScopeCheck` | [`configuracion-reglas.component.html:50`](../../../../CIcloudFEAngular/src/app/pages/dashboard/configuracion/configuracion-reglas/configuracion-reglas.component.html#L50) | Add either an 'id' or a 'scope' attribute to this <th> tag. | `37cca72d-a78…` |
| 11 | **FE** | `MINOR` · `CODE_SMELL` | `typescript:S7773` | [`configuracion-reglas.component.ts:191`](../../../../CIcloudFEAngular/src/app/pages/dashboard/configuracion/configuracion-reglas/configuracion-reglas.component.ts#L191) | Prefer `Number.parseInt` over `parseInt`. | `80bff2a0-b69…` |
| 12 | **FE** | `MINOR` · `CODE_SMELL` | `typescript:S7773` | [`configuracion-reglas.component.ts:192`](../../../../CIcloudFEAngular/src/app/pages/dashboard/configuracion/configuracion-reglas/configuracion-reglas.component.ts#L192) | Prefer `Number.isNaN` over `isNaN`. | `45cdc330-a02…` |

---

## 3. 🔧 Plan de Corrección Paso a Paso

> [!IMPORTANT]
> Antes de editar, respeta las reglas locales del repositorio modificado ([`CicloudBE/AGENTS.md`](../../../../CicloudBE/AGENTS.md) y/o [`CIcloudFEAngular/AGENTS.md`](../../../../CIcloudFEAngular/AGENTS.md)): cero entidades `DbModel` expuestas en HTTP, cabecera `Institucion` intacta, textos nuevos en español y soporte modo claro/oscuro (`.app-dark`).

1. **`ConfiguracionReglaController.cs` (`L15, L19`):** añadir comentarios XML `/// <summary>` en español a la clase y constructor (`CS1591`).
2. **`ReglaProgramacionRepository.cs:127` (`CA1510`):** usar `ArgumentNullException.ThrowIfNull(...)`.
3. **`configuracion-reglas.component.html`:** añadir `scope="col"` en los 7 `<th>` (`L44–50`).
4. **`configuracion-reglas.component.ts` (`L191–192`):** usar `Number.parseInt` y `Number.isNaN` (`S7773`).

---

## 4. ✅ Validación Funcional, Escáner y Cierre del Plan

### 4.1 Compilación Rápida
```bash
dotnet build /home/flehuar/Proyectos/CICLOUD/CicloudBE/CicloudBE.sln --no-restore -v minimal --nologo
npm --prefix /home/flehuar/Proyectos/CICLOUD/CIcloudFEAngular run build
```

### 4.2 Prueba Funcional de Regresión
- [ ] Ingresar a **Configuración ➔ Reglas de Programación**, editar un parámetro numérico de regla y guardar.

### 4.3 Verificación en SonarQube (`total == 0`)
```bash
bash /home/flehuar/Proyectos/CICLOUD/CicloudBE/.sonar/sonar.sh
source /home/flehuar/Proyectos/CICLOUD/CicloudBE/.sonar/.sonar.env
curl -sS -H "Authorization: Bearer $SONAR_TOKEN" "http://localhost:9000/api/issues/search?componentKeys=Cicloud_BE:API/Controllers/ConfiguracionRegla/ConfiguracionReglaController.cs,Cicloud_BE:Repository/ConfiguracionReglaRepo/ReglaProgramacionRepository.cs&resolved=false" | jq '.total'
bash /home/flehuar/Proyectos/CICLOUD/CIcloudFEAngular/.sonar/sonar.sh
source /home/flehuar/Proyectos/CICLOUD/CIcloudFEAngular/.sonar/.sonar.env
curl -sS -H "Authorization: Bearer $SONAR_TOKEN" "http://localhost:9000/api/issues/search?componentKeys=Cicloud_Angular:src/app/pages/dashboard/configuracion/configuracion-reglas/configuracion-reglas.component.html,Cicloud_Angular:src/app/pages/dashboard/configuracion/configuracion-reglas/configuracion-reglas.component.ts&resolved=false" | jq '.total'
```

### 4.4 Eliminación del Plan Completado
Una vez comprobada la funcionalidad y que el contador de SonarQube devuelve `0` para estos archivos, elimina este plan:
```bash
rm /home/flehuar/Proyectos/CICLOUD/cilcloudAgents/docs/plans/sonar/SNR-35-e2e-configuracion-reglas.md
```
