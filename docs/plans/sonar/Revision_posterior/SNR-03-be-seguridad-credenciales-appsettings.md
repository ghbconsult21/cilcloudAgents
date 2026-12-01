🏠 [**Inicio**](../../../README.md) · 🏗️ [**Arquitectura**](../../00-arquitectura-general.md) · 🗄️ [**Base de Datos**](../../01-base-de-datos/README.md) · 🔌 [**Contratos API**](../../02-contratos-api/README.md) · 📦 [**Proyectos**](../../04-proyectos/README.md) · 📐 [**ADRs**](../../05-decisiones-adr/README.md) · 📋 [**Planes**](../README.md) · 🛡️ [**SonarQube**](./README.md)

# 🛠️ SNR-03 — Externalización de Secretos y Contraseñas en appsettings.json

<span style="background:#047857;color:#fff;padding:2px 8px;border-radius:10px;font-size:0.78em;font-weight:700">Backend · .NET 8</span> <span style="background:#b45309;color:#fff;padding:2px 8px;border-radius:10px;font-size:0.78em;font-weight:700">MAJOR</span> <span style="background:#1e40af;color:#fff;padding:2px 8px;border-radius:10px;font-size:0.78em;font-weight:700">3 Issues (3 BE / 0 FE)</span> <span style="background:#0f766e;color:#fff;padding:2px 8px;border-radius:10px;font-size:0.78em;font-weight:700">P1 · Alta</span>

## 1. 🎯 Funcionalidad Impactada y Alcance

| Atributo | Detalle |
| :--- | :--- |
| **Dominio** | **Seguridad y Configuración** |
| **Funcionalidad a Validar** | Arranque de `CicloudBE`, conexión a `GhbClientes` / SQL Server multitenant y firma de tokens JWT. |
| **Criterio de Agrupación** | Agrupa las 3 detecciones de credenciales hardcodeadas (`csharpsquid:S2068`) ubicadas en el mismo archivo `API/appsettings.json` (líneas 10, 11 y 16). |
| **Resumen de Hallazgos** | **3 issues** (3 Vuln) |

### Archivos Involucrados
- 🛡️ **Backend:** [`CicloudBE/API/appsettings.json`](../../../../CicloudBE/API/appsettings.json)

---

## 2. 📋 Inventario Exacto de Issues SonarQube (3)

| # | Capa | Severidad / Tipo | Regla | Archivo y Línea | Mensaje SonarQube | Issue Key |
| :-: | :-: | :--- | :--- | :--- | :--- | :--- |
| 1 | **BE** | `MAJOR` · `VULNERABILITY` | `csharpsquid:S2068` | [`appsettings.json:10`](../../../../CicloudBE/API/appsettings.json#L10) | "password" detected here, make sure this is not a hard-coded credential. | `9bbe3add-b48…` |
| 2 | **BE** | `MAJOR` · `VULNERABILITY` | `csharpsquid:S2068` | [`appsettings.json:11`](../../../../CicloudBE/API/appsettings.json#L11) | "password" detected here, make sure this is not a hard-coded credential. | `2f4d5d63-527…` |
| 3 | **BE** | `MAJOR` · `VULNERABILITY` | `csharpsquid:S2068` | [`appsettings.json:16`](../../../../CicloudBE/API/appsettings.json#L16) | "password" detected here, make sure this is not a hard-coded credential. | `cd0046d3-57a…` |

---

## 3. 🔧 Plan de Corrección Paso a Paso

> [!IMPORTANT]
> Antes de editar, respeta las reglas locales del repositorio modificado ([`CicloudBE/AGENTS.md`](../../../../CicloudBE/AGENTS.md) y/o [`CIcloudFEAngular/AGENTS.md`](../../../../CIcloudFEAngular/AGENTS.md)): cero entidades `DbModel` expuestas en HTTP, cabecera `Institucion` intacta, textos nuevos en español y soporte modo claro/oscuro (`.app-dark`).

1. **Limpiar secretos en `API/appsettings.json` (`L10`, `L11`, `L16`):** reemplazar contraseñas/claves reales por valores vacíos `""` en el archivo versionado.
2. **Mover valores locales a configuración no rastreada:** colocar las credenciales de desarrollo en `API/appsettings.Development.json` (verificando que esté en `.gitignore`) o en `dotnet user-secrets` / variables de entorno (`ConnectionStrings__*`, `DatabaseConfig__*`, `Jwt__Key`), de modo que SonarQube no escanee secretos en `appsettings.json`.

---

## 4. ✅ Validación Funcional, Escáner y Cierre del Plan

### 4.1 Compilación Rápida
```bash
dotnet build /home/flehuar/Proyectos/CICLOUD/CicloudBE/CicloudBE.sln --no-restore -v minimal --nologo
```

### 4.2 Prueba Funcional de Regresión
- [ ] Iniciar `dotnet run --project CicloudBE/API/API.csproj` en entorno `Development` y verificar conexión exitosa a `GhbClientes` y a la BD tenant según cabecera `Institucion`.
- [ ] Verificar con `git status` en `CicloudBE` que ningún archivo con credenciales reales quede pendiente de commit.

### 4.3 Verificación en SonarQube (`total == 0`)
```bash
bash /home/flehuar/Proyectos/CICLOUD/CicloudBE/.sonar/sonar.sh
source /home/flehuar/Proyectos/CICLOUD/CicloudBE/.sonar/.sonar.env
curl -sS -H "Authorization: Bearer $SONAR_TOKEN" "http://localhost:9000/api/issues/search?componentKeys=Cicloud_BE:API/appsettings.json&resolved=false" | jq '.total'
```

### 4.4 Eliminación del Plan Completado
Una vez comprobada la funcionalidad y que el contador de SonarQube devuelve `0` para estos archivos, elimina este plan:
```bash
rm /home/flehuar/Proyectos/CICLOUD/cilcloudAgents/docs/plans/sonar/SNR-03-be-seguridad-credenciales-appsettings.md
```
