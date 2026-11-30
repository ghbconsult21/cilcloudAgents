🏠 [**Inicio**](../../../README.md) · 🏗️ [**Arquitectura**](../../00-arquitectura-general.md) · 🗄️ [**Base de Datos**](../../01-base-de-datos/README.md) · 🔌 [**Contratos API**](../../02-contratos-api/README.md) · 📦 [**Proyectos**](../../04-proyectos/README.md) · 📐 [**ADRs**](../../05-decisiones-adr/README.md) · 📋 [**Planes**](../README.md) · 🛡️ [**SonarQube**](./README.md)

# 🛠️ SNR-08 — Miembros Estáticos en UtilDiaMes y PeriodoMesBussnies

<span style="background:#047857;color:#fff;padding:2px 8px;border-radius:10px;font-size:0.78em;font-weight:700">Backend · .NET 8</span> <span style="background:#374151;color:#fff;padding:2px 8px;border-radius:10px;font-size:0.78em;font-weight:700">INFO</span> <span style="background:#1e40af;color:#fff;padding:2px 8px;border-radius:10px;font-size:0.78em;font-weight:700">3 Issues (3 BE / 0 FE)</span> <span style="background:#0f766e;color:#fff;padding:2px 8px;border-radius:10px;font-size:0.78em;font-weight:700">P4 · Baja</span>

## 1. 🎯 Funcionalidad Impactada y Alcance

| Atributo | Detalle |
| :--- | :--- |
| **Dominio** | **Utilidades de Fechas y Meses** |
| **Funcionalidad a Validar** | Cálculo de días del mes y nombres de meses en español para grillas y cabeceras de programación. |
| **Criterio de Agrupación** | Agrupa 3 avisos `CA1822` afines sobre helpers de calendario (`UtilDiaMes.cs` y `PeriodoMesBussnies.cs`). |
| **Resumen de Hallazgos** | **3 issues** (3 Smell) |

### Archivos Involucrados
- 🛡️ **Backend:** [`CicloudBE/UtilGeneral/UtilDiaMes.cs`](../../../../CicloudBE/UtilGeneral/UtilDiaMes.cs)
- 🛡️ **Backend:** [`CicloudBE/Bussnies/PeriodoMesBussnies.cs`](../../../../CicloudBE/Bussnies/PeriodoMesBussnies.cs)

---

## 2. 📋 Inventario Exacto de Issues SonarQube (3)

| # | Capa | Severidad / Tipo | Regla | Archivo y Línea | Mensaje SonarQube | Issue Key |
| :-: | :-: | :--- | :--- | :--- | :--- | :--- |
| 1 | **BE** | `INFO` · `CODE_SMELL` | `external_roslyn:CA1822` | [`PeriodoMesBussnies.cs:110`](../../../../CicloudBE/Bussnies/PeriodoMesBussnies.cs#L110) | El miembro "getMonthName" no tiene acceso a los datos de la instancia y se puede marcar como static. | `0e137e07-1a3…` |
| 2 | **BE** | `INFO` · `CODE_SMELL` | `external_roslyn:CA1822` | [`UtilDiaMes.cs:10`](../../../../CicloudBE/UtilGeneral/UtilDiaMes.cs#L10) | El miembro "ObtenerDiasDelMes" no tiene acceso a los datos de la instancia y se puede marcar como static. | `17894f56-13f…` |
| 3 | **BE** | `INFO` · `CODE_SMELL` | `external_roslyn:CA1822` | [`UtilDiaMes.cs:59`](../../../../CicloudBE/UtilGeneral/UtilDiaMes.cs#L59) | El miembro "ObtenerNombreMes" no tiene acceso a los datos de la instancia y se puede marcar como static. | `808ed1d5-a8e…` |

---

## 3. 🔧 Plan de Corrección Paso a Paso

> [!IMPORTANT]
> Antes de editar, respeta las reglas locales del repositorio modificado ([`CicloudBE/AGENTS.md`](../../../../CicloudBE/AGENTS.md) y/o [`CIcloudFEAngular/AGENTS.md`](../../../../CIcloudFEAngular/AGENTS.md)): cero entidades `DbModel` expuestas en HTTP, cabecera `Institucion` intacta, textos nuevos en español y soporte modo claro/oscuro (`.app-dark`).

1. Marcar como `static` los métodos utilitarios sin estado de instancia (`ObtenerDiasDelMes`, `ObtenerNombreMes` en `UtilDiaMes.cs` —actualizando sus invocadores si se llamaban por instancia— y el helper privado `getMonthName` en `PeriodoMesBussnies.cs:110`, cuidando no romper la interfaz `IPeriodoMesBussnies`).

---

## 4. ✅ Validación Funcional, Escáner y Cierre del Plan

### 4.1 Compilación Rápida
```bash
dotnet build /home/flehuar/Proyectos/CICLOUD/CicloudBE/CicloudBE.sln --no-restore -v minimal --nologo
```

### 4.2 Prueba Funcional de Regresión
- [ ] Compilar `CicloudBE.sln` y consultar el listado de meses / días de un período en Programación Mensual.

### 4.3 Verificación en SonarQube (`total == 0`)
```bash
bash /home/flehuar/Proyectos/CICLOUD/CicloudBE/.sonar/sonar.sh
source /home/flehuar/Proyectos/CICLOUD/CicloudBE/.sonar/.sonar.env
curl -sS -H "Authorization: Bearer $SONAR_TOKEN" "http://localhost:9000/api/issues/search?componentKeys=Cicloud_BE:UtilGeneral/UtilDiaMes.cs,Cicloud_BE:Bussnies/PeriodoMesBussnies.cs&resolved=false" | jq '.total'
```

### 4.4 Eliminación del Plan Completado
Una vez comprobada la funcionalidad y que el contador de SonarQube devuelve `0` para estos archivos, elimina este plan:
```bash
rm /home/flehuar/Proyectos/CICLOUD/cilcloudAgents/docs/plans/sonar/SNR-08-be-util-calendario-dias-mes.md
```
