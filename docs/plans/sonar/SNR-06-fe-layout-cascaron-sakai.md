🏠 [**Inicio**](../../../README.md) · 🏗️ [**Arquitectura**](../../00-arquitectura-general.md) · 🗄️ [**Base de Datos**](../../01-base-de-datos/README.md) · 🔌 [**Contratos API**](../../02-contratos-api/README.md) · 📦 [**Proyectos**](../../04-proyectos/README.md) · 📐 [**ADRs**](../../05-decisiones-adr/README.md) · 📋 [**Planes**](../README.md) · 🛡️ [**SonarQube**](./README.md)

# 🛠️ SNR-06 — Interfaces de Ciclo de Vida, Navegación y Estilos en Layout Principal

<span style="background:#be123c;color:#fff;padding:2px 8px;border-radius:10px;font-size:0.78em;font-weight:700">Frontend · Angular 20</span> <span style="background:#991b1b;color:#fff;padding:2px 8px;border-radius:10px;font-size:0.78em;font-weight:700">BLOCKER</span> <span style="background:#1e40af;color:#fff;padding:2px 8px;border-radius:10px;font-size:0.78em;font-weight:700">8 Issues (0 BE / 8 FE)</span> <span style="background:#0f766e;color:#fff;padding:2px 8px;border-radius:10px;font-size:0.78em;font-weight:700">P1 · Bloqueante</span>

## 1. 🎯 Funcionalidad Impactada y Alcance

| Atributo | Detalle |
| :--- | :--- |
| **Dominio** | **Cascarón Visual Angular (Topbar, Sidebar, Menú y Configurador)** |
| **Funcionalidad a Validar** | Barra superior (`app.topbar`), menú lateral dinámico (`app.menu`, `app.menuitem`), contenedor principal (`app.layout`) y selector de tema claro/oscuro (`app.configurator`). |
| **Criterio de Agrupación** | Agrupa los 8 issues del directorio `src/app/layout/` y `_topbar.scss` (5 `BLOCKER` `S7655`, 2 Bugs `S9383` y 1 Bug CSS `S4656`) porque todos pertenecen al cascarón base de la aplicación. |
| **Resumen de Hallazgos** | **8 issues** (3 Bug · 5 Smell) |

### Archivos Involucrados
- 💻 **Frontend:** [`CIcloudFEAngular/src/app/layout/component/app.configurator.ts`](../../../../CIcloudFEAngular/src/app/layout/component/app.configurator.ts)
- 💻 **Frontend:** [`CIcloudFEAngular/src/app/layout/component/app.layout.ts`](../../../../CIcloudFEAngular/src/app/layout/component/app.layout.ts)
- 💻 **Frontend:** [`CIcloudFEAngular/src/app/layout/component/app.menu.ts`](../../../../CIcloudFEAngular/src/app/layout/component/app.menu.ts)
- 💻 **Frontend:** [`CIcloudFEAngular/src/app/layout/component/app.menuitem.ts`](../../../../CIcloudFEAngular/src/app/layout/component/app.menuitem.ts)
- 💻 **Frontend:** [`CIcloudFEAngular/src/app/layout/component/app.topbar.ts`](../../../../CIcloudFEAngular/src/app/layout/component/app.topbar.ts)
- 💻 **Frontend:** [`CIcloudFEAngular/src/assets/layout/_topbar.scss`](../../../../CIcloudFEAngular/src/assets/layout/_topbar.scss)

---

## 2. 📋 Inventario Exacto de Issues SonarQube (8)

| # | Capa | Severidad / Tipo | Regla | Archivo y Línea | Mensaje SonarQube | Issue Key |
| :-: | :-: | :--- | :--- | :--- | :--- | :--- |
| 1 | **FE** | `MAJOR` · `BUG` | `typescript:S9383` | [`app.menuitem.ts:94`](../../../../CIcloudFEAngular/src/app/layout/component/app.menuitem.ts#L94) | Promises must be awaited, end with a call to .catch, end with a call to .then with a rejection handler or be explicitly marked as ig... | `21485eda-e39…` |
| 2 | **FE** | `MAJOR` · `BUG` | `typescript:S9383` | [`app.topbar.ts:44`](../../../../CIcloudFEAngular/src/app/layout/component/app.topbar.ts#L44) | Promises must be awaited, end with a call to .catch, end with a call to .then with a rejection handler or be explicitly marked as ig... | `728921d9-21d…` |
| 3 | **FE** | `MAJOR` · `BUG` | `css:S4656` | [`_topbar.scss:44`](../../../../CIcloudFEAngular/src/assets/layout/_topbar.scss#L44) | Duplicate property "color" | `ec6318be-7f3…` |
| 4 | **FE** | `BLOCKER` · `CODE_SMELL` | `typescript:S7655` | [`app.configurator.ts:118`](../../../../CIcloudFEAngular/src/app/layout/component/app.configurator.ts#L118) | Lifecycle interface 'OnInit' should be implemented for method 'ngOnInit'. (https://angular.dev/style-guide#use-lifecycle-hook-interf... | `bdf3d1aa-86d…` |
| 5 | **FE** | `BLOCKER` · `CODE_SMELL` | `typescript:S7655` | [`app.layout.ts:102`](../../../../CIcloudFEAngular/src/app/layout/component/app.layout.ts#L102) | Lifecycle interface 'OnDestroy' should be implemented for method 'ngOnDestroy'. (https://angular.dev/style-guide#use-lifecycle-hook-... | `da8f11f0-75c…` |
| 6 | **FE** | `BLOCKER` · `CODE_SMELL` | `typescript:S7655` | [`app.menu.ts:20`](../../../../CIcloudFEAngular/src/app/layout/component/app.menu.ts#L20) | Lifecycle interface 'OnInit' should be implemented for method 'ngOnInit'. (https://angular.dev/style-guide#use-lifecycle-hook-interf... | `e349528c-46f…` |
| 7 | **FE** | `BLOCKER` · `CODE_SMELL` | `typescript:S7655` | [`app.menuitem.ts:116`](../../../../CIcloudFEAngular/src/app/layout/component/app.menuitem.ts#L116) | Lifecycle interface 'OnInit' should be implemented for method 'ngOnInit'. (https://angular.dev/style-guide#use-lifecycle-hook-interf... | `ea0b2ba9-5e7…` |
| 8 | **FE** | `BLOCKER` · `CODE_SMELL` | `typescript:S7655` | [`app.menuitem.ts:161`](../../../../CIcloudFEAngular/src/app/layout/component/app.menuitem.ts#L161) | Lifecycle interface 'OnDestroy' should be implemented for method 'ngOnDestroy'. (https://angular.dev/style-guide#use-lifecycle-hook-... | `ebc4101b-49b…` |

---

## 3. 🔧 Plan de Corrección Paso a Paso

> [!IMPORTANT]
> Antes de editar, respeta las reglas locales del repositorio modificado ([`CicloudBE/AGENTS.md`](../../../../CicloudBE/AGENTS.md) y/o [`CIcloudFEAngular/AGENTS.md`](../../../../CIcloudFEAngular/AGENTS.md)): cero entidades `DbModel` expuestas en HTTP, cabecera `Institucion` intacta, textos nuevos en español y soporte modo claro/oscuro (`.app-dark`).

1. **Implementar interfaces Angular (`typescript:S7655`):** añadir `implements OnInit` en `app.configurator.ts` y `app.menu.ts`, `implements OnDestroy` en `app.layout.ts`, e `implements OnInit, OnDestroy` en `app.menuitem.ts`.
2. **Controlar promesas de `Router.navigate` (`typescript:S9383`):** anteponer `void` a las llamadas `this.router.navigate(...)` en `app.menuitem.ts:94` y `app.topbar.ts:44`.
3. **Eliminar propiedad duplicada CSS (`css:S4656`):** en `src/assets/layout/_topbar.scss:44`, conservar únicamente la declaración `color` efectiva cuidando que el contraste funcione tanto en modo claro como en `.app-dark`.

---

## 4. ✅ Validación Funcional, Escáner y Cierre del Plan

### 4.1 Compilación Rápida
```bash
npm --prefix /home/flehuar/Proyectos/CICLOUD/CIcloudFEAngular run build
```

### 4.2 Prueba Funcional de Regresión
- [ ] Navegar entre distintas opciones del menú lateral, colapsar/expandir el sidebar, alternar modo claro/oscuro en el topbar y cerrar sesión desde el icono superior.

### 4.3 Verificación en SonarQube (`total == 0`)
```bash
bash /home/flehuar/Proyectos/CICLOUD/CIcloudFEAngular/.sonar/sonar.sh
source /home/flehuar/Proyectos/CICLOUD/CIcloudFEAngular/.sonar/.sonar.env
curl -sS -H "Authorization: Bearer $SONAR_TOKEN" "http://localhost:9000/api/issues/search?componentKeys=Cicloud_Angular:src/app/layout/component/app.configurator.ts,Cicloud_Angular:src/app/layout/component/app.layout.ts,Cicloud_Angular:src/app/layout/component/app.menu.ts,Cicloud_Angular:src/app/layout/component/app.menuitem.ts,Cicloud_Angular:src/app/layout/component/app.topbar.ts,Cicloud_Angular:src/assets/layout/_topbar.scss&resolved=false" | jq '.total'
```

### 4.4 Eliminación del Plan Completado
Una vez comprobada la funcionalidad y que el contador de SonarQube devuelve `0` para estos archivos, elimina este plan:
```bash
rm /home/flehuar/Proyectos/CICLOUD/cilcloudAgents/docs/plans/sonar/SNR-06-fe-layout-cascaron-sakai.md
```
