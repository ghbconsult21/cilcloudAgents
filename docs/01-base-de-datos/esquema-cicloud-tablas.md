🏠 [**Inicio**](../../README.md) · 🏗️ [**Arquitectura**](../00-arquitectura-general.md) · 🗄️ [**Índice BD**](./README.md) · 🔌 [**Contratos API**](../02-contratos-api/README.md) · 📦 [**Proyectos**](../04-proyectos/README.md) · 📐 [**ADRs**](../05-decisiones-adr/README.md)

# 🗄️ Esquema de Tablas — `CICLOUD_HSP_REG_AYACUCHO`

<span style="background:#1d4ed8;color:#ffffff;padding:2px 9px;border-radius:12px;font-size:0.82em;font-weight:700">SQL Server 2019+</span> <span style="background:#047857;color:#ffffff;padding:2px 9px;border-radius:12px;font-size:0.82em;font-weight:700">CICLOUD_HSP_REG_AYACUCHO</span> <span style="background:#6d28d9;color:#ffffff;padding:2px 9px;border-radius:12px;font-size:0.82em;font-weight:700">DbModel.CICLOUD._CicloudContext</span> <span style="background:#b45309;color:#ffffff;padding:2px 9px;border-radius:12px;font-size:0.82em;font-weight:700">84 Tablas</span> <span style="background:#0f766e;color:#ffffff;padding:2px 9px;border-radius:12px;font-size:0.82em;font-weight:700">179 Relaciones FK</span>

**Plantilla canónica de tablas** para las bases de datos *tenant* del ecosistema (`CICLOUD_HSP_REG_AYACUCHO`, `CICLOUD_RIS_PANGOA`, `CICLOUD_RS_JUNIN` y demás instituciones registradas en `CicloudBE/API/dataBase.json`).

> [!TIP]
> **Búsqueda rápida (humanos y agentes):** usa el **Índice Maestro** para saltar directo a cualquier tabla, o ejecuta `grep -n "### .*NombreTabla" esquema-cicloud-tablas.md` para leer únicamente el bloque requerido.

## 📊 Resumen Estructural

| Métrica | Cantidad | Detalle |
| :--- | :---: | :--- |
| **Tablas de Usuario** | **84** | Esquemas representados en `CICLOUD_HSP_REG_AYACUCHO` |
| **Llaves Foráneas (FK)** | **179** | Relaciones de integridad referencial activas |
| **Índices Secundarios** | **14** | Índices `UNIQUE` y de rendimiento no-PK |

---

## 🧭 Índice Maestro de Tablas

| # | Tabla | 🔑 Clave Primaria (PK) | Cols | 🔗 Relaciones salientes (`FK →`) |
| :---: | :--- | :--- | :---: | :--- |
| **1** | [**`access.form_permissions`**](#access-form_permissions) | **`id`** | **10** | 🔗 `access.role` |
| **2** | [**`access.horario_establecimiento_area`**](#access-horario_establecimiento_area) | **`id`** | **9** | 🔗 `organizacion.area`<br>🔗 `organizacion.establecimiento`<br>🔗 `organizacion.horario` |
| **3** | [**`access.menu`**](#access-menu) | **`id`** | **14** | 🔗 `access.menu`<br>🔗 `configuracion.status` |
| **4** | [**`access.menu_role`**](#access-menu_role) | **`id`** | **8** | 🔗 `access.menu`<br>🔗 `access.role`<br>🔗 `configuracion.status` |
| **5** | [**`access.role`**](#access-role) | **`id`** | **8** | 🔗 `configuracion.status` |
| **6** | [**`access.user`**](#access-user) | **`id`** | **13** | 🔗 `access.role`<br>🔗 `configuracion.status`<br>🔗 `person.person` |
| **7** | [**`configuracion.configuracion`**](#configuracion-configuracion) | **`id`** | **10** | 🔗 `configuracion.status` |
| **8** | [**`configuracion.html_template`**](#configuracion-html_template) | **`id`** | **13** | — |
| **9** | [**`configuracion.restriccion_type_control`**](#configuracion-restriccion_type_control) | **`id`** | **6** | — |
| **10** | [**`configuracion.status`**](#configuracion-status) | **`id`** | **6** | — |
| **11** | [**`dbo.sysdiagrams`**](#dbo-sysdiagrams) | **`diagram_id`** | **5** | — |
| **12** | [**`error.error`**](#error-error) | **`id`** | **19** | — |
| **13** | [**`log.historico_marcaciones`**](#log-historico_marcaciones) | **`Id`** | **12** | — |
| **14** | [**`log.MarcarionReloj`**](#log-marcarionreloj) | **`id`** | **34** | — |
| **15** | [**`log.user_sesion`**](#log-user_sesion) | **`id`** | **10** | — |
| **16** | [**`organizacion.actividad`**](#organizacion-actividad) | **`id`** | **7** | — |
| **17** | [**`organizacion.area`**](#organizacion-area) | **`id`** | **8** | 🔗 `configuracion.status` |
| **18** | [**`organizacion.cargo`**](#organizacion-cargo) | **`id`** | **10** | 🔗 `configuracion.status` |
| **19** | [**`organizacion.colegio_profesional`**](#organizacion-colegio_profesional) | **`id`** | **8** | — |
| **20** | [**`organizacion.concepto_asistencia`**](#organizacion-concepto_asistencia) | **`id`** | **19** | 🔗 `configuracion.status` |
| **21** | [**`organizacion.condicion_hospital`**](#organizacion-condicion_hospital) | **`id`** | **7** | 🔗 `configuracion.status` |
| **22** | [**`organizacion.especialidad`**](#organizacion-especialidad) | **`id`** | **7** | — |
| **23** | [**`organizacion.establecimiento`**](#organizacion-establecimiento) | **`Id`** | **14** | 🔗 `configuracion.status`<br>🔗 `organizacion.establecimiento_categoria`<br>🔗 `organizacion.microred` |
| **24** | [**`organizacion.establecimiento_area_actividad`**](#organizacion-establecimiento_area_actividad) | **`id`** | **9** | 🔗 `organizacion.actividad`<br>🔗 `organizacion.area`<br>🔗 `organizacion.establecimiento` |
| **25** | [**`organizacion.establecimiento_area_guardia`**](#organizacion-establecimiento_area_guardia) | **`id`** | **8** | 🔗 `organizacion.area`<br>🔗 `organizacion.establecimiento` |
| **26** | [**`organizacion.establecimiento_categoria`**](#organizacion-establecimiento_categoria) | **`id`** | **8** | 🔗 `configuracion.status` |
| **27** | [**`organizacion.horario`**](#organizacion-horario) | **`id`** | **29** | 🔗 `configuracion.status`<br>🔗 `organizacion.concepto_asistencia`<br>🔗 `organizacion.tipo_labor` |
| **28** | [**`organizacion.horario_concepto_asistencia`**](#organizacion-horario_concepto_asistencia) | **`id`** | **14** | 🔗 `configuracion.status`<br>🔗 `organizacion.concepto_asistencia`<br>🔗 `organizacion.horario` |
| **29** | [**`organizacion.licencia`**](#organizacion-licencia) | **`id`** | **11** | — |
| **30** | [**`organizacion.microred`**](#organizacion-microred) | **`id`** | **8** | 🔗 `configuracion.status` |
| **31** | [**`organizacion.nivel`**](#organizacion-nivel) | **`id`** | **8** | 🔗 `configuracion.status` |
| **32** | [**`organizacion.organizacion`**](#organizacion-organizacion) | **`id`** | **10** | — |
| **33** | [**`organizacion.periodo_anio`**](#organizacion-periodo_anio) | **`id`** | **6** | — |
| **34** | [**`organizacion.periodo_mes`**](#organizacion-periodo_mes) | **`id`** | **8** | 🔗 `organizacion.periodo_anio` |
| **35** | [**`organizacion.periodo_vigencia`**](#organizacion-periodo_vigencia) | **`id`** | **9** | — |
| **36** | [**`organizacion.regimen`**](#organizacion-regimen) | **`id`** | **8** | 🔗 `configuracion.status` |
| **37** | [**`organizacion.restriccion`**](#organizacion-restriccion) | **`id`** | **14** | 🔗 `access.menu`<br>🔗 `access.menu_role`<br>🔗 `access.role`<br>🔗 `configuracion.restriccion_type_control`<br>🔗 `configuracion.status`<br>🔗 `organizacion.restriccion_type` |
| **38** | [**`organizacion.restriccion_type`**](#organizacion-restriccion_type) | **`id`** | **6** | — |
| **39** | [**`organizacion.tipo_documento`**](#organizacion-tipo_documento) | **`id`** | **9** | — |
| **40** | [**`organizacion.tipo_labor`**](#organizacion-tipo_labor) | **`id`** | **9** | — |
| **41** | [**`organizacion.tipo_plan`**](#organizacion-tipo_plan) | **`id`** | **8** | 🔗 `configuracion.status` |
| **42** | [**`organizacion.tipo_seguro`**](#organizacion-tipo_seguro) | **`id`** | **8** | 🔗 `configuracion.status` |
| **43** | [**`person.person`**](#person-person) | **`id`** | **17** | 🔗 `configuracion.status`<br>🔗 `person.person_gender`<br>🔗 `person.person_type`<br>🔗 `person.person_type_document` |
| **44** | [**`person.person_direction`**](#person-person_direction) | **`id`** | **9** | 🔗 `configuracion.status`<br>🔗 `person.person`<br>🔗 `person.person_type_direction` |
| **45** | [**`person.person_email`**](#person-person_email) | **`id`** | **9** | 🔗 `configuracion.status`<br>🔗 `person.person`<br>🔗 `person.person_type_email` |
| **46** | [**`person.person_gender`**](#person-person_gender) | **`id`** | **7** | — |
| **47** | [**`person.person_phone`**](#person-person_phone) | **`id`** | **9** | 🔗 `configuracion.status`<br>🔗 `person.person`<br>🔗 `person.person_type_phone` |
| **48** | [**`person.person_type`**](#person-person_type) | **`id`** | **6** | — |
| **49** | [**`person.person_type_direction`**](#person-person_type_direction) | **`id`** | **6** | — |
| **50** | [**`person.person_type_document`**](#person-person_type_document) | **`id`** | **8** | — |
| **51** | [**`person.person_type_email`**](#person-person_type_email) | **`id`** | **6** | — |
| **52** | [**`person.person_type_phone`**](#person-person_type_phone) | **`id`** | **6** | — |
| **53** | [**`reclamo.reclamo`**](#reclamo-reclamo) | **`id`** | **20** | 🔗 `organizacion.establecimiento`<br>🔗 `person.person`<br>🔗 `reclamo.reclamo`<br>🔗 `reclamo.reclamo_estado`<br>🔗 `reclamo.tipo_reclamo`<br>🔗 `rrhh.empleado` |
| **54** | [**`reclamo.reclamo_estado`**](#reclamo-reclamo_estado) | **`id`** | **8** | — |
| **55** | [**`reclamo.reclamo_evidencias`**](#reclamo-reclamo_evidencias) | **`id`** | **8** | 🔗 `reclamo.reclamo` |
| **56** | [**`reclamo.tipo_reclamo`**](#reclamo-tipo_reclamo) | **`id`** | **8** | 🔗 `configuracion.status` |
| **57** | [**`rrhh.concepto_planilla`**](#rrhh-concepto_planilla) | **`id`** | **8** | — |
| **58** | [**`rrhh.configuracion_regla_programacion`**](#rrhh-configuracion_regla_programacion) | **`id`** | **7** | — |
| **59** | [**`rrhh.contrato_estado`**](#rrhh-contrato_estado) | **`id`** | **7** | — |
| **60** | [**`rrhh.costo_horario_nivel`**](#rrhh-costo_horario_nivel) | **`id`** | **10** | 🔗 `configuracion.status`<br>🔗 `organizacion.cargo`<br>🔗 `organizacion.horario`<br>🔗 `organizacion.nivel` |
| **61** | [**`rrhh.empleado`**](#rrhh-empleado) | **`id`** | **34** | 🔗 `configuracion.status`<br>🔗 `organizacion.area`<br>🔗 `organizacion.cargo`<br>🔗 `organizacion.colegio_profesional`<br>🔗 `organizacion.condicion_hospital`<br>🔗 `organizacion.especialidad`<br>🔗 `organizacion.establecimiento`<br>🔗 `organizacion.microred`<br>🔗 `organizacion.nivel`<br>🔗 `organizacion.regimen`<br>🔗 `organizacion.tipo_plan`<br>🔗 `person.person`<br>🔗 `rrhh.sistema_pensiones` |
| **62** | [**`rrhh.Empleado_Concepto_Planilla`**](#rrhh-empleado_concepto_planilla) | **`id`** | **11** | 🔗 `rrhh.concepto_planilla`<br>🔗 `rrhh.empleado` |
| **63** | [**`rrhh.empleado_contrato`**](#rrhh-empleado_contrato) | **`id`** | **30** | 🔗 `organizacion.colegio_profesional`<br>🔗 `organizacion.condicion_hospital`<br>🔗 `organizacion.especialidad`<br>🔗 `organizacion.establecimiento`<br>🔗 `organizacion.microred`<br>🔗 `organizacion.nivel`<br>🔗 `organizacion.regimen`<br>🔗 `organizacion.tipo_documento`<br>🔗 `organizacion.tipo_plan`<br>🔗 `person.person`<br>🔗 `rrhh.contrato_estado`<br>🔗 `rrhh.empleado`<br>🔗 `rrhh.motivo_cese`<br>🔗 `rrhh.sistema_pensiones` |
| **64** | [**`rrhh.motivo_cese`**](#rrhh-motivo_cese) | **`id`** | **7** | — |
| **65** | [**`rrhh.periodo_programacion`**](#rrhh-periodo_programacion) | **`id`** | **13** | 🔗 `organizacion.area`<br>🔗 `organizacion.establecimiento`<br>🔗 `organizacion.microred`<br>🔗 `rrhh.periodo_programacion_estado` |
| **66** | [**`rrhh.periodo_programacion_detalle`**](#rrhh-periodo_programacion_detalle) | **`id`** | **8** | 🔗 `rrhh.periodo_programacion`<br>🔗 `rrhh.periodo_programacion_estado` |
| **67** | [**`rrhh.periodo_programacion_estado`**](#rrhh-periodo_programacion_estado) | **`id`** | **9** | — |
| **68** | [**`rrhh.programacion_horaria_empleado`**](#rrhh-programacion_horaria_empleado) | **`id`** | **21** | 🔗 `organizacion.actividad`<br>🔗 `organizacion.cargo`<br>🔗 `organizacion.establecimiento`<br>🔗 `organizacion.horario`<br>🔗 `organizacion.microred`<br>🔗 `organizacion.nivel`<br>🔗 `organizacion.regimen`<br>🔗 `person.person`<br>🔗 `rrhh.empleado`<br>🔗 `rrhh.periodo_programacion` |
| **69** | [**`rrhh.programacion_horaria_empleado_consolidado`**](#rrhh-programacion_horaria_empleado_consolidado) | **`id`** | **48** | 🔗 `organizacion.cargo`<br>🔗 `organizacion.concepto_asistencia`<br>🔗 `organizacion.establecimiento`<br>🔗 `organizacion.horario`<br>🔗 `organizacion.microred`<br>🔗 `organizacion.nivel`<br>🔗 `organizacion.regimen`<br>🔗 `person.person`<br>🔗 `rrhh.empleado`<br>🔗 `rrhh.periodo_programacion`<br>🔗 `rrhh.solicitud_tipo_cambio` |
| **70** | [**`rrhh.sistema_pensiones`**](#rrhh-sistema_pensiones) | **`id`** | **7** | — |
| **71** | [**`rrhh.solicitud_cambio`**](#rrhh-solicitud_cambio) | **`id`** | **18** | 🔗 `organizacion.area`<br>🔗 `organizacion.establecimiento`<br>🔗 `organizacion.microred`<br>🔗 `rrhh.solicitud_cambio_estado`<br>🔗 `rrhh.solicitud_tipo_cambio` |
| **72** | [**`rrhh.solicitud_cambio_detalle`**](#rrhh-solicitud_cambio_detalle) | **`id`** | **20** | 🔗 `organizacion.actividad`<br>🔗 `organizacion.area`<br>🔗 `organizacion.establecimiento`<br>🔗 `organizacion.horario`<br>🔗 `organizacion.microred`<br>🔗 `rrhh.programacion_horaria_empleado_consolidado`<br>🔗 `rrhh.solicitud_cambio`<br>🔗 `rrhh.solicitud_cambio_estado` |
| **73** | [**`rrhh.solicitud_cambio_estado`**](#rrhh-solicitud_cambio_estado) | **`id`** | **9** | — |
| **74** | [**`rrhh.solicitud_licencia`**](#rrhh-solicitud_licencia) | **`id`** | **25** | 🔗 `organizacion.area`<br>🔗 `organizacion.cargo`<br>🔗 `organizacion.condicion_hospital`<br>🔗 `organizacion.establecimiento`<br>🔗 `organizacion.horario`<br>🔗 `organizacion.nivel`<br>🔗 `organizacion.regimen`<br>🔗 `organizacion.tipo_documento`<br>🔗 `person.person`<br>🔗 `rrhh.empleado`<br>🔗 `rrhh.solicitud_licencia_estado`<br>🔗 `rrhh.solicitud_licencia_tipo_solicitud` |
| **75** | [**`rrhh.solicitud_licencia_detalle`**](#rrhh-solicitud_licencia_detalle) | **`id`** | **10** | 🔗 `person.person`<br>🔗 `rrhh.empleado`<br>🔗 `rrhh.solicitud_licencia_estado` |
| **76** | [**`rrhh.solicitud_licencia_estado`**](#rrhh-solicitud_licencia_estado) | **`id`** | **9** | — |
| **77** | [**`rrhh.solicitud_licencia_tipo_solicitud`**](#rrhh-solicitud_licencia_tipo_solicitud) | **`id`** | **7** | — |
| **78** | [**`rrhh.solicitud_tipo_cambio`**](#rrhh-solicitud_tipo_cambio) | **`id`** | **7** | — |
| **79** | [**`rrhh.user_establecimiento`**](#rrhh-user_establecimiento) | **`id`** | **9** | 🔗 `access.user`<br>🔗 `configuracion.status`<br>🔗 `organizacion.establecimiento`<br>🔗 `person.person` |
| **80** | [**`rrhh.user_establecimiento_area`**](#rrhh-user_establecimiento_area) | **`id`** | **10** | 🔗 `access.user`<br>🔗 `organizacion.area`<br>🔗 `organizacion.establecimiento`<br>🔗 `person.person` |
| **81** | [**`ubigge.ubigee_country`**](#ubigge-ubigee_country) | **`id`** | **10** | 🔗 `configuracion.status` |
| **82** | [**`ubigge.ubigee_departament`**](#ubigge-ubigee_departament) | **`id`** | **7** | 🔗 `ubigge.ubigee_country` |
| **83** | [**`ubigge.ubigee_district`**](#ubigge-ubigee_district) | **`id`** | **9** | 🔗 `ubigge.ubigee_country`<br>🔗 `ubigge.ubigee_departament`<br>🔗 `ubigge.ubigee_province` |
| **84** | [**`ubigge.ubigee_province`**](#ubigge-ubigee_province) | **`id`** | **8** | 🔗 `ubigge.ubigee_country`<br>🔗 `ubigge.ubigee_departament` |

---

## 📋 Diccionario Detallado por Tabla

<a id="access-form_permissions"></a>

### 🗂️ `access.form_permissions`

| Columna | Tipo SQL | Nulo | Claves, Relaciones y Valor por Defecto |
| :--- | :--- | :---: | :--- |
| **`id`** | `int` | 🟢 **No** | 🔑 **PK** · ⚡ **IDENTITY** |
| **`id_role`** | `smallint` | ⚪ *Sí* | 🔗 **FK** → `access.role.id` |
| `id_form` | `int` | ⚪ *Sí* | — |
| `form` | `varchar(50)` | ⚪ *Sí* | — |
| `element` | `varchar(30)` | ⚪ *Sí* | — |
| `estado` | `bit` | ⚪ *Sí* | ⚙️ Default: `((0))` |
| `user_create` | `int` | ⚪ *Sí* | — |
| `user_update` | `int` | ⚪ *Sí* | — |
| `date_create` | `datetime` | ⚪ *Sí* | — |
| `date_update` | `datetime` | ⚪ *Sí* | — |

<a id="access-horario_establecimiento_area"></a>

### 🗂️ `access.horario_establecimiento_area`

| Columna | Tipo SQL | Nulo | Claves, Relaciones y Valor por Defecto |
| :--- | :--- | :---: | :--- |
| **`id`** | `int` | 🟢 **No** | 🔑 **PK** · ⚡ **IDENTITY** |
| **`id_establecimiento`** | `int` | ⚪ *Sí* | 🔗 **FK** → `organizacion.establecimiento.Id` |
| **`id_area`** | `int` | ⚪ *Sí* | 🔗 **FK** → `organizacion.area.id` |
| **`id_horario`** | `int` | ⚪ *Sí* | 🔗 **FK** → `organizacion.horario.id` |
| `user_create` | `int` | ⚪ *Sí* | — |
| `user_update` | `int` | ⚪ *Sí* | — |
| `date_create` | `datetime` | ⚪ *Sí* | — |
| `date_update` | `datetime` | ⚪ *Sí* | — |
| `cantidad_permitida` | `int` | ⚪ *Sí* | — |

<a id="access-menu"></a>

### 🗂️ `access.menu`

| Columna | Tipo SQL | Nulo | Claves, Relaciones y Valor por Defecto |
| :--- | :--- | :---: | :--- |
| **`id`** | `smallint` | 🟢 **No** | 🔑 **PK** · ⚡ **IDENTITY** |
| `name` | `nvarchar(255)` | ⚪ *Sí* | ⚙️ Default: `(NULL)` |
| `description` | `nvarchar(MAX)` | ⚪ *Sí* | — |
| `icon` | `nvarchar(MAX)` | ⚪ *Sí* | — |
| `datatarget` | `nvarchar(MAX)` | ⚪ *Sí* | — |
| `url` | `nvarchar(MAX)` | ⚪ *Sí* | — |
| `padre` | `int` | 🟢 **No** | — |
| **`id_status`** | `smallint` | 🟢 **No** | 🔗 **FK** → `configuracion.status.id` |
| **`MenuModelid`** | `smallint` | ⚪ *Sí* | 🔗 **FK** → `access.menu.id` · ⚙️ Default: `(NULL)` |
| `user_create` | `int` | ⚪ *Sí* | — |
| `user_update` | `int` | ⚪ *Sí* | — |
| `date_create` | `datetime` | ⚪ *Sí* | — |
| `date_update` | `datetime` | ⚪ *Sí* | — |
| `orden` | `int` | ⚪ *Sí* | — |

**Índices adicionales:** 🟣 **UNIQUE** `menu$IX_menu_name` (`name`)

<a id="access-menu_role"></a>

### 🗂️ `access.menu_role`

| Columna | Tipo SQL | Nulo | Claves, Relaciones y Valor por Defecto |
| :--- | :--- | :---: | :--- |
| **`id`** | `smallint` | 🟢 **No** | 🔑 **PK** · ⚡ **IDENTITY** |
| **`id_menu`** | `smallint` | 🟢 **No** | 🔗 **FK** → `access.menu.id` |
| **`id_role`** | `smallint` | 🟢 **No** | 🔗 **FK** → `access.role.id` |
| **`id_status`** | `smallint` | 🟢 **No** | 🔗 **FK** → `configuracion.status.id` |
| `user_create` | `int` | ⚪ *Sí* | — |
| `user_update` | `int` | ⚪ *Sí* | — |
| `date_create` | `datetime` | ⚪ *Sí* | — |
| `date_update` | `datetime` | ⚪ *Sí* | — |

<a id="access-role"></a>

### 🗂️ `access.role`

| Columna | Tipo SQL | Nulo | Claves, Relaciones y Valor por Defecto |
| :--- | :--- | :---: | :--- |
| **`id`** | `smallint` | 🟢 **No** | 🔑 **PK** · ⚡ **IDENTITY** |
| `description` | `nvarchar(255)` | ⚪ *Sí* | ⚙️ Default: `(NULL)` |
| `function` | `nvarchar(MAX)` | ⚪ *Sí* | — |
| **`id_status`** | `smallint` | 🟢 **No** | 🔗 **FK** → `configuracion.status.id` |
| `user_create` | `int` | ⚪ *Sí* | — |
| `user_update` | `int` | ⚪ *Sí* | — |
| `date_create` | `datetime` | ⚪ *Sí* | — |
| `date_update` | `datetime` | ⚪ *Sí* | — |

**Índices adicionales:** 🟣 **UNIQUE** `role$IX_role_description` (`description`)

<a id="access-user"></a>

### 🗂️ `access.user`

| Columna | Tipo SQL | Nulo | Claves, Relaciones y Valor por Defecto |
| :--- | :--- | :---: | :--- |
| **`id`** | `int` | 🟢 **No** | 🔑 **PK** · ⚡ **IDENTITY** |
| **`id_person`** | `int` | 🟢 **No** | 🔗 **FK** → `person.person.id` |
| `username` | `nvarchar(50)` | ⚪ *Sí* | ⚙️ Default: `(NULL)` |
| `password` | `nvarchar(MAX)` | ⚪ *Sí* | — |
| `change_password` | `bit` | ⚪ *Sí* | — |
| `email` | `nvarchar(80)` | ⚪ *Sí* | ⚙️ Default: `(NULL)` |
| **`id_role`** | `smallint` | 🟢 **No** | 🔗 **FK** → `access.role.id` |
| **`id_status`** | `smallint` | 🟢 **No** | 🔗 **FK** → `configuracion.status.id` |
| `identificador_celular` | `varchar(50)` | ⚪ *Sí* | — |
| `user_create` | `int` | ⚪ *Sí* | — |
| `user_update` | `int` | ⚪ *Sí* | — |
| `date_create` | `datetime` | ⚪ *Sí* | — |
| `date_update` | `datetime` | ⚪ *Sí* | — |

**Índices adicionales:** 🟣 **UNIQUE** `user$IX_user_email` (`email`) · 🟣 **UNIQUE** `user$IX_user_username` (`username`)

<a id="configuracion-configuracion"></a>

### 🗂️ `configuracion.configuracion`

| Columna | Tipo SQL | Nulo | Claves, Relaciones y Valor por Defecto |
| :--- | :--- | :---: | :--- |
| **`id`** | `smallint` | 🟢 **No** | 🔑 **PK** · ⚡ **IDENTITY** |
| `descripcion` | `nvarchar(100)` | ⚪ *Sí* | ⚙️ Default: `(NULL)` |
| `value_1` | `nvarchar(MAX)` | ⚪ *Sí* | — |
| `value_2` | `nvarchar(MAX)` | ⚪ *Sí* | — |
| `value_3` | `nvarchar(MAX)` | ⚪ *Sí* | — |
| **`id_status`** | `smallint` | 🟢 **No** | 🔗 **FK** → `configuracion.status.id` |
| `user_create` | `int` | ⚪ *Sí* | — |
| `user_update` | `int` | ⚪ *Sí* | — |
| `date_create` | `datetime` | ⚪ *Sí* | — |
| `date_update` | `datetime` | ⚪ *Sí* | — |

<a id="configuracion-html_template"></a>

### 🗂️ `configuracion.html_template`

| Columna | Tipo SQL | Nulo | Claves, Relaciones y Valor por Defecto |
| :--- | :--- | :---: | :--- |
| **`id`** | `int` | 🟢 **No** | 🔑 **PK** · ⚡ **IDENTITY** |
| `title` | `nvarchar(50)` | ⚪ *Sí* | ⚙️ Default: `(NULL)` |
| `style` | `nvarchar(MAX)` | ⚪ *Sí* | — |
| `html_header` | `nvarchar(MAX)` | ⚪ *Sí* | — |
| `html_body` | `nvarchar(MAX)` | ⚪ *Sí* | — |
| `html_footer` | `nvarchar(MAX)` | ⚪ *Sí* | — |
| `content` | `nvarchar(MAX)` | ⚪ *Sí* | — |
| `content_1` | `nvarchar(MAX)` | ⚪ *Sí* | — |
| `content_2` | `nvarchar(MAX)` | ⚪ *Sí* | — |
| `user_create` | `int` | ⚪ *Sí* | — |
| `user_update` | `int` | ⚪ *Sí* | — |
| `date_create` | `datetime` | ⚪ *Sí* | — |
| `date_update` | `datetime` | ⚪ *Sí* | — |

<a id="configuracion-restriccion_type_control"></a>

### 🗂️ `configuracion.restriccion_type_control`

| Columna | Tipo SQL | Nulo | Claves, Relaciones y Valor por Defecto |
| :--- | :--- | :---: | :--- |
| **`id`** | `smallint` | 🟢 **No** | 🔑 **PK** · ⚡ **IDENTITY** |
| `description` | `nvarchar(MAX)` | ⚪ *Sí* | — |
| `user_create` | `int` | ⚪ *Sí* | — |
| `user_update` | `int` | ⚪ *Sí* | — |
| `date_create` | `datetime` | ⚪ *Sí* | — |
| `date_update` | `datetime` | ⚪ *Sí* | — |

<a id="configuracion-status"></a>

### 🗂️ `configuracion.status`

| Columna | Tipo SQL | Nulo | Claves, Relaciones y Valor por Defecto |
| :--- | :--- | :---: | :--- |
| **`id`** | `smallint` | 🟢 **No** | 🔑 **PK** · ⚡ **IDENTITY** |
| `description` | `nvarchar(255)` | ⚪ *Sí* | ⚙️ Default: `(NULL)` |
| `user_create` | `int` | ⚪ *Sí* | — |
| `user_update` | `int` | ⚪ *Sí* | — |
| `date_create` | `datetime` | ⚪ *Sí* | — |
| `date_update` | `datetime` | ⚪ *Sí* | — |

**Índices adicionales:** 🟣 **UNIQUE** `status$IX_status_description` (`description`)

<a id="dbo-sysdiagrams"></a>

### 🗂️ `dbo.sysdiagrams`

| Columna | Tipo SQL | Nulo | Claves, Relaciones y Valor por Defecto |
| :--- | :--- | :---: | :--- |
| `name` | `sysname` | 🟢 **No** | — |
| `principal_id` | `int` | 🟢 **No** | — |
| **`diagram_id`** | `int` | 🟢 **No** | 🔑 **PK** · ⚡ **IDENTITY** |
| `version` | `int` | ⚪ *Sí* | — |
| `definition` | `varbinary(MAX)` | ⚪ *Sí* | — |

**Índices adicionales:** 🟣 **UNIQUE** `UK_principal_name` (`principal_id, name`)

<a id="error-error"></a>

### 🗂️ `error.error`

| Columna | Tipo SQL | Nulo | Claves, Relaciones y Valor por Defecto |
| :--- | :--- | :---: | :--- |
| **`id`** | `bigint` | 🟢 **No** | 🔑 **PK** · ⚡ **IDENTITY** |
| `url` | `nvarchar(MAX)` | ⚪ *Sí* | — |
| `controller` | `nvarchar(200)` | ⚪ *Sí* | — |
| `ip` | `nvarchar(100)` | ⚪ *Sí* | — |
| `method` | `nvarchar(20)` | ⚪ *Sí* | — |
| `user_agent` | `nvarchar(150)` | ⚪ *Sí* | — |
| `host` | `nvarchar(MAX)` | ⚪ *Sí* | — |
| `class_component` | `varchar(100)` | ⚪ *Sí* | — |
| `function_name` | `varchar(100)` | ⚪ *Sí* | — |
| `line_number` | `int` | 🟢 **No** | — |
| `error` | `nvarchar(MAX)` | ⚪ *Sí* | — |
| `StackTrace` | `nvarchar(MAX)` | ⚪ *Sí* | — |
| `status` | `smallint` | 🟢 **No** | — |
| `request` | `nvarchar(MAX)` | ⚪ *Sí* | — |
| `error_code` | `int` | 🟢 **No** | — |
| `user_create` | `int` | ⚪ *Sí* | — |
| `user_update` | `int` | ⚪ *Sí* | — |
| `date_create` | `datetime` | ⚪ *Sí* | — |
| `date_update` | `datetime` | ⚪ *Sí* | — |

<a id="log-historico_marcaciones"></a>

### 🗂️ `log.historico_marcaciones`

| Columna | Tipo SQL | Nulo | Claves, Relaciones y Valor por Defecto |
| :--- | :--- | :---: | :--- |
| **`Id`** | `bigint` | 🟢 **No** | 🔑 **PK** · ⚡ **IDENTITY** |
| `Nro_Documento` | `varchar(20)` | ⚪ *Sí* | — |
| `Nombre_Completo` | `varchar(160)` | ⚪ *Sí* | — |
| `Procesado` | `bit` | ⚪ *Sí* | ⚙️ Default: `((0))` |
| `Valido` | `bit` | ⚪ *Sí* | ⚙️ Default: `((0))` |
| `Fecha` | `date` | ⚪ *Sí* | — |
| `Marca` | `datetime` | ⚪ *Sí* | — |
| `Comentario` | `varchar(100)` | ⚪ *Sí* | — |
| `user_create` | `int` | ⚪ *Sí* | — |
| `user_update` | `int` | ⚪ *Sí* | — |
| `date_create` | `datetime` | ⚪ *Sí* | — |
| `date_update` | `datetime` | ⚪ *Sí* | — |

<a id="log-marcarionreloj"></a>

### 🗂️ `log.MarcarionReloj`

| Columna | Tipo SQL | Nulo | Claves, Relaciones y Valor por Defecto |
| :--- | :--- | :---: | :--- |
| **`id`** | `bigint` | 🟢 **No** | 🔑 **PK** · ⚡ **IDENTITY** |
| `id_reloj` | `bigint` | 🟢 **No** | — |
| `emp_code` | `nvarchar(20)` | 🟢 **No** | — |
| `punch_time` | `datetime2` | 🟢 **No** | — |
| `punch_state` | `nvarchar(5)` | 🟢 **No** | — |
| `verify_type` | `int` | 🟢 **No** | — |
| `work_code` | `nvarchar(20)` | ⚪ *Sí* | — |
| `terminal_sn` | `nvarchar(50)` | ⚪ *Sí* | — |
| `terminal_alias` | `nvarchar(50)` | ⚪ *Sí* | — |
| `area_alias` | `varchar(100)` | ⚪ *Sí* | — |
| `longitude` | `float` | ⚪ *Sí* | — |
| `latitude` | `float` | ⚪ *Sí* | — |
| `gps_location` | `nvarchar(MAX)` | ⚪ *Sí* | — |
| `mobile` | `nvarchar(50)` | ⚪ *Sí* | — |
| `source` | `smallint` | ⚪ *Sí* | — |
| `purpose` | `smallint` | ⚪ *Sí* | — |
| `crc` | `nvarchar(100)` | ⚪ *Sí* | — |
| `is_attendance` | `smallint` | ⚪ *Sí* | — |
| `reserved` | `nvarchar(100)` | ⚪ *Sí* | — |
| `upload_time` | `datetime2` | ⚪ *Sí* | — |
| `sync_status` | `smallint` | ⚪ *Sí* | — |
| `sync_time` | `datetime2` | ⚪ *Sí* | — |
| `is_mask` | `smallint` | ⚪ *Sí* | — |
| `temperature` | `numeric(4,1)` | ⚪ *Sí* | — |
| `emp_id` | `int` | ⚪ *Sí* | — |
| `terminal_id` | `int` | ⚪ *Sí* | — |
| `company_code` | `nvarchar(50)` | ⚪ *Sí* | — |
| `Procesado` | `bit` | ⚪ *Sí* | ⚙️ Default: `((0))` |
| `leido` | `bit` | ⚪ *Sí* | ⚙️ Default: `((0))` |
| `user_create` | `int` | ⚪ *Sí* | — |
| `user_update` | `int` | ⚪ *Sí* | — |
| `date_create` | `datetime` | ⚪ *Sí* | — |
| `date_update` | `datetime` | ⚪ *Sí* | — |
| `grupo` | `varchar(100)` | ⚪ *Sí* | — |

**Índices adicionales:** 🔵 **INDEX** `IX_MarcarionReloj_EmpCode_PunchTime` (`emp_code, punch_time`)

<a id="log-user_sesion"></a>

### 🗂️ `log.user_sesion`

| Columna | Tipo SQL | Nulo | Claves, Relaciones y Valor por Defecto |
| :--- | :--- | :---: | :--- |
| **`id`** | `bigint` | 🟢 **No** | 🔑 **PK** · ⚡ **IDENTITY** |
| `id_user` | `int` | 🟢 **No** | — |
| `ip` | `nvarchar(MAX)` | ⚪ *Sí* | — |
| `browser` | `nvarchar(MAX)` | ⚪ *Sí* | — |
| `token` | `nvarchar(MAX)` | ⚪ *Sí* | — |
| `token_refresh` | `nvarchar(MAX)` | ⚪ *Sí* | — |
| `user_create` | `int` | ⚪ *Sí* | — |
| `user_update` | `int` | ⚪ *Sí* | — |
| `date_create` | `datetime` | ⚪ *Sí* | — |
| `date_update` | `datetime` | ⚪ *Sí* | — |

<a id="organizacion-actividad"></a>

### 🗂️ `organizacion.actividad`

| Columna | Tipo SQL | Nulo | Claves, Relaciones y Valor por Defecto |
| :--- | :--- | :---: | :--- |
| **`id`** | `int` | 🟢 **No** | 🔑 **PK** · ⚡ **IDENTITY** |
| `codigo` | `varchar(20)` | 🟢 **No** | — |
| `descripcion` | `varchar(100)` | 🟢 **No** | — |
| `user_create` | `int` | ⚪ *Sí* | — |
| `user_update` | `int` | ⚪ *Sí* | — |
| `date_create` | `datetime` | ⚪ *Sí* | ⚙️ Default: `(getdate())` |
| `date_update` | `datetime` | ⚪ *Sí* | ⚙️ Default: `(getdate())` |

<a id="organizacion-area"></a>

### 🗂️ `organizacion.area`

| Columna | Tipo SQL | Nulo | Claves, Relaciones y Valor por Defecto |
| :--- | :--- | :---: | :--- |
| **`id`** | `int` | 🟢 **No** | 🔑 **PK** · ⚡ **IDENTITY** |
| `code` | `nvarchar(20)` | ⚪ *Sí* | ⚙️ Default: `(NULL)` |
| `name` | `varchar(200)` | ⚪ *Sí* | — |
| **`id_status`** | `smallint` | 🟢 **No** | 🔗 **FK** → `configuracion.status.id` |
| `user_create` | `int` | ⚪ *Sí* | — |
| `user_update` | `int` | ⚪ *Sí* | — |
| `date_create` | `datetime` | ⚪ *Sí* | — |
| `date_update` | `datetime` | ⚪ *Sí* | — |

<a id="organizacion-cargo"></a>

### 🗂️ `organizacion.cargo`

| Columna | Tipo SQL | Nulo | Claves, Relaciones y Valor por Defecto |
| :--- | :--- | :---: | :--- |
| **`id`** | `int` | 🟢 **No** | 🔑 **PK** · ⚡ **IDENTITY** |
| `code` | `nvarchar(30)` | ⚪ *Sí* | ⚙️ Default: `(NULL)` |
| `description` | `nvarchar(50)` | ⚪ *Sí* | ⚙️ Default: `(NULL)` |
| `color` | `nvarchar(30)` | ⚪ *Sí* | ⚙️ Default: `(NULL)` |
| `detalle` | `nvarchar(MAX)` | ⚪ *Sí* | — |
| **`id_status`** | `smallint` | 🟢 **No** | 🔗 **FK** → `configuracion.status.id` |
| `user_create` | `int` | ⚪ *Sí* | — |
| `user_update` | `int` | ⚪ *Sí* | — |
| `date_create` | `datetime` | ⚪ *Sí* | — |
| `date_update` | `datetime` | ⚪ *Sí* | — |

<a id="organizacion-colegio_profesional"></a>

### 🗂️ `organizacion.colegio_profesional`

| Columna | Tipo SQL | Nulo | Claves, Relaciones y Valor por Defecto |
| :--- | :--- | :---: | :--- |
| **`id`** | `int` | 🟢 **No** | 🔑 **PK** · ⚡ **IDENTITY** |
| `codigo` | `varchar(20)` | ⚪ *Sí* | — |
| `descripcion` | `varchar(100)` | ⚪ *Sí* | — |
| `user_create` | `int` | ⚪ *Sí* | — |
| `user_update` | `int` | ⚪ *Sí* | — |
| `date_create` | `datetime` | ⚪ *Sí* | — |
| `date_update` | `datetime` | ⚪ *Sí* | — |
| `id_status` | `int` | ⚪ *Sí* | — |

<a id="organizacion-concepto_asistencia"></a>

### 🗂️ `organizacion.concepto_asistencia`

| Columna | Tipo SQL | Nulo | Claves, Relaciones y Valor por Defecto |
| :--- | :--- | :---: | :--- |
| **`id`** | `smallint` | 🟢 **No** | 🔑 **PK** · ⚡ **IDENTITY** |
| `code` | `nvarchar(MAX)` | ⚪ *Sí* | — |
| `description` | `nvarchar(MAX)` | ⚪ *Sí* | — |
| **`id_status`** | `smallint` | 🟢 **No** | 🔗 **FK** → `configuracion.status.id` |
| `user_create` | `int` | ⚪ *Sí* | — |
| `user_update` | `int` | ⚪ *Sí* | — |
| `date_create` | `datetime` | ⚪ *Sí* | — |
| `date_update` | `datetime` | ⚪ *Sí* | — |
| `BackGroundColor` | `nvarchar(50)` | ⚪ *Sí* | — |
| `TextColor` | `nvarchar(50)` | ⚪ *Sí* | — |
| `rango_minuto_inicio` | `int` | ⚪ *Sí* | — |
| `rango_minuto_fin` | `int` | ⚪ *Sí* | — |
| `falta_injustificada` | `bit` | 🟢 **No** | ⚙️ Default: `((0))` |
| `dias_falta` | `int` | 🟢 **No** | ⚙️ Default: `((1))` |
| `descuento_dia` | `int` | ⚪ *Sí* | — |
| `descuento_hora` | `int` | ⚪ *Sí* | — |
| `descuento_minuto` | `int` | ⚪ *Sí* | — |
| `tipo_evaluacion` | `varchar(20)` | ⚪ *Sí* | — |
| `cuenta_tardanza` | `bit` | ⚪ *Sí* | — |

<a id="organizacion-condicion_hospital"></a>

### 🗂️ `organizacion.condicion_hospital`

| Columna | Tipo SQL | Nulo | Claves, Relaciones y Valor por Defecto |
| :--- | :--- | :---: | :--- |
| **`id`** | `int` | 🟢 **No** | 🔑 **PK** · ⚡ **IDENTITY** |
| `description` | `nvarchar(20)` | ⚪ *Sí* | ⚙️ Default: `(NULL)` |
| **`id_status`** | `smallint` | 🟢 **No** | 🔗 **FK** → `configuracion.status.id` |
| `user_create` | `int` | ⚪ *Sí* | — |
| `user_update` | `int` | ⚪ *Sí* | — |
| `date_create` | `datetime` | ⚪ *Sí* | — |
| `date_update` | `datetime` | ⚪ *Sí* | — |

<a id="organizacion-especialidad"></a>

### 🗂️ `organizacion.especialidad`

| Columna | Tipo SQL | Nulo | Claves, Relaciones y Valor por Defecto |
| :--- | :--- | :---: | :--- |
| **`id`** | `int` | 🟢 **No** | 🔑 **PK** · ⚡ **IDENTITY** |
| `codigo` | `varchar(100)` | ⚪ *Sí* | — |
| `descripcion` | `varchar(100)` | ⚪ *Sí* | — |
| `user_create` | `int` | ⚪ *Sí* | — |
| `user_update` | `int` | ⚪ *Sí* | — |
| `date_create` | `datetime` | ⚪ *Sí* | — |
| `date_update` | `datetime` | ⚪ *Sí* | — |

<a id="organizacion-establecimiento"></a>

### 🗂️ `organizacion.establecimiento`

| Columna | Tipo SQL | Nulo | Claves, Relaciones y Valor por Defecto |
| :--- | :--- | :---: | :--- |
| **`Id`** | `int` | 🟢 **No** | 🔑 **PK** · ⚡ **IDENTITY** |
| `code` | `nvarchar(100)` | ⚪ *Sí* | ⚙️ Default: `(NULL)` |
| `name` | `nvarchar(100)` | ⚪ *Sí* | ⚙️ Default: `(NULL)` |
| **`id_status`** | `smallint` | 🟢 **No** | 🔗 **FK** → `configuracion.status.id` |
| **`id_microred`** | `int` | ⚪ *Sí* | 🔗 **FK** → `organizacion.microred.id` |
| `codigo_susalud` | `varchar(50)` | ⚪ *Sí* | — |
| **`id_categoria`** | `int` | ⚪ *Sí* | 🔗 **FK** → `organizacion.establecimiento_categoria.id` |
| `name_susalud` | `varchar(50)` | ⚪ *Sí* | — |
| `user_create` | `int` | ⚪ *Sí* | — |
| `user_update` | `int` | ⚪ *Sí* | — |
| `date_create` | `datetime` | ⚪ *Sí* | — |
| `date_update` | `datetime` | ⚪ *Sí* | — |
| `color_text` | `varchar(50)` | ⚪ *Sí* | — |
| `background_color` | `varchar(50)` | ⚪ *Sí* | — |

<a id="organizacion-establecimiento_area_actividad"></a>

### 🗂️ `organizacion.establecimiento_area_actividad`

| Columna | Tipo SQL | Nulo | Claves, Relaciones y Valor por Defecto |
| :--- | :--- | :---: | :--- |
| **`id`** | `int` | 🟢 **No** | 🔑 **PK** · ⚡ **IDENTITY** |
| **`id_establecimiento`** | `int` | ⚪ *Sí* | 🔗 **FK** → `organizacion.establecimiento.Id` |
| **`id_area`** | `int` | ⚪ *Sí* | 🔗 **FK** → `organizacion.area.id` |
| **`id_actividad`** | `int` | ⚪ *Sí* | 🔗 **FK** → `organizacion.actividad.id` |
| `estado` | `bit` | 🟢 **No** | ⚙️ Default: `((1))` |
| `user_create` | `int` | ⚪ *Sí* | — |
| `user_update` | `int` | ⚪ *Sí* | — |
| `date_create` | `datetime` | ⚪ *Sí* | ⚙️ Default: `(getdate())` |
| `date_update` | `datetime` | ⚪ *Sí* | ⚙️ Default: `(getdate())` |

<a id="organizacion-establecimiento_area_guardia"></a>

### 🗂️ `organizacion.establecimiento_area_guardia`

| Columna | Tipo SQL | Nulo | Claves, Relaciones y Valor por Defecto |
| :--- | :--- | :---: | :--- |
| **`id`** | `int` | 🟢 **No** | 🔑 **PK** · ⚡ **IDENTITY** |
| **`id_establecimiento`** | `int` | 🟢 **No** | 🔗 **FK** → `organizacion.establecimiento.Id` |
| **`id_area`** | `int` | 🟢 **No** | 🔗 **FK** → `organizacion.area.id` |
| `tope_guardia` | `int` | 🟢 **No** | ⚙️ Default: `((0))` |
| `user_create` | `int` | ⚪ *Sí* | — |
| `user_update` | `int` | ⚪ *Sí* | — |
| `date_create` | `datetime` | ⚪ *Sí* | — |
| `date_update` | `datetime` | ⚪ *Sí* | — |

<a id="organizacion-establecimiento_categoria"></a>

### 🗂️ `organizacion.establecimiento_categoria`

| Columna | Tipo SQL | Nulo | Claves, Relaciones y Valor por Defecto |
| :--- | :--- | :---: | :--- |
| **`id`** | `int` | 🟢 **No** | 🔑 **PK** · ⚡ **IDENTITY** |
| `codigo` | `varchar(10)` | ⚪ *Sí* | — |
| `descripcion` | `varchar(100)` | ⚪ *Sí* | — |
| `user_create` | `int` | ⚪ *Sí* | — |
| `user_update` | `int` | ⚪ *Sí* | — |
| `date_create` | `datetime` | ⚪ *Sí* | — |
| `date_update` | `datetime` | ⚪ *Sí* | — |
| **`id_status`** | `smallint` | ⚪ *Sí* | 🔗 **FK** → `configuracion.status.id` |

<a id="organizacion-horario"></a>

### 🗂️ `organizacion.horario`

| Columna | Tipo SQL | Nulo | Claves, Relaciones y Valor por Defecto |
| :--- | :--- | :---: | :--- |
| **`id`** | `int` | 🟢 **No** | 🔑 **PK** · ⚡ **IDENTITY** |
| `code` | `nvarchar(20)` | ⚪ *Sí* | ⚙️ Default: `(NULL)` |
| `description` | `nvarchar(100)` | ⚪ *Sí* | ⚙️ Default: `(NULL)` |
| `hour_start` | `datetime2` | 🟢 **No** | — |
| `hour_end` | `datetime2` | 🟢 **No** | — |
| `hour_start_opening` | `datetime2` | 🟢 **No** | — |
| `hour_start_close` | `datetime2` | 🟢 **No** | — |
| `hour_end_opening` | `datetime2` | 🟢 **No** | — |
| `hour_end_close` | `datetime2` | 🟢 **No** | — |
| `tiempo` | `float` | 🟢 **No** | — |
| `con_costo` | `bit` | ⚪ *Sí* | — |
| **`id_status`** | `smallint` | 🟢 **No** | 🔗 **FK** → `configuracion.status.id` |
| `vacaciones` | `bit` | ⚪ *Sí* | ⚙️ Default: `((0))` |
| `dia_no_laborable` | `bit` | ⚪ *Sí* | — |
| `dia_comun` | `bit` | 🟢 **No** | ⚙️ Default: `((0))` |
| **`id_concepto_asistencia_defecto`** | `smallint` | ⚪ *Sí* | 🔗 **FK** → `organizacion.concepto_asistencia.id` |
| `user_create` | `int` | ⚪ *Sí* | — |
| `user_update` | `int` | ⚪ *Sí* | — |
| `date_create` | `datetime` | ⚪ *Sí* | — |
| `date_update` | `datetime` | ⚪ *Sí* | — |
| `dia_siguiente` | `bit` | ⚪ *Sí* | — |
| `contar_por` | `int` | ⚪ *Sí* | ⚙️ Default: `((0))` |
| `susalud` | `bit` | 🟢 **No** | ⚙️ Default: `((1))` |
| **`id_tipo_labor`** | `int` | ⚪ *Sí* | 🔗 **FK** → `organizacion.tipo_labor.id` |
| `is_guardia` | `bit` | 🟢 **No** | ⚙️ Default: `((0))` |
| `dias_falta_injustificada` | `float` | ⚪ *Sí* | — |
| `es_remoto` | `bit` | ⚪ *Sí* | — |
| `id_concepto_asistencia_falta_injustificada` | `smallint` | ⚪ *Sí* | — |
| `is_reten` | `bit` | ⚪ *Sí* | ⚙️ Default: `((0))` |

<a id="organizacion-horario_concepto_asistencia"></a>

### 🗂️ `organizacion.horario_concepto_asistencia`

| Columna | Tipo SQL | Nulo | Claves, Relaciones y Valor por Defecto |
| :--- | :--- | :---: | :--- |
| **`id`** | `int` | 🟢 **No** | 🔑 **PK** · ⚡ **IDENTITY** |
| **`id_horario`** | `int` | ⚪ *Sí* | 🔗 **FK** → `organizacion.horario.id` |
| **`id_concepto_asistencia`** | `smallint` | ⚪ *Sí* | 🔗 **FK** → `organizacion.concepto_asistencia.id` |
| `hora_apertura` | `datetime` | ⚪ *Sí* | — |
| `hora_cierre` | `datetime` | ⚪ *Sí* | — |
| **`id_estatus`** | `smallint` | ⚪ *Sí* | 🔗 **FK** → `configuracion.status.id` |
| `user_create` | `int` | ⚪ *Sí* | — |
| `user_update` | `int` | ⚪ *Sí* | — |
| `date_create` | `datetime` | ⚪ *Sí* | — |
| `date_update` | `datetime` | ⚪ *Sí* | — |
| `hora_maxima_ingreso_sin_desc` | `datetime` | ⚪ *Sí* | — |
| `dias_tardanza` | `int` | 🟢 **No** | ⚙️ Default: `((0))` |
| `horas_tardanza` | `int` | 🟢 **No** | ⚙️ Default: `((0))` |
| `minutos_tardanza` | `int` | 🟢 **No** | ⚙️ Default: `((0))` |

<a id="organizacion-licencia"></a>

### 🗂️ `organizacion.licencia`

| Columna | Tipo SQL | Nulo | Claves, Relaciones y Valor por Defecto |
| :--- | :--- | :---: | :--- |
| **`id`** | `int` | 🟢 **No** | 🔑 **PK** · ⚡ **IDENTITY** |
| `tipo` | `varchar(40)` | ⚪ *Sí* | — |
| `numero_orden` | `varchar(60)` | ⚪ *Sí* | — |
| `fecha_inicio` | `datetime` | ⚪ *Sí* | — |
| `fecha_fin` | `datetime` | ⚪ *Sí* | — |
| `monto` | `decimal(8,2)` | ⚪ *Sí* | — |
| `estado` | `bit` | ⚪ *Sí* | ⚙️ Default: `((0))` |
| `user_create` | `int` | ⚪ *Sí* | — |
| `user_update` | `int` | ⚪ *Sí* | — |
| `date_create` | `datetime` | ⚪ *Sí* | — |
| `date_update` | `datetime` | ⚪ *Sí* | — |

<a id="organizacion-microred"></a>

### 🗂️ `organizacion.microred`

| Columna | Tipo SQL | Nulo | Claves, Relaciones y Valor por Defecto |
| :--- | :--- | :---: | :--- |
| **`id`** | `int` | 🟢 **No** | 🔑 **PK** · ⚡ **IDENTITY** |
| `codigo` | `varchar(20)` | ⚪ *Sí* | — |
| `descripcion` | `varchar(100)` | ⚪ *Sí* | — |
| `user_create` | `int` | ⚪ *Sí* | — |
| `user_update` | `int` | ⚪ *Sí* | — |
| `date_create` | `datetime` | ⚪ *Sí* | — |
| `date_update` | `datetime` | ⚪ *Sí* | — |
| **`id_status`** | `smallint` | ⚪ *Sí* | 🔗 **FK** → `configuracion.status.id` |

<a id="organizacion-nivel"></a>

### 🗂️ `organizacion.nivel`

| Columna | Tipo SQL | Nulo | Claves, Relaciones y Valor por Defecto |
| :--- | :--- | :---: | :--- |
| **`id`** | `int` | 🟢 **No** | 🔑 **PK** · ⚡ **IDENTITY** |
| `codigo` | `varchar(20)` | ⚪ *Sí* | — |
| `descripcion` | `nvarchar(100)` | ⚪ *Sí* | ⚙️ Default: `(NULL)` |
| **`id_status`** | `smallint` | 🟢 **No** | 🔗 **FK** → `configuracion.status.id` |
| `user_create` | `int` | ⚪ *Sí* | — |
| `user_update` | `int` | ⚪ *Sí* | — |
| `date_create` | `datetime` | ⚪ *Sí* | — |
| `date_update` | `datetime` | ⚪ *Sí* | — |

<a id="organizacion-organizacion"></a>

### 🗂️ `organizacion.organizacion`

| Columna | Tipo SQL | Nulo | Claves, Relaciones y Valor por Defecto |
| :--- | :--- | :---: | :--- |
| **`id`** | `int` | 🟢 **No** | 🔑 **PK** · ⚡ **IDENTITY** |
| `nombre` | `varchar(300)` | ⚪ *Sí* | — |
| `ruc` | `varchar(200)` | ⚪ *Sí* | — |
| `webpage` | `varchar(MAX)` | ⚪ *Sí* | — |
| `user_create` | `int` | ⚪ *Sí* | — |
| `user_update` | `int` | ⚪ *Sí* | — |
| `date_create` | `datetime` | ⚪ *Sí* | — |
| `date_update` | `datetime` | ⚪ *Sí* | — |
| `CodigoUnicoSusalud` | `varchar(50)` | ⚪ *Sí* | — |
| `NombreSusalud` | `varchar(200)` | ⚪ *Sí* | — |

<a id="organizacion-periodo_anio"></a>

### 🗂️ `organizacion.periodo_anio`

| Columna | Tipo SQL | Nulo | Claves, Relaciones y Valor por Defecto |
| :--- | :--- | :---: | :--- |
| **`id`** | `int` | 🟢 **No** | 🔑 **PK** |
| `estado` | `bit` | 🟢 **No** | — |
| `user_create` | `int` | 🟢 **No** | — |
| `user_update` | `int` | ⚪ *Sí* | — |
| `date_create` | `datetime2` | 🟢 **No** | — |
| `date_update` | `datetime2` | ⚪ *Sí* | — |

<a id="organizacion-periodo_mes"></a>

### 🗂️ `organizacion.periodo_mes`

| Columna | Tipo SQL | Nulo | Claves, Relaciones y Valor por Defecto |
| :--- | :--- | :---: | :--- |
| **`id`** | `int` | 🟢 **No** | 🔑 **PK** · ⚡ **IDENTITY** |
| **`id_anio`** | `int` | ⚪ *Sí* | 🔗 **FK** → `organizacion.periodo_anio.id` · 🔗 **FK** → `organizacion.periodo_anio.id` |
| `id_mes` | `int` | ⚪ *Sí* | — |
| `estado` | `bit` | ⚪ *Sí* | — |
| `user_create` | `int` | ⚪ *Sí* | — |
| `user_update` | `int` | ⚪ *Sí* | — |
| `date_create` | `datetime` | ⚪ *Sí* | — |
| `date_update` | `datetime` | ⚪ *Sí* | — |

<a id="organizacion-periodo_vigencia"></a>

### 🗂️ `organizacion.periodo_vigencia`

| Columna | Tipo SQL | Nulo | Claves, Relaciones y Valor por Defecto |
| :--- | :--- | :---: | :--- |
| **`id`** | `int` | 🟢 **No** | 🔑 **PK** · ⚡ **IDENTITY** |
| `anio` | `int` | ⚪ *Sí* | — |
| `mes` | `int` | ⚪ *Sí* | — |
| `descripcion` | `varchar(20)` | ⚪ *Sí* | — |
| `estado` | `bit` | ⚪ *Sí* | — |
| `user_create` | `int` | ⚪ *Sí* | — |
| `user_update` | `int` | ⚪ *Sí* | — |
| `date_create` | `datetime` | ⚪ *Sí* | — |
| `date_update` | `datetime` | ⚪ *Sí* | — |

<a id="organizacion-regimen"></a>

### 🗂️ `organizacion.regimen`

| Columna | Tipo SQL | Nulo | Claves, Relaciones y Valor por Defecto |
| :--- | :--- | :---: | :--- |
| **`id`** | `int` | 🟢 **No** | 🔑 **PK** · ⚡ **IDENTITY** |
| `code` | `nvarchar(MAX)` | ⚪ *Sí* | — |
| `description` | `nvarchar(MAX)` | ⚪ *Sí* | — |
| **`id_status`** | `smallint` | ⚪ *Sí* | 🔗 **FK** → `configuracion.status.id` · ⚙️ Default: `(NULL)` |
| `user_create` | `int` | ⚪ *Sí* | — |
| `user_update` | `int` | ⚪ *Sí* | — |
| `date_create` | `datetime` | ⚪ *Sí* | — |
| `date_update` | `datetime` | ⚪ *Sí* | — |

<a id="organizacion-restriccion"></a>

### 🗂️ `organizacion.restriccion`

| Columna | Tipo SQL | Nulo | Claves, Relaciones y Valor por Defecto |
| :--- | :--- | :---: | :--- |
| **`id`** | `int` | 🟢 **No** | 🔑 **PK** · ⚡ **IDENTITY** |
| `id_menu_role` | `smallint` | 🟢 **No** | — |
| **`id_role`** | `smallint` | 🟢 **No** | 🔗 **FK** → `access.role.id` |
| **`id_menu`** | `smallint` | 🟢 **No** | 🔗 **FK** → `access.menu.id` |
| `name` | `nvarchar(MAX)` | ⚪ *Sí* | — |
| **`id_type_restriccion`** | `smallint` | 🟢 **No** | 🔗 **FK** → `organizacion.restriccion_type.id` |
| **`id_type_restriccion_control`** | `smallint` | 🟢 **No** | 🔗 **FK** → `configuracion.restriccion_type_control.id` |
| `value` | `nvarchar(MAX)` | ⚪ *Sí* | — |
| **`id_status`** | `smallint` | 🟢 **No** | 🔗 **FK** → `configuracion.status.id` |
| **`MenuRoleModelid`** | `smallint` | ⚪ *Sí* | 🔗 **FK** → `access.menu_role.id` · ⚙️ Default: `(NULL)` |
| `user_create` | `int` | ⚪ *Sí* | — |
| `user_update` | `int` | ⚪ *Sí* | — |
| `date_create` | `datetime` | ⚪ *Sí* | — |
| `date_update` | `datetime` | ⚪ *Sí* | — |

<a id="organizacion-restriccion_type"></a>

### 🗂️ `organizacion.restriccion_type`

| Columna | Tipo SQL | Nulo | Claves, Relaciones y Valor por Defecto |
| :--- | :--- | :---: | :--- |
| **`id`** | `smallint` | 🟢 **No** | 🔑 **PK** · ⚡ **IDENTITY** |
| `description` | `nvarchar(MAX)` | ⚪ *Sí* | — |
| `user_create` | `int` | ⚪ *Sí* | — |
| `user_update` | `int` | ⚪ *Sí* | — |
| `date_create` | `datetime` | ⚪ *Sí* | — |
| `date_update` | `datetime` | ⚪ *Sí* | — |

<a id="organizacion-tipo_documento"></a>

### 🗂️ `organizacion.tipo_documento`

| Columna | Tipo SQL | Nulo | Claves, Relaciones y Valor por Defecto |
| :--- | :--- | :---: | :--- |
| **`id`** | `int` | 🟢 **No** | 🔑 **PK** · ⚡ **IDENTITY** |
| `codigo` | `varchar(10)` | ⚪ *Sí* | — |
| `descripcion` | `varchar(100)` | ⚪ *Sí* | — |
| `user_create` | `int` | ⚪ *Sí* | — |
| `user_update` | `int` | ⚪ *Sí* | — |
| `date_create` | `datetime` | ⚪ *Sí* | — |
| `date_update` | `datetime` | ⚪ *Sí* | — |
| `contrato` | `bit` | ⚪ *Sí* | — |
| `vacaciones` | `bit` | ⚪ *Sí* | — |

<a id="organizacion-tipo_labor"></a>

### 🗂️ `organizacion.tipo_labor`

| Columna | Tipo SQL | Nulo | Claves, Relaciones y Valor por Defecto |
| :--- | :--- | :---: | :--- |
| **`id`** | `int` | 🟢 **No** | 🔑 **PK** · ⚡ **IDENTITY** |
| `codigo` | `varchar(20)` | ⚪ *Sí* | — |
| `descripcion` | `varchar(100)` | ⚪ *Sí* | — |
| `color_hexadecimal` | `varchar(20)` | ⚪ *Sí* | — |
| `user_create` | `int` | ⚪ *Sí* | — |
| `user_update` | `int` | ⚪ *Sí* | — |
| `date_create` | `datetime` | ⚪ *Sí* | — |
| `date_update` | `datetime` | ⚪ *Sí* | — |
| `color_text` | `varchar(20)` | ⚪ *Sí* | — |

<a id="organizacion-tipo_plan"></a>

### 🗂️ `organizacion.tipo_plan`

| Columna | Tipo SQL | Nulo | Claves, Relaciones y Valor por Defecto |
| :--- | :--- | :---: | :--- |
| **`id`** | `int` | 🟢 **No** | 🔑 **PK** · ⚡ **IDENTITY** |
| `code` | `nvarchar(MAX)` | ⚪ *Sí* | — |
| `description` | `nvarchar(MAX)` | ⚪ *Sí* | — |
| **`id_status`** | `smallint` | 🟢 **No** | 🔗 **FK** → `configuracion.status.id` |
| `user_create` | `int` | ⚪ *Sí* | — |
| `user_update` | `int` | ⚪ *Sí* | — |
| `date_create` | `datetime` | ⚪ *Sí* | — |
| `date_update` | `datetime` | ⚪ *Sí* | — |

<a id="organizacion-tipo_seguro"></a>

### 🗂️ `organizacion.tipo_seguro`

| Columna | Tipo SQL | Nulo | Claves, Relaciones y Valor por Defecto |
| :--- | :--- | :---: | :--- |
| **`id`** | `int` | 🟢 **No** | 🔑 **PK** · ⚡ **IDENTITY** |
| `code` | `nvarchar(30)` | ⚪ *Sí* | ⚙️ Default: `(NULL)` |
| `description` | `nvarchar(30)` | ⚪ *Sí* | ⚙️ Default: `(NULL)` |
| **`id_status`** | `smallint` | 🟢 **No** | 🔗 **FK** → `configuracion.status.id` |
| `user_create` | `int` | ⚪ *Sí* | — |
| `user_update` | `int` | ⚪ *Sí* | — |
| `date_create` | `datetime` | ⚪ *Sí* | — |
| `date_update` | `datetime` | ⚪ *Sí* | — |

<a id="person-person"></a>

### 🗂️ `person.person`

| Columna | Tipo SQL | Nulo | Claves, Relaciones y Valor por Defecto |
| :--- | :--- | :---: | :--- |
| **`id`** | `int` | 🟢 **No** | 🔑 **PK** · ⚡ **IDENTITY** |
| **`id_person_type_document`** | `smallint` | 🟢 **No** | 🔗 **FK** → `person.person_type_document.id` |
| **`id_person_type`** | `smallint` | 🟢 **No** | 🔗 **FK** → `person.person_type.id` |
| `document` | `nvarchar(20)` | ⚪ *Sí* | ⚙️ Default: `(NULL)` |
| `name` | `nvarchar(50)` | ⚪ *Sí* | ⚙️ Default: `(NULL)` |
| `last_name_first` | `nvarchar(50)` | ⚪ *Sí* | ⚙️ Default: `(NULL)` |
| `last_name_second` | `nvarchar(50)` | ⚪ *Sí* | ⚙️ Default: `(NULL)` |
| `blood_type` | `nvarchar(10)` | ⚪ *Sí* | ⚙️ Default: `(NULL)` |
| `birth_date` | `datetime2` | 🟢 **No** | — |
| **`id_gender`** | `smallint` | 🟢 **No** | 🔗 **FK** → `person.person_gender.id` |
| **`id_status`** | `smallint` | 🟢 **No** | 🔗 **FK** → `configuracion.status.id` |
| `full_name` | `varchar(255)` | ⚪ *Sí* | — |
| `user_create` | `int` | ⚪ *Sí* | — |
| `user_update` | `int` | ⚪ *Sí* | — |
| `date_create` | `datetime` | ⚪ *Sí* | — |
| `date_update` | `datetime` | ⚪ *Sí* | — |
| `emp_code` | `varchar(20)` | ⚪ *Sí* | — |

**Índices adicionales:** 🟣 **UNIQUE** `UQ__person__1D810B129D3A5F9B` (`document`)

<a id="person-person_direction"></a>

### 🗂️ `person.person_direction`

| Columna | Tipo SQL | Nulo | Claves, Relaciones y Valor por Defecto |
| :--- | :--- | :---: | :--- |
| **`id`** | `int` | 🟢 **No** | 🔑 **PK** · ⚡ **IDENTITY** |
| **`id_person`** | `int` | 🟢 **No** | 🔗 **FK** → `person.person.id` |
| `description` | `nvarchar(MAX)` | ⚪ *Sí* | — |
| **`id_status`** | `smallint` | 🟢 **No** | 🔗 **FK** → `configuracion.status.id` |
| **`id_person_type_direction`** | `smallint` | 🟢 **No** | 🔗 **FK** → `person.person_type_direction.id` |
| `user_create` | `int` | ⚪ *Sí* | — |
| `user_update` | `int` | ⚪ *Sí* | — |
| `date_create` | `datetime` | ⚪ *Sí* | — |
| `date_update` | `datetime` | ⚪ *Sí* | — |

<a id="person-person_email"></a>

### 🗂️ `person.person_email`

| Columna | Tipo SQL | Nulo | Claves, Relaciones y Valor por Defecto |
| :--- | :--- | :---: | :--- |
| **`id`** | `int` | 🟢 **No** | 🔑 **PK** · ⚡ **IDENTITY** |
| **`id_person`** | `int` | 🟢 **No** | 🔗 **FK** → `person.person.id` |
| **`id_type_email`** | `smallint` | 🟢 **No** | 🔗 **FK** → `person.person_type_email.id` |
| **`id_status`** | `smallint` | 🟢 **No** | 🔗 **FK** → `configuracion.status.id` |
| `email` | `nvarchar(100)` | ⚪ *Sí* | ⚙️ Default: `(NULL)` |
| `user_create` | `int` | ⚪ *Sí* | — |
| `user_update` | `int` | ⚪ *Sí* | — |
| `date_create` | `datetime` | ⚪ *Sí* | — |
| `date_update` | `datetime` | ⚪ *Sí* | — |

**Índices adicionales:** 🟣 **UNIQUE** `person_email$IX_person_email_email` (`email`)

<a id="person-person_gender"></a>

### 🗂️ `person.person_gender`

| Columna | Tipo SQL | Nulo | Claves, Relaciones y Valor por Defecto |
| :--- | :--- | :---: | :--- |
| **`id`** | `smallint` | 🟢 **No** | 🔑 **PK** · ⚡ **IDENTITY** |
| `name` | `nvarchar(20)` | ⚪ *Sí* | ⚙️ Default: `(NULL)` |
| `code` | `nvarchar(3)` | ⚪ *Sí* | ⚙️ Default: `(NULL)` |
| `user_create` | `int` | ⚪ *Sí* | — |
| `user_update` | `int` | ⚪ *Sí* | — |
| `date_create` | `datetime` | ⚪ *Sí* | — |
| `date_update` | `datetime` | ⚪ *Sí* | — |

<a id="person-person_phone"></a>

### 🗂️ `person.person_phone`

| Columna | Tipo SQL | Nulo | Claves, Relaciones y Valor por Defecto |
| :--- | :--- | :---: | :--- |
| **`id`** | `int` | 🟢 **No** | 🔑 **PK** · ⚡ **IDENTITY** |
| **`id_person`** | `int` | 🟢 **No** | 🔗 **FK** → `person.person.id` |
| `description` | `nvarchar(20)` | ⚪ *Sí* | ⚙️ Default: `(NULL)` |
| **`id_person_type_phone`** | `smallint` | 🟢 **No** | 🔗 **FK** → `person.person_type_phone.id` |
| **`id_status`** | `smallint` | 🟢 **No** | 🔗 **FK** → `configuracion.status.id` |
| `user_create` | `int` | ⚪ *Sí* | — |
| `user_update` | `int` | ⚪ *Sí* | — |
| `date_create` | `datetime` | ⚪ *Sí* | — |
| `date_update` | `datetime` | ⚪ *Sí* | — |

<a id="person-person_type"></a>

### 🗂️ `person.person_type`

| Columna | Tipo SQL | Nulo | Claves, Relaciones y Valor por Defecto |
| :--- | :--- | :---: | :--- |
| **`id`** | `smallint` | 🟢 **No** | 🔑 **PK** · ⚡ **IDENTITY** |
| `description` | `nvarchar(MAX)` | ⚪ *Sí* | — |
| `user_create` | `int` | ⚪ *Sí* | — |
| `user_update` | `int` | ⚪ *Sí* | — |
| `date_create` | `datetime` | ⚪ *Sí* | — |
| `date_update` | `datetime` | ⚪ *Sí* | — |

<a id="person-person_type_direction"></a>

### 🗂️ `person.person_type_direction`

| Columna | Tipo SQL | Nulo | Claves, Relaciones y Valor por Defecto |
| :--- | :--- | :---: | :--- |
| **`id`** | `smallint` | 🟢 **No** | 🔑 **PK** · ⚡ **IDENTITY** |
| `description` | `nvarchar(50)` | ⚪ *Sí* | ⚙️ Default: `(NULL)` |
| `user_create` | `int` | ⚪ *Sí* | — |
| `user_update` | `int` | ⚪ *Sí* | — |
| `date_create` | `datetime` | ⚪ *Sí* | — |
| `date_update` | `datetime` | ⚪ *Sí* | — |

<a id="person-person_type_document"></a>

### 🗂️ `person.person_type_document`

| Columna | Tipo SQL | Nulo | Claves, Relaciones y Valor por Defecto |
| :--- | :--- | :---: | :--- |
| **`id`** | `smallint` | 🟢 **No** | 🔑 **PK** · ⚡ **IDENTITY** |
| `code` | `nvarchar(MAX)` | ⚪ *Sí* | — |
| `description` | `nvarchar(MAX)` | ⚪ *Sí* | — |
| `id_status` | `smallint` | 🟢 **No** | — |
| `user_create` | `int` | ⚪ *Sí* | — |
| `user_update` | `int` | ⚪ *Sí* | — |
| `date_create` | `datetime` | ⚪ *Sí* | — |
| `date_update` | `datetime` | ⚪ *Sí* | — |

<a id="person-person_type_email"></a>

### 🗂️ `person.person_type_email`

| Columna | Tipo SQL | Nulo | Claves, Relaciones y Valor por Defecto |
| :--- | :--- | :---: | :--- |
| **`id`** | `smallint` | 🟢 **No** | 🔑 **PK** · ⚡ **IDENTITY** |
| `description` | `nvarchar(50)` | ⚪ *Sí* | ⚙️ Default: `(NULL)` |
| `user_create` | `int` | ⚪ *Sí* | — |
| `user_update` | `int` | ⚪ *Sí* | — |
| `date_create` | `datetime` | ⚪ *Sí* | — |
| `date_update` | `datetime` | ⚪ *Sí* | — |

<a id="person-person_type_phone"></a>

### 🗂️ `person.person_type_phone`

| Columna | Tipo SQL | Nulo | Claves, Relaciones y Valor por Defecto |
| :--- | :--- | :---: | :--- |
| **`id`** | `smallint` | 🟢 **No** | 🔑 **PK** · ⚡ **IDENTITY** |
| `description` | `nvarchar(50)` | ⚪ *Sí* | ⚙️ Default: `(NULL)` |
| `user_create` | `int` | ⚪ *Sí* | — |
| `user_update` | `int` | ⚪ *Sí* | — |
| `date_create` | `datetime` | ⚪ *Sí* | — |
| `date_update` | `datetime` | ⚪ *Sí* | — |

<a id="reclamo-reclamo"></a>

### 🗂️ `reclamo.reclamo`

| Columna | Tipo SQL | Nulo | Claves, Relaciones y Valor por Defecto |
| :--- | :--- | :---: | :--- |
| **`id`** | `bigint` | 🟢 **No** | 🔑 **PK** · ⚡ **IDENTITY** |
| `fecha_registro` | `datetime` | ⚪ *Sí* | — |
| **`id_empleado`** | `int` | ⚪ *Sí* | 🔗 **FK** → `rrhh.empleado.id` |
| **`id_persona`** | `int` | ⚪ *Sí* | 🔗 **FK** → `person.person.id` |
| **`id_tipo_reclamo`** | `int` | ⚪ *Sí* | 🔗 **FK** → `reclamo.tipo_reclamo.id` |
| **`id_establecimiento`** | `int` | ⚪ *Sí* | 🔗 **FK** → `organizacion.establecimiento.Id` |
| `observacion` | `varchar(MAX)` | ⚪ *Sí* | — |
| `nro_documento` | `varchar(20)` | ⚪ *Sí* | — |
| `Nombre_completo` | `varchar(300)` | ⚪ *Sí* | — |
| `telefono_referencia` | `varchar(20)` | ⚪ *Sí* | — |
| `correo_referencia` | `varchar(200)` | ⚪ *Sí* | — |
| **`id_empleado_respuesta`** | `int` | ⚪ *Sí* | 🔗 **FK** → `rrhh.empleado.id` |
| **`id_persona_respuesta`** | `int` | ⚪ *Sí* | 🔗 **FK** → `person.person.id` |
| `respuesta` | `varchar(MAX)` | ⚪ *Sí* | — |
| **`id_reclamo_original`** | `bigint` | ⚪ *Sí* | 🔗 **FK** → `reclamo.reclamo.id` |
| **`id_status`** | `smallint` | ⚪ *Sí* | 🔗 **FK** → `reclamo.reclamo_estado.id` |
| `user_create` | `int` | ⚪ *Sí* | — |
| `user_update` | `int` | ⚪ *Sí* | — |
| `date_create` | `datetime` | ⚪ *Sí* | — |
| `date_update` | `datetime` | ⚪ *Sí* | — |

<a id="reclamo-reclamo_estado"></a>

### 🗂️ `reclamo.reclamo_estado`

| Columna | Tipo SQL | Nulo | Claves, Relaciones y Valor por Defecto |
| :--- | :--- | :---: | :--- |
| **`id`** | `smallint` | 🟢 **No** | 🔑 **PK** · ⚡ **IDENTITY** |
| `descripcion` | `varchar(50)` | ⚪ *Sí* | — |
| `orden` | `int` | ⚪ *Sí* | — |
| `estado` | `bit` | ⚪ *Sí* | — |
| `user_create` | `int` | ⚪ *Sí* | — |
| `user_update` | `int` | ⚪ *Sí* | — |
| `date_create` | `datetime` | ⚪ *Sí* | — |
| `date_update` | `datetime` | ⚪ *Sí* | — |

<a id="reclamo-reclamo_evidencias"></a>

### 🗂️ `reclamo.reclamo_evidencias`

| Columna | Tipo SQL | Nulo | Claves, Relaciones y Valor por Defecto |
| :--- | :--- | :---: | :--- |
| **`id`** | `bigint` | 🟢 **No** | 🔑 **PK** · ⚡ **IDENTITY** |
| **`id_reclamo`** | `bigint` | ⚪ *Sí* | 🔗 **FK** → `reclamo.reclamo.id` |
| `url_archivo_fisico` | `varchar(MAX)` | ⚪ *Sí* | — |
| `url_archivo_publicado` | `varchar(MAX)` | ⚪ *Sí* | — |
| `user_create` | `int` | ⚪ *Sí* | — |
| `user_update` | `int` | ⚪ *Sí* | — |
| `date_create` | `datetime` | ⚪ *Sí* | — |
| `date_update` | `datetime` | ⚪ *Sí* | — |

<a id="reclamo-tipo_reclamo"></a>

### 🗂️ `reclamo.tipo_reclamo`

| Columna | Tipo SQL | Nulo | Claves, Relaciones y Valor por Defecto |
| :--- | :--- | :---: | :--- |
| **`id`** | `int` | 🟢 **No** | 🔑 **PK** · ⚡ **IDENTITY** |
| `descripcion` | `varchar(100)` | ⚪ *Sí* | — |
| `orden` | `int` | ⚪ *Sí* | — |
| **`id_status`** | `smallint` | ⚪ *Sí* | 🔗 **FK** → `configuracion.status.id` |
| `user_create` | `int` | ⚪ *Sí* | — |
| `user_update` | `int` | ⚪ *Sí* | — |
| `date_create` | `datetime` | ⚪ *Sí* | — |
| `date_update` | `datetime` | ⚪ *Sí* | — |

<a id="rrhh-concepto_planilla"></a>

### 🗂️ `rrhh.concepto_planilla`

| Columna | Tipo SQL | Nulo | Claves, Relaciones y Valor por Defecto |
| :--- | :--- | :---: | :--- |
| **`id`** | `int` | 🟢 **No** | 🔑 **PK** · ⚡ **IDENTITY** |
| `nombre` | `varchar(100)` | ⚪ *Sí* | — |
| `tipo` | `varchar(50)` | ⚪ *Sí* | — |
| `frecuencia` | `varchar(30)` | ⚪ *Sí* | — |
| `user_create` | `int` | ⚪ *Sí* | — |
| `user_update` | `int` | ⚪ *Sí* | — |
| `date_create` | `datetime` | ⚪ *Sí* | — |
| `date_update` | `datetime` | ⚪ *Sí* | — |

<a id="rrhh-configuracion_regla_programacion"></a>

### 🗂️ `rrhh.configuracion_regla_programacion`

| Columna | Tipo SQL | Nulo | Claves, Relaciones y Valor por Defecto |
| :--- | :--- | :---: | :--- |
| **`id`** | `int` | 🟢 **No** | 🔑 **PK** · ⚡ **IDENTITY** |
| `codigo_regla` | `varchar(50)` | 🟢 **No** | — |
| `activo` | `bit` | 🟢 **No** | ⚙️ Default: `((0))` |
| `es_bloqueante` | `bit` | 🟢 **No** | ⚙️ Default: `((1))` |
| `parametros_json` | `nvarchar(MAX)` | ⚪ *Sí* | — |
| `id_usuario_modificacion` | `int` | ⚪ *Sí* | — |
| `fecha_modificacion` | `datetime2` | ⚪ *Sí* | ⚙️ Default: `(getdate())` |

**Índices adicionales:** 🟣 **UNIQUE** `UQ_ConfiguracionRegla_Codigo` (`codigo_regla`)

<a id="rrhh-contrato_estado"></a>

### 🗂️ `rrhh.contrato_estado`

| Columna | Tipo SQL | Nulo | Claves, Relaciones y Valor por Defecto |
| :--- | :--- | :---: | :--- |
| **`id`** | `int` | 🟢 **No** | 🔑 **PK** · ⚡ **IDENTITY** |
| `codigo` | `varchar(50)` | 🟢 **No** | — |
| `descripcion` | `varchar(250)` | 🟢 **No** | — |
| `user_create` | `int` | ⚪ *Sí* | — |
| `user_update` | `int` | ⚪ *Sí* | — |
| `date_create` | `datetime` | ⚪ *Sí* | ⚙️ Default: `(getdate())` |
| `date_update` | `datetime` | ⚪ *Sí* | ⚙️ Default: `(getdate())` |

<a id="rrhh-costo_horario_nivel"></a>

### 🗂️ `rrhh.costo_horario_nivel`

| Columna | Tipo SQL | Nulo | Claves, Relaciones y Valor por Defecto |
| :--- | :--- | :---: | :--- |
| **`id`** | `int` | 🟢 **No** | 🔑 **PK** · ⚡ **IDENTITY** |
| **`id_horario`** | `int` | 🟢 **No** | 🔗 **FK** → `organizacion.horario.id` |
| **`id_nivel`** | `int` | 🟢 **No** | 🔗 **FK** → `organizacion.nivel.id` |
| **`id_cargo`** | `int` | 🟢 **No** | 🔗 **FK** → `organizacion.cargo.id` |
| `costo` | `float` | 🟢 **No** | — |
| **`id_status`** | `smallint` | 🟢 **No** | 🔗 **FK** → `configuracion.status.id` |
| `user_create` | `int` | ⚪ *Sí* | — |
| `user_update` | `int` | ⚪ *Sí* | — |
| `date_create` | `datetime` | ⚪ *Sí* | — |
| `date_update` | `datetime` | ⚪ *Sí* | — |

<a id="rrhh-empleado"></a>

### 🗂️ `rrhh.empleado`

| Columna | Tipo SQL | Nulo | Claves, Relaciones y Valor por Defecto |
| :--- | :--- | :---: | :--- |
| **`id`** | `int` | 🟢 **No** | 🔑 **PK** · ⚡ **IDENTITY** |
| **`id_person`** | `int` | 🟢 **No** | 🔗 **FK** → `person.person.id` |
| **`id_cargo`** | `int` | 🟢 **No** | 🔗 **FK** → `organizacion.cargo.id` |
| **`id_establecimiento`** | `int` | 🟢 **No** | 🔗 **FK** → `organizacion.establecimiento.Id` |
| **`id_establecimiento_labor`** | `int` | ⚪ *Sí* | 🔗 **FK** → `organizacion.establecimiento.Id` |
| **`id_regimen`** | `int` | 🟢 **No** | 🔗 **FK** → `organizacion.regimen.id` |
| **`id_area`** | `int` | ⚪ *Sí* | 🔗 **FK** → `organizacion.area.id` |
| **`id_status`** | `smallint` | 🟢 **No** | 🔗 **FK** → `configuracion.status.id` |
| **`id_tipo_plan`** | `int` | 🟢 **No** | 🔗 **FK** → `organizacion.tipo_plan.id` |
| **`id_condicion_hospital`** | `int` | 🟢 **No** | 🔗 **FK** → `organizacion.condicion_hospital.id` |
| **`id_nivel`** | `int` | 🟢 **No** | 🔗 **FK** → `organizacion.nivel.id` |
| `fecha_alta` | `datetime2` | 🟢 **No** | — |
| `plaza` | `nvarchar(MAX)` | ⚪ *Sí* | — |
| `monto_remuneracion` | `decimal(8,2)` | ⚪ *Sí* | — |
| **`id_sistema_pension`** | `smallint` | ⚪ *Sí* | 🔗 **FK** → `rrhh.sistema_pensiones.id` |
| **`id_colegio_profesional`** | `int` | ⚪ *Sí* | 🔗 **FK** → `organizacion.colegio_profesional.id` |
| **`id_especialidad`** | `int` | ⚪ *Sí* | 🔗 **FK** → `organizacion.especialidad.id` |
| `numero_colegiatura` | `varchar(20)` | ⚪ *Sí* | — |
| `user_create` | `int` | ⚪ *Sí* | — |
| `user_update` | `int` | ⚪ *Sí* | — |
| `date_create` | `datetime` | ⚪ *Sí* | — |
| `date_update` | `datetime` | ⚪ *Sí* | — |
| **`id_microred`** | `int` | ⚪ *Sí* | 🔗 **FK** → `organizacion.microred.id` |
| `id_tipo_documento` | `int` | ⚪ *Sí* | — |
| `codigo_contrato` | `varchar(50)` | ⚪ *Sí* | — |
| `contrato_inicio` | `date` | ⚪ *Sí* | — |
| `contrato_fin` | `date` | ⚪ *Sí* | — |
| `id_motivo_cese` | `int` | ⚪ *Sí* | — |
| `contrato_cese` | `date` | ⚪ *Sí* | — |
| `id_contrato` | `int` | ⚪ *Sí* | — |
| `termino_contrato` | `datetime` | ⚪ *Sí* | — |
| `inicio_contrato` | `datetime` | ⚪ *Sí* | — |
| `contrato_vigente` | `varchar(70)` | ⚪ *Sí* | — |
| `cese_contrato` | `datetime` | ⚪ *Sí* | — |

**Índices adicionales:** 🟣 **UNIQUE** `UQ__empleado__E9AB6A40E8EAF0E1` (`id_person`)

<a id="rrhh-empleado_concepto_planilla"></a>

### 🗂️ `rrhh.Empleado_Concepto_Planilla`

| Columna | Tipo SQL | Nulo | Claves, Relaciones y Valor por Defecto |
| :--- | :--- | :---: | :--- |
| **`id`** | `bigint` | 🟢 **No** | 🔑 **PK** · ⚡ **IDENTITY** |
| **`id_empleado`** | `int` | 🟢 **No** | 🔗 **FK** → `rrhh.empleado.id` |
| **`id_concepto_planilla`** | `int` | ⚪ *Sí* | 🔗 **FK** → `rrhh.concepto_planilla.id` |
| `fecha_inicio` | `datetime` | ⚪ *Sí* | — |
| `fecha_fin` | `datetime` | ⚪ *Sí* | — |
| `mes_afecta` | `int` | ⚪ *Sí* | — |
| `estado` | `bit` | ⚪ *Sí* | — |
| `user_create` | `int` | ⚪ *Sí* | — |
| `user_update` | `int` | ⚪ *Sí* | — |
| `date_create` | `datetime` | ⚪ *Sí* | — |
| `date_update` | `datetime` | ⚪ *Sí* | — |

<a id="rrhh-empleado_contrato"></a>

### 🗂️ `rrhh.empleado_contrato`

| Columna | Tipo SQL | Nulo | Claves, Relaciones y Valor por Defecto |
| :--- | :--- | :---: | :--- |
| **`id`** | `int` | 🟢 **No** | 🔑 **PK** · ⚡ **IDENTITY** |
| **`id_empleado`** | `int` | ⚪ *Sí* | 🔗 **FK** → `rrhh.empleado.id` |
| **`id_tipo_documento`** | `int` | ⚪ *Sí* | 🔗 **FK** → `organizacion.tipo_documento.id` |
| `codigo_contrato` | `varchar(50)` | ⚪ *Sí* | — |
| **`id_person`** | `int` | ⚪ *Sí* | 🔗 **FK** → `person.person.id` |
| `id_cargo` | `int` | ⚪ *Sí* | — |
| **`id_microred`** | `int` | ⚪ *Sí* | 🔗 **FK** → `organizacion.microred.id` |
| **`id_establecimiento`** | `int` | ⚪ *Sí* | 🔗 **FK** → `organizacion.establecimiento.Id` |
| **`id_establecimiento_labor`** | `int` | ⚪ *Sí* | 🔗 **FK** → `organizacion.establecimiento.Id` |
| `id_area` | `int` | ⚪ *Sí* | — |
| **`id_regimen`** | `int` | ⚪ *Sí* | 🔗 **FK** → `organizacion.regimen.id` |
| **`id_tipo_plan`** | `int` | ⚪ *Sí* | 🔗 **FK** → `organizacion.tipo_plan.id` |
| **`id_nivel`** | `int` | ⚪ *Sí* | 🔗 **FK** → `organizacion.nivel.id` |
| **`id_condicion_hospital`** | `int` | ⚪ *Sí* | 🔗 **FK** → `organizacion.condicion_hospital.id` |
| **`id_sistema_pension`** | `smallint` | ⚪ *Sí* | 🔗 **FK** → `rrhh.sistema_pensiones.id` |
| `numero_colegiatura` | `varchar(20)` | ⚪ *Sí* | — |
| **`id_colegio_profesional`** | `int` | ⚪ *Sí* | 🔗 **FK** → `organizacion.colegio_profesional.id` |
| **`id_especialidad`** | `int` | ⚪ *Sí* | 🔗 **FK** → `organizacion.especialidad.id` |
| `contrato_inicio` | `date` | ⚪ *Sí* | — |
| `contrato_fin` | `date` | ⚪ *Sí* | — |
| **`id_motivo_cese`** | `int` | ⚪ *Sí* | 🔗 **FK** → `rrhh.motivo_cese.id` |
| `contrato_cese` | `date` | ⚪ *Sí* | — |
| `monto_remuneracion` | `decimal(8,2)` | ⚪ *Sí* | — |
| `plaza` | `nvarchar(MAX)` | ⚪ *Sí* | — |
| **`id_estado`** | `int` | ⚪ *Sí* | 🔗 **FK** → `rrhh.contrato_estado.id` |
| `contrato_vigente` | `bit` | ⚪ *Sí* | — |
| `user_create` | `int` | ⚪ *Sí* | — |
| `user_update` | `int` | ⚪ *Sí* | — |
| `date_create` | `datetime` | ⚪ *Sí* | — |
| `date_update` | `datetime` | ⚪ *Sí* | — |

<a id="rrhh-motivo_cese"></a>

### 🗂️ `rrhh.motivo_cese`

| Columna | Tipo SQL | Nulo | Claves, Relaciones y Valor por Defecto |
| :--- | :--- | :---: | :--- |
| **`id`** | `int` | 🟢 **No** | 🔑 **PK** · ⚡ **IDENTITY** |
| `codigo` | `varchar(50)` | 🟢 **No** | — |
| `descripcion` | `varchar(250)` | 🟢 **No** | — |
| `user_create` | `int` | ⚪ *Sí* | — |
| `user_update` | `int` | ⚪ *Sí* | — |
| `date_create` | `datetime` | ⚪ *Sí* | ⚙️ Default: `(getdate())` |
| `date_update` | `datetime` | ⚪ *Sí* | ⚙️ Default: `(getdate())` |

<a id="rrhh-periodo_programacion"></a>

### 🗂️ `rrhh.periodo_programacion`

| Columna | Tipo SQL | Nulo | Claves, Relaciones y Valor por Defecto |
| :--- | :--- | :---: | :--- |
| **`id`** | `int` | 🟢 **No** | 🔑 **PK** · ⚡ **IDENTITY** |
| `descripcion` | `varchar(100)` | 🟢 **No** | — |
| `anio` | `int` | 🟢 **No** | — |
| `mes` | `int` | 🟢 **No** | — |
| `bloque` | `int` | 🟢 **No** | — |
| **`id_micro_red`** | `int` | 🟢 **No** | 🔗 **FK** → `organizacion.microred.id` |
| **`id_establecimiento`** | `int` | 🟢 **No** | 🔗 **FK** → `organizacion.establecimiento.Id` |
| **`id_area`** | `int` | 🟢 **No** | 🔗 **FK** → `organizacion.area.id` |
| **`id_estado`** | `int` | 🟢 **No** | 🔗 **FK** → `rrhh.periodo_programacion_estado.id` |
| `user_create` | `int` | ⚪ *Sí* | — |
| `user_update` | `int` | ⚪ *Sí* | — |
| `date_create` | `datetime` | ⚪ *Sí* | — |
| `date_update` | `datetime` | ⚪ *Sí* | — |

<a id="rrhh-periodo_programacion_detalle"></a>

### 🗂️ `rrhh.periodo_programacion_detalle`

| Columna | Tipo SQL | Nulo | Claves, Relaciones y Valor por Defecto |
| :--- | :--- | :---: | :--- |
| **`id`** | `int` | 🟢 **No** | 🔑 **PK** · ⚡ **IDENTITY** |
| **`id_periodo_programacion`** | `int` | ⚪ *Sí* | 🔗 **FK** → `rrhh.periodo_programacion.id` |
| `descripcion` | `varchar(200)` | ⚪ *Sí* | — |
| **`id_estado`** | `int` | ⚪ *Sí* | 🔗 **FK** → `rrhh.periodo_programacion_estado.id` |
| `user_create` | `int` | ⚪ *Sí* | — |
| `user_update` | `int` | ⚪ *Sí* | — |
| `date_create` | `datetime` | ⚪ *Sí* | — |
| `date_update` | `datetime` | ⚪ *Sí* | — |

<a id="rrhh-periodo_programacion_estado"></a>

### 🗂️ `rrhh.periodo_programacion_estado`

| Columna | Tipo SQL | Nulo | Claves, Relaciones y Valor por Defecto |
| :--- | :--- | :---: | :--- |
| **`id`** | `int` | 🟢 **No** | 🔑 **PK** · ⚡ **IDENTITY** |
| `codigo` | `varchar(20)` | ⚪ *Sí* | — |
| `background_color_label` | `varchar(20)` | ⚪ *Sí* | — |
| `text_color_label` | `varchar(20)` | ⚪ *Sí* | — |
| `descripcion` | `varchar(100)` | ⚪ *Sí* | — |
| `user_create` | `int` | ⚪ *Sí* | — |
| `user_update` | `int` | ⚪ *Sí* | — |
| `date_create` | `datetime` | ⚪ *Sí* | — |
| `date_update` | `datetime` | ⚪ *Sí* | — |

<a id="rrhh-programacion_horaria_empleado"></a>

### 🗂️ `rrhh.programacion_horaria_empleado`

| Columna | Tipo SQL | Nulo | Claves, Relaciones y Valor por Defecto |
| :--- | :--- | :---: | :--- |
| **`id`** | `bigint` | 🟢 **No** | 🔑 **PK** · ⚡ **IDENTITY** |
| **`id_person`** | `int` | 🟢 **No** | 🔗 **FK** → `person.person.id` |
| `doc_persona` | `nvarchar(MAX)` | ⚪ *Sí* | — |
| **`id_empleado`** | `int` | 🟢 **No** | 🔗 **FK** → `rrhh.empleado.id` |
| **`id_cargo`** | `int` | 🟢 **No** | 🔗 **FK** → `organizacion.cargo.id` |
| **`id_establecimiento`** | `int` | 🟢 **No** | 🔗 **FK** → `organizacion.establecimiento.Id` |
| `id_area` | `int` | 🟢 **No** | — |
| **`id_nivel`** | `int` | 🟢 **No** | 🔗 **FK** → `organizacion.nivel.id` |
| **`id_horario`** | `int` | 🟢 **No** | 🔗 **FK** → `organizacion.horario.id` |
| **`id_regimen`** | `int` | 🟢 **No** | 🔗 **FK** → `organizacion.regimen.id` |
| `procesado` | `bit` | ⚪ *Sí* | — |
| `modificado` | `bit` | ⚪ *Sí* | — |
| `start_date` | `datetime2` | 🟢 **No** | — |
| `end_date` | `datetime2` | 🟢 **No** | — |
| `user_create` | `int` | ⚪ *Sí* | — |
| `user_update` | `int` | ⚪ *Sí* | — |
| `date_create` | `datetime` | ⚪ *Sí* | — |
| `date_update` | `datetime` | ⚪ *Sí* | — |
| **`id_microred`** | `int` | ⚪ *Sí* | 🔗 **FK** → `organizacion.microred.id` · ⚙️ Default: `((1))` |
| **`id_actividad`** | `int` | ⚪ *Sí* | 🔗 **FK** → `organizacion.actividad.id` |
| **`id_periodo_programacion`** | `int` | ⚪ *Sí* | 🔗 **FK** → `rrhh.periodo_programacion.id` |

**Índices adicionales:** 🔵 **INDEX** `IX_programacion_fecha_principal` (`start_date, id_microred, id_establecimiento, id_area`)

<a id="rrhh-programacion_horaria_empleado_consolidado"></a>

### 🗂️ `rrhh.programacion_horaria_empleado_consolidado`

| Columna | Tipo SQL | Nulo | Claves, Relaciones y Valor por Defecto |
| :--- | :--- | :---: | :--- |
| **`id`** | `bigint` | 🟢 **No** | 🔑 **PK** · ⚡ **IDENTITY** |
| **`id_person`** | `int` | 🟢 **No** | 🔗 **FK** → `person.person.id` |
| `doc_persona` | `nvarchar(MAX)` | ⚪ *Sí* | — |
| **`id_empleado`** | `int` | 🟢 **No** | 🔗 **FK** → `rrhh.empleado.id` |
| **`id_cargo`** | `int` | 🟢 **No** | 🔗 **FK** → `organizacion.cargo.id` |
| **`id_establecimiento`** | `int` | 🟢 **No** | 🔗 **FK** → `organizacion.establecimiento.Id` |
| **`id_establecimiento_labor`** | `int` | ⚪ *Sí* | 🔗 **FK** → `organizacion.establecimiento.Id` |
| `id_area` | `int` | 🟢 **No** | — |
| **`id_nivel`** | `int` | 🟢 **No** | 🔗 **FK** → `organizacion.nivel.id` |
| **`id_regimen`** | `int` | 🟢 **No** | 🔗 **FK** → `organizacion.regimen.id` |
| **`id_horario_anterior`** | `int` | ⚪ *Sí* | 🔗 **FK** → `organizacion.horario.id` |
| **`id_horario`** | `int` | 🟢 **No** | 🔗 **FK** → `organizacion.horario.id` |
| `start_date` | `datetime2` | 🟢 **No** | — |
| `end_date` | `datetime2` | 🟢 **No** | — |
| `hour_start_opening` | `datetime2` | 🟢 **No** | — |
| `hour_start_close` | `datetime2` | 🟢 **No** | — |
| `hour_end_opening` | `datetime2` | 🟢 **No** | — |
| `hour_end_close` | `datetime2` | 🟢 **No** | — |
| `hora_registro_entrada` | `datetime` | ⚪ *Sí* | — |
| `hora_registro_salida` | `datetime` | ⚪ *Sí* | — |
| **`id_concepto_asistencia`** | `smallint` | ⚪ *Sí* | 🔗 **FK** → `organizacion.concepto_asistencia.id` |
| `dias_tardanza` | `int` | ⚪ *Sí* | — |
| `horas_tardanza` | `int` | ⚪ *Sí* | — |
| `minutos_tardanza` | `int` | ⚪ *Sí* | — |
| `procesado` | `bit` | ⚪ *Sí* | — |
| `modificado` | `bit` | ⚪ *Sí* | — |
| `observacion` | `nvarchar(MAX)` | ⚪ *Sí* | — |
| `latitud_ingreso` | `varchar(20)` | ⚪ *Sí* | — |
| `longitud_ingreso` | `varchar(20)` | ⚪ *Sí* | — |
| `identificador_celular` | `varchar(100)` | ⚪ *Sí* | — |
| `latitud_salida` | `varchar(50)` | ⚪ *Sí* | — |
| `longitud_salida` | `varchar(50)` | ⚪ *Sí* | — |
| `id_status` | `bit` | ⚪ *Sí* | — |
| `cerrado` | `bit` | ⚪ *Sí* | — |
| `user_create` | `int` | ⚪ *Sí* | — |
| `user_update` | `int` | ⚪ *Sí* | — |
| `date_create` | `datetime` | ⚪ *Sí* | — |
| `date_update` | `datetime` | ⚪ *Sí* | — |
| **`id_microred`** | `int` | ⚪ *Sí* | 🔗 **FK** → `organizacion.microred.id` |
| `id_actividad` | `int` | ⚪ *Sí* | — |
| `id_padre` | `int` | ⚪ *Sí* | — |
| **`id_periodo_programacion`** | `int` | ⚪ *Sí* | 🔗 **FK** → `rrhh.periodo_programacion.id` |
| **`id_tipo_cambio`** | `int` | ⚪ *Sí* | 🔗 **FK** → `rrhh.solicitud_tipo_cambio.id` |
| `dias_falta_injustificada` | `float` | ⚪ *Sí* | — |
| `tiempo_programado` | `float` | ⚪ *Sí* | — |
| `tiempo_laborado` | `float` | ⚪ *Sí* | — |
| `costo_ingreso` | `float` | ⚪ *Sí* | — |
| `costo_descuento` | `float` | ⚪ *Sí* | — |

**Índices adicionales:** 🔵 **INDEX** `programacion_horaria_empleado_consolidado_end_date` (`end_date`) · 🔵 **INDEX** `programacion_horaria_empleado_consolidado_start_date` (`start_date`)

<a id="rrhh-sistema_pensiones"></a>

### 🗂️ `rrhh.sistema_pensiones`

| Columna | Tipo SQL | Nulo | Claves, Relaciones y Valor por Defecto |
| :--- | :--- | :---: | :--- |
| **`id`** | `smallint` | 🟢 **No** | 🔑 **PK** · ⚡ **IDENTITY** |
| `nombre` | `varchar(50)` | 🟢 **No** | — |
| `porcentaje_descuento` | `decimal(8,3)` | ⚪ *Sí* | — |
| `user_create` | `int` | ⚪ *Sí* | — |
| `user_update` | `int` | ⚪ *Sí* | — |
| `date_create` | `datetime` | ⚪ *Sí* | — |
| `date_update` | `datetime` | ⚪ *Sí* | — |

<a id="rrhh-solicitud_cambio"></a>

### 🗂️ `rrhh.solicitud_cambio`

| Columna | Tipo SQL | Nulo | Claves, Relaciones y Valor por Defecto |
| :--- | :--- | :---: | :--- |
| **`id`** | `int` | 🟢 **No** | 🔑 **PK** · ⚡ **IDENTITY** |
| `anio` | `int` | ⚪ *Sí* | — |
| `mes` | `int` | ⚪ *Sí* | — |
| **`id_microred`** | `int` | 🟢 **No** | 🔗 **FK** → `organizacion.microred.id` |
| **`id_establecimiento_labor`** | `int` | 🟢 **No** | 🔗 **FK** → `organizacion.establecimiento.Id` |
| **`id_area`** | `int` | 🟢 **No** | 🔗 **FK** → `organizacion.area.id` |
| `fecha_registro` | `datetime` | ⚪ *Sí* | — |
| `hora_registro` | `time` | ⚪ *Sí* | — |
| `cantidad_registros` | `int` | ⚪ *Sí* | — |
| `cantidad_colaboradores` | `int` | ⚪ *Sí* | — |
| `motivoSolicitud` | `varchar(MAX)` | ⚪ *Sí* | — |
| `motivoRechazo` | `varchar(MAX)` | ⚪ *Sí* | — |
| **`id_estado`** | `int` | ⚪ *Sí* | 🔗 **FK** → `rrhh.solicitud_cambio_estado.id` |
| `user_create` | `int` | ⚪ *Sí* | — |
| `user_update` | `int` | ⚪ *Sí* | — |
| `date_create` | `datetime` | ⚪ *Sí* | — |
| `date_update` | `datetime` | ⚪ *Sí* | — |
| **`id_tipo_cambio`** | `int` | ⚪ *Sí* | 🔗 **FK** → `rrhh.solicitud_tipo_cambio.id` |

<a id="rrhh-solicitud_cambio_detalle"></a>

### 🗂️ `rrhh.solicitud_cambio_detalle`

| Columna | Tipo SQL | Nulo | Claves, Relaciones y Valor por Defecto |
| :--- | :--- | :---: | :--- |
| **`id`** | `bigint` | 🟢 **No** | 🔑 **PK** · ⚡ **IDENTITY** |
| **`id_programacion`** | `bigint` | 🟢 **No** | 🔗 **FK** → `rrhh.programacion_horaria_empleado_consolidado.id` |
| **`id_solicitud`** | `int` | 🟢 **No** | 🔗 **FK** → `rrhh.solicitud_cambio.id` |
| `anio` | `int` | 🟢 **No** | — |
| `mes` | `int` | 🟢 **No** | — |
| **`id_microred`** | `int` | 🟢 **No** | 🔗 **FK** → `organizacion.microred.id` |
| **`id_establecimiento_labor`** | `int` | 🟢 **No** | 🔗 **FK** → `organizacion.establecimiento.Id` |
| **`id_area`** | `int` | 🟢 **No** | 🔗 **FK** → `organizacion.area.id` |
| `id_empleado` | `int` | 🟢 **No** | — |
| `dice_fecha` | `date` | 🟢 **No** | — |
| **`dice_id_horario`** | `int` | 🟢 **No** | 🔗 **FK** → `organizacion.horario.id` |
| **`dice_id_actividad`** | `int` | 🟢 **No** | 🔗 **FK** → `organizacion.actividad.id` |
| `debe_decir_fecha` | `date` | ⚪ *Sí* | — |
| **`debe_decir_id_horario`** | `int` | ⚪ *Sí* | 🔗 **FK** → `organizacion.horario.id` |
| **`debe_decir_id_actividad`** | `int` | ⚪ *Sí* | 🔗 **FK** → `organizacion.actividad.id` |
| **`id_estado`** | `int` | 🟢 **No** | 🔗 **FK** → `rrhh.solicitud_cambio_estado.id` |
| `user_create` | `int` | ⚪ *Sí* | — |
| `user_update` | `int` | ⚪ *Sí* | — |
| `date_create` | `datetime` | ⚪ *Sí* | — |
| `date_update` | `datetime` | ⚪ *Sí* | — |

<a id="rrhh-solicitud_cambio_estado"></a>

### 🗂️ `rrhh.solicitud_cambio_estado`

| Columna | Tipo SQL | Nulo | Claves, Relaciones y Valor por Defecto |
| :--- | :--- | :---: | :--- |
| **`id`** | `int` | 🟢 **No** | 🔑 **PK** · ⚡ **IDENTITY** |
| `codigo` | `varchar(10)` | ⚪ *Sí* | — |
| `descripcion` | `varchar(50)` | ⚪ *Sí* | — |
| `background_color` | `varchar(20)` | ⚪ *Sí* | — |
| `text_color` | `varchar(20)` | ⚪ *Sí* | — |
| `user_create` | `int` | ⚪ *Sí* | — |
| `user_update` | `int` | ⚪ *Sí* | — |
| `date_create` | `datetime` | ⚪ *Sí* | — |
| `date_update` | `datetime` | ⚪ *Sí* | — |

<a id="rrhh-solicitud_licencia"></a>

### 🗂️ `rrhh.solicitud_licencia`

| Columna | Tipo SQL | Nulo | Claves, Relaciones y Valor por Defecto |
| :--- | :--- | :---: | :--- |
| **`id`** | `int` | 🟢 **No** | 🔑 **PK** · ⚡ **IDENTITY** |
| **`id_tipo_solicitud`** | `int` | 🟢 **No** | 🔗 **FK** → `rrhh.solicitud_licencia_tipo_solicitud.id` |
| **`id_persona`** | `int` | 🟢 **No** | 🔗 **FK** → `person.person.id` |
| **`id_empleado`** | `int` | 🟢 **No** | 🔗 **FK** → `rrhh.empleado.id` |
| **`id_tipo_documento`** | `int` | ⚪ *Sí* | 🔗 **FK** → `organizacion.tipo_documento.id` |
| `codigo_documento` | `varchar(100)` | ⚪ *Sí* | — |
| **`id_cargo`** | `int` | 🟢 **No** | 🔗 **FK** → `organizacion.cargo.id` |
| **`id_horario`** | `int` | 🟢 **No** | 🔗 **FK** → `organizacion.horario.id` |
| **`id_establecimiento`** | `int` | 🟢 **No** | 🔗 **FK** → `organizacion.establecimiento.Id` |
| **`id_establecimiento_labor`** | `int` | 🟢 **No** | 🔗 **FK** → `organizacion.establecimiento.Id` |
| **`id_area`** | `int` | 🟢 **No** | 🔗 **FK** → `organizacion.area.id` |
| **`id_regimen`** | `int` | 🟢 **No** | 🔗 **FK** → `organizacion.regimen.id` |
| **`id_nivel`** | `int` | 🟢 **No** | 🔗 **FK** → `organizacion.nivel.id` |
| **`id_condicion_hospital`** | `int` | 🟢 **No** | 🔗 **FK** → `organizacion.condicion_hospital.id` |
| `plaza` | `varchar(20)` | ⚪ *Sí* | — |
| `fecha_inicio` | `date` | ⚪ *Sí* | — |
| `fecha_fin` | `date` | ⚪ *Sí* | — |
| `descripcion` | `varchar(300)` | ⚪ *Sí* | — |
| `dias_solicitados` | `int` | ⚪ *Sí* | — |
| `dias_aprobados` | `int` | ⚪ *Sí* | — |
| **`id_estado`** | `int` | ⚪ *Sí* | 🔗 **FK** → `rrhh.solicitud_licencia_estado.id` |
| `user_create` | `int` | ⚪ *Sí* | — |
| `user_update` | `int` | ⚪ *Sí* | — |
| `date_create` | `datetime` | ⚪ *Sí* | — |
| `date_update` | `datetime` | ⚪ *Sí* | — |

<a id="rrhh-solicitud_licencia_detalle"></a>

### 🗂️ `rrhh.solicitud_licencia_detalle`

| Columna | Tipo SQL | Nulo | Claves, Relaciones y Valor por Defecto |
| :--- | :--- | :---: | :--- |
| **`id`** | `bigint` | 🟢 **No** | 🔑 **PK** · ⚡ **IDENTITY** |
| `id_solicitud` | `int` | ⚪ *Sí* | — |
| **`id_persona`** | `int` | 🟢 **No** | 🔗 **FK** → `person.person.id` |
| **`id_empleado`** | `int` | 🟢 **No** | 🔗 **FK** → `rrhh.empleado.id` |
| **`id_estado`** | `int` | ⚪ *Sí* | 🔗 **FK** → `rrhh.solicitud_licencia_estado.id` |
| `observacion` | `varchar(300)` | ⚪ *Sí* | — |
| `user_create` | `int` | ⚪ *Sí* | — |
| `user_update` | `int` | ⚪ *Sí* | — |
| `date_create` | `datetime` | ⚪ *Sí* | — |
| `date_update` | `datetime` | ⚪ *Sí* | — |

<a id="rrhh-solicitud_licencia_estado"></a>

### 🗂️ `rrhh.solicitud_licencia_estado`

| Columna | Tipo SQL | Nulo | Claves, Relaciones y Valor por Defecto |
| :--- | :--- | :---: | :--- |
| **`id`** | `int` | 🟢 **No** | 🔑 **PK** · ⚡ **IDENTITY** |
| `codigo` | `varchar(10)` | ⚪ *Sí* | — |
| `descripcion` | `varchar(100)` | ⚪ *Sí* | — |
| `color_background` | `varchar(30)` | ⚪ *Sí* | — |
| `color_text` | `varchar(30)` | ⚪ *Sí* | — |
| `user_create` | `int` | ⚪ *Sí* | — |
| `user_update` | `int` | ⚪ *Sí* | — |
| `date_create` | `datetime` | ⚪ *Sí* | — |
| `date_update` | `datetime` | ⚪ *Sí* | — |

<a id="rrhh-solicitud_licencia_tipo_solicitud"></a>

### 🗂️ `rrhh.solicitud_licencia_tipo_solicitud`

| Columna | Tipo SQL | Nulo | Claves, Relaciones y Valor por Defecto |
| :--- | :--- | :---: | :--- |
| **`id`** | `int` | 🟢 **No** | 🔑 **PK** · ⚡ **IDENTITY** |
| `codigo` | `varchar(10)` | ⚪ *Sí* | — |
| `descripcion` | `varchar(100)` | ⚪ *Sí* | — |
| `user_create` | `int` | ⚪ *Sí* | — |
| `user_update` | `int` | ⚪ *Sí* | — |
| `date_create` | `datetime` | ⚪ *Sí* | — |
| `date_update` | `datetime` | ⚪ *Sí* | — |

<a id="rrhh-solicitud_tipo_cambio"></a>

### 🗂️ `rrhh.solicitud_tipo_cambio`

| Columna | Tipo SQL | Nulo | Claves, Relaciones y Valor por Defecto |
| :--- | :--- | :---: | :--- |
| **`id`** | `int` | 🟢 **No** | 🔑 **PK** · ⚡ **IDENTITY** |
| `codigo` | `varchar(20)` | ⚪ *Sí* | — |
| `descripcion` | `varchar(100)` | ⚪ *Sí* | — |
| `user_create` | `int` | ⚪ *Sí* | — |
| `user_update` | `int` | ⚪ *Sí* | — |
| `date_create` | `datetime` | ⚪ *Sí* | — |
| `date_update` | `datetime` | ⚪ *Sí* | — |

<a id="rrhh-user_establecimiento"></a>

### 🗂️ `rrhh.user_establecimiento`

| Columna | Tipo SQL | Nulo | Claves, Relaciones y Valor por Defecto |
| :--- | :--- | :---: | :--- |
| **`id`** | `int` | 🟢 **No** | 🔑 **PK** · ⚡ **IDENTITY** |
| **`id_user`** | `int` | 🟢 **No** | 🔗 **FK** → `access.user.id` |
| **`id_person`** | `int` | 🟢 **No** | 🔗 **FK** → `person.person.id` |
| **`id_establecimiento`** | `int` | 🟢 **No** | 🔗 **FK** → `organizacion.establecimiento.Id` |
| **`id_status`** | `smallint` | 🟢 **No** | 🔗 **FK** → `configuracion.status.id` |
| `user_create` | `int` | ⚪ *Sí* | — |
| `user_update` | `int` | ⚪ *Sí* | — |
| `date_create` | `datetime` | ⚪ *Sí* | — |
| `date_update` | `datetime` | ⚪ *Sí* | — |

<a id="rrhh-user_establecimiento_area"></a>

### 🗂️ `rrhh.user_establecimiento_area`

| Columna | Tipo SQL | Nulo | Claves, Relaciones y Valor por Defecto |
| :--- | :--- | :---: | :--- |
| **`id`** | `int` | 🟢 **No** | 🔑 **PK** · ⚡ **IDENTITY** |
| **`id_user`** | `int` | 🟢 **No** | 🔗 **FK** → `access.user.id` |
| **`id_person`** | `int` | 🟢 **No** | 🔗 **FK** → `person.person.id` |
| **`id_establecimiento`** | `int` | 🟢 **No** | 🔗 **FK** → `organizacion.establecimiento.Id` |
| **`id_area`** | `int` | 🟢 **No** | 🔗 **FK** → `organizacion.area.id` |
| `id_status` | `bit` | 🟢 **No** | ⚙️ Default: `((1))` |
| `user_create` | `int` | ⚪ *Sí* | — |
| `user_update` | `int` | ⚪ *Sí* | — |
| `date_create` | `datetime` | ⚪ *Sí* | — |
| `date_update` | `datetime` | ⚪ *Sí* | — |

<a id="ubigge-ubigee_country"></a>

### 🗂️ `ubigge.ubigee_country`

| Columna | Tipo SQL | Nulo | Claves, Relaciones y Valor por Defecto |
| :--- | :--- | :---: | :--- |
| **`id`** | `smallint` | 🟢 **No** | 🔑 **PK** · ⚡ **IDENTITY** |
| `iso3` | `nvarchar(4)` | ⚪ *Sí* | ⚙️ Default: `(NULL)` |
| `description` | `nvarchar(100)` | ⚪ *Sí* | ⚙️ Default: `(NULL)` |
| `code_phone` | `nvarchar(4)` | ⚪ *Sí* | ⚙️ Default: `(NULL)` |
| `money` | `nvarchar(10)` | ⚪ *Sí* | ⚙️ Default: `(NULL)` |
| **`id_status`** | `smallint` | 🟢 **No** | 🔗 **FK** → `configuracion.status.id` |
| `user_create` | `int` | ⚪ *Sí* | — |
| `user_update` | `int` | ⚪ *Sí* | — |
| `date_create` | `datetime` | ⚪ *Sí* | — |
| `date_update` | `datetime` | ⚪ *Sí* | — |

<a id="ubigge-ubigee_departament"></a>

### 🗂️ `ubigge.ubigee_departament`

| Columna | Tipo SQL | Nulo | Claves, Relaciones y Valor por Defecto |
| :--- | :--- | :---: | :--- |
| **`id`** | `smallint` | 🟢 **No** | 🔑 **PK** · ⚡ **IDENTITY** |
| `description` | `nvarchar(MAX)` | ⚪ *Sí* | — |
| **`id_country`** | `smallint` | 🟢 **No** | 🔗 **FK** → `ubigge.ubigee_country.id` |
| `user_create` | `int` | ⚪ *Sí* | — |
| `user_update` | `int` | ⚪ *Sí* | — |
| `date_create` | `datetime` | ⚪ *Sí* | — |
| `date_update` | `datetime` | ⚪ *Sí* | — |

<a id="ubigge-ubigee_district"></a>

### 🗂️ `ubigge.ubigee_district`

| Columna | Tipo SQL | Nulo | Claves, Relaciones y Valor por Defecto |
| :--- | :--- | :---: | :--- |
| **`id`** | `smallint` | 🟢 **No** | 🔑 **PK** · ⚡ **IDENTITY** |
| `description` | `nvarchar(MAX)` | ⚪ *Sí* | — |
| **`id_country`** | `smallint` | 🟢 **No** | 🔗 **FK** → `ubigge.ubigee_country.id` |
| **`id_departament`** | `smallint` | 🟢 **No** | 🔗 **FK** → `ubigge.ubigee_departament.id` |
| **`id_province`** | `smallint` | 🟢 **No** | 🔗 **FK** → `ubigge.ubigee_province.id` |
| `user_create` | `int` | ⚪ *Sí* | — |
| `user_update` | `int` | ⚪ *Sí* | — |
| `date_create` | `datetime` | ⚪ *Sí* | — |
| `date_update` | `datetime` | ⚪ *Sí* | — |

<a id="ubigge-ubigee_province"></a>

### 🗂️ `ubigge.ubigee_province`

| Columna | Tipo SQL | Nulo | Claves, Relaciones y Valor por Defecto |
| :--- | :--- | :---: | :--- |
| **`id`** | `smallint` | 🟢 **No** | 🔑 **PK** · ⚡ **IDENTITY** |
| `description` | `nvarchar(MAX)` | ⚪ *Sí* | — |
| **`id_country`** | `smallint` | 🟢 **No** | 🔗 **FK** → `ubigge.ubigee_country.id` |
| **`id_departament`** | `smallint` | 🟢 **No** | 🔗 **FK** → `ubigge.ubigee_departament.id` |
| `user_create` | `int` | ⚪ *Sí* | — |
| `user_update` | `int` | ⚪ *Sí* | — |
| `date_create` | `datetime` | ⚪ *Sí* | — |
| `date_update` | `datetime` | ⚪ *Sí* | — |
