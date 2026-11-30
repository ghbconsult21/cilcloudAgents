🏠 [**Inicio**](../../../README.md) · 🏗️ [**Arquitectura**](../../00-arquitectura-general.md) · 🗄️ [**Base de Datos**](../../01-base-de-datos/README.md) · 🔌 [**Contratos API**](../../02-contratos-api/README.md) · 📦 [**Proyectos**](../../04-proyectos/README.md) · 📐 [**ADRs**](../../05-decisiones-adr/README.md) · 📋 [**Planes**](../README.md) · 🛡️ [**SonarQube**](./README.md)

# 🛠️ SNR-09 — Método Estático EliminarArchivoAsync en UtilFile

<span style="background:#047857;color:#fff;padding:2px 8px;border-radius:10px;font-size:0.78em;font-weight:700">Backend · .NET 8</span> <span style="background:#374151;color:#fff;padding:2px 8px;border-radius:10px;font-size:0.78em;font-weight:700">INFO</span> <span style="background:#1e40af;color:#fff;padding:2px 8px;border-radius:10px;font-size:0.78em;font-weight:700">1 Issues (1 BE / 0 FE)</span> <span style="background:#0f766e;color:#fff;padding:2px 8px;border-radius:10px;font-size:0.78em;font-weight:700">P4 · Baja</span>

## 1. 🎯 Funcionalidad Impactada y Alcance

| Atributo | Detalle |
| :--- | :--- |
| **Dominio** | **Utilidades de Sistema de Archivos** |
| **Funcionalidad a Validar** | Eliminación asíncrona de archivos temporales tras generación/carga de plantillas. |
| **Criterio de Agrupación** | Issue único (`CA1822`) en `UtilGeneral/UtilFile.cs:13`. |
| **Resumen de Hallazgos** | **1 issues** (1 Smell) |

### Archivos Involucrados
- 🛡️ **Backend:** [`CicloudBE/UtilGeneral/UtilFile.cs`](../../../../CicloudBE/UtilGeneral/UtilFile.cs)

---

## 2. 📋 Inventario Exacto de Issues SonarQube (1)

| # | Capa | Severidad / Tipo | Regla | Archivo y Línea | Mensaje SonarQube | Issue Key |
| :-: | :-: | :--- | :--- | :--- | :--- | :--- |
| 1 | **BE** | `INFO` · `CODE_SMELL` | `external_roslyn:CA1822` | [`UtilFile.cs:13`](../../../../CicloudBE/UtilGeneral/UtilFile.cs#L13) | El miembro "EliminarArchivoAsync" no tiene acceso a los datos de la instancia y se puede marcar como static. | `165e0a2f-fe3…` |

---

## 3. 🔧 Plan de Corrección Paso a Paso

> [!IMPORTANT]
> Antes de editar, respeta las reglas locales del repositorio modificado ([`CicloudBE/AGENTS.md`](../../../../CicloudBE/AGENTS.md) y/o [`CIcloudFEAngular/AGENTS.md`](../../../../CIcloudFEAngular/AGENTS.md)): cero entidades `DbModel` expuestas en HTTP, cabecera `Institucion` intacta, textos nuevos en español y soporte modo claro/oscuro (`.app-dark`).

1. Marcar `EliminarArchivoAsync` como `static` en `UtilGeneral/UtilFile.cs:13` y ajustar sus llamadas directas en `Bussnies/` si usaban instancia `new UtilFile()`.

---

## 4. ✅ Validación Funcional, Escáner y Cierre del Plan

### 4.1 Compilación Rápida
```bash
dotnet build /home/flehuar/Proyectos/CICLOUD/CicloudBE/CicloudBE.sln --no-restore -v minimal --nologo
```

### 4.2 Prueba Funcional de Regresión
- [ ] Compilar `CicloudBE.sln` y verificar la carga/limpieza de un archivo temporal de plantilla Excel.

### 4.3 Verificación en SonarQube (`total == 0`)
```bash
bash /home/flehuar/Proyectos/CICLOUD/CicloudBE/.sonar/sonar.sh
source /home/flehuar/Proyectos/CICLOUD/CicloudBE/.sonar/.sonar.env
curl -sS -H "Authorization: Bearer $SONAR_TOKEN" "http://localhost:9000/api/issues/search?componentKeys=Cicloud_BE:UtilGeneral/UtilFile.cs&resolved=false" | jq '.total'
```

### 4.4 Eliminación del Plan Completado
Una vez comprobada la funcionalidad y que el contador de SonarQube devuelve `0` para estos archivos, elimina este plan:
```bash
rm /home/flehuar/Proyectos/CICLOUD/cilcloudAgents/docs/plans/sonar/SNR-09-be-util-archivos-temporales.md
```
