# Plan Fase 2 — Cierre de Duplicados Restantes en `CIcloudFEAngular`

- **Proyecto SonarQube:** `Cicloud_Angular`
- **Estado previo (2026-12-05):** `0` Security, `0` Reliability, `0` Maintainability, `0.8%` duplicación global, **`7.53%` duplicación en New Code** (falla Quality Gate `> 3%`).
- **Objetivo:** bajar duplicación en New Code a `< 1.0%` (Quality Gate OK en duplicados) y duplicación global a `< 0.3%`.

---

## 1. Eliminación de Duplicados en New Code (Prioridad Crítica)

1. **`src/app/layout/component/app.configurator.ts` (`111` líneas duplicadas nuevas — 50.9%):**
   - Reemplazar los objetos repetitivos de paletas (`surfaces` / `primaryColors` con las 11 claves `50..950`) por un helper `buildPalette(shades: readonly string[])` usando un arreglo posicional de 11 colores y una tabla compacta de definiciones.
2. **`mis-datos-asistencia.component.html` ↔ `prog-persona-record.component.html` (`22` líneas duplicadas, `9` nuevas):**
   - Extraer el bloque HTML duplicado entre ambos templates a un componente standalone reutilizable en `src/app/shared/components/` (o reusar un componente existente) y referenciarlo en ambas vistas.

## 2. Eliminación de Duplicados Globales Restantes

3. **`prog-consolidado.component.html` ↔ `prog-mensual-v2.html` (`20` líneas duplicadas):**
   - Extraer el bloque HTML común a un componente standalone compartido dentro de `src/app/pages/dashboard/programacion/shared/`.
4. **`aprobar-solicitud-licencia-vacaciones.component.ts` ↔ `registrar-solicitud-licencia-vacaciones.component.ts` (`15`/`10` líneas duplicadas):**
   - Mover la lógica compartida a `src/app/pages/dashboard/vacaciones/utils/`.

## 3. Verificación

- `CI=true NG_CLI_ANALYTICS=false npm --prefix /home/flehuar/Proyectos/CICLOUD/CIcloudFEAngular run build` (`0` errores).
- Re-ejecutar análisis SonarQube de `Cicloud_Angular` para confirmar `< 3%` en `new_duplicated_lines_density`.
