🏠 [**Inicio**](../../../README.md) · 🏗️ [**Arquitectura**](../../00-arquitectura-general.md) · 🗄️ [**Base de Datos**](../../01-base-de-datos/README.md) · 🔌 [**Contratos API**](../../02-contratos-api/README.md) · 📦 [**Proyectos**](../../04-proyectos/README.md) · 📐 [**ADRs**](../../05-decisiones-adr/README.md) · 📋 [**Planes**](../README.md) · 🛡️ [**SonarQube**](./README.md)

# 🛠️ SNR-41 — Mantenimiento de Conceptos de Asistencia (BE + FE)

<span style="background:#6d28d9;color:#fff;padding:2px 8px;border-radius:10px;font-size:0.78em;font-weight:700">E2E · BE ↔ FE</span> <span style="background:#b45309;color:#fff;padding:2px 8px;border-radius:10px;font-size:0.78em;font-weight:700">MAJOR</span> <span style="background:#1e40af;color:#fff;padding:2px 8px;border-radius:10px;font-size:0.78em;font-weight:700">10 Issues (1 BE / 9 FE)</span> <span style="background:#0f766e;color:#fff;padding:2px 8px;border-radius:10px;font-size:0.78em;font-weight:700">P2 · Alta (Bug)</span>

## 1. 🎯 Funcionalidad Impactada y Alcance

| Atributo | Detalle |
| :--- | :--- |
| **Dominio** | **Asistencia y Conceptos** |
| **Funcionalidad a Validar** | Catálogo y formulario de Conceptos de Asistencia (`ConceptoAsistenciaRepository` ↔ `mant-concepto-edit`). |
| **Criterio de Agrupación** | Une el Bug `S1764` de `ConceptoAsistenciaRepository.cs` con los 9 inputs de `mant-concepto-edit.component.html`. |
| **Resumen de Hallazgos** | **10 issues** (10 Bug) |

### Archivos Involucrados
- 🛡️ **Backend:** [`CicloudBE/Repository/ConceptoAsistenciaRepository.cs`](../../../../CicloudBE/Repository/ConceptoAsistenciaRepository.cs)
- 💻 **Frontend:** [`CIcloudFEAngular/src/app/pages/dashboard/mant/mant-concepto-asistencia/mant-concepto-edit/mant-concepto-edit.component.html`](../../../../CIcloudFEAngular/src/app/pages/dashboard/mant/mant-concepto-asistencia/mant-concepto-edit/mant-concepto-edit.component.html)

---

## 2. 📋 Inventario Exacto de Issues SonarQube (10)

| # | Capa | Severidad / Tipo | Regla | Archivo y Línea | Mensaje SonarQube | Issue Key |
| :-: | :-: | :--- | :--- | :--- | :--- | :--- |
| 1 | **BE** | `MAJOR` · `BUG` | `csharpsquid:S1764` | [`ConceptoAsistenciaRepository.cs:35`](../../../../CicloudBE/Repository/ConceptoAsistenciaRepository.cs#L35) | Correct one of the identical expressions on both sides of operator '=='. | `68da5474-239…` |
| 2 | **FE** | `MAJOR` · `BUG` | `Web:InputWithoutLabelCheck` | [`mant-concepto-edit.component.html:9`](../../../../CIcloudFEAngular/src/app/pages/dashboard/mant/mant-concepto-asistencia/mant-concepto-edit/mant-concepto-edit.component.html#L9) | Add an "id" attribute to this input field and associate it with a label. | `c141b6ba-c9e…` |
| 3 | **FE** | `MAJOR` · `BUG` | `Web:InputWithoutLabelCheck` | [`mant-concepto-edit.component.html:17`](../../../../CIcloudFEAngular/src/app/pages/dashboard/mant/mant-concepto-asistencia/mant-concepto-edit/mant-concepto-edit.component.html#L17) | Add an "id" attribute to this input field and associate it with a label. | `b9e2f84a-13b…` |
| 4 | **FE** | `MAJOR` · `BUG` | `Web:InputWithoutLabelCheck` | [`mant-concepto-edit.component.html:41`](../../../../CIcloudFEAngular/src/app/pages/dashboard/mant/mant-concepto-asistencia/mant-concepto-edit/mant-concepto-edit.component.html#L41) | Add an "id" attribute to this input field and associate it with a label. | `aeba4cb5-ea7…` |
| 5 | **FE** | `MAJOR` · `BUG` | `Web:InputWithoutLabelCheck` | [`mant-concepto-edit.component.html:64`](../../../../CIcloudFEAngular/src/app/pages/dashboard/mant/mant-concepto-asistencia/mant-concepto-edit/mant-concepto-edit.component.html#L64) | Add an "id" attribute to this input field and associate it with a label. | `a9facac3-c0e…` |
| 6 | **FE** | `MAJOR` · `BUG` | `Web:InputWithoutLabelCheck` | [`mant-concepto-edit.component.html:72`](../../../../CIcloudFEAngular/src/app/pages/dashboard/mant/mant-concepto-asistencia/mant-concepto-edit/mant-concepto-edit.component.html#L72) | Add an "id" attribute to this input field and associate it with a label. | `3c4ba06b-b33…` |
| 7 | **FE** | `MAJOR` · `BUG` | `Web:InputWithoutLabelCheck` | [`mant-concepto-edit.component.html:79`](../../../../CIcloudFEAngular/src/app/pages/dashboard/mant/mant-concepto-asistencia/mant-concepto-edit/mant-concepto-edit.component.html#L79) | Add an "id" attribute to this input field and associate it with a label. | `d9af5f01-bf1…` |
| 8 | **FE** | `MAJOR` · `BUG` | `Web:InputWithoutLabelCheck` | [`mant-concepto-edit.component.html:87`](../../../../CIcloudFEAngular/src/app/pages/dashboard/mant/mant-concepto-asistencia/mant-concepto-edit/mant-concepto-edit.component.html#L87) | Add an "id" attribute to this input field and associate it with a label. | `af3bdf64-929…` |
| 9 | **FE** | `MAJOR` · `BUG` | `Web:InputWithoutLabelCheck` | [`mant-concepto-edit.component.html:94`](../../../../CIcloudFEAngular/src/app/pages/dashboard/mant/mant-concepto-asistencia/mant-concepto-edit/mant-concepto-edit.component.html#L94) | Add an "id" attribute to this input field and associate it with a label. | `e2137e42-450…` |
| 10 | **FE** | `MAJOR` · `BUG` | `Web:InputWithoutLabelCheck` | [`mant-concepto-edit.component.html:101`](../../../../CIcloudFEAngular/src/app/pages/dashboard/mant/mant-concepto-asistencia/mant-concepto-edit/mant-concepto-edit.component.html#L101) | Add an "id" attribute to this input field and associate it with a label. | `759a933f-79c…` |

---

## 3. 🔧 Plan de Corrección Paso a Paso

> [!IMPORTANT]
> Antes de editar, respeta las reglas locales del repositorio modificado ([`CicloudBE/AGENTS.md`](../../../../CicloudBE/AGENTS.md) y/o [`CIcloudFEAngular/AGENTS.md`](../../../../CIcloudFEAngular/AGENTS.md)): cero entidades `DbModel` expuestas en HTTP, cabecera `Institucion` intacta, textos nuevos en español y soporte modo claro/oscuro (`.app-dark`).

1. **`ConceptoAsistenciaRepository.cs:35` (`S1764`):** reemplazar `.Where(x => x.Id == x.Id)` por `.AsQueryable()`.
2. **`mant-concepto-edit.component.html`:** añadir atributo `id` en los 9 `<input>` (`L9, 17, 41, 64, 72, 79, 87, 94, 101`) coincidiendo con el `for` de sus `<label>`.

---

## 4. ✅ Validación Funcional, Escáner y Cierre del Plan

### 4.1 Compilación Rápida
```bash
dotnet build /home/flehuar/Proyectos/CICLOUD/CicloudBE/CicloudBE.sln --no-restore -v minimal --nologo
npm --prefix /home/flehuar/Proyectos/CICLOUD/CIcloudFEAngular run build
```

### 4.2 Prueba Funcional de Regresión
- [ ] Abrir **Mantenimiento ➔ Conceptos de Asistencia**, filtrar y abrir el modal Nuevo/Editar Concepto.

### 4.3 Verificación en SonarQube (`total == 0`)
```bash
bash /home/flehuar/Proyectos/CICLOUD/CicloudBE/.sonar/sonar.sh
source /home/flehuar/Proyectos/CICLOUD/CicloudBE/.sonar/.sonar.env
curl -sS -H "Authorization: Bearer $SONAR_TOKEN" "http://localhost:9000/api/issues/search?componentKeys=Cicloud_BE:Repository/ConceptoAsistenciaRepository.cs&resolved=false" | jq '.total'
bash /home/flehuar/Proyectos/CICLOUD/CIcloudFEAngular/.sonar/sonar.sh
source /home/flehuar/Proyectos/CICLOUD/CIcloudFEAngular/.sonar/.sonar.env
curl -sS -H "Authorization: Bearer $SONAR_TOKEN" "http://localhost:9000/api/issues/search?componentKeys=Cicloud_Angular:src/app/pages/dashboard/mant/mant-concepto-asistencia/mant-concepto-edit/mant-concepto-edit.component.html&resolved=false" | jq '.total'
```

### 4.4 Eliminación del Plan Completado
Una vez comprobada la funcionalidad y que el contador de SonarQube devuelve `0` para estos archivos, elimina este plan:
```bash
rm /home/flehuar/Proyectos/CICLOUD/cilcloudAgents/docs/plans/sonar/SNR-41-e2e-concepto-asistencia.md
```
