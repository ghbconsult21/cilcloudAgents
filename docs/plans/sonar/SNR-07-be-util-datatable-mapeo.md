🏠 [**Inicio**](../../../README.md) · 🏗️ [**Arquitectura**](../../00-arquitectura-general.md) · 🗄️ [**Base de Datos**](../../01-base-de-datos/README.md) · 🔌 [**Contratos API**](../../02-contratos-api/README.md) · 📦 [**Proyectos**](../../04-proyectos/README.md) · 📐 [**ADRs**](../../05-decisiones-adr/README.md) · 📋 [**Planes**](../README.md) · 🛡️ [**SonarQube**](./README.md)

# 🛠️ SNR-07 — Validaciones Nulas y ArgumentNullException en UtilDatatableToListObject

<span style="background:#047857;color:#fff;padding:2px 8px;border-radius:10px;font-size:0.78em;font-weight:700">Backend · .NET 8</span> <span style="background:#b45309;color:#fff;padding:2px 8px;border-radius:10px;font-size:0.78em;font-weight:700">MAJOR</span> <span style="background:#1e40af;color:#fff;padding:2px 8px;border-radius:10px;font-size:0.78em;font-weight:700">3 Issues (3 BE / 0 FE)</span> <span style="background:#0f766e;color:#fff;padding:2px 8px;border-radius:10px;font-size:0.78em;font-weight:700">P3 · Media</span>

## 1. 🎯 Funcionalidad Impactada y Alcance

| Atributo | Detalle |
| :--- | :--- |
| **Dominio** | **Utilidades Transversales Backend** |
| **Funcionalidad a Validar** | Conversión genérica de `DataTable` a listas tipadas usada en reportes dinámicos. |
| **Criterio de Agrupación** | Agrupa los 3 issues del único archivo `UtilGeneral/UtilDatatableToListObject.cs`. |
| **Resumen de Hallazgos** | **3 issues** (3 Smell) |

### Archivos Involucrados
- 🛡️ **Backend:** [`CicloudBE/UtilGeneral/UtilDatatableToListObject.cs`](../../../../CicloudBE/UtilGeneral/UtilDatatableToListObject.cs)

---

## 2. 📋 Inventario Exacto de Issues SonarQube (3)

| # | Capa | Severidad / Tipo | Regla | Archivo y Línea | Mensaje SonarQube | Issue Key |
| :-: | :-: | :--- | :--- | :--- | :--- | :--- |
| 1 | **BE** | `MAJOR` · `CODE_SMELL` | `external_roslyn:CS8600` | [`UtilDatatableToListObject.cs:56`](../../../../CicloudBE/UtilGeneral/UtilDatatableToListObject.cs#L56) | Se va a convertir un literal nulo o un posible valor nulo en un tipo que no acepta valores NULL | `d6ccc5fa-b89…` |
| 2 | **BE** | `INFO` · `CODE_SMELL` | `external_roslyn:CA1510` | [`UtilDatatableToListObject.cs:18`](../../../../CicloudBE/UtilGeneral/UtilDatatableToListObject.cs#L18) | Use 'ArgumentNullException.ThrowIfNull' en lugar de iniciar explícitamente una nueva instancia de excepción | `795eabb5-da7…` |
| 3 | **BE** | `INFO` · `CODE_SMELL` | `external_roslyn:CA1510` | [`UtilDatatableToListObject.cs:37`](../../../../CicloudBE/UtilGeneral/UtilDatatableToListObject.cs#L37) | Use 'ArgumentNullException.ThrowIfNull' en lugar de iniciar explícitamente una nueva instancia de excepción | `74e439bc-3ee…` |

---

## 3. 🔧 Plan de Corrección Paso a Paso

> [!IMPORTANT]
> Antes de editar, respeta las reglas locales del repositorio modificado ([`CicloudBE/AGENTS.md`](../../../../CicloudBE/AGENTS.md) y/o [`CIcloudFEAngular/AGENTS.md`](../../../../CIcloudFEAngular/AGENTS.md)): cero entidades `DbModel` expuestas en HTTP, cabecera `Institucion` intacta, textos nuevos en español y soporte modo claro/oscuro (`.app-dark`).

1. En `L18` y `L37`: reemplazar `if (... == null) throw new ArgumentNullException(...)` por `ArgumentNullException.ThrowIfNull(...)` (`CA1510`).
2. En `L56`: tipar como anulable el valor recuperado por reflexión/celda antes de convertirlo (`CS8600`).

---

## 4. ✅ Validación Funcional, Escáner y Cierre del Plan

### 4.1 Compilación Rápida
```bash
dotnet build /home/flehuar/Proyectos/CICLOUD/CicloudBE/CicloudBE.sln --no-restore -v minimal --nologo
```

### 4.2 Prueba Funcional de Regresión
- [ ] Compilar `CicloudBE.sln` y probar una consulta/exportación de reporte que utilice conversión `DataTable`.

### 4.3 Verificación en SonarQube (`total == 0`)
```bash
bash /home/flehuar/Proyectos/CICLOUD/CicloudBE/.sonar/sonar.sh
source /home/flehuar/Proyectos/CICLOUD/CicloudBE/.sonar/.sonar.env
curl -sS -H "Authorization: Bearer $SONAR_TOKEN" "http://localhost:9000/api/issues/search?componentKeys=Cicloud_BE:UtilGeneral/UtilDatatableToListObject.cs&resolved=false" | jq '.total'
```

### 4.4 Eliminación del Plan Completado
Una vez comprobada la funcionalidad y que el contador de SonarQube devuelve `0` para estos archivos, elimina este plan:
```bash
rm /home/flehuar/Proyectos/CICLOUD/cilcloudAgents/docs/plans/sonar/SNR-07-be-util-datatable-mapeo.md
```
