🏠 [**Inicio**](../../README.md) · 🏗️ [**Arquitectura**](../00-arquitectura-general.md) · 🗄️ [**Índice BD**](./README.md) · 🔌 [**Contratos API**](../02-contratos-api/README.md) · 📦 [**Proyectos**](../04-proyectos/README.md) · 📐 [**ADRs**](../05-decisiones-adr/README.md)

# 🗄️ Esquema Completo — `GhbClientes` (BD Central)

<span style="background:#1d4ed8;color:#ffffff;padding:2px 9px;border-radius:12px;font-size:0.82em;font-weight:700">SQL Server 2019+</span> <span style="background:#047857;color:#ffffff;padding:2px 9px;border-radius:12px;font-size:0.82em;font-weight:700">GhbClientes</span> <span style="background:#6d28d9;color:#ffffff;padding:2px 9px;border-radius:12px;font-size:0.82em;font-weight:700">DbModel.GhbClientes._dbClientesContext</span> <span style="background:#b45309;color:#ffffff;padding:2px 9px;border-radius:12px;font-size:0.82em;font-weight:700">6 Tablas</span> <span style="background:#0f766e;color:#ffffff;padding:2px 9px;border-radius:12px;font-size:0.82em;font-weight:700">2 Relaciones FK</span>

Base de datos **central y transversal** compartida por todas las instituciones: administra el catálogo de clientes, plantillas/rutas de reportes, bitácora de errores y recepción de marcaciones biométricas.

> [!TIP]
> **Búsqueda rápida (humanos y agentes):** usa el **Índice Maestro** para saltar directo a cualquier tabla, o ejecuta `grep -n "### .*NombreTabla" esquema-cicloud-tablas.md` para leer únicamente el bloque requerido.

## 📊 Resumen Estructural

| Métrica | Cantidad | Detalle |
| :--- | :---: | :--- |
| **Tablas de Usuario** | **6** | Esquemas representados en `GhbClientes` |
| **Llaves Foráneas (FK)** | **2** | Relaciones de integridad referencial activas |
| **Índices Secundarios** | **1** | Índices `UNIQUE` y de rendimiento no-PK |

---

## 🧭 Índice Maestro de Tablas

| # | Tabla | 🔑 Clave Primaria (PK) | Cols | 🔗 Relaciones salientes (`FK →`) |
| :---: | :--- | :--- | :---: | :--- |
| **1** | [**`dbo.instituciones`**](#dbo-instituciones) | **`id`** | **9** | — |
| **2** | [**`dbo.reglas_programacion`**](#dbo-reglas_programacion) | **`id`** | **7** | — |
| **3** | [**`dbo.reportes`**](#dbo-reportes) | **`id`** | **9** | — |
| **4** | [**`dbo.reportes_institucion`**](#dbo-reportes_institucion) | **`id`** | **13** | 🔗 `dbo.instituciones`<br>🔗 `dbo.reportes` |
| **5** | [**`err.error`**](#err-error) | **`id`** | **4** | — |
| **6** | [**`his.marcaciones`**](#his-marcaciones) | **`id`** | **4** | — |

---

## 📋 Diccionario Detallado por Tabla

<a id="dbo-instituciones"></a>

### 🗂️ `dbo.instituciones`

| Columna | Tipo SQL | Nulo | Claves, Relaciones y Valor por Defecto |
| :--- | :--- | :---: | :--- |
| **`id`** | `int` | 🟢 **No** | 🔑 **PK** · ⚡ **IDENTITY** |
| `nombre` | `varchar(100)` | ⚪ *Sí* | — |
| `nombre_comercial` | `varchar(100)` | ⚪ *Sí* | — |
| `url_back_end` | `varchar(MAX)` | ⚪ *Sí* | — |
| `url_front_end` | `varchar(MAX)` | ⚪ *Sí* | — |
| `imagen` | `varchar(100)` | ⚪ *Sí* | — |
| `orden` | `int` | ⚪ *Sí* | — |
| `id_status` | `bit` | ⚪ *Sí* | — |
| `databasename` | `nvarchar(128)` | ⚪ *Sí* | — |

<a id="dbo-reglas_programacion"></a>

### 🗂️ `dbo.reglas_programacion`

| Columna | Tipo SQL | Nulo | Claves, Relaciones y Valor por Defecto |
| :--- | :--- | :---: | :--- |
| **`id`** | `int` | 🟢 **No** | 🔑 **PK** · ⚡ **IDENTITY** |
| `codigo` | `varchar(50)` | 🟢 **No** | — |
| `nombre` | `varchar(100)` | 🟢 **No** | — |
| `descripcion` | `varchar(300)` | 🟢 **No** | — |
| `parametros_default` | `nvarchar(MAX)` | ⚪ *Sí* | — |
| `es_bloqueante_default` | `bit` | ⚪ *Sí* | ⚙️ Default: `((1))` |
| `estado` | `bit` | ⚪ *Sí* | ⚙️ Default: `((1))` |

**Índices adicionales:** 🟣 **UNIQUE** `UQ__reglas_p__40F9A2060881836A` (`codigo`)

<a id="dbo-reportes"></a>

### 🗂️ `dbo.reportes`

| Columna | Tipo SQL | Nulo | Claves, Relaciones y Valor por Defecto |
| :--- | :--- | :---: | :--- |
| **`id`** | `int` | 🟢 **No** | 🔑 **PK** · ⚡ **IDENTITY** |
| `nombre` | `varchar(100)` | 🟢 **No** | — |
| `formato` | `varchar(100)` | ⚪ *Sí* | — |
| `estado` | `bit` | ⚪ *Sí* | — |
| `user_create` | `int` | ⚪ *Sí* | — |
| `user_update` | `int` | ⚪ *Sí* | — |
| `date_create` | `datetime` | ⚪ *Sí* | — |
| `date_update` | `datetime` | ⚪ *Sí* | — |
| `menu_consulta` | `bit` | ⚪ *Sí* | — |

<a id="dbo-reportes_institucion"></a>

### 🗂️ `dbo.reportes_institucion`

| Columna | Tipo SQL | Nulo | Claves, Relaciones y Valor por Defecto |
| :--- | :--- | :---: | :--- |
| **`id`** | `int` | 🟢 **No** | 🔑 **PK** · ⚡ **IDENTITY** |
| **`id_reporte`** | `int` | 🟢 **No** | 🔗 **FK** → `dbo.reportes.id` |
| **`id_institucion`** | `int` | 🟢 **No** | 🔗 **FK** → `dbo.instituciones.id` |
| `ruta_origen` | `varchar(200)` | ⚪ *Sí* | — |
| `ruta_destino` | `varchar(200)` | ⚪ *Sí* | — |
| `url_archivo` | `varchar(200)` | ⚪ *Sí* | — |
| `estado` | `bit` | 🟢 **No** | ⚙️ Default: `((0))` |
| `user_create` | `int` | ⚪ *Sí* | — |
| `user_update` | `int` | ⚪ *Sí* | — |
| `date_create` | `datetime` | ⚪ *Sí* | — |
| `date_update` | `datetime` | ⚪ *Sí* | — |
| `header` | `nvarchar(MAX)` | ⚪ *Sí* | — |
| `footer` | `nvarchar(MAX)` | ⚪ *Sí* | — |

<a id="err-error"></a>

### 🗂️ `err.error`

| Columna | Tipo SQL | Nulo | Claves, Relaciones y Valor por Defecto |
| :--- | :--- | :---: | :--- |
| **`id`** | `int` | 🟢 **No** | 🔑 **PK** · ⚡ **IDENTITY** |
| `fechaRegistro` | `datetime` | ⚪ *Sí* | — |
| `mensaje` | `nvarchar(MAX)` | ⚪ *Sí* | — |
| `mensaje1` | `nvarchar(MAX)` | ⚪ *Sí* | — |

<a id="his-marcaciones"></a>

### 🗂️ `his.marcaciones`

| Columna | Tipo SQL | Nulo | Claves, Relaciones y Valor por Defecto |
| :--- | :--- | :---: | :--- |
| **`id`** | `int` | 🟢 **No** | 🔑 **PK** · ⚡ **IDENTITY** |
| `fechaRegistro` | `datetime` | ⚪ *Sí* | — |
| `contenido` | `nvarchar(MAX)` | ⚪ *Sí* | — |
| `sn` | `nvarchar(MAX)` | ⚪ *Sí* | — |

---

## ⚡ Vistas y Procedimientos Almacenados (`GhbClientes`)

### 👁️ Vistas (`1`)

| Vista | 🔗 Tablas Base | Cols | 📋 Columnas Expuestas |
| :--- | :--- | :---: | :--- |
| **`dbo.V_reporte`** | `dbo.reportes`<br>`dbo.reportes_institucion` | **16** | `id`, `id_reporte`, `id_institucion`, `nombre`, `formato`, `url_archivo`<br>`ruta_origen`, `ruta_destino`, `header`, `footer`, `estado`, `menu_consulta`<br>`user_create`, `user_update`, `date_create`, `date_update` |

### ⚙️ Procedimientos Almacenados (`1`)

| Procedimiento | Params | 📥 Firma de Parámetros |
| :--- | :---: | :--- |
| **`his.registrarMarcacion`** | **7** | **`@IdInstitucion`** `int` · **`@IdReloj`** `int` · **`@Emp_code`** `varchar(20)`<br>**`@Punch_time`** `datetime` · **`@TerminalSn`** `varchar(50)` · **`@TerminalAlias`** `varchar(50)`<br>**`@AreaAlias`** `varchar(50)` |
