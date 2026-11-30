🏠 [**Inicio**](../../README.md) · 🏗️ [**Arquitectura**](../00-arquitectura-general.md) · 🗄️ [**Índice BD**](./README.md) · 🔌 [**Contratos API**](../02-contratos-api/README.md) · 📦 [**Proyectos**](../04-proyectos/README.md) · 📐 [**ADRs**](../05-decisiones-adr/README.md)

# 🗄️ Base de Datos — Centro de Documentación SQL Server

<span style="background:#1d4ed8;color:#ffffff;padding:2px 9px;border-radius:12px;font-size:0.82em;font-weight:700">SQL Server Local</span> <span style="background:#047857;color:#ffffff;padding:2px 9px;border-radius:12px;font-size:0.82em;font-weight:700">Multitenant Dinámico</span> <span style="background:#6d28d9;color:#ffffff;padding:2px 9px;border-radius:12px;font-size:0.82em;font-weight:700">Optimizado para Bajo Consumo de Tokens</span>

Documentación extraída directamente de **SQL Server (`localhost`)** para consultar **tablas, tipos de datos, llaves foráneas, vistas y firmas de procedimientos almacenados** sin abrir decenas de clases en `CicloudBE/DbModel/` ni escanear bases de datos duplicadas.

> [!IMPORTANT]
> **Regla de Oro para Ahorro de Tokens:** **`CICLOUD_HSP_REG_AYACUCHO`** es la plantilla canónica y el *superset* estructural de **`CICLOUD_RIS_PANGOA`** y **`CICLOUD_RS_JUNIN`**. Nunca escanees las 3 bases por separado salvo diagnóstico puntual de datos en una institución específica.

---

## 📊 Inventario Comparativo en SQL Server Local

| Base de Datos | Rol en el Ecosistema | 🗂️ Tablas | 👁️ Vistas | ⚙️ SPs | 🧮 Funciones | 🔔 Triggers | Estado de Mapeo |
| :--- | :--- | :---: | :---: | :---: | :---: | :---: | :---: |
| **`CICLOUD_HSP_REG_AYACUCHO`** | **Tenant Canónico (Plantilla)** | **84** | **36** | **102** | **2** | **2** | <span style="background:#047857;color:#ffffff;padding:2px 9px;border-radius:12px;font-size:0.82em;font-weight:700">Mapeada 100%</span> |
| **`CICLOUD_RIS_PANGOA`** | Tenant Institucional | 83 | 36 | 94 | 1 | 0 | <span style="background:#1d4ed8;color:#ffffff;padding:2px 9px;border-radius:12px;font-size:0.82em;font-weight:700">Cubierta por Plantilla</span> |
| **`CICLOUD_RS_JUNIN`** | Tenant Institucional | 82 | 36 | 95 | 1 | 1 | <span style="background:#1d4ed8;color:#ffffff;padding:2px 9px;border-radius:12px;font-size:0.82em;font-weight:700">Cubierta por Plantilla</span> |
| **`GhbClientes`** | **BD Central (Clientes / Reportes)** | **6** | **1** | **1** | **0** | **0** | <span style="background:#6d28d9;color:#ffffff;padding:2px 9px;border-radius:12px;font-size:0.82em;font-weight:700">Mapeada 100%</span> |

---

## 📚 Catálogo de Documentos en esta Carpeta

| Documento | Contenido Clave | ¿Cuándo consultarlo? |
| :--- | :--- | :--- |
| 🗂️ [**`esquema-cicloud-tablas.md`**](./esquema-cicloud-tablas.md) | **84 tablas**, tipos SQL, nulabilidad, **PKs**, **FKs** e índices de `_CicloudContext` | Al crear/modificar entidades, repositorios, queries EF Core o DTOs |
| ⚡ [**`esquema-cicloud-vistas-sps.md`**](./esquema-cicloud-vistas-sps.md) | **36 vistas** (`V*`), **102 SPs** con parámetros, **2 funciones** y **2 triggers** | Al consumir vistas o procedimientos almacenados desde `Repository/` |
| 🏢 [**`esquema-ghbclientes.md`**](./esquema-ghbclientes.md) | Esquema completo de **`GhbClientes`** (`instituciones`, `reportes_institucion`, `marcaciones`, `error`) | Al tocar multitenancy, plantillas Excel, reportes por cliente o log de relojes |
| 🔀 [**`multitenancy.md`**](./multitenancy.md) | Flujo de cabecera `Institucion`, `API/dataBase.json` y cadenas de conexión | Al configurar nuevas instituciones o diagnosticar conexión dinámica |
| 🐧 [**`carpeta-virtual-fedora.md`**](./carpeta-virtual-fedora.md) | Configuración de Apache (`httpd` + SELinux) y script post-restauración de rutas | Al restaurar `GhbClientes` en Fedora Linux o probar descarga de reportes |

---

## 🎯 Guía de Consulta Quirúrgica (Mínimos Tokens)

1. **Buscar una tabla específica:** `grep -n "### .*dbo.Empleado" esquema-cicloud-tablas.md` y leer solo las ~20 líneas de esa sección.
2. **Buscar un SP o Vista:** `grep -ni "Programacion" esquema-cicloud-vistas-sps.md`.
3. **Ver el SQL interno de un único objeto** *(solo si la tarea exige revisar su lógica interna)*:
   ```sql
   SELECT OBJECT_DEFINITION(OBJECT_ID(N'dbo.NombreDelProcedimientoOVista'));
   ```
