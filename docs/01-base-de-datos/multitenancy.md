🏠 [**Inicio**](../../README.md) · 🏗️ [**Arquitectura**](../00-arquitectura-general.md) · 🗄️ [**Índice BD**](./README.md) · 🔌 [**Contratos API**](../02-contratos-api/README.md) · 📦 [**Proyectos**](../04-proyectos/README.md) · 📐 [**ADRs**](../05-decisiones-adr/README.md)

# 🔀 Multitenancy y Conexión Local — CICLOUD

<span style="background:#047857;color:#ffffff;padding:2px 9px;border-radius:12px;font-size:0.82em;font-weight:700">Multitenant Dinámico</span> <span style="background:#1d4ed8;color:#ffffff;padding:2px 9px;border-radius:12px;font-size:0.82em;font-weight:700">Cabecera HTTP: Institucion</span> <span style="background:#6d28d9;color:#ffffff;padding:2px 9px;border-radius:12px;font-size:0.82em;font-weight:700">EF Core 8</span>

---

## ⚙️ Flujo de Resolución de Base de Datos por Petición

```mermaid
sequenceDiagram
    autonumber
    participant C as 💻 Cliente (Angular / Móvil)
    participant A as 🛡️ CicloudBE (Program.cs)
    participant J as 📄 API/dataBase.json
    participant T as 🗄️ SQL Tenant (_CicloudContext)
    participant G as 🏢 GhbClientes (_dbClientesContext)

    C->>A: HTTP Request + Header "Institucion: 13" + Bearer JWT
    A->>J: UtilDatabase.getDataBaseName("13")
    J-->>A: "CICLOUD_HSP_REG_AYACUCHO"
    A->>T: Sustituye InitialCatalog en cadena de conexión
    A->>G: Consulta transversal (reportes / instituciones / logs)
    T-->>A: Datos aislados del tenant
    A-->>C: Respuesta DTO estandarizada
```

> [!IMPORTANT]
> **Fallback por defecto:** si una petición no envía la cabecera `Institucion`, `CicloudBE` utiliza el valor `"2"` (**`CicloudDemo`**) definido en `CicloudBE/API/dataBase.json`.

---

## 🏥 Instituciones Disponibles en tu SQL Server Local (`localhost`)

| ID (`Institucion`) | Clave en `dataBase.json` | Base de Datos Local | Estado | Rol Documental |
| :---: | :--- | :--- | :---: | :--- |
| **`13`** | `CICLOUD_HSP_REG_AYACUCHO` | **`CICLOUD_HSP_REG_AYACUCHO`** | <span style="background:#047857;color:#fff;padding:2px 8px;border-radius:10px;font-size:0.8em;font-weight:700">🟢 ONLINE</span> | **Plantilla Canónica Documentada** |
| **`4`** | `Cicloud_RIS_Pangoa` | **`CICLOUD_RIS_PANGOA`** | <span style="background:#047857;color:#fff;padding:2px 8px;border-radius:10px;font-size:0.8em;font-weight:700">🟢 ONLINE</span> | Misma estructura que plantilla |
| **`17`** | `CICLOUD_RS_JUNIN` | **`CICLOUD_RS_JUNIN`** | <span style="background:#047857;color:#fff;padding:2px 8px;border-radius:10px;font-size:0.8em;font-weight:700">🟢 ONLINE</span> | Misma estructura que plantilla |
| *Central* | *(fija en `DbClientes`)* | **`GhbClientes`** | <span style="background:#6d28d9;color:#fff;padding:2px 8px;border-radius:10px;font-size:0.8em;font-weight:700">🟣 CENTRAL</span> | Documentada en [`esquema-ghbclientes.md`](./esquema-ghbclientes.md) |

---

## 🔐 Plantilla de Conexión Local (Sin Secretos)

> [!WARNING]
> **Seguridad:** nunca guardes contraseñas reales en archivos rastreados por Git. Usa únicamente `appsettings.Development.json` local (ignorado) o variables de entorno.

```ini
# Contexto Tenant (_CicloudContext)
Server=localhost;Database=CICLOUD_HSP_REG_AYACUCHO;User Id=sa;Password=<SQL_PASSWORD>;TrustServerCertificate=True;Encrypt=False;

# Contexto Central (_dbClientesContext)
Server=localhost;Database=GhbClientes;User Id=sa;Password=<SQL_PASSWORD>;TrustServerCertificate=True;Encrypt=False;
```

---

## ✅ Reglas Innegociables de Multitenencia

| Regla | Estado | Detalle Técnico |
| :--- | :---: | :--- |
| **Cero nombres de BD hardcodeados** | 🔴 **Prohibido** | Nunca escribir `USE [...]` ni nombres de BD en repositorios o consultas LINQ/SQL |
| **Uso obligatorio de `_CicloudContext`** | 🟢 **Requerido** | Garantiza aislamiento total de datos entre clientes por petición HTTP |
| **Inyección automática en clientes** | 🟢 **Requerido** | Angular lo envía vía `auth-interceptor.ts` y Móvil vía `NetworkClient.kt` |
