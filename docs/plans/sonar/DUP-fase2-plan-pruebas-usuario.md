# Plan de Pruebas de Usuario (UAT) — Fase 2 Cierre SonarQube

- **Fecha:** 2026-12-05
- **Alcance:** Validación funcional de los cambios de la Fase 2 en `CicloudBE` (28 archivos) y `CIcloudFEAngular` (18 archivos).
- **Precondición:** Backend (`https://localhost:7135`) y Frontend (`http://localhost:4200`) ejecutándose con los últimos cambios compilados.

---

## 1. Frontend Angular (`CIcloudFEAngular`)

### 1.1. Configurador de Tema y Paletas (`app.configurator.ts`)
| ID | Pantalla / Ruta | Pasos de Prueba | Resultado Esperado | Estado |
| :--- | :--- | :--- | :--- | :---: |
| **F2-FE-01** | Barra superior → Ícono de paleta (Configurador) | Abrir el configurador, cambiar el color primario (incluido `noir`) y cambiar entre las 8 superficies (`slate`, `gray`, `zinc`, `neutral`, `stone`, `soho`, `viva`, `ocean`). | Los colores se aplican de inmediato sin errores en consola. | [ ] |
| **F2-FE-02** | Barra superior → Toggle Modo Claro / Oscuro | Alternar entre modo claro y modo oscuro (`.app-dark`) con distintos colores primarios y superficies. | Todos los tonos `50..950` y el esquema `noir` renderizan correctamente en ambos modos. | [ ] |

### 1.2. Detalle de Registro de Asistencia (`detalle-registro-asistencia`)
| ID | Pantalla / Ruta | Pasos de Prueba | Resultado Esperado | Estado |
| :--- | :--- | :--- | :--- | :---: |
| **F2-FE-03** | `/#/dashboard/mis-datos/asistencia` (`mis-datos-asistencia`) | Seleccionar año y mes y consultar asistencias. | Se muestra la tabla de registros en **modo solo lectura** (sin botones de crear/editar/eliminar). Las celdas de Horario y Marcación se ven legibles en modo claro y oscuro. | [ ] |
| **F2-FE-04** | `/#/dashboard/rh/programacion-horaria-personal` (`prog-persona-record`) | Seleccionar colaborador, año y mes. Probar los botones de **Crear**, **Histórico**, **Editar** y **Eliminar** en la tabla. | Se muestra la tabla en **modo editable** y los 4 botones disparan sus modales/acciones correspondientes sin errores en consola. | [ ] |

### 1.3. Celda de Colaborador en Programación (`colaborador-celda-programacion`)
| ID | Pantalla / Ruta | Pasos de Prueba | Resultado Esperado | Estado |
| :--- | :--- | :--- | :--- | :---: |
| **F2-FE-05** | `/#/dashboard/rh/programacion-horaria` (`prog-mensual-v2`) | Filtrar y cargar una programación mensual. Verificar la columna fija izquierda (nombre, cargo/condición y badges de horas). Hacer clic derecho sobre la fila. | Los datos del colaborador y badges de horas se muestran igual que antes; la columna congelada (`pFrozenColumn`) y el menú contextual funcionan correctamente. | [ ] |
| **F2-FE-06** | `/#/dashboard/rh/programacion-consolidado` (`prog-consolidado`) | Filtrar y cargar una programación consolidada. Verificar la columna fija izquierda y el menú contextual. | Los datos del colaborador, badges de horas, columna congelada y menú contextual funcionan sin errores. | [ ] |

### 1.4. Solicitudes de Licencia / Vacaciones (`solicitud-licencia-base.ts`)
| ID | Pantalla / Ruta | Pasos de Prueba | Resultado Esperado | Estado |
| :--- | :--- | :--- | :--- | :---: |
| **F2-FE-07** | `/#/dashboard/vacaciones/registrar-solicitud` (`registrar-solicitud-licencia-vacaciones`) | Abrir una solicitud existente para editar, expandir el panel de detalle/historial y verificar que los autocompletes (tipo documento, tipo solicitud, horario) cargan preseleccionados. | Los autocompletes muestran el valor correcto, el panel se expande cargando el detalle y los estilos de estado se ven correctamente. | [ ] |
| **F2-FE-08** | `/#/dashboard/vacaciones/aprobar-solicitud` (`aprobar-solicitud-licencia-vacaciones`) | Abrir una solicitud para revisión/aprobación y expandir el panel de detalle/historial. | Carga el historial/detalle sin errores y muestra los badges de estado correctamente. | [ ] |

---

## 2. Backend .NET (`CicloudBE`)

### 2.1. Consultas de Programación Mensual (`ProgramacionConsultaExtensions.cs` — fix `S2077`)
| ID | Módulo / Endpoint | Pasos de Prueba | Resultado Esperado | Estado |
| :--- | :--- | :--- | :--- | :---: |
| **F2-BE-01** | Programación Mensual (Vista) | Desde `prog-mensual-v2`, consultar una programación mensual por microred/establecimiento/área/periodo. | Retorna los registros normalmente (`HTTP 200`), sin errores SQL ni `ArgumentOutOfRangeException`. | [ ] |
| **F2-BE-02** | Programación Mensual (Reporte Excel) | Desde `prog-mensual-v2`, exportar el Excel de programación mensual. | Descarga el archivo `.xlsx` con los datos completos. | [ ] |

### 2.2. Reportes Excel (`CA1861` en `ReporteB/`)
| ID | Módulo / Reporte | Pasos de Prueba | Resultado Esperado | Estado |
| :--- | :--- | :--- | :--- | :---: |
| **F2-BE-03** | Reporte Evaluación de Asistencia / Tardanzas | Generar y descargar el Excel de evaluación de asistencia. | El archivo abre en Excel con todas las cabeceras principales y de resumen de tardanza intactas. | [ ] |
| **F2-BE-04** | Reporte Log de Marcaciones | Generar y descargar el Excel de log de marcaciones. | El archivo abre en Excel con todas las cabeceras de marcaciones intactas. | [ ] |

### 2.3. Repositorios de Catálogo (`QueryableFilterExtensions.cs` — 15 repositorios)
Validar **búsqueda por filtro (`GetByFilter`)** y **autocompletado (`GetAutoComplete`)** en los mantenimientos y combos que usan los repositorios refactorizados:

| ID | Mantenimiento / Catálogo | Pasos de Prueba | Resultado Esperado | Estado |
| :--- | :--- | :--- | :--- | :---: |
| **F2-BE-05** | **Áreas**, **Cargos**, **Especialidades**, **Niveles** | En cada mantenimiento, filtrar por `ID`, `Código` y `Descripción`. Luego escribir en su combo autocomplete dentro de Empleados o Programación. | La tabla filtra correctamente (sin error de traducción LINQ/EF Core) y el autocomplete devuelve `Código - Descripción`. | [ ] |
| **F2-BE-06** | **Concepto Asistencia**, **Contrato Estado**, **Motivo Cese**, **Colegio Profesional** | Filtrar en cada mantenimiento por `Código` y `Descripción` y probar sus combos autocomplete. | Resultados exactos, paginación correcta y sin errores `HTTP 500`. | [ ] |
| **F2-BE-07** | **MicroRed**, **Establecimiento Categoría**, **Régimen**, **Tipo Plan** | Filtrar en cada mantenimiento y probar sus combos autocomplete en formularios de Empleados/Organización. | Resultados exactos y combos operativos. | [ ] |
| **F2-BE-08** | **Roles**, **Menús**, **Tipo Documento Organización** | Filtrar en mantenimientos de Seguridad (Roles/Menús) y Organización (Tipos de Documento). | Listado y filtros responden `HTTP 200` con los registros esperados. | [ ] |

### 2.4. Contratos JSON de DTOs Refactorizados (`PersonaBase`, `ProgramacionHorariaEmpleadoBase`, `HorarioBase`)
| ID | Módulo / Acción | Pasos de Prueba | Resultado Esperado | Estado |
| :--- | :--- | :--- | :--- | :---: |
| **F2-BE-09** | **Personas** (`PersonaRequest` / `PersonaResponse`) | Listar personas, abrir una para editar y guardar un cambio menor. Verificar que `FullName` se muestre correctamente. | El JSON conserva exactamente los mismos campos y la edición persiste sin pérdida de datos. | [ ] |
| **F2-BE-10** | **Horarios** (`HorarioRequest` / `HorarioResponse`) | Listar horarios, crear o editar un horario verificando horas de ingreso/salida y tolerancias (`Hour*String`). | El cálculo de horas y la serialización JSON funcionan sin cambios. | [ ] |
| **F2-BE-11** | **Programación Horaria** (`ProgramacionHorariaEmpleadoRequest` / `Response`) | Crear o actualizar un registro de programación horaria verificando `IdMicrored` e `IdActividad`. | El guardado y la respuesta JSON mantienen el contrato intacto. | [ ] |

---

## 3. Verificación Final en SonarQube

1. Ejecutar el escáner de `CicloudBE` (`CicloudBE/.sonar/sonar.sh`) y de `CIcloudFEAngular`.
2. Confirmar en `http://localhost:9000`:
   - **`Cicloud_BE`**: `0` Security, `0` Reliability, `0` Maintainability, Duplications `< 1.5%`.
   - **`Cicloud_Angular`**: `0` Security, `0` Reliability, `0` Maintainability, New Code Duplications `< 3.0%`.
