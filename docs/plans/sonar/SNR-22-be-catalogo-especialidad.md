🏠 [**Inicio**](../../../README.md) · 🏗️ [**Arquitectura**](../../00-arquitectura-general.md) · 🗄️ [**Base de Datos**](../../01-base-de-datos/README.md) · 🔌 [**Contratos API**](../../02-contratos-api/README.md) · 📦 [**Proyectos**](../../04-proyectos/README.md) · 📐 [**ADRs**](../../05-decisiones-adr/README.md) · 📋 [**Planes**](../README.md) · 🛡️ [**SonarQube**](./README.md)

# 🛠️ SNR-22 — Catálogo RR.HH. — EspecialidadRepository

<span style="background:#047857;color:#fff;padding:2px 8px;border-radius:10px;font-size:0.78em;font-weight:700">Backend · .NET 8</span> <span style="background:#b45309;color:#fff;padding:2px 8px;border-radius:10px;font-size:0.78em;font-weight:700">MAJOR</span> <span style="background:#1e40af;color:#fff;padding:2px 8px;border-radius:10px;font-size:0.78em;font-weight:700">4 Issues (4 BE / 0 FE)</span> <span style="background:#0f766e;color:#fff;padding:2px 8px;border-radius:10px;font-size:0.78em;font-weight:700">P2 · Alta (Bug)</span>

## 1. 🎯 Funcionalidad Impactada y Alcance

| Atributo | Detalle |
| :--- | :--- |
| **Dominio** | **Catálogos Maestros RR.HH.** |
| **Funcionalidad a Validar** | Filtro y autocompletado de Especialidades profesionales en contratos/empleados. |
| **Criterio de Agrupación** | Agrupa los 4 issues exclusivos de `EspecialidadRepository.cs`. |
| **Resumen de Hallazgos** | **4 issues** (1 Bug · 3 Smell) |

### Archivos Involucrados
- 🛡️ **Backend:** [`CicloudBE/Repository/EspecialidadRepository.cs`](../../../../CicloudBE/Repository/EspecialidadRepository.cs)

---

## 2. 📋 Inventario Exacto de Issues SonarQube (4)

| # | Capa | Severidad / Tipo | Regla | Archivo y Línea | Mensaje SonarQube | Issue Key |
| :-: | :-: | :--- | :--- | :--- | :--- | :--- |
| 1 | **BE** | `MAJOR` · `BUG` | `csharpsquid:S1764` | [`EspecialidadRepository.cs:35`](../../../../CicloudBE/Repository/EspecialidadRepository.cs#L35) | Correct one of the identical expressions on both sides of operator '=='. | `fd20a2ae-00d…` |
| 2 | **BE** | `MAJOR` · `CODE_SMELL` | `external_roslyn:CS8602` | [`EspecialidadRepository.cs:41`](../../../../CicloudBE/Repository/EspecialidadRepository.cs#L41) | Desreferencia de una referencia posiblemente NULL. | `db8b961d-520…` |
| 3 | **BE** | `INFO` · `CODE_SMELL` | `external_roslyn:CA1862` | [`EspecialidadRepository.cs:48`](../../../../CicloudBE/Repository/EspecialidadRepository.cs#L48) | Prefiera la sobrecarga de método de comparación de cadenas de "string.Contains(string)" que toma un valor de enumeración "StringComp... | `eb4b75c8-66e…` |
| 4 | **BE** | `INFO` · `CODE_SMELL` | `external_roslyn:CA1862` | [`EspecialidadRepository.cs:51`](../../../../CicloudBE/Repository/EspecialidadRepository.cs#L51) | Prefiera la sobrecarga de método de comparación de cadenas de "string.Contains(string)" que toma un valor de enumeración "StringComp... | `9d3e5dbc-516…` |

---

## 3. 🔧 Plan de Corrección Paso a Paso

> [!IMPORTANT]
> Antes de editar, respeta las reglas locales del repositorio modificado ([`CicloudBE/AGENTS.md`](../../../../CicloudBE/AGENTS.md) y/o [`CIcloudFEAngular/AGENTS.md`](../../../../CIcloudFEAngular/AGENTS.md)): cero entidades `DbModel` expuestas en HTTP, cabecera `Institucion` intacta, textos nuevos en español y soporte modo claro/oscuro (`.app-dark`).

1. En `L35` (`S1764`): cambiar `.Where(x => x.Id == x.Id)` por `.AsQueryable()`.
2. En `L41` (`CS8602`): validar nulabilidad antes de desreferenciar el filtro.
3. En `L48, L51` (`CA1862`): limpiar `.ToLower()` en `IQueryable`.

---

## 4. ✅ Validación Funcional, Escáner y Cierre del Plan

### 4.1 Compilación Rápida
```bash
dotnet build /home/flehuar/Proyectos/CICLOUD/CicloudBE/CicloudBE.sln --no-restore -v minimal --nologo
```

### 4.2 Prueba Funcional de Regresión
- [ ] Verificar carga del combo Especialidad en el formulario de Contrato de Empleado.

### 4.3 Verificación en SonarQube (`total == 0`)
```bash
bash /home/flehuar/Proyectos/CICLOUD/CicloudBE/.sonar/sonar.sh
source /home/flehuar/Proyectos/CICLOUD/CicloudBE/.sonar/.sonar.env
curl -sS -H "Authorization: Bearer $SONAR_TOKEN" "http://localhost:9000/api/issues/search?componentKeys=Cicloud_BE:Repository/EspecialidadRepository.cs&resolved=false" | jq '.total'
```

### 4.4 Eliminación del Plan Completado
Una vez comprobada la funcionalidad y que el contador de SonarQube devuelve `0` para estos archivos, elimina este plan:
```bash
rm /home/flehuar/Proyectos/CICLOUD/cilcloudAgents/docs/plans/sonar/SNR-22-be-catalogo-especialidad.md
```
