🏠 [**Inicio**](../../../README.md) · 🏗️ [**Arquitectura**](../../00-arquitectura-general.md) · 🗄️ [**Base de Datos**](../../01-base-de-datos/README.md) · 🔌 [**Contratos API**](../../02-contratos-api/README.md) · 📦 [**Proyectos**](../../04-proyectos/README.md) · 📐 [**ADRs**](../../05-decisiones-adr/README.md) · 📋 [**Planes**](../README.md) · 🛡️ [**SonarQube**](./README.md)

# 🛠️ SNR-30 — Namespace en Entidad DbModel MotivoCese (+ Sync MapearDatabase) y MotivoCeseRepository

<span style="background:#047857;color:#fff;padding:2px 8px;border-radius:10px;font-size:0.78em;font-weight:700">Backend · .NET 8</span> <span style="background:#b45309;color:#fff;padding:2px 8px;border-radius:10px;font-size:0.78em;font-weight:700">MAJOR</span> <span style="background:#1e40af;color:#fff;padding:2px 8px;border-radius:10px;font-size:0.78em;font-weight:700">4 Issues (4 BE / 0 FE)</span> <span style="background:#0f766e;color:#fff;padding:2px 8px;border-radius:10px;font-size:0.78em;font-weight:700">P2 · Alta (Bug + DbModel)</span>

## 1. 🎯 Funcionalidad Impactada y Alcance

| Atributo | Detalle |
| :--- | :--- |
| **Dominio** | **Catálogos Maestros RR.HH. y Base de Datos** |
| **Funcionalidad a Validar** | Entidad EF Core `MotivoCese` en `_CicloudContext` y catálogo de Motivos de Cese de contrato. |
| **Criterio de Agrupación** | Agrupa obligatoriamente la entidad `DbModel/CICLOUD/MotivoCese.cs` (`S3903` + `CA1050`) con su repositorio `MotivoCeseRepository.cs` y su gemelo en `CIcloudMapearDatabase` según tu decisión #2. |
| **Resumen de Hallazgos** | **4 issues** (1 Bug · 3 Smell) |

### Archivos Involucrados
- 🛡️ **Backend:** [`CicloudBE/DbModel/CICLOUD/MotivoCese.cs`](../../../../CicloudBE/DbModel/CICLOUD/MotivoCese.cs)
- 🛡️ **Backend:** [`CicloudBE/Repository/MotivoCeseRepository.cs`](../../../../CicloudBE/Repository/MotivoCeseRepository.cs)
- 🔧 **Scaffold BD:** [`CIcloudMapearDatabase/MapearBaseDatos/CICLOUD/MotivoCese.cs`](../../../../CIcloudMapearDatabase/MapearBaseDatos/CICLOUD/MotivoCese.cs)

---

## 2. 📋 Inventario Exacto de Issues SonarQube (4)

| # | Capa | Severidad / Tipo | Regla | Archivo y Línea | Mensaje SonarQube | Issue Key |
| :-: | :-: | :--- | :--- | :--- | :--- | :--- |
| 1 | **BE** | `MAJOR` · `BUG` | `csharpsquid:S3903` | [`MotivoCese.cs:7`](../../../../CicloudBE/DbModel/CICLOUD/MotivoCese.cs#L7) | Move 'MotivoCese' into a named namespace. | `ed7f81bd-a4c…` |
| 2 | **BE** | `INFO` · `CODE_SMELL` | `external_roslyn:CA1050` | [`MotivoCese.cs:7`](../../../../CicloudBE/DbModel/CICLOUD/MotivoCese.cs#L7) | Declarar tipos en espacios de nombres | `13b77936-0fc…` |
| 3 | **BE** | `INFO` · `CODE_SMELL` | `external_roslyn:CA1862` | [`MotivoCeseRepository.cs:60`](../../../../CicloudBE/Repository/MotivoCeseRepository.cs#L60) | Prefiera la sobrecarga de método de comparación de cadenas de "string.Contains(string)" que toma un valor de enumeración "StringComp... | `706cc653-02c…` |
| 4 | **BE** | `INFO` · `CODE_SMELL` | `external_roslyn:CA1862` | [`MotivoCeseRepository.cs:64`](../../../../CicloudBE/Repository/MotivoCeseRepository.cs#L64) | Prefiera la sobrecarga de método de comparación de cadenas de "string.Contains(string)" que toma un valor de enumeración "StringComp... | `70408832-e3f…` |

---

## 3. 🔧 Plan de Corrección Paso a Paso

> [!IMPORTANT]
> Antes de editar, respeta las reglas locales del repositorio modificado ([`CicloudBE/AGENTS.md`](../../../../CicloudBE/AGENTS.md) y/o [`CIcloudFEAngular/AGENTS.md`](../../../../CIcloudFEAngular/AGENTS.md)): cero entidades `DbModel` expuestas en HTTP, cabecera `Institucion` intacta, textos nuevos en español y soporte modo claro/oscuro (`.app-dark`).

1. **Decisión #2 aprobada (`DbModel` + `CIcloudMapearDatabase`):** envolver la clase `MotivoCese` dentro de `namespace DbModel.CICLOUD { ... }` en `CicloudBE/DbModel/CICLOUD/MotivoCese.cs` **y aplicar el mismo cambio** en `CIcloudMapearDatabase/MapearBaseDatos/CICLOUD/MotivoCese.cs` para que futuros scaffolds no reintroduzcan el tipo en el namespace global.
2. **Actualizar referencias:** revisar `_CicloudContext.cs`, `IMotivoCeseRepository`, `MotivoCeseRepository` y perfiles de AutoMapper para asegurar `using DbModel.CICLOUD;`.
3. **`MotivoCeseRepository.cs` (`L60`, `L64`):** limpiar `.ToLower()` en `IQueryable` (`CA1862`).

---

## 4. ✅ Validación Funcional, Escáner y Cierre del Plan

### 4.1 Compilación Rápida
```bash
dotnet build /home/flehuar/Proyectos/CICLOUD/CicloudBE/CicloudBE.sln --no-restore -v minimal --nologo
dotnet build /home/flehuar/Proyectos/CICLOUD/CIcloudMapearDatabase/MapearBaseDatos.sln --no-restore -v minimal --nologo
```

### 4.2 Prueba Funcional de Regresión
- [ ] Compilar tanto `CicloudBE/CicloudBE.sln` como `CIcloudMapearDatabase/MapearBaseDatos.sln` y probar el listado de Motivos de Cese al cesar/editar un contrato.

### 4.3 Verificación en SonarQube (`total == 0`)
```bash
bash /home/flehuar/Proyectos/CICLOUD/CicloudBE/.sonar/sonar.sh
source /home/flehuar/Proyectos/CICLOUD/CicloudBE/.sonar/.sonar.env
curl -sS -H "Authorization: Bearer $SONAR_TOKEN" "http://localhost:9000/api/issues/search?componentKeys=Cicloud_BE:DbModel/CICLOUD/MotivoCese.cs,Cicloud_BE:Repository/MotivoCeseRepository.cs&resolved=false" | jq '.total'
```

### 4.4 Eliminación del Plan Completado
Una vez comprobada la funcionalidad y que el contador de SonarQube devuelve `0` para estos archivos, elimina este plan:
```bash
rm /home/flehuar/Proyectos/CICLOUD/cilcloudAgents/docs/plans/sonar/SNR-30-be-dbmodel-motivo-cese.md
```
