🏠 [**Inicio**](../../../README.md) · 🏗️ [**Arquitectura**](../../00-arquitectura-general.md) · 🗄️ [**Base de Datos**](../../01-base-de-datos/README.md) · 🔌 [**Contratos API**](../../02-contratos-api/README.md) · 📦 [**Proyectos**](../../04-proyectos/README.md) · 📐 [**ADRs**](../../05-decisiones-adr/README.md) · 📋 [**Planes**](../README.md) · 🛡️ [**SonarQube**](./README.md)

# 🛠️ SNR-29 — Catálogo RR.HH. — ContratoEstadoRepository

<span style="background:#047857;color:#fff;padding:2px 8px;border-radius:10px;font-size:0.78em;font-weight:700">Backend · .NET 8</span> <span style="background:#374151;color:#fff;padding:2px 8px;border-radius:10px;font-size:0.78em;font-weight:700">INFO</span> <span style="background:#1e40af;color:#fff;padding:2px 8px;border-radius:10px;font-size:0.78em;font-weight:700">2 Issues (2 BE / 0 FE)</span> <span style="background:#0f766e;color:#fff;padding:2px 8px;border-radius:10px;font-size:0.78em;font-weight:700">P4 · Baja</span>

## 1. 🎯 Funcionalidad Impactada y Alcance

| Atributo | Detalle |
| :--- | :--- |
| **Dominio** | **Catálogos Maestros RR.HH.** |
| **Funcionalidad a Validar** | Filtro y selección de Estados de Contrato. |
| **Criterio de Agrupación** | Agrupa los 2 avisos `CA1862` de `ContratoEstadoRepository.cs`. |
| **Resumen de Hallazgos** | **2 issues** (2 Smell) |

### Archivos Involucrados
- 🛡️ **Backend:** [`CicloudBE/Repository/ContratoEstadoRepository.cs`](../../../../CicloudBE/Repository/ContratoEstadoRepository.cs)

---

## 2. 📋 Inventario Exacto de Issues SonarQube (2)

| # | Capa | Severidad / Tipo | Regla | Archivo y Línea | Mensaje SonarQube | Issue Key |
| :-: | :-: | :--- | :--- | :--- | :--- | :--- |
| 1 | **BE** | `INFO` · `CODE_SMELL` | `external_roslyn:CA1862` | [`ContratoEstadoRepository.cs:60`](../../../../CicloudBE/Repository/ContratoEstadoRepository.cs#L60) | Prefiera la sobrecarga de método de comparación de cadenas de "string.Contains(string)" que toma un valor de enumeración "StringComp... | `330ab231-2fa…` |
| 2 | **BE** | `INFO` · `CODE_SMELL` | `external_roslyn:CA1862` | [`ContratoEstadoRepository.cs:64`](../../../../CicloudBE/Repository/ContratoEstadoRepository.cs#L64) | Prefiera la sobrecarga de método de comparación de cadenas de "string.Contains(string)" que toma un valor de enumeración "StringComp... | `74cc9581-007…` |

---

## 3. 🔧 Plan de Corrección Paso a Paso

> [!IMPORTANT]
> Antes de editar, respeta las reglas locales del repositorio modificado ([`CicloudBE/AGENTS.md`](../../../../CicloudBE/AGENTS.md) y/o [`CIcloudFEAngular/AGENTS.md`](../../../../CIcloudFEAngular/AGENTS.md)): cero entidades `DbModel` expuestas en HTTP, cabecera `Institucion` intacta, textos nuevos en español y soporte modo claro/oscuro (`.app-dark`).

1. En `L60, L64` (`CA1862`): limpiar `.ToLower()` en `IQueryable`.

---

## 4. ✅ Validación Funcional, Escáner y Cierre del Plan

### 4.1 Compilación Rápida
```bash
dotnet build /home/flehuar/Proyectos/CICLOUD/CicloudBE/CicloudBE.sln --no-restore -v minimal --nologo
```

### 4.2 Prueba Funcional de Regresión
- [ ] Comprobar combo Estado de Contrato en Historial/Edición de Contratos.

### 4.3 Verificación en SonarQube (`total == 0`)
```bash
bash /home/flehuar/Proyectos/CICLOUD/CicloudBE/.sonar/sonar.sh
source /home/flehuar/Proyectos/CICLOUD/CicloudBE/.sonar/.sonar.env
curl -sS -H "Authorization: Bearer $SONAR_TOKEN" "http://localhost:9000/api/issues/search?componentKeys=Cicloud_BE:Repository/ContratoEstadoRepository.cs&resolved=false" | jq '.total'
```

### 4.4 Eliminación del Plan Completado
Una vez comprobada la funcionalidad y que el contador de SonarQube devuelve `0` para estos archivos, elimina este plan:
```bash
rm /home/flehuar/Proyectos/CICLOUD/cilcloudAgents/docs/plans/sonar/SNR-29-be-catalogo-contrato-estado.md
```
