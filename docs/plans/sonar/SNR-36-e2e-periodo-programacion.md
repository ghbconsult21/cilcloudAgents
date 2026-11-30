🏠 [**Inicio**](../../../README.md) · 🏗️ [**Arquitectura**](../../00-arquitectura-general.md) · 🗄️ [**Base de Datos**](../../01-base-de-datos/README.md) · 🔌 [**Contratos API**](../../02-contratos-api/README.md) · 📦 [**Proyectos**](../../04-proyectos/README.md) · 📐 [**ADRs**](../../05-decisiones-adr/README.md) · 📋 [**Planes**](../README.md) · 🛡️ [**SonarQube**](./README.md)

# 🛠️ SNR-36 — Gestión de Períodos de Programación (BE + FE)

<span style="background:#6d28d9;color:#fff;padding:2px 8px;border-radius:10px;font-size:0.78em;font-weight:700">E2E · BE ↔ FE</span> <span style="background:#b45309;color:#fff;padding:2px 8px;border-radius:10px;font-size:0.78em;font-weight:700">MAJOR</span> <span style="background:#1e40af;color:#fff;padding:2px 8px;border-radius:10px;font-size:0.78em;font-weight:700">9 Issues (3 BE / 6 FE)</span> <span style="background:#0f766e;color:#fff;padding:2px 8px;border-radius:10px;font-size:0.78em;font-weight:700">P2 · Alta (2 Bugs: S1656 + S1764)</span>

## 1. 🎯 Funcionalidad Impactada y Alcance

| Atributo | Detalle |
| :--- | :--- |
| **Dominio** | **Horarios y Programación** |
| **Funcionalidad a Validar** | Apertura, cierre, filtrado y detalle de Períodos de Programación (`PeriodoProgramacion*` ↔ `periodo-programacion-detalle`). |
| **Criterio de Agrupación** | Une el Bug de auto-asignación `S1656` en `PeriodoProgramacionBussnies.cs:86` y `S1764` en `PeriodoProgramacionRepository.cs:81` con el modal/tabla de detalle en Angular. |
| **Resumen de Hallazgos** | **9 issues** (8 Bug · 1 Smell) |

### Archivos Involucrados
- 🛡️ **Backend:** [`CicloudBE/Bussnies/PeriodoProgramacionB/PeriodoProgramacionBussnies.cs`](../../../../CicloudBE/Bussnies/PeriodoProgramacionB/PeriodoProgramacionBussnies.cs)
- 🛡️ **Backend:** [`CicloudBE/Repository/PeriodoProgramacionRepo/PeriodoProgramacionRepository.cs`](../../../../CicloudBE/Repository/PeriodoProgramacionRepo/PeriodoProgramacionRepository.cs)
- 🛡️ **Backend:** [`CicloudBE/Repository/PeriodoProgramacionRepo/PeriodoProgramacionEstadoRepository.cs`](../../../../CicloudBE/Repository/PeriodoProgramacionRepo/PeriodoProgramacionEstadoRepository.cs)
- 💻 **Frontend:** [`CIcloudFEAngular/src/app/pages/shared/components/periodo-programacion/periodo-programacion-detalle/periodo-programacion-detalle.component.html`](../../../../CIcloudFEAngular/src/app/pages/shared/components/periodo-programacion/periodo-programacion-detalle/periodo-programacion-detalle.component.html)

---

## 2. 📋 Inventario Exacto de Issues SonarQube (9)

| # | Capa | Severidad / Tipo | Regla | Archivo y Línea | Mensaje SonarQube | Issue Key |
| :-: | :-: | :--- | :--- | :--- | :--- | :--- |
| 1 | **BE** | `MAJOR` · `BUG` | `csharpsquid:S1656` | [`PeriodoProgramacionBussnies.cs:86`](../../../../CicloudBE/Bussnies/PeriodoProgramacionB/PeriodoProgramacionBussnies.cs#L86) | Remove or correct this useless self-assignment. | `94d9787d-818…` |
| 2 | **BE** | `MAJOR` · `BUG` | `csharpsquid:S1764` | [`PeriodoProgramacionRepository.cs:81`](../../../../CicloudBE/Repository/PeriodoProgramacionRepo/PeriodoProgramacionRepository.cs#L81) | Correct one of the identical expressions on both sides of operator '=='. | `7aa86066-e98…` |
| 3 | **BE** | `INFO` · `CODE_SMELL` | `external_roslyn:CA1862` | [`PeriodoProgramacionEstadoRepository.cs:20`](../../../../CicloudBE/Repository/PeriodoProgramacionRepo/PeriodoProgramacionEstadoRepository.cs#L20) | Prefiera la sobrecarga de método de comparación de cadenas de "string.Contains(string)" que toma un valor de enumeración "StringComp... | `48184abf-698…` |
| 4 | **FE** | `MAJOR` · `BUG` | `Web:TableHeaderHasIdOrScopeCheck` | [`periodo-programacion-detalle.component.html:54`](../../../../CIcloudFEAngular/src/app/pages/shared/components/periodo-programacion/periodo-programacion-detalle/periodo-programacion-detalle.component.html#L54) | Add either an 'id' or a 'scope' attribute to this <th> tag. | `c0c0c009-412…` |
| 5 | **FE** | `MAJOR` · `BUG` | `Web:TableHeaderHasIdOrScopeCheck` | [`periodo-programacion-detalle.component.html:55`](../../../../CIcloudFEAngular/src/app/pages/shared/components/periodo-programacion/periodo-programacion-detalle/periodo-programacion-detalle.component.html#L55) | Add either an 'id' or a 'scope' attribute to this <th> tag. | `c942d85d-881…` |
| 6 | **FE** | `MAJOR` · `BUG` | `Web:TableHeaderHasIdOrScopeCheck` | [`periodo-programacion-detalle.component.html:56`](../../../../CIcloudFEAngular/src/app/pages/shared/components/periodo-programacion/periodo-programacion-detalle/periodo-programacion-detalle.component.html#L56) | Add either an 'id' or a 'scope' attribute to this <th> tag. | `503d657b-435…` |
| 7 | **FE** | `MAJOR` · `BUG` | `Web:TableHeaderHasIdOrScopeCheck` | [`periodo-programacion-detalle.component.html:57`](../../../../CIcloudFEAngular/src/app/pages/shared/components/periodo-programacion/periodo-programacion-detalle/periodo-programacion-detalle.component.html#L57) | Add either an 'id' or a 'scope' attribute to this <th> tag. | `21079b5a-c70…` |
| 8 | **FE** | `MAJOR` · `BUG` | `Web:TableHeaderHasIdOrScopeCheck` | [`periodo-programacion-detalle.component.html:58`](../../../../CIcloudFEAngular/src/app/pages/shared/components/periodo-programacion/periodo-programacion-detalle/periodo-programacion-detalle.component.html#L58) | Add either an 'id' or a 'scope' attribute to this <th> tag. | `ad02c617-322…` |
| 9 | **FE** | `MAJOR` · `BUG` | `Web:TableHeaderHasIdOrScopeCheck` | [`periodo-programacion-detalle.component.html:59`](../../../../CIcloudFEAngular/src/app/pages/shared/components/periodo-programacion/periodo-programacion-detalle/periodo-programacion-detalle.component.html#L59) | Add either an 'id' or a 'scope' attribute to this <th> tag. | `6cecd3f3-10c…` |

---

## 3. 🔧 Plan de Corrección Paso a Paso

> [!IMPORTANT]
> Antes de editar, respeta las reglas locales del repositorio modificado ([`CicloudBE/AGENTS.md`](../../../../CicloudBE/AGENTS.md) y/o [`CIcloudFEAngular/AGENTS.md`](../../../../CIcloudFEAngular/AGENTS.md)): cero entidades `DbModel` expuestas en HTTP, cabecera `Institucion` intacta, textos nuevos en español y soporte modo claro/oscuro (`.app-dark`).

1. **`PeriodoProgramacionBussnies.cs:86` (`BUG S1656`):** revisar la línea con auto-asignación (`x = x`) y corregirla asignando la propiedad proveniente del `request` (o eliminarla si ya fue mapeada por AutoMapper).
2. **`PeriodoProgramacionRepository.cs:81` (`BUG S1764`):** reemplazar `.Where(x => x.Id == x.Id)` por `.AsQueryable()`. Limpiar `CA1862` en `PeriodoProgramacionEstadoRepository.cs:20`.
3. **`periodo-programacion-detalle.component.html`:** añadir `scope="col"` en los 6 `<th>` (`L54–59`).

---

## 4. ✅ Validación Funcional, Escáner y Cierre del Plan

### 4.1 Compilación Rápida
```bash
dotnet build /home/flehuar/Proyectos/CICLOUD/CicloudBE/CicloudBE.sln --no-restore -v minimal --nologo
npm --prefix /home/flehuar/Proyectos/CICLOUD/CIcloudFEAngular run build
```

### 4.2 Prueba Funcional de Regresión
- [ ] Crear/editar un Período de Programación, consultar su detalle por área/establecimiento y verificar que todos los campos editados persistan correctamente.

### 4.3 Verificación en SonarQube (`total == 0`)
```bash
bash /home/flehuar/Proyectos/CICLOUD/CicloudBE/.sonar/sonar.sh
source /home/flehuar/Proyectos/CICLOUD/CicloudBE/.sonar/.sonar.env
curl -sS -H "Authorization: Bearer $SONAR_TOKEN" "http://localhost:9000/api/issues/search?componentKeys=Cicloud_BE:Bussnies/PeriodoProgramacionB/PeriodoProgramacionBussnies.cs,Cicloud_BE:Repository/PeriodoProgramacionRepo/PeriodoProgramacionRepository.cs,Cicloud_BE:Repository/PeriodoProgramacionRepo/PeriodoProgramacionEstadoRepository.cs&resolved=false" | jq '.total'
bash /home/flehuar/Proyectos/CICLOUD/CIcloudFEAngular/.sonar/sonar.sh
source /home/flehuar/Proyectos/CICLOUD/CIcloudFEAngular/.sonar/.sonar.env
curl -sS -H "Authorization: Bearer $SONAR_TOKEN" "http://localhost:9000/api/issues/search?componentKeys=Cicloud_Angular:src/app/pages/shared/components/periodo-programacion/periodo-programacion-detalle/periodo-programacion-detalle.component.html&resolved=false" | jq '.total'
```

### 4.4 Eliminación del Plan Completado
Una vez comprobada la funcionalidad y que el contador de SonarQube devuelve `0` para estos archivos, elimina este plan:
```bash
rm /home/flehuar/Proyectos/CICLOUD/cilcloudAgents/docs/plans/sonar/SNR-36-e2e-periodo-programacion.md
```
