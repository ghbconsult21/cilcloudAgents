🏠 [**Inicio**](../../../README.md) · 🏗️ [**Arquitectura**](../../00-arquitectura-general.md) · 🗄️ [**Base de Datos**](../../01-base-de-datos/README.md) · 🔌 [**Contratos API**](../../02-contratos-api/README.md) · 📦 [**Proyectos**](../../04-proyectos/README.md) · 📐 [**ADRs**](../../05-decisiones-adr/README.md) · 📋 [**Planes**](../README.md) · 🛡️ [**SonarQube**](./README.md)

# 🛠️ SNR-24 — Catálogo RR.HH. — ColegioProfesionalRepository

<span style="background:#047857;color:#fff;padding:2px 8px;border-radius:10px;font-size:0.78em;font-weight:700">Backend · .NET 8</span> <span style="background:#b45309;color:#fff;padding:2px 8px;border-radius:10px;font-size:0.78em;font-weight:700">MAJOR</span> <span style="background:#1e40af;color:#fff;padding:2px 8px;border-radius:10px;font-size:0.78em;font-weight:700">4 Issues (4 BE / 0 FE)</span> <span style="background:#0f766e;color:#fff;padding:2px 8px;border-radius:10px;font-size:0.78em;font-weight:700">P2 · Alta (Bug)</span>

## 1. 🎯 Funcionalidad Impactada y Alcance

| Atributo | Detalle |
| :--- | :--- |
| **Dominio** | **Catálogos Maestros RR.HH.** |
| **Funcionalidad a Validar** | Filtro y autocompletado de Colegios Profesionales. |
| **Criterio de Agrupación** | Agrupa los 4 issues exclusivos de `ColegioProfesionalRepository.cs`. |
| **Resumen de Hallazgos** | **4 issues** (1 Bug · 3 Smell) |

### Archivos Involucrados
- 🛡️ **Backend:** [`CicloudBE/Repository/ColegioProfesionalRepository.cs`](../../../../CicloudBE/Repository/ColegioProfesionalRepository.cs)

---

## 2. 📋 Inventario Exacto de Issues SonarQube (4)

| # | Capa | Severidad / Tipo | Regla | Archivo y Línea | Mensaje SonarQube | Issue Key |
| :-: | :-: | :--- | :--- | :--- | :--- | :--- |
| 1 | **BE** | `MAJOR` · `BUG` | `csharpsquid:S1764` | [`ColegioProfesionalRepository.cs:41`](../../../../CicloudBE/Repository/ColegioProfesionalRepository.cs#L41) | Correct one of the identical expressions on both sides of operator '=='. | `46320f79-f06…` |
| 2 | **BE** | `MAJOR` · `CODE_SMELL` | `external_roslyn:CS8602` | [`ColegioProfesionalRepository.cs:47`](../../../../CicloudBE/Repository/ColegioProfesionalRepository.cs#L47) | Desreferencia de una referencia posiblemente NULL. | `91b87e70-faf…` |
| 3 | **BE** | `INFO` · `CODE_SMELL` | `external_roslyn:CA1862` | [`ColegioProfesionalRepository.cs:54`](../../../../CicloudBE/Repository/ColegioProfesionalRepository.cs#L54) | Prefiera la sobrecarga de método de comparación de cadenas de "string.Contains(string)" que toma un valor de enumeración "StringComp... | `84d9730c-dba…` |
| 4 | **BE** | `INFO` · `CODE_SMELL` | `external_roslyn:CA1862` | [`ColegioProfesionalRepository.cs:57`](../../../../CicloudBE/Repository/ColegioProfesionalRepository.cs#L57) | Prefiera la sobrecarga de método de comparación de cadenas de "string.Contains(string)" que toma un valor de enumeración "StringComp... | `be3312ba-41a…` |

---

## 3. 🔧 Plan de Corrección Paso a Paso

> [!IMPORTANT]
> Antes de editar, respeta las reglas locales del repositorio modificado ([`CicloudBE/AGENTS.md`](../../../../CicloudBE/AGENTS.md) y/o [`CIcloudFEAngular/AGENTS.md`](../../../../CIcloudFEAngular/AGENTS.md)): cero entidades `DbModel` expuestas en HTTP, cabecera `Institucion` intacta, textos nuevos en español y soporte modo claro/oscuro (`.app-dark`).

1. En `L41` (`S1764`): cambiar `.Where(x => x.Id == x.Id)` por `.AsQueryable()`.
2. En `L47` (`CS8602`): proteger desreferencia nula.
3. En `L54, L57` (`CA1862`): limpiar `.ToLower()` en `IQueryable`.

---

## 4. ✅ Validación Funcional, Escáner y Cierre del Plan

### 4.1 Compilación Rápida
```bash
dotnet build /home/flehuar/Proyectos/CICLOUD/CicloudBE/CicloudBE.sln --no-restore -v minimal --nologo
```

### 4.2 Prueba Funcional de Regresión
- [ ] Verificar combo de Colegio Profesional en ficha de Empleado.

### 4.3 Verificación en SonarQube (`total == 0`)
```bash
bash /home/flehuar/Proyectos/CICLOUD/CicloudBE/.sonar/sonar.sh
source /home/flehuar/Proyectos/CICLOUD/CicloudBE/.sonar/.sonar.env
curl -sS -H "Authorization: Bearer $SONAR_TOKEN" "http://localhost:9000/api/issues/search?componentKeys=Cicloud_BE:Repository/ColegioProfesionalRepository.cs&resolved=false" | jq '.total'
```

### 4.4 Eliminación del Plan Completado
Una vez comprobada la funcionalidad y que el contador de SonarQube devuelve `0` para estos archivos, elimina este plan:
```bash
rm /home/flehuar/Proyectos/CICLOUD/cilcloudAgents/docs/plans/sonar/SNR-24-be-catalogo-colegio-profesional.md
```
