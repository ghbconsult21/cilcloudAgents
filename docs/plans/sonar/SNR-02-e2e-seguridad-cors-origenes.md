🏠 [**Inicio**](../../../README.md) · 🏗️ [**Arquitectura**](../../00-arquitectura-general.md) · 🗄️ [**Base de Datos**](../../01-base-de-datos/README.md) · 🔌 [**Contratos API**](../../02-contratos-api/README.md) · 📦 [**Proyectos**](../../04-proyectos/README.md) · 📐 [**ADRs**](../../05-decisiones-adr/README.md) · 📋 [**Planes**](../README.md) · 🛡️ [**SonarQube**](./README.md)

# 🛠️ SNR-02 — Restricción de Política CORS a Orígenes Confiables

<span style="background:#047857;color:#fff;padding:2px 8px;border-radius:10px;font-size:0.78em;font-weight:700">Backend · .NET 8</span> <span style="background:#b45309;color:#fff;padding:2px 8px;border-radius:10px;font-size:0.78em;font-weight:700">MAJOR</span> <span style="background:#1e40af;color:#fff;padding:2px 8px;border-radius:10px;font-size:0.78em;font-weight:700">1 Issues (1 BE / 0 FE)</span> <span style="background:#0f766e;color:#fff;padding:2px 8px;border-radius:10px;font-size:0.78em;font-weight:700">P1 · Alta</span>

## 1. 🎯 Funcionalidad Impactada y Alcance

| Atributo | Detalle |
| :--- | :--- |
| **Dominio** | **Seguridad y Red HTTP** |
| **Funcionalidad a Validar** | Comunicación transversal HTTP/CORS entre `CIcloudFEAngular` (`localhost:4200` y producción `https://cicloudghb.com/CicloudV3/#/`) hacia todos los endpoints de `CicloudBE`. |
| **Criterio de Agrupación** | Issue único transversal de seguridad (`csharpsquid:S5122` en `API/Program.cs:86`) aislado en su propio plan porque afecta cualquier petición desde el navegador. |
| **Resumen de Hallazgos** | **1 issues** (1 Vuln) |

### Archivos Involucrados
- 🛡️ **Backend:** [`CicloudBE/API/Program.cs`](../../../../CicloudBE/API/Program.cs)

---

## 2. 📋 Inventario Exacto de Issues SonarQube (1)

| # | Capa | Severidad / Tipo | Regla | Archivo y Línea | Mensaje SonarQube | Issue Key |
| :-: | :-: | :--- | :--- | :--- | :--- | :--- |
| 1 | **BE** | `MAJOR` · `VULNERABILITY` | `csharpsquid:S5122` | [`Program.cs:86`](../../../../CicloudBE/API/Program.cs#L86) | Restrict this CORS policy to trusted origins. | `7db84ab7-e9d…` |

---

## 3. 🔧 Plan de Corrección Paso a Paso

> [!IMPORTANT]
> Antes de editar, respeta las reglas locales del repositorio modificado ([`CicloudBE/AGENTS.md`](../../../../CicloudBE/AGENTS.md) y/o [`CIcloudFEAngular/AGENTS.md`](../../../../CIcloudFEAngular/AGENTS.md)): cero entidades `DbModel` expuestas en HTTP, cabecera `Institucion` intacta, textos nuevos en español y soporte modo claro/oscuro (`.app-dark`).

1. **Parametrizar orígenes aprobados en `API/appsettings.json`:** agregar sección `"Cors": { "AllowedOrigins": [ "http://localhost:4200", "https://cicloudghb.com" ] }`. *(Nota técnica RFC 6454: el navegador envía en la cabecera `Origin` únicamente `scheme://host[:port]`, por lo que para `https://cicloudghb.com/CicloudV3/#/` el origen exacto que valida ASP.NET Core es `https://cicloudghb.com` sin ruta ni `#/`)*. 
2. **Reemplazar `AllowAnyOrigin()` en `API/Program.cs:86`:** leer `var allowedOrigins = builder.Configuration.GetSection("Cors:AllowedOrigins").Get<string[]>() ?? [];` y configurar `builder.WithOrigins(allowedOrigins).AllowAnyMethod().AllowAnyHeader();`.

---

## 4. ✅ Validación Funcional, Escáner y Cierre del Plan

### 4.1 Compilación Rápida
```bash
dotnet build /home/flehuar/Proyectos/CICLOUD/CicloudBE/CicloudBE.sln --no-restore -v minimal --nologo
```

### 4.2 Prueba Funcional de Regresión
- [ ] Levantar `CicloudBE` y `CIcloudFEAngular` (`http://localhost:4200`) y verificar que las peticiones `OPTIONS` preflight devuelvan `Access-Control-Allow-Origin: http://localhost:4200` con cabecera `Institucion` permitida.
- [ ] Probar con `curl -i -X OPTIONS http://localhost:5155/api/Institucion -H 'Origin: https://cicloudghb.com' -H 'Access-Control-Request-Method: GET'` que retorne `Access-Control-Allow-Origin: https://cicloudghb.com`, y con un origen no autorizado (`https://sitio-externo.com`) que no emita cabecera CORS.

### 4.3 Verificación en SonarQube (`total == 0`)
```bash
bash /home/flehuar/Proyectos/CICLOUD/CicloudBE/.sonar/sonar.sh
source /home/flehuar/Proyectos/CICLOUD/CicloudBE/.sonar/.sonar.env
curl -sS -H "Authorization: Bearer $SONAR_TOKEN" "http://localhost:9000/api/issues/search?componentKeys=Cicloud_BE:API/Program.cs&resolved=false" | jq '.total'
```

### 4.4 Eliminación del Plan Completado
Una vez comprobada la funcionalidad y que el contador de SonarQube devuelve `0` para estos archivos, elimina este plan:
```bash
rm /home/flehuar/Proyectos/CICLOUD/cilcloudAgents/docs/plans/sonar/SNR-02-e2e-seguridad-cors-origenes.md
```
