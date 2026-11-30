---
name: cicloud-verify-all
description: >-
  Use this skill when verifying builds, tests, or git status across one or more
  CICLOUD repositories (CicloudBE, CIcloudFEAngular, cicloud_movil,
  CIcloudMapearDatabase, cilcloudAgents) with minimal terminal output.
---

# ✅ CICLOUD — Verificación Multi-Proyecto (Salida Compacta)

<span style="background:#047857;color:#fff;padding:2px 8px;border-radius:10px;font-size:0.8em;font-weight:700">Builds Silenciosos</span> <span style="background:#1d4ed8;color:#fff;padding:2px 8px;border-radius:10px;font-size:0.8em;font-weight:700">5 Repositorios Git</span>

> [!TIP]
> Ejecuta **únicamente** la validación de los repositorios modificados en la tarea actual para ahorrar tiempo y ventana de contexto.

---

## ⚡ Comandos de Compilación por Proyecto

| Proyecto | Comando de Verificación Compacta |
| :--- | :--- |
| 🛡️ **`CicloudBE`** | `dotnet build /home/flehuar/Proyectos/CICLOUD/CicloudBE/CicloudBE.sln --no-restore -v minimal --nologo` |
| 💻 **`CIcloudFEAngular`** | `npm --prefix /home/flehuar/Proyectos/CICLOUD/CIcloudFEAngular run build` |
| 📱 **`cicloud_movil`** | `/home/flehuar/Proyectos/CICLOUD/cicloud_movil/gradlew -p /home/flehuar/Proyectos/CICLOUD/cicloud_movil :composeApp:assembleDebug --quiet` |
| 🔧 **`CIcloudMapearDatabase`** | `dotnet build /home/flehuar/Proyectos/CICLOUD/CIcloudMapearDatabase/MapearBaseDatos.sln --no-restore -v minimal --nologo` |

---

## 🔍 Auditoría Consolidada de Git (5 Repositorios)

```bash
for r in cilcloudAgents CicloudBE CIcloudFEAngular cicloud_movil CIcloudMapearDatabase; do
  echo "=== $r ==="; git -C "/home/flehuar/Proyectos/CICLOUD/$r" status -s
done
```

## 🛡️ Checklist Final
- [ ] **Seguridad Git:** ningún secreto, `.env` ni `.bak` listado en `git status -s`.
- [ ] **Seguridad Código:** endpoints nuevos con `[Authorize]`, identidad tomada de `ClaimsConstants` (anti-IDOR), SPs parametrizados y rutas FE con `authGuard`.
- [ ] **Idioma:** mensajes, etiquetas y comentarios nuevos en **español**.
- [ ] **Arquitectura:** sin nombres de BD hardcodeados ni entidades `DbModel` expuestas en API.
