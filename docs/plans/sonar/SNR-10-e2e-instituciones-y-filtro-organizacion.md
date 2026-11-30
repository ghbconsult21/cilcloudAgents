🏠 [**Inicio**](../../../README.md) · 🏗️ [**Arquitectura**](../../00-arquitectura-general.md) · 🗄️ [**Base de Datos**](../../01-base-de-datos/README.md) · 🔌 [**Contratos API**](../../02-contratos-api/README.md) · 📦 [**Proyectos**](../../04-proyectos/README.md) · 📐 [**ADRs**](../../05-decisiones-adr/README.md) · 📋 [**Planes**](../README.md) · 🛡️ [**SonarQube**](./README.md)

# 🛠️ SNR-10 — Selector de Instituciones (Multitenancy) y Filtro Organizacional

<span style="background:#6d28d9;color:#fff;padding:2px 8px;border-radius:10px;font-size:0.78em;font-weight:700">E2E · BE ↔ FE</span> <span style="background:#b45309;color:#fff;padding:2px 8px;border-radius:10px;font-size:0.78em;font-weight:700">MAJOR</span> <span style="background:#1e40af;color:#fff;padding:2px 8px;border-radius:10px;font-size:0.78em;font-weight:700">11 Issues (6 BE / 5 FE)</span> <span style="background:#0f766e;color:#fff;padding:2px 8px;border-radius:10px;font-size:0.78em;font-weight:700">P2 · Alta</span>

## 1. 🎯 Funcionalidad Impactada y Alcance

| Atributo | Detalle |
| :--- | :--- |
| **Dominio** | **Estructura Organizacional y Multitenancy** |
| **Funcionalidad a Validar** | Consulta/autocompletado de Instituciones (`GhbClientes`) y componente compartido `filtro-organizacion` en Angular. |
| **Criterio de Agrupación** | Agrupa Backend (`InstitucionController`, `InstitucionRepository`) y el filtro transversal `filtro-organizacion` en Angular para probar la selección de institución y filtros jerárquicos de punta a punta. |
| **Resumen de Hallazgos** | **11 issues** (5 Bug · 6 Smell) |

### Archivos Involucrados
- 🛡️ **Backend:** [`CicloudBE/API/Controllers/Institucion/InstitucionController.cs`](../../../../CicloudBE/API/Controllers/Institucion/InstitucionController.cs)
- 🛡️ **Backend:** [`CicloudBE/Repository/InstitucionRepository.cs`](../../../../CicloudBE/Repository/InstitucionRepository.cs)
- 💻 **Frontend:** [`CIcloudFEAngular/src/app/pages/shared/components/filtro-organizacion/filtro-organizacion.component.html`](../../../../CIcloudFEAngular/src/app/pages/shared/components/filtro-organizacion/filtro-organizacion.component.html)

---

## 2. 📋 Inventario Exacto de Issues SonarQube (11)

| # | Capa | Severidad / Tipo | Regla | Archivo y Línea | Mensaje SonarQube | Issue Key |
| :-: | :-: | :--- | :--- | :--- | :--- | :--- |
| 1 | **BE** | `MAJOR` · `CODE_SMELL` | `external_roslyn:CS8604` | [`InstitucionController.cs:45`](../../../../CicloudBE/API/Controllers/Institucion/InstitucionController.cs#L45) | Posible argumento de referencia nulo para el parámetro "query" en "Task<GeneralResponse<List<AutocompleteResponse>>> IInstitucionBus... | `c93d8f39-25a…` |
| 2 | **BE** | `MAJOR` · `CODE_SMELL` | `csharpsquid:S6932` | [`InstitucionController.cs:71`](../../../../CicloudBE/API/Controllers/Institucion/InstitucionController.cs#L71) | Use model binding instead of accessing the raw request data | `2903b35a-06c…` |
| 3 | **BE** | `INFO` · `CODE_SMELL` | `external_roslyn:CA1862` | [`InstitucionRepository.cs:29`](../../../../CicloudBE/Repository/InstitucionRepository.cs#L29) | Prefiera la sobrecarga de método de comparación de cadenas de "string.Contains(string)" que toma un valor de enumeración "StringComp... | `2dcff7ae-b5b…` |
| 4 | **BE** | `INFO` · `CODE_SMELL` | `external_roslyn:CA1862` | [`InstitucionRepository.cs:60`](../../../../CicloudBE/Repository/InstitucionRepository.cs#L60) | Prefiera usar "string.Equals(string, StringComparison)" para realizar una comparación sin distinción de mayúsculas y minúsculas, per... | `f7d8ede6-0b2…` |
| 5 | **BE** | `INFO` · `CODE_SMELL` | `external_roslyn:CA1862` | [`InstitucionRepository.cs:61`](../../../../CicloudBE/Repository/InstitucionRepository.cs#L61) | Prefiera usar "string.Equals(string, StringComparison)" para realizar una comparación sin distinción de mayúsculas y minúsculas, per... | `60704c68-269…` |
| 6 | **BE** | `INFO` · `CODE_SMELL` | `external_roslyn:CA1862` | [`InstitucionRepository.cs:62`](../../../../CicloudBE/Repository/InstitucionRepository.cs#L62) | Prefiera usar "string.Equals(string, StringComparison)" para realizar una comparación sin distinción de mayúsculas y minúsculas, per... | `8a1e1469-0f3…` |
| 7 | **FE** | `MAJOR` · `BUG` | `Web:TableHeaderHasIdOrScopeCheck` | [`filtro-organizacion.component.html:101`](../../../../CIcloudFEAngular/src/app/pages/shared/components/filtro-organizacion/filtro-organizacion.component.html#L101) | Add either an 'id' or a 'scope' attribute to this <th> tag. | `68aa90fc-d8c…` |
| 8 | **FE** | `MAJOR` · `BUG` | `Web:TableHeaderHasIdOrScopeCheck` | [`filtro-organizacion.component.html:102`](../../../../CIcloudFEAngular/src/app/pages/shared/components/filtro-organizacion/filtro-organizacion.component.html#L102) | Add either an 'id' or a 'scope' attribute to this <th> tag. | `03789c98-e82…` |
| 9 | **FE** | `MAJOR` · `BUG` | `Web:TableHeaderHasIdOrScopeCheck` | [`filtro-organizacion.component.html:103`](../../../../CIcloudFEAngular/src/app/pages/shared/components/filtro-organizacion/filtro-organizacion.component.html#L103) | Add either an 'id' or a 'scope' attribute to this <th> tag. | `a27f72d9-66c…` |
| 10 | **FE** | `MAJOR` · `BUG` | `Web:TableHeaderHasIdOrScopeCheck` | [`filtro-organizacion.component.html:104`](../../../../CIcloudFEAngular/src/app/pages/shared/components/filtro-organizacion/filtro-organizacion.component.html#L104) | Add either an 'id' or a 'scope' attribute to this <th> tag. | `65b12382-41e…` |
| 11 | **FE** | `MAJOR` · `BUG` | `Web:TableHeaderHasIdOrScopeCheck` | [`filtro-organizacion.component.html:105`](../../../../CIcloudFEAngular/src/app/pages/shared/components/filtro-organizacion/filtro-organizacion.component.html#L105) | Add either an 'id' or a 'scope' attribute to this <th> tag. | `94b4435b-31e…` |

---

## 3. 🔧 Plan de Corrección Paso a Paso

> [!IMPORTANT]
> Antes de editar, respeta las reglas locales del repositorio modificado ([`CicloudBE/AGENTS.md`](../../../../CicloudBE/AGENTS.md) y/o [`CIcloudFEAngular/AGENTS.md`](../../../../CIcloudFEAngular/AGENTS.md)): cero entidades `DbModel` expuestas en HTTP, cabecera `Institucion` intacta, textos nuevos en español y soporte modo claro/oscuro (`.app-dark`).

1. **`InstitucionController.cs`:** en `L45` asegurar `query ?? string.Empty` antes de llamar a `_InstitucionBussnies.GetAutoComplete` (`CS8604`); en `L71` recibir cabecera o parámetro mediante `[FromHeader(Name = "Institucion")]` / `[FromQuery]` en vez de `Request` crudo (`S6932`).
2. **`InstitucionRepository.cs`:** en expresiones `IQueryable` de EF Core eliminar `.ToLower()` redundante (SQL Server usa intercalación `CI`) o configurar severidad de `CA1862` en `.editorconfig` para `Repository/` evitando `StringComparison` dentro de LINQ-to-Entities.
3. **`filtro-organizacion.component.html`:** añadir `scope="col"` a los 5 encabezados `<th>` (`L101–105`).

---

## 4. ✅ Validación Funcional, Escáner y Cierre del Plan

### 4.1 Compilación Rápida
```bash
dotnet build /home/flehuar/Proyectos/CICLOUD/CicloudBE/CicloudBE.sln --no-restore -v minimal --nologo
npm --prefix /home/flehuar/Proyectos/CICLOUD/CIcloudFEAngular run build
```

### 4.2 Prueba Funcional de Regresión
- [ ] Probar el selector/autocompletado de Institución en Login/Dashboard y abrir cualquier bandeja que use el modal `filtro-organizacion`.

### 4.3 Verificación en SonarQube (`total == 0`)
```bash
bash /home/flehuar/Proyectos/CICLOUD/CicloudBE/.sonar/sonar.sh
source /home/flehuar/Proyectos/CICLOUD/CicloudBE/.sonar/.sonar.env
curl -sS -H "Authorization: Bearer $SONAR_TOKEN" "http://localhost:9000/api/issues/search?componentKeys=Cicloud_BE:API/Controllers/Institucion/InstitucionController.cs,Cicloud_BE:Repository/InstitucionRepository.cs&resolved=false" | jq '.total'
bash /home/flehuar/Proyectos/CICLOUD/CIcloudFEAngular/.sonar/sonar.sh
source /home/flehuar/Proyectos/CICLOUD/CIcloudFEAngular/.sonar/.sonar.env
curl -sS -H "Authorization: Bearer $SONAR_TOKEN" "http://localhost:9000/api/issues/search?componentKeys=Cicloud_Angular:src/app/pages/shared/components/filtro-organizacion/filtro-organizacion.component.html&resolved=false" | jq '.total'
```

### 4.4 Eliminación del Plan Completado
Una vez comprobada la funcionalidad y que el contador de SonarQube devuelve `0` para estos archivos, elimina este plan:
```bash
rm /home/flehuar/Proyectos/CICLOUD/cilcloudAgents/docs/plans/sonar/SNR-10-e2e-instituciones-y-filtro-organizacion.md
```
