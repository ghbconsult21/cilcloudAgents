🏠 [**Inicio**](../../README.md) · 🏗️ [**Arquitectura**](../00-arquitectura-general.md) · 🗄️ [**Base de Datos**](../01-base-de-datos/README.md) · 🔌 [**Contratos API**](./README.md) · 📦 [**Proyectos**](../04-proyectos/README.md) · 📐 [**ADRs**](../05-decisiones-adr/README.md)

# 🔌 Contratos API — Mapa Cruzado (`BE` ↔ `Angular` ↔ `Móvil`)

<span style="background:#047857;color:#ffffff;padding:2px 9px;border-radius:12px;font-size:0.82em;font-weight:700">35 Controladores Backend</span> <span style="background:#be123c;color:#ffffff;padding:2px 9px;border-radius:12px;font-size:0.82em;font-weight:700">28 Servicios Angular</span> <span style="background:#6d28d9;color:#ffffff;padding:2px 9px;border-radius:12px;font-size:0.82em;font-weight:700">REST + JSON + JWT</span>

Índice de referencia rápida para ubicar en segundos qué controlador de `CicloudBE` se comunica con cada servicio de `CIcloudFEAngular` y `cicloud_movil`, **evitando escanear árboles de carpetas completos**.

---

## 📨 Cabeceras HTTP Obligatorias

| Cabecera | Requerida | Inyectada por | Propósito |
| :--- | :---: | :--- | :--- |
| **`Institucion`** | <span style="background:#be123c;color:#fff;padding:2px 8px;border-radius:10px;font-size:0.8em;font-weight:700">Siempre</span> | `auth-interceptor.ts` *(FE)*<br>`NetworkClient.kt` *(Móvil)* | Selecciona dinámicamente la BD tenant en `CicloudBE/API/dataBase.json` |
| **`Authorization`** | <span style="background:#1d4ed8;color:#fff;padding:2px 8px;border-radius:10px;font-size:0.8em;font-weight:700">Rutas `[Authorize]`</span> | `Bearer <token_jwt>` | Identidad del usuario autenticado y claims de sesión |

---

## 🔑 Endpoints de Autenticación

| Plataforma | Ruta / Controlador en `CicloudBE` | Cliente Consumidor |
| :--- | :--- | :--- |
| 💻 **Portal Web Angular** | `API/Controllers/Auth/` | `src/app/pages/auth/` · `src/app/service/session/` |
| 📱 **Aplicación Móvil (KMP)** | **`POST /api/Auth/movil`** | `network/Endpoints.kt` · `network/NetworkClient.kt` |

---

## 🗺️ Matriz de Dominios Funcionales

| Dominio Funcional | 🛡️ Controladores (`CicloudBE/API/Controllers/`) | 💻 Servicios Web (`CIcloudFEAngular/src/app/service/`) |
| :--- | :--- | :--- |
| 🔐 **Seguridad, Usuarios y Menú** | **`Auth`** · **`User`** · **`Role`** · **`Menu`** · **`MenuRole`** · **`Version`** | `session` |
| 🏢 **Estructura Organizacional** | **`Institucion`** · **`Organizacion`** · **`Microred`** · **`Establecimiento`** · **`Area`** · **`Actividad`** | `organizacionTipoDocumento` · `microred` · `establecimiento` · `area` · `actividad` |
| 📚 **Catálogos Maestros RR.HH.** | **`Cargo`** · **`Nivel`** · **`Especialidad`** · **`ColegioProfesional`** · **`CondicionHospital`** · **`Regimen`** · **`SistemaPension`** · **`TipoPlan`** · **`Util`** | `cargo` · `nivel` · `especialidad` · `colegioProfesional` · `condicionHospital` · `regimen` · `sistemaPension` · `tipoPlan` · `contratoEstado` · `motivoCese` |
| 👥 **Personas y Vínculo Laboral** | **`Persona`** · **`Empleado`** | `empleado` · `empleadoContrato` |
| 📅 **Horarios y Programación** | **`Horario`** · **`Dia`** · **`CostoHorarioNivel`** · **`PeriodoProgramacion`** · **`ProgramacionMensual`** · **`ProgramacionConsolidado`** · **`ConfiguracionRegla`** | `horario` · `costoHorarioNivel` · `periodo` · `ProgramacionHorariaEmpleado` · `configuracion-reglas` |
| ⏱️ **Asistencia y Relojes** | **`Asistencia`** · **`ConceptoAsistencia`** · **`Marcacion`** | `concepto-asistencia` · `marcacion-reloj` |
| 📝 **Papeletas, Licencias y Cambios** | **`SolicituCambio`** *(sic)* · **`SolicitudLicencia`** | `solicitud-cambio` · `SolicitudLicenciaDetalle` · `SolicitudLicenciaVacaciones` |
| 📊 **Reportería Oficial** | **`Reporte`** | `Reporte` |

---

> [!TIP]
> **Lectura quirúrgica de rutas HTTP:** para listar los endpoints exactos de un módulo sin abrir todos sus archivos:
> ```bash
> grep -rnE "Http(Get|Post|Put|Delete)|Route\(" /home/flehuar/Proyectos/CICLOUD/CicloudBE/API/Controllers/Horario/
> ```
