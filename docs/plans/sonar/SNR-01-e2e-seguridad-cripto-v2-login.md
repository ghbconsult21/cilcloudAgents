🏠 [**Inicio**](../../../README.md) · 🏗️ [**Arquitectura**](../../00-arquitectura-general.md) · 🗄️ [**Base de Datos**](../../01-base-de-datos/README.md) · 🔌 [**Contratos API**](../../02-contratos-api/README.md) · 📦 [**Proyectos**](../../04-proyectos/README.md) · 📐 [**ADRs**](../../05-decisiones-adr/README.md) · 📋 [**Planes**](../README.md) · 🛡️ [**SonarQube**](./README.md)

# 🛠️ SNR-01 — Seguridad Criptográfica AES/PBKDF2 v2 y Flujo de Autenticación

<span style="background:#6d28d9;color:#fff;padding:2px 8px;border-radius:10px;font-size:0.78em;font-weight:700">E2E · BE ↔ FE</span> <span style="background:#be123c;color:#fff;padding:2px 8px;border-radius:10px;font-size:0.78em;font-weight:700">CRITICAL</span> <span style="background:#1e40af;color:#fff;padding:2px 8px;border-radius:10px;font-size:0.78em;font-weight:700">5 Issues (2 BE / 3 FE)</span> <span style="background:#0f766e;color:#fff;padding:2px 8px;border-radius:10px;font-size:0.78em;font-weight:700">P1 · Crítica</span>

## 1. 🎯 Funcionalidad Impactada y Alcance

| Atributo | Detalle |
| :--- | :--- |
| **Dominio** | **Seguridad y Sesión** |
| **Funcionalidad a Validar** | Inicio de sesión Web (`POST /api/Auth`), login móvil (`POST /api/Auth/movil`), guard de rutas autenticadas, cambio de contraseña y desencriptación utilitaria (`/api/Util`). |
| **Criterio de Agrupación** | Agrupa la vulnerabilidad crítica de `UtilCripto.cs` (esquema `v2$` aprobado) con las promesas de navegación en Login, AuthGuard y Cambio de Contraseña en Angular para probar de punta a punta el acceso de usuarios antiguos y nuevos. |
| **Resumen de Hallazgos** | **5 issues** (2 Vuln · 3 Bug) |

### Archivos Involucrados
- 🛡️ **Backend:** [`CicloudBE/UtilGeneral/UtilCripto.cs`](../../../../CicloudBE/UtilGeneral/UtilCripto.cs)
- 💻 **Frontend:** [`CIcloudFEAngular/src/app/pages/auth/login/login.ts`](../../../../CIcloudFEAngular/src/app/pages/auth/login/login.ts)
- 💻 **Frontend:** [`CIcloudFEAngular/src/app/guards/auth-guard.ts`](../../../../CIcloudFEAngular/src/app/guards/auth-guard.ts)
- 💻 **Frontend:** [`CIcloudFEAngular/src/app/pages/dashboard/mis-datos/change-password/change-password.component.ts`](../../../../CIcloudFEAngular/src/app/pages/dashboard/mis-datos/change-password/change-password.component.ts)

---

## 2. 📋 Inventario Exacto de Issues SonarQube (5)

| # | Capa | Severidad / Tipo | Regla | Archivo y Línea | Mensaje SonarQube | Issue Key |
| :-: | :-: | :--- | :--- | :--- | :--- | :--- |
| 1 | **BE** | `CRITICAL` · `VULNERABILITY` | `csharpsquid:S5344` | [`UtilCripto.cs:16`](../../../../CicloudBE/UtilGeneral/UtilCripto.cs#L16) | Use at least 100,000 iterations and a state-of-the-art digest algorithm here. | `0496e5ad-b7e…` |
| 2 | **BE** | `CRITICAL` · `VULNERABILITY` | `csharpsquid:S5344` | [`UtilCripto.cs:37`](../../../../CicloudBE/UtilGeneral/UtilCripto.cs#L37) | Use at least 100,000 iterations and a state-of-the-art digest algorithm here. | `4cc88e03-252…` |
| 3 | **FE** | `MAJOR` · `BUG` | `typescript:S9383` | [`auth-guard.ts:18`](../../../../CIcloudFEAngular/src/app/guards/auth-guard.ts#L18) | Promises must be awaited, end with a call to .catch, end with a call to .then with a rejection handler or be explicitly marked as ig... | `c32b7ab8-d7c…` |
| 4 | **FE** | `MAJOR` · `BUG` | `typescript:S9383` | [`login.ts:75`](../../../../CIcloudFEAngular/src/app/pages/auth/login/login.ts#L75) | Promises must be awaited, end with a call to .catch, end with a call to .then with a rejection handler or be explicitly marked as ig... | `2cdc4cbd-d0a…` |
| 5 | **FE** | `MAJOR` · `BUG` | `typescript:S9383` | [`change-password.component.ts:64`](../../../../CIcloudFEAngular/src/app/pages/dashboard/mis-datos/change-password/change-password.component.ts#L64) | Promises must be awaited, end with a call to .catch, end with a call to .then with a rejection handler or be explicitly marked as ig... | `0de76781-14a…` |

---

## 3. 🔧 Plan de Corrección Paso a Paso

> [!IMPORTANT]
> Antes de editar, respeta las reglas locales del repositorio modificado ([`CicloudBE/AGENTS.md`](../../../../CicloudBE/AGENTS.md) y/o [`CIcloudFEAngular/AGENTS.md`](../../../../CIcloudFEAngular/AGENTS.md)): cero entidades `DbModel` expuestas en HTTP, cabecera `Institucion` intacta, textos nuevos en español y soporte modo claro/oscuro (`.app-dark`).

1. **Implementación `v2$` aprobada en `UtilGeneral/UtilCripto.cs`:** conservar internamente la derivación legacy solo para lectura/verificación de contraseñas existentes (`desencriptar_AES` / validación legacy) e introducir `EncriptarV2` / `VerificarPassword` usando `Rfc2898DeriveBytes.Pbkdf2(secret, saltAleatorio16Bytes, iterations: 100_000, HashAlgorithmName.SHA256, outputLength: 32)` con prefijo `"v2$"`. Eliminar llamadas directas al constructor obsoleto de `Rfc2898DeriveBytes` con 1,000 iteraciones SHA-1.
2. **Migración transparente en `Bussnies/Auth/AuthBussnies.cs` y `UserBussnies.cs`:** al autenticar (`Login` web y `LoginMovil`), si `user.Password` inicia con `"v2$"` validar con v2; si es formato antiguo, validar compatibilidad y actualizar automáticamente `user.Password` a `"v2$"` en BD. Nuevos usuarios y cambios de clave graban directamente `"v2$"`.
3. **Navegación segura en Angular (`login.ts:75`, `auth-guard.ts:18`, `change-password.component.ts:64`):** anteponer `void` a `this.router.navigate(...)` (o encadenar `.catch(...)`) para cerrar `typescript:S9383`.

---

## 4. ✅ Validación Funcional, Escáner y Cierre del Plan

### 4.1 Compilación Rápida
```bash
dotnet build /home/flehuar/Proyectos/CICLOUD/CicloudBE/CicloudBE.sln --no-restore -v minimal --nologo
npm --prefix /home/flehuar/Proyectos/CICLOUD/CIcloudFEAngular run build
```

### 4.2 Prueba Funcional de Regresión
- [ ] Iniciar sesión en `http://localhost:4200` con un usuario existente (formato legacy) y verificar que ingresa al dashboard y su hash migra a `v2$`.
- [ ] Cerrar sesión y volver a iniciar sesión con el mismo usuario (validando lectura `v2$`).
- [ ] Ingresar a **Mis Datos ➔ Cambiar Contraseña**, actualizar la clave y verificar redirección limpia.
- [ ] Intentar abrir una ruta protegida sin sesión activa y comprobar redirección del `authGuard` al login.

### 4.3 Verificación en SonarQube (`total == 0`)
```bash
bash /home/flehuar/Proyectos/CICLOUD/CicloudBE/.sonar/sonar.sh
source /home/flehuar/Proyectos/CICLOUD/CicloudBE/.sonar/.sonar.env
curl -sS -H "Authorization: Bearer $SONAR_TOKEN" "http://localhost:9000/api/issues/search?componentKeys=Cicloud_BE:UtilGeneral/UtilCripto.cs&resolved=false" | jq '.total'
bash /home/flehuar/Proyectos/CICLOUD/CIcloudFEAngular/.sonar/sonar.sh
source /home/flehuar/Proyectos/CICLOUD/CIcloudFEAngular/.sonar/.sonar.env
curl -sS -H "Authorization: Bearer $SONAR_TOKEN" "http://localhost:9000/api/issues/search?componentKeys=Cicloud_Angular:src/app/pages/auth/login/login.ts,Cicloud_Angular:src/app/guards/auth-guard.ts,Cicloud_Angular:src/app/pages/dashboard/mis-datos/change-password/change-password.component.ts&resolved=false" | jq '.total'
```

### 4.4 Eliminación del Plan Completado
Una vez comprobada la funcionalidad y que el contador de SonarQube devuelve `0` para estos archivos, elimina este plan:
```bash
rm /home/flehuar/Proyectos/CICLOUD/cilcloudAgents/docs/plans/sonar/SNR-01-e2e-seguridad-cripto-v2-login.md
```
