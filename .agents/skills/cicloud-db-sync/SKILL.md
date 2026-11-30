---
name: cicloud-db-sync
description: >-
  Use this skill when syncing SQL Server schema changes from CICLOUD_HSP_REG_AYACUCHO
  or GhbClientes into CIcloudMapearDatabase, CicloudBE/DbModel, or updating the
  database Markdown documentation in cicloud_agentes/docs/01-base-de-datos/.
---

# 🔄 CICLOUD — Sincronización y Mapeo de Base de Datos

<span style="background:#047857;color:#fff;padding:2px 8px;border-radius:10px;font-size:0.8em;font-weight:700">SQL Server ➔ EF Core 8</span> <span style="background:#6d28d9;color:#fff;padding:2px 8px;border-radius:10px;font-size:0.8em;font-weight:700">Linux Scaffold</span>

Mantiene sincronizados SQL Server local, `CIcloudMapearDatabase`, `CicloudBE/DbModel` y la documentación en `docs/01-base-de-datos/`.

> [!IMPORTANT]
> **Ahorro de tokens:** mapear únicamente **`CICLOUD_HSP_REG_AYACUCHO`** (plantilla canónica de `CICLOUD_RIS_PANGOA` y `CICLOUD_RS_JUNIN`) y **`GhbClientes`**. Jamás commitear credenciales reales ni archivos `.bak`.

---

## ⚙️ Procedimiento en Fedora Linux (`dotnet ef`)

| Paso | Acción | Comando / Destino |
| :---: | :--- | :--- |
| **1** | **Verificar CLI EF Core** | `dotnet ef --version` *(instalar si falta: `dotnet tool install --global dotnet-ef`)* |
| **2** | **Scaffold Tenant (`CICLOUD`)** | Ejecutar en `CIcloudMapearDatabase/MapearBaseDatos` *(ver bloque abajo)* |
| **3** | **Scaffold Central (`GhbClientes`)** | Ejecutar en `CIcloudMapearDatabase/MapearBaseDatos` *(ver bloque abajo)* |
| **4** | **Sincronizar hacia `CicloudBE`** | Revisar `git diff --stat` y copiar solo entidades nuevas/modificadas a `CicloudBE/DbModel/`, preservando constructores parciales de multitenancy |
| **5** | **Actualizar Documentación** | Reflejar cambios en [`docs/01-base-de-datos/`](../../../docs/01-base-de-datos/README.md) y compilar `DbModel.csproj` |

```bash
# Desde CIcloudMapearDatabase/MapearBaseDatos:
dotnet ef dbcontext scaffold "Name=DbCicloud" Microsoft.EntityFrameworkCore.SqlServer \
  --output-dir CICLOUD --data-annotations --context _CicloudContext --no-pluralize --force

dotnet ef dbcontext scaffold "Name=DbClientes" Microsoft.EntityFrameworkCore.SqlServer \
  --output-dir GhbClientes --data-annotations --context _dbClientesContext --no-pluralize --force

# Validar compilación en CicloudBE:
dotnet build /home/flehuar/Proyectos/CICLOUD/CicloudBE/DbModel/DbModel.csproj --no-restore -v minimal --nologo
```
