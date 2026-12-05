🏠 [**Inicio**](../../../README.md) · 🏗️ [**Arquitectura**](../../00-arquitectura-general.md) · 🗄️ [**Base de Datos**](../../01-base-de-datos/README.md) · 🔌 [**Contratos API**](../../02-contratos-api/README.md) · 📦 [**Proyectos**](../../04-proyectos/README.md) · 📐 [**ADRs**](../../05-decisiones-adr/README.md) · 📋 [**Planes**](../README.md) · 🛡️ [**SonarQube**](./README.md)

# 💻 `DUP-FE` — Plan de Reducción de Código Duplicado en `CIcloudFEAngular` (Angular 20)

<span style="background:#be123c;color:#ffffff;padding:2px 9px;border-radius:12px;font-size:0.82em;font-weight:700">Actual: 3.2% (901 L)</span> <span style="background:#b45309;color:#ffffff;padding:2px 9px;border-radius:12px;font-size:0.82em;font-weight:700">Nuevo: 4.31% (24 L)</span> <span style="background:#047857;color:#ffffff;padding:2px 9px;border-radius:12px;font-size:0.82em;font-weight:700">Meta: &lt; 0.5% · QG: OK</span> <span style="background:#1d4ed8;color:#ffffff;padding:2px 9px;border-radius:12px;font-size:0.82em;font-weight:700">4 Fases · 12 Clústeres</span>

Plan arquitectónico y ejecutable por fases para eliminar el código duplicado en **`CIcloudFEAngular`** (`Project Key: Cicloud_Angular`). El proyecto está a solo **0.2% global** y **24 líneas en código nuevo** de aprobar el **Quality Gate** en verde (`OK`).

---

## 1. 📊 Diagnóstico por Área (`24` Archivos · `33` Bloques · `901` Líneas)

| Área (`src/app/...`) | Archivos | Líneas Duplicadas | % del Total | Bloques | Líneas Nuevas | Clústeres |
| :--- | :---: | :---: | :---: | :---: | :---: | :---: |
| **`pages/dashboard/`** | `15` | `501` | `55.6%` | `20` | **`24`** | `C02`, `C03`, `C04`, `C06`, `C09`, `C11`, `C12` |
| **`layout/component/`** | `1` | `205` | `22.8%` | `4` | `0` | `C01` (`app.configurator.ts`) |
| **`models/empleado/`** | `4` | `106` | `11.8%` | `4` | `0` | `C05`, `C08` |
| **`pages/shared/`** | `4` | `89` | `9.9%` | `5` | `0` | `C03`, `C07`, `C10` |
| **Total** | **`24`** | **`901`** | **`100%`** | **`33`** | **`24`** | **12 clústeres (100% cubiertos)** |

> [!IMPORTANT]
> **Invariantes obligatorias de `CIcloudFEAngular`:**
> - **Angular 20 Standalone:** todo componente compartido nuevo debe ser `standalone: true` usando sintaxis moderna `@if`/`@for`, `input()`/`output()` y PrimeNG 20.
> - **Modo Claro y Oscuro (`.app-dark`):** nunca introducir colores fijos que rompan dark mode; usar clases/variables de PrimeNG + Tailwind 4.
> - **Accesibilidad:** conservar `scope="col"` en `<th>` de tablas de datos y `role="presentation"` en tablas de maquetación para no reintroducir issues de SonarQube (`Web:TableHeaderHasIdOrScopeCheck`).

---

## 2. 🚀 Fase 1 — Desbloqueo Inmediato del Quality Gate (`24` Líneas Nuevas → `0`)

**Impacto estimado:** `-325` líneas globales (`3.2%` → **`~2.0%`**) · `-24` líneas nuevas (`4.31%` → **`0.0%`** → **Quality Gate `OK`** ✅).

### 2.1 Clúster `C03` — Tarjeta de Datos del Colaborador y Filtro Año/Mes (`124L` dup · `18L` nuevas)
- **Archivos involucrados:**
  - `src/app/pages/dashboard/programacion/prog-persona-record/prog-persona-record.component.html` (`L37-L56`, `L61-L103` — `63L`, `9L` nuevas)
  - `src/app/pages/dashboard/mis-datos/mis-datos-asistencia/mis-datos-asistencia.component.html` (`L29-L71` — `43L`, `9L` nuevas)
  - `src/app/pages/shared/components/filtro-organizacion/filtro-organizacion.component.html` (`L6-L23` — `18L`)
- **Acción:**
  1. Crear componente standalone `src/app/pages/shared/components/colaborador-resumen-card/colaborador-resumen-card.component.ts` que reciba `empleado = input<VistaEmpleado | null>(null)` y renderice el `<p-card header="Datos del colaborador">` con `Nombre Completo`, `Cargo`, `Establecimiento / Departamento` y `Área / Servicio`.
  2. Reemplazar el bloque `<p-card header="Datos del colaborador">` en `prog-persona-record.component.html` y `mis-datos-asistencia.component.html` por `<app-colaborador-resumen-card [empleado]="registroAsistenciaData.vistaEmpleado" />`.
  3. Crear componente (o bloque reutilizable) `src/app/pages/shared/components/filtro-anio-mes/` para los `<p-autocomplete>` de **Año** y **Mes** duplicados entre `prog-persona-record.component.html` (`L37-L56`) y `filtro-organizacion.component.html` (`L6-L23`).

### 2.2 Clústeres `C02` + `C12` — Solicitudes de Licencia / Vacaciones (`201L` dup · `6L` nuevas)
- **Archivos involucrados:**
  - `src/app/pages/dashboard/vacaciones/aprobar-solicitud-licencia-vacaciones/aprobar-solicitud-licencia-vacaciones.component.html` (`L156-L182`, `L187-L204`, `L208-L250` — `88L`, `3L` nuevas)
  - `src/app/pages/dashboard/vacaciones/registrar-solicitud-licencia-vacaciones/registrar-solicitud-licencia-vacaciones.component.html` (`L164-L190`, `L198-L215`, `L222-L264` — `88L`, `3L` nuevas)
  - `src/app/pages/dashboard/vacaciones/aprobar-solicitud-licencia-vacaciones/aprobar-solicitud-licencia-vacaciones.component.ts` (`L118-L132` — `15L`)
  - `src/app/pages/dashboard/vacaciones/registrar-solicitud-licencia-vacaciones/registrar-solicitud-licencia-vacaciones.component.ts` (`L104-L113` — `10L`)
- **Acción:**
  1. Crear componente standalone `src/app/pages/dashboard/vacaciones/components/solicitud-licencia-historial/solicitud-licencia-historial.component.ts` con el `<p-panel>` colapsable y `<p-table>` de **Historial de la solicitud** (inputs: `detalles`, `loading`, `getEstadoStyle`).
  2. Crear componente o sub-formulario `solicitud-licencia-detalle-campos` (recibiendo `[formGroup]="solicitudForm"` y flags de modo solo lectura/edición) para los campos compartidos (`diasSolicitados`, `diasAprobados`, `idHorario`, `idEstado`, `dateCreate`, `dateUpdate`, `descripcion`).
  3. Extraer la función compartida de estilo/mapeo de estado en `src/app/pages/dashboard/vacaciones/utils/solicitud-licencia.utils.ts` para eliminar `C12` (`25L`).

---

## 3. 🚀 Fase 2 — Layout y Servicios Compartidos (`321` Líneas)

**Impacto estimado:** `-321` líneas globales (`~2.0%` → **`~0.9%`**).

### 3.1 Clúster `C01` — `app.configurator.ts` (`205L` dup · `4` bloques)
- **Archivo:** `src/app/layout/component/app.configurator.ts` (`L125-L259` y `L342-L412`).
- **Causa:** Paletas de colores `surfaces` con llaves numéricas repetidas (`0, 50, 100..950`) y bloques repetidos en `getPresetExt()`.
- **Acción:**
  1. Crear helper local `createSurfacePalette(name: string, shades: readonly string[]): SurfacesType` que mapee el arreglo de 12 hexadecimales a las llaves `0..950`.
  2. Consolidar los bloques repetidos de `L342-L376` ↔ `L378-L412` en una función helper `buildColorScheme(primaryPalette)`.

### 3.2 Clúster `C04` — Servicios de Autocomplete en Caché (`72L` dup)
- **Archivos:**
  - `src/app/pages/dashboard/mant/mant-person/services/person-type.service.ts` (`L16-L41`)
  - `src/app/pages/dashboard/mant/mant-person/services/person-gender.service.ts` (`L17-L40`)
  - `src/app/pages/dashboard/mant/mant-person/services/person-type-document.service.ts` (`L16-L37`)
- **Acción:** Crear clase base abstracta `src/app/service/cached-autocomplete.service.ts` (`BehaviorSubject<AutocompleteResponse[] | null>`, `getAutoComplete()`, `refresh()`) y hacer que los 3 servicios hereden pasando únicamente su `apiUrl`.

### 3.3 Clúster `C07` — `upload.service.ts` (`44L` dup)
- **Archivo:** `src/app/pages/shared/upload.service.ts` (`L40-L61` ↔ `L80-L101`).
- **Acción:** Extraer `private sendFormData<T>(url: string, form: FormData, extra: Record<string, any>)` reutilizado por `upload()` y `uploadMultiple()`.

---

## 4. 🚀 Fase 3 — Modelos TypeScript (`106` Líneas · Cero Impacto en Runtime)

**Impacto estimado:** `-106` líneas globales (`~0.9%` → **`~0.5%`**).

### 4.1 Clúster `C05` — Modelos de Vista de Empleado (`66L` dup)
- **Archivos:**
  - `src/app/models/empleado/VEmpleadoContratoDto.model.ts` (`L5-L37`)
  - `src/app/models/empleado/VistaEmpleadoCompleto.model.ts` (`L5-L37`)
- **Acción:** Crear `src/app/models/empleado/EmpleadoDatosBase.model.ts` con las propiedades comunes y usar `extends EmpleadoDatosBase` en ambos modelos.

### 4.2 Clúster `C08` — Request / Response de Contrato de Empleado (`40L` dup)
- **Archivos:**
  - `src/app/models/empleado/EmpleadoContratoRequest.model.ts` (`L4-L23`)
  - `src/app/models/empleado/EmpleadoContratoResponse.model.ts` (`L3-L22`)
- **Acción:** Hacer que `EmpleadoContratoResponse` extienda `EmpleadoContratoRequest` (o ambos de `EmpleadoContratoBase`) conservando las mismas propiedades.

---

## 5. 🚀 Fase 4 — Programación y Mantenimientos Restantes (`149` Líneas)

**Impacto estimado:** `-149` líneas globales (`~0.5%` → **`< 0.1%`**).

### 5.1 Clústeres `C06` + `C09` — Programación Consolidada ↔ Programación Mensual v2 (`96L` dup)
- **Archivos:**
  - `src/app/pages/dashboard/programacion/prog-consolidado/prog-consolidado.component.ts` (`L87-L114`) ↔ `prog-mensual-v2/prog-mensual-v2.ts` (`L208-L235`) (`56L`)
  - `src/app/pages/dashboard/programacion/prog-consolidado/prog-consolidado.component.html` (`L59-L78`) ↔ `prog-mensual-v2/prog-mensual-v2.html` (`L141-L160`) (`40L`)
- **Acción:** Extraer la lógica común `.ts` a un servicio/helper en `src/app/pages/dashboard/programacion/utils/` y la sección HTML repetida a un componente standalone compartido dentro de `programacion/components/`.

### 5.2 Clúster `C10` — Solicitudes de Cambio de Horario (`27L` dup)
- **Archivos:**
  - `src/app/pages/shared/components/vista-cambio-horario/vista-cambio-horario.component.ts` (`L58-L71`)
  - `src/app/pages/shared/components/ver-solicitudes-cambio/ver-solicitudes-cambio-detalle/ver-solicitudes-cambio-detalle.component.ts` (`L75-L87`)
- **Acción:** Extraer helper compartido de mapeo/formato de cambio de horario en `src/app/pages/shared/components/ver-solicitudes-cambio/`.

### 5.3 Clúster `C11` — Mantenimientos `mant-concepto-asistencia` y `mant-cargo` (`26L` dup)
- **Archivos:**
  - `src/app/pages/dashboard/mant/mant-concepto-asistencia/mant-concepto-asistencia.component.html` (`L70-L83`)
  - `src/app/pages/dashboard/mant/mant-cargo/mant-cargo.component.html` (`L58-L69`)
- **Acción:** Extraer plantilla repetida de barra/acciones o columna común a un componente standalone compartido en `src/app/pages/shared/components/`.

---

## 6. ✅ Checklist de Verificación por Fase

- [ ] **Compilación limpia:** `npm --prefix /home/flehuar/Proyectos/CICLOUD/CIcloudFEAngular run build` (`0` errores).
- [ ] **Pruebas manuales (modo claro + modo oscuro `.app-dark`):**
  - Fase 1: Pantallas `prog-persona-record`, `mis-datos-asistencia`, `registrar-solicitud-licencia-vacaciones` y `aprobar-solicitud-licencia-vacaciones` (verificar historial colapsable, edición y aprobación/rechazo).
  - Fase 2: Selector de tema/superficie (`app.configurator`), autocompletes en `mant-person`, y carga de archivos (`upload.service`).
  - Fase 3: Verificar compilación estricta de tipos en módulos de empleados/contratos.
  - Fase 4: Pantallas `prog-consolidado`, `prog-mensual-v2`, `ver-solicitudes-cambio`, `mant-concepto-asistencia` y `mant-cargo`.
- [ ] **SonarQube:** ejecutar `bash /home/flehuar/Proyectos/CICLOUD/CIcloudFEAngular/.sonar/sonar.sh` y confirmar **Quality Gate `OK`**, `bugs=0`, `vulnerabilities=0`, `code_smells=0`, `new_duplicated_lines_density = 0.0%` y `duplicated_lines_density < 0.5%`.
