🏠 [**Inicio**](../../../README.md) · 🏗️ [**Arquitectura**](../../00-arquitectura-general.md) · 🗄️ [**Base de Datos**](../../01-base-de-datos/README.md) · 🔌 [**Contratos API**](../../02-contratos-api/README.md) · 📦 [**Proyectos**](../../04-proyectos/README.md) · 📐 [**ADRs**](../../05-decisiones-adr/README.md) · 📋 [**Planes**](../README.md) · 🛡️ [**SonarQube**](./README.md)

# 🛠️ SNR-04 — Propagación de CancellationToken en ErrorMidleware

<span style="background:#047857;color:#fff;padding:2px 8px;border-radius:10px;font-size:0.78em;font-weight:700">Backend · .NET 8</span> <span style="background:#b45309;color:#fff;padding:2px 8px;border-radius:10px;font-size:0.78em;font-weight:700">MAJOR</span> <span style="background:#1e40af;color:#fff;padding:2px 8px;border-radius:10px;font-size:0.78em;font-weight:700">3 Issues (3 BE / 0 FE)</span> <span style="background:#0f766e;color:#fff;padding:2px 8px;border-radius:10px;font-size:0.78em;font-weight:700">P1 · Alta</span>

## 1. 🎯 Funcionalidad Impactada y Alcance

| Atributo | Detalle |
| :--- | :--- |
| **Dominio** | **Infraestructura HTTP y Manejo Global de Errores** |
| **Funcionalidad a Validar** | Captura transversal de excepciones no controladas, registro de errores en BD (`GhbClientes`) y respuesta JSON estandarizada de error en toda la API. |
| **Criterio de Agrupación** | Agrupa los 3 bugs de fiabilidad alta (`csharpsquid:S8949`) del mismo archivo `API/ErrorMidleware.cs` (líneas 47, 89 y 197). |
| **Resumen de Hallazgos** | **3 issues** (3 Bug) |

### Archivos Involucrados
- 🛡️ **Backend:** [`CicloudBE/API/ErrorMidleware.cs`](../../../../CicloudBE/API/ErrorMidleware.cs)

---

## 2. 📋 Inventario Exacto de Issues SonarQube (3)

| # | Capa | Severidad / Tipo | Regla | Archivo y Línea | Mensaje SonarQube | Issue Key |
| :-: | :-: | :--- | :--- | :--- | :--- | :--- |
| 1 | **BE** | `MAJOR` · `BUG` | `csharpsquid:S8949` | [`ErrorMidleware.cs:47`](../../../../CicloudBE/API/ErrorMidleware.cs#L47) | Pass the 'context.RequestAborted' to this method to allow cancellation of the operation, or use 'CancellationToken.None' to opt out ... | `fea39fa2-894…` |
| 2 | **BE** | `MAJOR` · `BUG` | `csharpsquid:S8949` | [`ErrorMidleware.cs:89`](../../../../CicloudBE/API/ErrorMidleware.cs#L89) | Pass the 'context.RequestAborted' to this method to allow cancellation of the operation, or use 'CancellationToken.None' to opt out ... | `b2088cb4-9a1…` |
| 3 | **BE** | `MAJOR` · `BUG` | `csharpsquid:S8949` | [`ErrorMidleware.cs:197`](../../../../CicloudBE/API/ErrorMidleware.cs#L197) | Pass the 'context.RequestAborted' to this method to allow cancellation of the operation, or use 'CancellationToken.None' to opt out ... | `057471fe-7cc…` |

---

## 3. 🔧 Plan de Corrección Paso a Paso

> [!IMPORTANT]
> Antes de editar, respeta las reglas locales del repositorio modificado ([`CicloudBE/AGENTS.md`](../../../../CicloudBE/AGENTS.md) y/o [`CIcloudFEAngular/AGENTS.md`](../../../../CIcloudFEAngular/AGENTS.md)): cero entidades `DbModel` expuestas en HTTP, cabecera `Institucion` intacta, textos nuevos en español y soporte modo claro/oscuro (`.app-dark`).

1. **Revisar `API/ErrorMidleware.cs` (`L47`, `L89`, `L197`):** en lecturas del request usar `context.RequestAborted`; al escribir la respuesta de error en el bloque `catch`, verificar `if (!context.Response.HasStarted)` y pasar `context.RequestAborted` (o explícitamente `CancellationToken.None` cuando se requiere garantizar el envío o guardado del log tras una desconexión).

---

## 4. ✅ Validación Funcional, Escáner y Cierre del Plan

### 4.1 Compilación Rápida
```bash
dotnet build /home/flehuar/Proyectos/CICLOUD/CicloudBE/CicloudBE.sln --no-restore -v minimal --nologo
```

### 4.2 Prueba Funcional de Regresión
- [ ] Realizar una petición normal a cualquier endpoint y una petición con payload inválido / excepción forzada para comprobar que `ErrorMidleware` formatea el `GeneralResponse` sin excepciones secundarias.

### 4.3 Verificación en SonarQube (`total == 0`)
```bash
bash /home/flehuar/Proyectos/CICLOUD/CicloudBE/.sonar/sonar.sh
source /home/flehuar/Proyectos/CICLOUD/CicloudBE/.sonar/.sonar.env
curl -sS -H "Authorization: Bearer $SONAR_TOKEN" "http://localhost:9000/api/issues/search?componentKeys=Cicloud_BE:API/ErrorMidleware.cs&resolved=false" | jq '.total'
```

### 4.4 Eliminación del Plan Completado
Una vez comprobada la funcionalidad y que el contador de SonarQube devuelve `0` para estos archivos, elimina este plan:
```bash
rm /home/flehuar/Proyectos/CICLOUD/cilcloudAgents/docs/plans/sonar/SNR-04-be-infra-error-middleware-cancellation.md
```
