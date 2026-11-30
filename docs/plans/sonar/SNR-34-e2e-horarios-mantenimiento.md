🏠 [**Inicio**](../../../README.md) · 🏗️ [**Arquitectura**](../../00-arquitectura-general.md) · 🗄️ [**Base de Datos**](../../01-base-de-datos/README.md) · 🔌 [**Contratos API**](../../02-contratos-api/README.md) · 📦 [**Proyectos**](../../04-proyectos/README.md) · 📐 [**ADRs**](../../05-decisiones-adr/README.md) · 📋 [**Planes**](../README.md) · 🛡️ [**SonarQube**](./README.md)

# 🛠️ SNR-34 — Mantenimiento y Edición de Horarios / Turnos (BE + FE)

<span style="background:#6d28d9;color:#fff;padding:2px 8px;border-radius:10px;font-size:0.78em;font-weight:700">E2E · BE ↔ FE</span> <span style="background:#b45309;color:#fff;padding:2px 8px;border-radius:10px;font-size:0.78em;font-weight:700">MAJOR</span> <span style="background:#1e40af;color:#fff;padding:2px 8px;border-radius:10px;font-size:0.78em;font-weight:700">50 Issues (7 BE / 43 FE)</span> <span style="background:#0f766e;color:#fff;padding:2px 8px;border-radius:10px;font-size:0.78em;font-weight:700">P2 · Alta (Bug + Accesibilidad + TS)</span>

## 1. 🎯 Funcionalidad Impactada y Alcance

| Atributo | Detalle |
| :--- | :--- |
| **Dominio** | **Horarios y Programación** |
| **Funcionalidad a Validar** | Catálogo de Horarios (`HorarioController` / `HorarioRepository` ↔ `mant-horario` y modal `mant-horario-edit`). |
| **Criterio de Agrupación** | Une los 7 issues de Backend de Horarios con los 43 issues de las vistas `mant-horario` y `mant-horario-edit` para validar todo el módulo de turnos en conjunto. |
| **Resumen de Hallazgos** | **50 issues** (33 Bug · 17 Smell) |

### Archivos Involucrados
- 🛡️ **Backend:** [`CicloudBE/API/Controllers/Horario/HorarioController.cs`](../../../../CicloudBE/API/Controllers/Horario/HorarioController.cs)
- 🛡️ **Backend:** [`CicloudBE/Repository/HorarioRepo/HorarioRepository.cs`](../../../../CicloudBE/Repository/HorarioRepo/HorarioRepository.cs)
- 💻 **Frontend:** [`CIcloudFEAngular/src/app/pages/dashboard/mant/mant-horario/mant-horario.component.html`](../../../../CIcloudFEAngular/src/app/pages/dashboard/mant/mant-horario/mant-horario.component.html)
- 💻 **Frontend:** [`CIcloudFEAngular/src/app/pages/dashboard/mant/mant-horario/mant-horario-edit/mant-horario-edit.component.html`](../../../../CIcloudFEAngular/src/app/pages/dashboard/mant/mant-horario/mant-horario-edit/mant-horario-edit.component.html)
- 💻 **Frontend:** [`CIcloudFEAngular/src/app/pages/dashboard/mant/mant-horario/mant-horario-edit/mant-horario-edit.component.ts`](../../../../CIcloudFEAngular/src/app/pages/dashboard/mant/mant-horario/mant-horario-edit/mant-horario-edit.component.ts)

---

## 2. 📋 Inventario Exacto de Issues SonarQube (50)

| # | Capa | Severidad / Tipo | Regla | Archivo y Línea | Mensaje SonarQube | Issue Key |
| :-: | :-: | :--- | :--- | :--- | :--- | :--- |
| 1 | **BE** | `MAJOR` · `BUG` | `csharpsquid:S1764` | [`HorarioRepository.cs:79`](../../../../CicloudBE/Repository/HorarioRepo/HorarioRepository.cs#L79) | Correct one of the identical expressions on both sides of operator '=='. | `353e75fe-ba9…` |
| 2 | **BE** | `MAJOR` · `CODE_SMELL` | `external_roslyn:CS1591` | [`HorarioController.cs:25`](../../../../CicloudBE/API/Controllers/Horario/HorarioController.cs#L25) | Falta el comentario XML para el tipo o miembro visible de forma pública 'HorarioController.HorarioController(IHorarioBussnies, IHttp... | `36a9770f-853…` |
| 3 | **BE** | `MAJOR` · `CODE_SMELL` | `external_roslyn:CS8602` | [`HorarioRepository.cs:138`](../../../../CicloudBE/Repository/HorarioRepo/HorarioRepository.cs#L138) | Desreferencia de una referencia posiblemente NULL. | `93bb804e-290…` |
| 4 | **BE** | `MAJOR` · `CODE_SMELL` | `external_roslyn:CS8601` | [`HorarioRepository.cs:141`](../../../../CicloudBE/Repository/HorarioRepo/HorarioRepository.cs#L141) | Posible asignación de referencia nula. | `48abd616-2dc…` |
| 5 | **BE** | `MAJOR` · `CODE_SMELL` | `external_roslyn:CS8601` | [`HorarioRepository.cs:142`](../../../../CicloudBE/Repository/HorarioRepo/HorarioRepository.cs#L142) | Posible asignación de referencia nula. | `d578487e-5d2…` |
| 6 | **BE** | `INFO` · `CODE_SMELL` | `external_roslyn:CA1862` | [`HorarioRepository.cs:90`](../../../../CicloudBE/Repository/HorarioRepo/HorarioRepository.cs#L90) | Prefiera la sobrecarga de método de comparación de cadenas de "string.Contains(string)" que toma un valor de enumeración "StringComp... | `badb7889-8ea…` |
| 7 | **BE** | `INFO` · `CODE_SMELL` | `external_roslyn:CA1862` | [`HorarioRepository.cs:93`](../../../../CicloudBE/Repository/HorarioRepo/HorarioRepository.cs#L93) | Prefiera la sobrecarga de método de comparación de cadenas de "string.Contains(string)" que toma un valor de enumeración "StringComp... | `28412643-460…` |
| 8 | **FE** | `MAJOR` · `BUG` | `Web:InputWithoutLabelCheck` | [`mant-horario-edit.component.html:8`](../../../../CIcloudFEAngular/src/app/pages/dashboard/mant/mant-horario/mant-horario-edit/mant-horario-edit.component.html#L8) | Add an "id" attribute to this input field and associate it with a label. | `9182d514-703…` |
| 9 | **FE** | `MAJOR` · `BUG` | `Web:InputWithoutLabelCheck` | [`mant-horario-edit.component.html:16`](../../../../CIcloudFEAngular/src/app/pages/dashboard/mant/mant-horario/mant-horario-edit/mant-horario-edit.component.html#L16) | Add an "id" attribute to this input field and associate it with a label. | `071f0dff-b6c…` |
| 10 | **FE** | `MAJOR` · `BUG` | `Web:InputWithoutLabelCheck` | [`mant-horario-edit.component.html:24`](../../../../CIcloudFEAngular/src/app/pages/dashboard/mant/mant-horario/mant-horario-edit/mant-horario-edit.component.html#L24) | Add an "id" attribute to this input field and associate it with a label. | `0fd19ce9-bdc…` |
| 11 | **FE** | `MAJOR` · `BUG` | `Web:InputWithoutLabelCheck` | [`mant-horario-edit.component.html:32`](../../../../CIcloudFEAngular/src/app/pages/dashboard/mant/mant-horario/mant-horario-edit/mant-horario-edit.component.html#L32) | Add an "id" attribute to this input field and associate it with a label. | `3d7c3603-bea…` |
| 12 | **FE** | `MAJOR` · `BUG` | `Web:InputWithoutLabelCheck` | [`mant-horario-edit.component.html:40`](../../../../CIcloudFEAngular/src/app/pages/dashboard/mant/mant-horario/mant-horario-edit/mant-horario-edit.component.html#L40) | Add an "id" attribute to this input field and associate it with a label. | `c4272aeb-0b4…` |
| 13 | **FE** | `MAJOR` · `BUG` | `Web:InputWithoutLabelCheck` | [`mant-horario-edit.component.html:93`](../../../../CIcloudFEAngular/src/app/pages/dashboard/mant/mant-horario/mant-horario-edit/mant-horario-edit.component.html#L93) | Add an "id" attribute to this input field and associate it with a label. | `5306e32b-326…` |
| 14 | **FE** | `MAJOR` · `BUG` | `Web:InputWithoutLabelCheck` | [`mant-horario-edit.component.html:102`](../../../../CIcloudFEAngular/src/app/pages/dashboard/mant/mant-horario/mant-horario-edit/mant-horario-edit.component.html#L102) | Add an "id" attribute to this input field and associate it with a label. | `4d048148-206…` |
| 15 | **FE** | `MAJOR` · `BUG` | `Web:InputWithoutLabelCheck` | [`mant-horario-edit.component.html:105`](../../../../CIcloudFEAngular/src/app/pages/dashboard/mant/mant-horario/mant-horario-edit/mant-horario-edit.component.html#L105) | Add an "id" attribute to this input field and associate it with a label. | `cbb1f10d-f5a…` |
| 16 | **FE** | `MAJOR` · `BUG` | `Web:InputWithoutLabelCheck` | [`mant-horario-edit.component.html:113`](../../../../CIcloudFEAngular/src/app/pages/dashboard/mant/mant-horario/mant-horario-edit/mant-horario-edit.component.html#L113) | Add an "id" attribute to this input field and associate it with a label. | `8bb92c76-072…` |
| 17 | **FE** | `MAJOR` · `BUG` | `Web:InputWithoutLabelCheck` | [`mant-horario-edit.component.html:116`](../../../../CIcloudFEAngular/src/app/pages/dashboard/mant/mant-horario/mant-horario-edit/mant-horario-edit.component.html#L116) | Add an "id" attribute to this input field and associate it with a label. | `ce8bff63-a6e…` |
| 18 | **FE** | `MAJOR` · `BUG` | `Web:InputWithoutLabelCheck` | [`mant-horario-edit.component.html:124`](../../../../CIcloudFEAngular/src/app/pages/dashboard/mant/mant-horario/mant-horario-edit/mant-horario-edit.component.html#L124) | Add an "id" attribute to this input field and associate it with a label. | `2f0881a2-f87…` |
| 19 | **FE** | `MAJOR` · `BUG` | `Web:InputWithoutLabelCheck` | [`mant-horario-edit.component.html:127`](../../../../CIcloudFEAngular/src/app/pages/dashboard/mant/mant-horario/mant-horario-edit/mant-horario-edit.component.html#L127) | Add an "id" attribute to this input field and associate it with a label. | `c222c296-9b4…` |
| 20 | **FE** | `MAJOR` · `BUG` | `Web:InputWithoutLabelCheck` | [`mant-horario-edit.component.html:135`](../../../../CIcloudFEAngular/src/app/pages/dashboard/mant/mant-horario/mant-horario-edit/mant-horario-edit.component.html#L135) | Add an "id" attribute to this input field and associate it with a label. | `990c8186-fca…` |
| 21 | **FE** | `MAJOR` · `BUG` | `Web:InputWithoutLabelCheck` | [`mant-horario-edit.component.html:138`](../../../../CIcloudFEAngular/src/app/pages/dashboard/mant/mant-horario/mant-horario-edit/mant-horario-edit.component.html#L138) | Add an "id" attribute to this input field and associate it with a label. | `30a03003-b39…` |
| 22 | **FE** | `MAJOR` · `BUG` | `Web:InputWithoutLabelCheck` | [`mant-horario-edit.component.html:146`](../../../../CIcloudFEAngular/src/app/pages/dashboard/mant/mant-horario/mant-horario-edit/mant-horario-edit.component.html#L146) | Add an "id" attribute to this input field and associate it with a label. | `1eede6d6-311…` |
| 23 | **FE** | `MAJOR` · `BUG` | `Web:InputWithoutLabelCheck` | [`mant-horario-edit.component.html:149`](../../../../CIcloudFEAngular/src/app/pages/dashboard/mant/mant-horario/mant-horario-edit/mant-horario-edit.component.html#L149) | Add an "id" attribute to this input field and associate it with a label. | `0a7a0c63-dea…` |
| 24 | **FE** | `MAJOR` · `BUG` | `Web:InputWithoutLabelCheck` | [`mant-horario-edit.component.html:157`](../../../../CIcloudFEAngular/src/app/pages/dashboard/mant/mant-horario/mant-horario-edit/mant-horario-edit.component.html#L157) | Add an "id" attribute to this input field and associate it with a label. | `4b304fdf-314…` |
| 25 | **FE** | `MAJOR` · `BUG` | `Web:InputWithoutLabelCheck` | [`mant-horario-edit.component.html:160`](../../../../CIcloudFEAngular/src/app/pages/dashboard/mant/mant-horario/mant-horario-edit/mant-horario-edit.component.html#L160) | Add an "id" attribute to this input field and associate it with a label. | `dedddd7b-39e…` |
| 26 | **FE** | `MAJOR` · `BUG` | `Web:TableHeaderHasIdOrScopeCheck` | [`mant-horario.component.html:58`](../../../../CIcloudFEAngular/src/app/pages/dashboard/mant/mant-horario/mant-horario.component.html#L58) | Add either an 'id' or a 'scope' attribute to this <th> tag. | `2b715cc4-b7d…` |
| 27 | **FE** | `MAJOR` · `BUG` | `Web:TableHeaderHasIdOrScopeCheck` | [`mant-horario.component.html:59`](../../../../CIcloudFEAngular/src/app/pages/dashboard/mant/mant-horario/mant-horario.component.html#L59) | Add either an 'id' or a 'scope' attribute to this <th> tag. | `5b330455-3eb…` |
| 28 | **FE** | `MAJOR` · `BUG` | `Web:TableHeaderHasIdOrScopeCheck` | [`mant-horario.component.html:60`](../../../../CIcloudFEAngular/src/app/pages/dashboard/mant/mant-horario/mant-horario.component.html#L60) | Add either an 'id' or a 'scope' attribute to this <th> tag. | `4ae79bc4-4b4…` |
| 29 | **FE** | `MAJOR` · `BUG` | `Web:TableHeaderHasIdOrScopeCheck` | [`mant-horario.component.html:61`](../../../../CIcloudFEAngular/src/app/pages/dashboard/mant/mant-horario/mant-horario.component.html#L61) | Add either an 'id' or a 'scope' attribute to this <th> tag. | `b5f22376-4a3…` |
| 30 | **FE** | `MAJOR` · `BUG` | `Web:TableHeaderHasIdOrScopeCheck` | [`mant-horario.component.html:62`](../../../../CIcloudFEAngular/src/app/pages/dashboard/mant/mant-horario/mant-horario.component.html#L62) | Add either an 'id' or a 'scope' attribute to this <th> tag. | `6af6f935-de6…` |
| 31 | **FE** | `MAJOR` · `BUG` | `Web:TableHeaderHasIdOrScopeCheck` | [`mant-horario.component.html:63`](../../../../CIcloudFEAngular/src/app/pages/dashboard/mant/mant-horario/mant-horario.component.html#L63) | Add either an 'id' or a 'scope' attribute to this <th> tag. | `1229a3aa-aaa…` |
| 32 | **FE** | `MAJOR` · `BUG` | `Web:TableHeaderHasIdOrScopeCheck` | [`mant-horario.component.html:64`](../../../../CIcloudFEAngular/src/app/pages/dashboard/mant/mant-horario/mant-horario.component.html#L64) | Add either an 'id' or a 'scope' attribute to this <th> tag. | `fbb45628-766…` |
| 33 | **FE** | `MAJOR` · `BUG` | `Web:TableHeaderHasIdOrScopeCheck` | [`mant-horario.component.html:65`](../../../../CIcloudFEAngular/src/app/pages/dashboard/mant/mant-horario/mant-horario.component.html#L65) | Add either an 'id' or a 'scope' attribute to this <th> tag. | `a3d09cc6-602…` |
| 34 | **FE** | `MAJOR` · `BUG` | `Web:TableHeaderHasIdOrScopeCheck` | [`mant-horario.component.html:66`](../../../../CIcloudFEAngular/src/app/pages/dashboard/mant/mant-horario/mant-horario.component.html#L66) | Add either an 'id' or a 'scope' attribute to this <th> tag. | `28087267-255…` |
| 35 | **FE** | `MAJOR` · `BUG` | `Web:TableHeaderHasIdOrScopeCheck` | [`mant-horario.component.html:67`](../../../../CIcloudFEAngular/src/app/pages/dashboard/mant/mant-horario/mant-horario.component.html#L67) | Add either an 'id' or a 'scope' attribute to this <th> tag. | `c72362c2-c62…` |
| 36 | **FE** | `MAJOR` · `BUG` | `Web:TableHeaderHasIdOrScopeCheck` | [`mant-horario.component.html:68`](../../../../CIcloudFEAngular/src/app/pages/dashboard/mant/mant-horario/mant-horario.component.html#L68) | Add either an 'id' or a 'scope' attribute to this <th> tag. | `cf7a619c-122…` |
| 37 | **FE** | `MAJOR` · `BUG` | `Web:TableHeaderHasIdOrScopeCheck` | [`mant-horario.component.html:69`](../../../../CIcloudFEAngular/src/app/pages/dashboard/mant/mant-horario/mant-horario.component.html#L69) | Add either an 'id' or a 'scope' attribute to this <th> tag. | `2a5fe503-ded…` |
| 38 | **FE** | `MAJOR` · `BUG` | `Web:TableHeaderHasIdOrScopeCheck` | [`mant-horario.component.html:70`](../../../../CIcloudFEAngular/src/app/pages/dashboard/mant/mant-horario/mant-horario.component.html#L70) | Add either an 'id' or a 'scope' attribute to this <th> tag. | `1f526653-df2…` |
| 39 | **FE** | `MAJOR` · `BUG` | `Web:TableHeaderHasIdOrScopeCheck` | [`mant-horario.component.html:71`](../../../../CIcloudFEAngular/src/app/pages/dashboard/mant/mant-horario/mant-horario.component.html#L71) | Add either an 'id' or a 'scope' attribute to this <th> tag. | `4552aed0-361…` |
| 40 | **FE** | `MAJOR` · `CODE_SMELL` | `Web:S6853` | [`mant-horario-edit.component.html:100`](../../../../CIcloudFEAngular/src/app/pages/dashboard/mant/mant-horario/mant-horario-edit/mant-horario-edit.component.html#L100) | A form label must be associated with a control and have accessible text. | `33d01d72-f61…` |
| 41 | **FE** | `MAJOR` · `CODE_SMELL` | `Web:S6853` | [`mant-horario-edit.component.html:111`](../../../../CIcloudFEAngular/src/app/pages/dashboard/mant/mant-horario/mant-horario-edit/mant-horario-edit.component.html#L111) | A form label must be associated with a control and have accessible text. | `5c6a35cc-c27…` |
| 42 | **FE** | `MAJOR` · `CODE_SMELL` | `Web:S6853` | [`mant-horario-edit.component.html:122`](../../../../CIcloudFEAngular/src/app/pages/dashboard/mant/mant-horario/mant-horario-edit/mant-horario-edit.component.html#L122) | A form label must be associated with a control and have accessible text. | `20b5052b-f16…` |
| 43 | **FE** | `MAJOR` · `CODE_SMELL` | `Web:S6853` | [`mant-horario-edit.component.html:133`](../../../../CIcloudFEAngular/src/app/pages/dashboard/mant/mant-horario/mant-horario-edit/mant-horario-edit.component.html#L133) | A form label must be associated with a control and have accessible text. | `03a61775-3dd…` |
| 44 | **FE** | `MAJOR` · `CODE_SMELL` | `Web:S6853` | [`mant-horario-edit.component.html:144`](../../../../CIcloudFEAngular/src/app/pages/dashboard/mant/mant-horario/mant-horario-edit/mant-horario-edit.component.html#L144) | A form label must be associated with a control and have accessible text. | `60c5c883-e28…` |
| 45 | **FE** | `MAJOR` · `CODE_SMELL` | `Web:S6853` | [`mant-horario-edit.component.html:155`](../../../../CIcloudFEAngular/src/app/pages/dashboard/mant/mant-horario/mant-horario-edit/mant-horario-edit.component.html#L155) | A form label must be associated with a control and have accessible text. | `b00de71d-f0d…` |
| 46 | **FE** | `MINOR` · `CODE_SMELL` | `typescript:S7773` | [`mant-horario-edit.component.ts:218`](../../../../CIcloudFEAngular/src/app/pages/dashboard/mant/mant-horario/mant-horario-edit/mant-horario-edit.component.ts#L218) | Prefer `Number.isNaN` over `isNaN`. | `7a036980-233…` |
| 47 | **FE** | `MINOR` · `CODE_SMELL` | `typescript:S7773` | [`mant-horario-edit.component.ts:224`](../../../../CIcloudFEAngular/src/app/pages/dashboard/mant/mant-horario/mant-horario-edit/mant-horario-edit.component.ts#L224) | Prefer `Number.parseInt` over `parseInt`. | `6884f374-47c…` |
| 48 | **FE** | `MINOR` · `CODE_SMELL` | `typescript:S7773` | [`mant-horario-edit.component.ts:224`](../../../../CIcloudFEAngular/src/app/pages/dashboard/mant/mant-horario/mant-horario-edit/mant-horario-edit.component.ts#L224) | Prefer `Number.parseInt` over `parseInt`. | `f0b998ab-b2a…` |
| 49 | **FE** | `MINOR` · `CODE_SMELL` | `typescript:S7773` | [`mant-horario-edit.component.ts:230`](../../../../CIcloudFEAngular/src/app/pages/dashboard/mant/mant-horario/mant-horario-edit/mant-horario-edit.component.ts#L230) | Prefer `Number.isNaN` over `isNaN`. | `29460f39-d76…` |
| 50 | **FE** | `MINOR` · `CODE_SMELL` | `typescript:S7773` | [`mant-horario-edit.component.ts:230`](../../../../CIcloudFEAngular/src/app/pages/dashboard/mant/mant-horario/mant-horario-edit/mant-horario-edit.component.ts#L230) | Prefer `Number.isNaN` over `isNaN`. | `6269feb0-194…` |

---

## 3. 🔧 Plan de Corrección Paso a Paso

> [!IMPORTANT]
> Antes de editar, respeta las reglas locales del repositorio modificado ([`CicloudBE/AGENTS.md`](../../../../CicloudBE/AGENTS.md) y/o [`CIcloudFEAngular/AGENTS.md`](../../../../CIcloudFEAngular/AGENTS.md)): cero entidades `DbModel` expuestas en HTTP, cabecera `Institucion` intacta, textos nuevos en español y soporte modo claro/oscuro (`.app-dark`).

1. **`HorarioController.cs:25` (`CS1591`):** añadir comentario XML `/// <summary>` en español al constructor.
2. **`HorarioRepository.cs`:** en `L79` reemplazar `.Where(x => x.Id == x.Id)` por `.AsQueryable()` (`S1764`); en `L138, 141, 142` proteger nulabilidad (`CS8602`, `CS8601`); en `L90, 93` limpiar `CA1862`.
3. **`mant-horario.component.html`:** agregar `scope="col"` en los 14 `<th>`.
4. **`mant-horario-edit.component.html`:** agregar `id` coincidente con cada `<label for="...">` en los 18 `<input>` dentro de `<p-floatlabel>` (`Web:InputWithoutLabelCheck`) y asociar/convertir a `<span>` los 6 `<label>` de tramos horarios (`L100–155`, `Web:S6853`).
5. **`mant-horario-edit.component.ts` (`L218, 224, 230`):** reemplazar `parseInt` e `isNaN` por `Number.parseInt` y `Number.isNaN` (`typescript:S7773`).

---

## 4. ✅ Validación Funcional, Escáner y Cierre del Plan

### 4.1 Compilación Rápida
```bash
dotnet build /home/flehuar/Proyectos/CICLOUD/CicloudBE/CicloudBE.sln --no-restore -v minimal --nologo
npm --prefix /home/flehuar/Proyectos/CICLOUD/CIcloudFEAngular run build
```

### 4.2 Prueba Funcional de Regresión
- [ ] Abrir **Mantenimiento ➔ Horarios**, buscar un turno, abrir **Nuevo / Editar Horario**, probar el cálculo automático de horas/tramos y guardar cambios.

### 4.3 Verificación en SonarQube (`total == 0`)
```bash
bash /home/flehuar/Proyectos/CICLOUD/CicloudBE/.sonar/sonar.sh
source /home/flehuar/Proyectos/CICLOUD/CicloudBE/.sonar/.sonar.env
curl -sS -H "Authorization: Bearer $SONAR_TOKEN" "http://localhost:9000/api/issues/search?componentKeys=Cicloud_BE:API/Controllers/Horario/HorarioController.cs,Cicloud_BE:Repository/HorarioRepo/HorarioRepository.cs&resolved=false" | jq '.total'
bash /home/flehuar/Proyectos/CICLOUD/CIcloudFEAngular/.sonar/sonar.sh
source /home/flehuar/Proyectos/CICLOUD/CIcloudFEAngular/.sonar/.sonar.env
curl -sS -H "Authorization: Bearer $SONAR_TOKEN" "http://localhost:9000/api/issues/search?componentKeys=Cicloud_Angular:src/app/pages/dashboard/mant/mant-horario/mant-horario.component.html,Cicloud_Angular:src/app/pages/dashboard/mant/mant-horario/mant-horario-edit/mant-horario-edit.component.html,Cicloud_Angular:src/app/pages/dashboard/mant/mant-horario/mant-horario-edit/mant-horario-edit.component.ts&resolved=false" | jq '.total'
```

### 4.4 Eliminación del Plan Completado
Una vez comprobada la funcionalidad y que el contador de SonarQube devuelve `0` para estos archivos, elimina este plan:
```bash
rm /home/flehuar/Proyectos/CICLOUD/cilcloudAgents/docs/plans/sonar/SNR-34-e2e-horarios-mantenimiento.md
```
