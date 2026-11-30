🏠 [**Inicio**](../../../README.md) · 🏗️ [**Arquitectura**](../../00-arquitectura-general.md) · 🗄️ [**Base de Datos**](../../01-base-de-datos/README.md) · 🔌 [**Contratos API**](../../02-contratos-api/README.md) · 📦 [**Proyectos**](../../04-proyectos/README.md) · 📐 [**ADRs**](../../05-decisiones-adr/README.md) · 📋 [**Planes**](../README.md) · 🛡️ [**SonarQube**](./README.md)

# 🛠️ SNR-19 — Mantenimiento de Actividades Asistenciales/Administrativas (BE + FE)

<span style="background:#6d28d9;color:#fff;padding:2px 8px;border-radius:10px;font-size:0.78em;font-weight:700">E2E · BE ↔ FE</span> <span style="background:#b45309;color:#fff;padding:2px 8px;border-radius:10px;font-size:0.78em;font-weight:700">MAJOR</span> <span style="background:#1e40af;color:#fff;padding:2px 8px;border-radius:10px;font-size:0.78em;font-weight:700">10 Issues (6 BE / 4 FE)</span> <span style="background:#0f766e;color:#fff;padding:2px 8px;border-radius:10px;font-size:0.78em;font-weight:700">P2 · Media</span>

## 1. 🎯 Funcionalidad Impactada y Alcance

| Atributo | Detalle |
| :--- | :--- |
| **Dominio** | **Estructura Organizacional** |
| **Funcionalidad a Validar** | CRUD y filtrado de Actividades (`ActividadRepository` ↔ `mant-actividad`). |
| **Criterio de Agrupación** | Agrupa los 6 issues de `ActividadRepository.cs` con los 4 `<th>` de `mant-actividad.component.html`. |
| **Resumen de Hallazgos** | **10 issues** (4 Bug · 6 Smell) |

### Archivos Involucrados
- 🛡️ **Backend:** [`CicloudBE/Repository/ActividadRepo/ActividadRepository.cs`](../../../../CicloudBE/Repository/ActividadRepo/ActividadRepository.cs)
- 💻 **Frontend:** [`CIcloudFEAngular/src/app/pages/dashboard/mant/mant-actividad/mant-actividad.component.html`](../../../../CIcloudFEAngular/src/app/pages/dashboard/mant/mant-actividad/mant-actividad.component.html)

---

## 2. 📋 Inventario Exacto de Issues SonarQube (10)

| # | Capa | Severidad / Tipo | Regla | Archivo y Línea | Mensaje SonarQube | Issue Key |
| :-: | :-: | :--- | :--- | :--- | :--- | :--- |
| 1 | **BE** | `MAJOR` · `CODE_SMELL` | `external_roslyn:CS8602` | [`ActividadRepository.cs:54`](../../../../CicloudBE/Repository/ActividadRepo/ActividadRepository.cs#L54) | Desreferencia de una referencia posiblemente NULL. | `6236d347-b14…` |
| 2 | **BE** | `INFO` · `CODE_SMELL` | `external_roslyn:CA1862` | [`ActividadRepository.cs:32`](../../../../CicloudBE/Repository/ActividadRepo/ActividadRepository.cs#L32) | Prefiera la sobrecarga de método de comparación de cadenas de "string.Contains(string)" que toma un valor de enumeración "StringComp... | `f16abc67-37d…` |
| 3 | **BE** | `INFO` · `CODE_SMELL` | `external_roslyn:CA1862` | [`ActividadRepository.cs:32`](../../../../CicloudBE/Repository/ActividadRepo/ActividadRepository.cs#L32) | Prefiera la sobrecarga de método de comparación de cadenas de "string.Contains(string)" que toma un valor de enumeración "StringComp... | `f8bae70b-1e7…` |
| 4 | **BE** | `INFO` · `CODE_SMELL` | `external_roslyn:CA1860` | [`ActividadRepository.cs:47`](../../../../CicloudBE/Repository/ActividadRepo/ActividadRepository.cs#L47) | Es preferible comparar "Count" con 0 en lugar de usar "Any()", tanto por claridad como por rendimiento. | `21b28631-ad3…` |
| 5 | **BE** | `INFO` · `CODE_SMELL` | `external_roslyn:CA1862` | [`ActividadRepository.cs:62`](../../../../CicloudBE/Repository/ActividadRepo/ActividadRepository.cs#L62) | Prefiera la sobrecarga de método de comparación de cadenas de "string.Contains(string)" que toma un valor de enumeración "StringComp... | `7daf4699-5b7…` |
| 6 | **BE** | `INFO` · `CODE_SMELL` | `external_roslyn:CA1862` | [`ActividadRepository.cs:66`](../../../../CicloudBE/Repository/ActividadRepo/ActividadRepository.cs#L66) | Prefiera la sobrecarga de método de comparación de cadenas de "string.Contains(string)" que toma un valor de enumeración "StringComp... | `97f97476-486…` |
| 7 | **FE** | `MAJOR` · `BUG` | `Web:TableHeaderHasIdOrScopeCheck` | [`mant-actividad.component.html:40`](../../../../CIcloudFEAngular/src/app/pages/dashboard/mant/mant-actividad/mant-actividad.component.html#L40) | Add either an 'id' or a 'scope' attribute to this <th> tag. | `fdb094b4-5c1…` |
| 8 | **FE** | `MAJOR` · `BUG` | `Web:TableHeaderHasIdOrScopeCheck` | [`mant-actividad.component.html:41`](../../../../CIcloudFEAngular/src/app/pages/dashboard/mant/mant-actividad/mant-actividad.component.html#L41) | Add either an 'id' or a 'scope' attribute to this <th> tag. | `738f7c78-465…` |
| 9 | **FE** | `MAJOR` · `BUG` | `Web:TableHeaderHasIdOrScopeCheck` | [`mant-actividad.component.html:42`](../../../../CIcloudFEAngular/src/app/pages/dashboard/mant/mant-actividad/mant-actividad.component.html#L42) | Add either an 'id' or a 'scope' attribute to this <th> tag. | `8d21c0bb-608…` |
| 10 | **FE** | `MAJOR` · `BUG` | `Web:TableHeaderHasIdOrScopeCheck` | [`mant-actividad.component.html:43`](../../../../CIcloudFEAngular/src/app/pages/dashboard/mant/mant-actividad/mant-actividad.component.html#L43) | Add either an 'id' or a 'scope' attribute to this <th> tag. | `e9e6d84c-3d9…` |

---

## 3. 🔧 Plan de Corrección Paso a Paso

> [!IMPORTANT]
> Antes de editar, respeta las reglas locales del repositorio modificado ([`CicloudBE/AGENTS.md`](../../../../CicloudBE/AGENTS.md) y/o [`CIcloudFEAngular/AGENTS.md`](../../../../CIcloudFEAngular/AGENTS.md)): cero entidades `DbModel` expuestas en HTTP, cabecera `Institucion` intacta, textos nuevos en español y soporte modo claro/oscuro (`.app-dark`).

1. **`ActividadRepository.cs`:** proteger posible nulo en `L54` (`CS8602`), cambiar `.Any()` en memoria en `L47` por `.Count > 0` (`CA1860`) y limpiar `.ToLower()` en `IQueryable` (`CA1862` x4).
2. **`mant-actividad.component.html`:** añadir `scope="col"` en los 4 `<th>` (`L40–43`).

---

## 4. ✅ Validación Funcional, Escáner y Cierre del Plan

### 4.1 Compilación Rápida
```bash
dotnet build /home/flehuar/Proyectos/CICLOUD/CicloudBE/CicloudBE.sln --no-restore -v minimal --nologo
npm --prefix /home/flehuar/Proyectos/CICLOUD/CIcloudFEAngular run build
```

### 4.2 Prueba Funcional de Regresión
- [ ] Abrir **Mantenimiento ➔ Actividades**, buscar por texto y comprobar listado y edición.

### 4.3 Verificación en SonarQube (`total == 0`)
```bash
bash /home/flehuar/Proyectos/CICLOUD/CicloudBE/.sonar/sonar.sh
source /home/flehuar/Proyectos/CICLOUD/CicloudBE/.sonar/.sonar.env
curl -sS -H "Authorization: Bearer $SONAR_TOKEN" "http://localhost:9000/api/issues/search?componentKeys=Cicloud_BE:Repository/ActividadRepo/ActividadRepository.cs&resolved=false" | jq '.total'
bash /home/flehuar/Proyectos/CICLOUD/CIcloudFEAngular/.sonar/sonar.sh
source /home/flehuar/Proyectos/CICLOUD/CIcloudFEAngular/.sonar/.sonar.env
curl -sS -H "Authorization: Bearer $SONAR_TOKEN" "http://localhost:9000/api/issues/search?componentKeys=Cicloud_Angular:src/app/pages/dashboard/mant/mant-actividad/mant-actividad.component.html&resolved=false" | jq '.total'
```

### 4.4 Eliminación del Plan Completado
Una vez comprobada la funcionalidad y que el contador de SonarQube devuelve `0` para estos archivos, elimina este plan:
```bash
rm /home/flehuar/Proyectos/CICLOUD/cilcloudAgents/docs/plans/sonar/SNR-19-e2e-actividades.md
```
