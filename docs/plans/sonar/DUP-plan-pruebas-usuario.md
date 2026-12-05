🏠 [**Inicio**](../../../README.md) · 🏗️ [**Arquitectura**](../../00-arquitectura-general.md) · 🗄️ [**Base de Datos**](../../01-base-de-datos/README.md) · 🔌 [**Contratos API**](../../02-contratos-api/README.md) · 📦 [**Proyectos**](../../04-proyectos/README.md) · 📐 [**ADRs**](../../05-decisiones-adr/README.md) · 📋 [**Planes**](../README.md) · 🛡️ [**SonarQube**](./README.md)

# 🧪 Plan de Pruebas de Usuario (UAT) — Reducción de Código Duplicado (`DUP-BE` + `DUP-FE`)

<span style="background:#047857;color:#ffffff;padding:2px 9px;border-radius:12px;font-size:0.82em;font-weight:700">DUP-BE: 5/5 Fases (72 archivos)</span> <span style="background:#1d4ed8;color:#ffffff;padding:2px 9px;border-radius:12px;font-size:0.82em;font-weight:700">DUP-FE: 4/4 Fases (39 archivos)</span> <span style="background:#6d28d9;color:#ffffff;padding:2px 9px;border-radius:12px;font-size:0.82em;font-weight:700">Validación E2E BE ↔ FE</span>

Guía detallada de pruebas funcionales de usuario para validar que todas las refactorizaciones aplicadas en **`CicloudBE`** (`DUP-BE`, Fases 1–5) y **`CIcloudFEAngular`** (`DUP-FE`, Fases 1–4) mantienen intacto el comportamiento del sistema antes de hacer `commit`/`push` y eliminar los archivos de planes.

---

## 1. ⚙️ Pre-requisitos de Entorno

- [ ] **Backend levantado:** `dotnet run --project /home/flehuar/Proyectos/CICLOUD/CicloudBE/API/API.csproj` (sin errores de inyección DI ni excepciones al iniciar).
- [ ] **Frontend levantado:** `npm --prefix /home/flehuar/Proyectos/CICLOUD/CIcloudFEAngular start` (`http://localhost:4200`).
- [ ] **Consola del navegador (DevTools):** abierta en pestañas **Console** (cero errores JS/Angular) y **Network** (cero respuestas `500` o `400` inesperadas; verificar presencia del header `Institucion` en llamadas autenticadas).
- [ ] **Temas visuales:** validar las pantallas de Frontend tanto en **modo claro** como en **modo oscuro (`.app-dark`)**.

> [!IMPORTANT]
> **Multitenancy y Base de Datos:** no se modificó ninguna tabla, vista ni Stored Procedure en SQL Server ni ninguna clase en `CicloudBE/DbModel/`. Si tienes más de una institución configurada (ej. `CICLOUD_HSP_REG_AYACUCHO` / `CICLOUD_RIS_PANGOA`), realiza al menos las pruebas de **Sección 2 (Autenticación)** y **Sección 6 (Mantenimientos)** cambiando de institución para validar `_CicloudContext` y `_dbClientesContext`.

---

## 2. 🔐 Módulo de Autenticación y Sesión (`DUP-BE Fase 1` + `DUP-BE Fase 4`)

*Componentes refactorizados:* `AuthBussnies.cs` (`Login` / `LoginMobile`), `CrudGhbCliente.cs` (`_dbClientesContext`), `InstitucionResponse`.

| ID | Escenario de Prueba | Pasos | Resultado Esperado | Estado |
| :---: | :--- | :--- | :--- | :---: |
| **AU-01** | Login Web exitoso | Ingresar usuario y contraseña válidos en pantalla de Login Web seleccionando institución. | Retorna token JWT, redirige al dashboard y carga menú del rol sin errores. | [ ] |
| **AU-02** | Login Web con credenciales inválidas | Ingresar contraseña incorrecta o usuario inexistente. | Muestra advertencia *"Usuario y/o contraseña Incorrecta"* sin error `500`. | [ ] |
| **AU-03** | Login Web con usuario inactivo | Intentar iniciar sesión con un usuario cuyo `IdStatus != 1`. | Muestra advertencia *"Usuario no esta Activo"* y bloquea el acceso. | [ ] |
| **AU-04** | Login Móvil (`POST /api/Auth/login-mobile`) | Probar desde Swagger o app móvil: (a) sin `IdentificadorCelular`, (b) dispositivo nuevo, (c) dispositivo distinto al registrado, (d) dispositivo válido. | (a) *"Información incompleta"*; (b) registra el identificador y autentica; (c) bloquea por dispositivo no registrado; (d) retorna JWT y datos del usuario. | [ ] |
| **AU-05** | Migración transparente `v2$` | Iniciar sesión con un usuario antiguo (hash previo a `v2$` si existe en pruebas). | Inicia sesión correctamente y migra el password sin pedir cambio forzado. | [ ] |

---

## 3. 📅 Módulo de Programación Horaria y Consolidada (`DUP-BE Fases 2, 4, 5` + `DUP-FE Fases 1, 4`)

*Componentes refactorizados:* `ProgramacionHorariaEmpleadoBussnies.cs` (31 días `Dia_01..31`), `ProgramacionHorariaHelper.cs`, `ProgramacionHorariaEmpleadoConsolidadoBussnies.cs`, `ProgramacionMensualReporteBussnies.cs`, `ProgramacionConsolidadoReporteBussnies.cs`, `Programacion*Repository.cs`, `ProgramacionDiasBaseDto`, `prog-persona-record`, `prog-consolidado`, `prog-mensual-v2`, `colaborador-resumen-card`, `filtro-anio-mes`.

| ID | Escenario de Prueba | Pasos | Resultado Esperado | Estado |
| :---: | :--- | :--- | :--- | :---: |
| **PR-01** | Matriz de Programación Mensual v2 | Abrir **Programación → Programación Mensual v2** (`prog-mensual-v2`), elegir año/mes/área y consultar. | Carga todos los colaboradores con turnos en los días `01` a `31`, `TiempoTotal` y `ContarPorTotal` exactos (revisar especialmente el **Día 01** y el **Día 31**). | [ ] |
| **PR-02** | Edición y guardado en Programación Mensual | Editar un turno de un colaborador, guardar y recargar la matriz. | Persiste correctamente y recalcula totales sin pérdida de datos. | [ ] |
| **PR-03** | Programación Consolidada | Abrir **Programación → Programación Consolidada** (`prog-consolidado`), filtrar por periodo/área y revisar la tabla y barra compartida. | Renderiza correctamente en modo claro y oscuro; coincide el comportamiento de acciones y filtros compartidos con `prog-mensual-v2`. | [ ] |
| **PR-04** | Récord de Programación por Persona | Abrir **Programación → Récord por Persona** (`prog-persona-record`), buscar colaborador y seleccionar **Año** y **Mes** (`<app-filtro-anio-mes>`). | Se muestra la tarjeta **Datos del colaborador** (`<app-colaborador-resumen-card>`) con Nombre Completo, Cargo, Establecimiento y Área, y la tabla de detalle de programación. | [ ] |
| **PR-05** | Reportes PDF/Excel de Programación Mensual y Consolidada | Desde `prog-mensual-v2` y `prog-consolidado`, generar el formato de impresión y exportación Excel. | Descarga los archivos sin error, con encabezados, columnas `Dia01..Dia31` y totales íntegros. | [ ] |

---

## 4. 📊 Módulo de Reportes Excel (`DUP-BE Fase 3` + `DUP-BE Fase 4`)

*Componentes refactorizados:* `ReporteExcelBaseBussnies.cs`, los 13 reportes de `Bussnies/ReporteB/`, `ReporteCicloudRepository.cs`, `CallStoredProcedureRepository.cs`.

| ID | Escenario de Prueba | Pasos | Resultado Esperado | Estado |
| :---: | :--- | :--- | :--- | :---: |
| **RP-01** | Costeo de Guardias (Programado y Consolidado) | Generar reporte de **Costeo Guardias Programado** y **Costeo Guardias Consolidado** para un periodo con datos. | Descarga `.xlsm`, se abre sin corrupción en Excel/LibreOffice, con hojas `Data` y `Horario` pobladas. | [ ] |
| **RP-02** | Formato A-I-J (Programado y Consolidado) | Generar **Formato AIJ Programado** y **Formato AIJ Consolidado**. | Archivo Excel válido con estructura, actividades dinámicas y totales intactos. | [ ] |
| **RP-03** | Programación Consolidado Excel y Unificado | Generar **Programación Consolidado Excel** y **Programación Consolidado Unificado**. | Ambos reportes descargan con su cabecera/filas correspondientes y sin columnas desplazadas. | [ ] |
| **RP-04** | Reportes de Colaboradores, Empleados, Personas y Carga Masiva | Descargar **Reporte de Colaboradores**, **Empleados**, **Personas**, **Plantilla Carga Masiva Empleado** y **Plantilla Carga Masiva Persona**. | Archivos descargables con columnas y encabezados completos. | [ ] |
| **RP-05** | Evaluación de Asistencia y Log de Marcaciones | Generar **Evaluación de Asistencia Excel** (general y por empleado) y **Log de Marcaciones Excel**. | Ejecuta los SPs sin error SQL, genera el Excel con datos correctos y respeta filtros de fechas/colaborador. | [ ] |
| **RP-06** | Validación de plantilla ausente / sin datos | Consultar un periodo sin registros en cualquiera de los reportes anteriores. | Retorna respuesta controlada (`Warning`) sin caída `500`. | [ ] |

---

## 5. ⏱️ Módulo de Asistencia, Marcaciones y Cambios de Horario (`DUP-BE Fases 3, 5` + `DUP-FE Fases 1, 2, 4`)

*Componentes refactorizados:* `MarcacionRelojBussnies.cs`, `ExcelAsistenciaStrategy.cs`, `UtilMarcacionReloj.cs`, `MarcarionRelojResponse`, `mis-datos-asistencia`, `upload.service.ts`, `vista-cambio-horario`, `ver-solicitudes-cambio-detalle`.

| ID | Escenario de Prueba | Pasos | Resultado Esperado | Estado |
| :---: | :--- | :--- | :--- | :---: |
| **AS-01** | Mis Datos de Asistencia | Abrir **Mis Datos → Asistencia** (`mis-datos-asistencia`) y consultar un periodo. | Muestra `<app-colaborador-resumen-card>` con datos del trabajador y la tabla de marcaciones/evaluación. | [ ] |
| **AS-02** | Carga de Asistencia (Excel / `.dat`) | Subir un archivo de marcaciones (`carga-asistencia`) usando `upload.service.ts` (carga simple y múltiple si aplica). | Barra de progreso avanza de `0%` a `100%`, procesa el archivo sin error y muestra resultado de importación. | [ ] |
| **AS-03** | Solicitudes de Cambio de Horario | Abrir **Solicitudes de Cambio** (`ver-solicitudes-cambio`), abrir el detalle (`ver-solicitudes-cambio-detalle`) y la vista de cambio (`vista-cambio-horario`). | Visualiza turno origen/destino, fechas y estados correctamente en modo claro y oscuro. | [ ] |

---

## 6. 🏖️ Módulo de Solicitudes de Licencia y Vacaciones (`DUP-FE Fase 1`)

*Componentes refactorizados:* `registrar-solicitud-licencia-vacaciones`, `aprobar-solicitud-licencia-vacaciones`, `solicitud-licencia-historial`, `solicitud-licencia-detalle-campos`, `solicitud-licencia.utils.ts`.

| ID | Escenario de Prueba | Pasos | Resultado Esperado | Estado |
| :---: | :--- | :--- | :--- | :---: |
| **VA-01** | Registrar Solicitud de Licencia/Vacaciones | Abrir **Vacaciones → Registrar Solicitud**, crear una solicitud nueva llenando fechas, días, horario y descripción. | Calcula/muestra campos correctamente, guarda sin error y aparece en el listado. | [ ] |
| **VA-02** | Panel colapsable de Historial | En **Registrar** y en **Aprobar Solicitud**, abrir un registro existente y hacer clic varias veces en el encabezado **Historial de la solicitud** (`<app-solicitud-licencia-historial>`). | El panel se expande y colapsa suavemente, muestra la tabla paginada de observaciones/estados/fechas y aplica los estilos de color por estado. | [ ] |
| **VA-03** | Aprobar y Rechazar Solicitud | Abrir **Vacaciones → Aprobar Solicitud**, editar `Días Aprobados`, probar **Aprobar** en una solicitud de prueba y **Rechazar** en otra. | Actualiza el estado, registra la entrada en el historial y deshabilita botones cuando el estado es final (`id === 3`). | [ ] |

---

## 7. 👥 Módulo de Empleados, Personas y Mantenimientos (`DUP-BE Fases 4, 5` + `DUP-FE Fases 2, 3, 4`)

*Componentes refactorizados:* `CrudRepositoryBase.cs`, `CrudRepository.cs`, `QueryableFilterExtensions.cs`, 18 repositorios de catálogos, `EmpleadoRepository.cs`, `PersonaRepository.cs`, `EmpleadoBaseDto`, `EmpleadoContratoBaseDto`, `EmpleadoDatosBase.model.ts`, `EmpleadoContratoBase.model.ts`, `CachedAutocompleteService`, `FiltroMantenimientoComponent`, `MuestraColorComponent`.

| ID | Escenario de Prueba | Pasos | Resultado Esperado | Estado |
| :---: | :--- | :--- | :--- | :---: |
| **MA-01** | Mantenimiento de Cargos y Conceptos de Asistencia | Abrir **Cargos** (`mant-cargo`) y **Conceptos de Asistencia** (`mant-concepto-asistencia`). Probar filtro por código/descripción + Enter + botón **Limpiar** (`<app-filtro-mantenimiento>`), paginación, crear y editar. | Filtra y pagina correctamente (`QueryableFilterExtensions`), limpia filtros al pulsar Limpiar y muestra el círculo de color (`<app-muestra-color>`) con borde visible en modo claro y oscuro. | [ ] |
| **MA-02** | Mantenimiento de Personas (Autocompletes con caché) | Abrir **Personas** (`mant-person`), abrir modal Nuevo/Editar y desplegar **Tipo de Persona**, **Género** y **Tipo de Documento**. Cerrar y volver a abrir el modal. | Los 3 autocompletes cargan datos correctamente (`CachedAutocompleteService`) y en la segunda apertura reutilizan caché en memoria sin repetir llamadas innecesarias. | [ ] |
| **MA-03** | Empleados y Contratos de Empleado | Abrir **Empleados** (`mant-empleado`), filtrar por documento/nombre/área/establecimiento, abrir **Crear/Editar Contrato** (`mant-empleado-contract-create`) sobre un contrato existente y guardar un ajuste menor. | Precarga todos los campos (`idTipoPlan`, `idCondicionHospital`, `idNivel`, fechas, remuneración, cargo, establecimiento) y guarda sin errores de tipado ni pérdida de propiedades JSON. | [ ] |
| **MA-04** | Catálogos refactorizados (muestra representativa) | Probar listado + filtro + paginación + autocomplete en al menos 4 catálogos: **Menús**, **Roles**, **Especialidades**, **Horarios**, **Áreas**, **Establecimientos**, **MicroRedes**, **Regímenes**, **Motivos de Cese**. | Todos responden con `TotalRecord` y `List` exactos, sin excepciones EF Core (`InvalidOperationException`) en filtros `.Contains(...)`. | [ ] |

---

## 8. 🎨 Layout y Configurador de Tema (`DUP-FE Fase 2`)

*Componente refactorizado:* `src/app/layout/component/app.configurator.ts`.

| ID | Escenario de Prueba | Pasos | Resultado Esperado | Estado |
| :---: | :--- | :--- | :--- | :---: |
| **UI-01** | Cambio de paleta y modo oscuro | Abrir el botón de configuración de tema (engranaje), cambiar **Primary**, cambiar **Surface** (`slate`, `gray`, `zinc`, `neutral`, `stone`, `soho`, `viva`, `ocean`), cambiar **Preset** (`Aura`, `Lara`, `Nora`) y alternar **Dark Mode**. | Todos los colores de superficie y primario se aplican en vivo sin errores en consola y persisten correctamente durante la navegación. | [ ] |

---

## 9. 🛡️ Validación Final en SonarQube *(Ejecución por el Usuario)*

Una vez superadas las pruebas funcionales anteriores, ejecuta los escáneres locales y verifica las métricas finales:

```bash
# 1. Escanear Frontend Angular (Project Key: Cicloud_Angular)
bash /home/flehuar/Proyectos/CICLOUD/CIcloudFEAngular/.sonar/sonar.sh

# 2. Escanear Backend .NET 8 (Project Key: Cicloud_BE)
bash /home/flehuar/Proyectos/CICLOUD/CicloudBE/.sonar/sonar.sh

# 3. Verificar métricas de duplicación e issues en ambos proyectos
source /home/flehuar/Proyectos/CICLOUD/CicloudBE/.sonar/.sonar.user.env
curl -sS -H "Authorization: Bearer $SONAR_USER_TOKEN" \
  "http://localhost:9000/api/measures/component?component=Cicloud_Angular&metricKeys=bugs,vulnerabilities,code_smells,duplicated_lines_density,duplicated_lines,new_duplicated_lines_density" | jq .
curl -sS -H "Authorization: Bearer $SONAR_USER_TOKEN" \
  "http://localhost:9000/api/measures/component?component=Cicloud_BE&metricKeys=bugs,vulnerabilities,code_smells,duplicated_lines_density,duplicated_lines,new_duplicated_lines_density" | jq .
```

### ✅ Criterios de Aceptación Final
- [ ] **`Cicloud_Angular`:** `bugs = 0`, `vulnerabilities = 0`, `code_smells = 0`, `new_duplicated_lines_density = 0.0%`, `duplicated_lines_density < 1.0%`, **Quality Gate `OK`**.
- [ ] **`Cicloud_BE`:** `bugs = 0`, `vulnerabilities = 0`, `code_smells = 0`, `new_duplicated_lines_density ≤ 3.0%` (meta `0.0%`), `duplicated_lines_density ≤ 3.0%` (meta `< 1.5%`).
- [ ] Confirmadas todas las pruebas manuales anteriores, proceder con `git commit` + `git push` en `CicloudBE`, `CIcloudFEAngular` y `cilcloudAgents`, y eliminar los planes ejecutados (`DUP-BE-*.md`, `DUP-FE-*.md`).
