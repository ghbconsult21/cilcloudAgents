🏠 [**Inicio**](../../../README.md) · 🏗️ [**Arquitectura**](../../00-arquitectura-general.md) · 🗄️ [**Base de Datos**](../../01-base-de-datos/README.md) · 🔌 [**Contratos API**](../../02-contratos-api/README.md) · 📦 [**Proyectos**](../../04-proyectos/README.md) · 📐 [**ADRs**](../../05-decisiones-adr/README.md) · 📋 [**Planes**](../README.md) · 🛡️ [**SonarQube**](./README.md)

# 🛠️ SNR-33 — Mantenimiento de Empleados, Contratos y Reportes de Colaboradores (BE + FE)

<span style="background:#6d28d9;color:#fff;padding:2px 8px;border-radius:10px;font-size:0.78em;font-weight:700">E2E · BE ↔ FE</span> <span style="background:#b45309;color:#fff;padding:2px 8px;border-radius:10px;font-size:0.78em;font-weight:700">MAJOR</span> <span style="background:#1e40af;color:#fff;padding:2px 8px;border-radius:10px;font-size:0.78em;font-weight:700">45 Issues (20 BE / 25 FE)</span> <span style="background:#0f766e;color:#fff;padding:2px 8px;border-radius:10px;font-size:0.78em;font-weight:700">P2 · Alta (Bugs S1764 + Async)</span>

## 1. 🎯 Funcionalidad Impactada y Alcance

| Atributo | Detalle |
| :--- | :--- |
| **Dominio** | **Personas y Vínculo Laboral** |
| **Funcionalidad a Validar** | Bandeja de Empleados (`mant-empleado`), Historial/Edición de Contratos (`mant-empleado-contract-history`), carga masiva y reportes Excel de colaboradores. |
| **Criterio de Agrupación** | Agrupa todo el flujo funcional de Empleados y Contratos desde `EmpleadoRepository` / `EmpleadoContratoRepository` / `EmpleadoBussnies` / Excels hasta las tablas de `mant-empleado`. |
| **Resumen de Hallazgos** | **45 issues** (29 Bug · 16 Smell) |

### Archivos Involucrados
- 🛡️ **Backend:** [`CicloudBE/Bussnies/Empleado/EmpleadoBussnies.cs`](../../../../CicloudBE/Bussnies/Empleado/EmpleadoBussnies.cs)
- 🛡️ **Backend:** [`CicloudBE/Repository/EmpleadoRepository.cs`](../../../../CicloudBE/Repository/EmpleadoRepository.cs)
- 🛡️ **Backend:** [`CicloudBE/Repository/EmpleadoContratoRepository.cs`](../../../../CicloudBE/Repository/EmpleadoContratoRepository.cs)
- 🛡️ **Backend:** [`CicloudBE/Bussnies/ReporteB/ReporteEmpleadosBussnies.cs`](../../../../CicloudBE/Bussnies/ReporteB/ReporteEmpleadosBussnies.cs)
- 🛡️ **Backend:** [`CicloudBE/Bussnies/ReporteB/ReporteCargaMasivaEmpleado.cs`](../../../../CicloudBE/Bussnies/ReporteB/ReporteCargaMasivaEmpleado.cs)
- 🛡️ **Backend:** [`CicloudBE/Bussnies/ReporteB/ReporteColaboradoresExcel.cs`](../../../../CicloudBE/Bussnies/ReporteB/ReporteColaboradoresExcel.cs)
- 💻 **Frontend:** [`CIcloudFEAngular/src/app/pages/dashboard/mant/mant-empleado/mant-empleado.component.html`](../../../../CIcloudFEAngular/src/app/pages/dashboard/mant/mant-empleado/mant-empleado.component.html)
- 💻 **Frontend:** [`CIcloudFEAngular/src/app/pages/dashboard/mant/mant-empleado/mant-empleado-contract-history/mant-empleado-contract-history.component.html`](../../../../CIcloudFEAngular/src/app/pages/dashboard/mant/mant-empleado/mant-empleado-contract-history/mant-empleado-contract-history.component.html)

---

## 2. 📋 Inventario Exacto de Issues SonarQube (45)

| # | Capa | Severidad / Tipo | Regla | Archivo y Línea | Mensaje SonarQube | Issue Key |
| :-: | :-: | :--- | :--- | :--- | :--- | :--- |
| 1 | **BE** | `MAJOR` · `BUG` | `csharpsquid:S1764` | [`EmpleadoContratoRepository.cs:45`](../../../../CicloudBE/Repository/EmpleadoContratoRepository.cs#L45) | Correct one of the identical expressions on both sides of operator '=='. | `f15885a8-a56…` |
| 2 | **BE** | `MAJOR` · `BUG` | `csharpsquid:S1764` | [`EmpleadoContratoRepository.cs:59`](../../../../CicloudBE/Repository/EmpleadoContratoRepository.cs#L59) | Correct one of the identical expressions on both sides of operator '\|\|'. | `e9e42898-24a…` |
| 3 | **BE** | `MAJOR` · `BUG` | `csharpsquid:S1764` | [`EmpleadoRepository.cs:82`](../../../../CicloudBE/Repository/EmpleadoRepository.cs#L82) | Correct one of the identical expressions on both sides of operator '=='. | `176ac4dd-ea7…` |
| 4 | **BE** | `MAJOR` · `BUG` | `csharpsquid:S1764` | [`EmpleadoRepository.cs:127`](../../../../CicloudBE/Repository/EmpleadoRepository.cs#L127) | Correct one of the identical expressions on both sides of operator '=='. | `da053437-1cb…` |
| 5 | **BE** | `MAJOR` · `CODE_SMELL` | `external_roslyn:CS8600` | [`EmpleadoBussnies.cs:536`](../../../../CicloudBE/Bussnies/Empleado/EmpleadoBussnies.cs#L536) | Se va a convertir un literal nulo o un posible valor nulo en un tipo que no acepta valores NULL | `896f1cdf-876…` |
| 6 | **BE** | `MAJOR` · `CODE_SMELL` | `external_roslyn:CS8600` | [`EmpleadoBussnies.cs:537`](../../../../CicloudBE/Bussnies/Empleado/EmpleadoBussnies.cs#L537) | Se va a convertir un literal nulo o un posible valor nulo en un tipo que no acepta valores NULL | `9d22d70d-ddb…` |
| 7 | **BE** | `MAJOR` · `CODE_SMELL` | `external_roslyn:CS8602` | [`EmpleadoBussnies.cs:566`](../../../../CicloudBE/Bussnies/Empleado/EmpleadoBussnies.cs#L566) | Desreferencia de una referencia posiblemente NULL. | `ac7bca6a-c94…` |
| 8 | **BE** | `MAJOR` · `CODE_SMELL` | `csharpsquid:S6966` | [`ReporteCargaMasivaEmpleado.cs:88`](../../../../CicloudBE/Bussnies/ReporteB/ReporteCargaMasivaEmpleado.cs#L88) | Await SaveAsAsync instead. | `f20d6127-b9c…` |
| 9 | **BE** | `MAJOR` · `CODE_SMELL` | `csharpsquid:S6966` | [`ReporteColaboradoresExcel.cs:93`](../../../../CicloudBE/Bussnies/ReporteB/ReporteColaboradoresExcel.cs#L93) | Await SaveAsAsync instead. | `57479619-4bb…` |
| 10 | **BE** | `MAJOR` · `CODE_SMELL` | `external_roslyn:CS0168` | [`ReporteColaboradoresExcel.cs:106`](../../../../CicloudBE/Bussnies/ReporteB/ReporteColaboradoresExcel.cs#L106) | La variable 'ex' se ha declarado pero nunca se usa | `239bdab3-e5a…` |
| 11 | **BE** | `MAJOR` · `CODE_SMELL` | `csharpsquid:S6966` | [`ReporteEmpleadosBussnies.cs:261`](../../../../CicloudBE/Bussnies/ReporteB/ReporteEmpleadosBussnies.cs#L261) | Await SaveAsAsync instead. | `9b4e0433-725…` |
| 12 | **BE** | `MAJOR` · `CODE_SMELL` | `external_roslyn:CS8601` | [`EmpleadoRepository.cs:442`](../../../../CicloudBE/Repository/EmpleadoRepository.cs#L442) | Posible asignación de referencia nula. | `38ccd29d-887…` |
| 13 | **BE** | `INFO` · `CODE_SMELL` | `external_roslyn:CA1866` | [`EmpleadoBussnies.cs:566`](../../../../CicloudBE/Bussnies/Empleado/EmpleadoBussnies.cs#L566) | Use "string.StartsWith(char)" en lugar de "string.StartsWith(string)" cuando tenga una cadena con un solo carácter. | `807789ac-151…` |
| 14 | **BE** | `INFO` · `CODE_SMELL` | `external_roslyn:CA1862` | [`EmpleadoContratoRepository.cs:63`](../../../../CicloudBE/Repository/EmpleadoContratoRepository.cs#L63) | Prefiera la sobrecarga de método de comparación de cadenas de "string.Contains(string)" que toma un valor de enumeración "StringComp... | `c24b32eb-c3b…` |
| 15 | **BE** | `INFO` · `CODE_SMELL` | `external_roslyn:CA1862` | [`EmpleadoContratoRepository.cs:92`](../../../../CicloudBE/Repository/EmpleadoContratoRepository.cs#L92) | Prefiera la sobrecarga de método de comparación de cadenas de "string.Contains(string)" que toma un valor de enumeración "StringComp... | `d7074f91-4e3…` |
| 16 | **BE** | `INFO` · `CODE_SMELL` | `external_roslyn:CA1862` | [`EmpleadoContratoRepository.cs:102`](../../../../CicloudBE/Repository/EmpleadoContratoRepository.cs#L102) | Prefiera la sobrecarga de método de comparación de cadenas de "string.Contains(string)" que toma un valor de enumeración "StringComp... | `be82b268-424…` |
| 17 | **BE** | `INFO` · `CODE_SMELL` | `external_roslyn:CA1862` | [`EmpleadoContratoRepository.cs:126`](../../../../CicloudBE/Repository/EmpleadoContratoRepository.cs#L126) | Prefiera la sobrecarga de método de comparación de cadenas de "string.Contains(string)" que toma un valor de enumeración "StringComp... | `d3b58894-97d…` |
| 18 | **BE** | `INFO` · `CODE_SMELL` | `external_roslyn:CA1862` | [`EmpleadoRepository.cs:37`](../../../../CicloudBE/Repository/EmpleadoRepository.cs#L37) | Prefiera la sobrecarga de método de comparación de cadenas de "string.Contains(string)" que toma un valor de enumeración "StringComp... | `accfae17-b77…` |
| 19 | **BE** | `INFO` · `CODE_SMELL` | `external_roslyn:CA1862` | [`EmpleadoRepository.cs:94`](../../../../CicloudBE/Repository/EmpleadoRepository.cs#L94) | Prefiera la sobrecarga de método de comparación de cadenas de "string.Contains(string)" que toma un valor de enumeración "StringComp... | `6a11fe2b-ae8…` |
| 20 | **BE** | `INFO` · `CODE_SMELL` | `external_roslyn:CA1862` | [`EmpleadoRepository.cs:139`](../../../../CicloudBE/Repository/EmpleadoRepository.cs#L139) | Prefiera la sobrecarga de método de comparación de cadenas de "string.Contains(string)" que toma un valor de enumeración "StringComp... | `f65f7342-ac5…` |
| 21 | **FE** | `MAJOR` · `BUG` | `Web:TableHeaderHasIdOrScopeCheck` | [`mant-empleado-contract-history.component.html:13`](../../../../CIcloudFEAngular/src/app/pages/dashboard/mant/mant-empleado/mant-empleado-contract-history/mant-empleado-contract-history.component.html#L13) | Add either an 'id' or a 'scope' attribute to this <th> tag. | `35d7c43a-b23…` |
| 22 | **FE** | `MAJOR` · `BUG` | `Web:TableHeaderHasIdOrScopeCheck` | [`mant-empleado-contract-history.component.html:14`](../../../../CIcloudFEAngular/src/app/pages/dashboard/mant/mant-empleado/mant-empleado-contract-history/mant-empleado-contract-history.component.html#L14) | Add either an 'id' or a 'scope' attribute to this <th> tag. | `75ae168c-975…` |
| 23 | **FE** | `MAJOR` · `BUG` | `Web:TableHeaderHasIdOrScopeCheck` | [`mant-empleado-contract-history.component.html:15`](../../../../CIcloudFEAngular/src/app/pages/dashboard/mant/mant-empleado/mant-empleado-contract-history/mant-empleado-contract-history.component.html#L15) | Add either an 'id' or a 'scope' attribute to this <th> tag. | `8e6a5efa-b36…` |
| 24 | **FE** | `MAJOR` · `BUG` | `Web:TableHeaderHasIdOrScopeCheck` | [`mant-empleado-contract-history.component.html:16`](../../../../CIcloudFEAngular/src/app/pages/dashboard/mant/mant-empleado/mant-empleado-contract-history/mant-empleado-contract-history.component.html#L16) | Add either an 'id' or a 'scope' attribute to this <th> tag. | `1c93831d-d1a…` |
| 25 | **FE** | `MAJOR` · `BUG` | `Web:TableHeaderHasIdOrScopeCheck` | [`mant-empleado-contract-history.component.html:17`](../../../../CIcloudFEAngular/src/app/pages/dashboard/mant/mant-empleado/mant-empleado-contract-history/mant-empleado-contract-history.component.html#L17) | Add either an 'id' or a 'scope' attribute to this <th> tag. | `880187bc-35e…` |
| 26 | **FE** | `MAJOR` · `BUG` | `Web:TableHeaderHasIdOrScopeCheck` | [`mant-empleado-contract-history.component.html:18`](../../../../CIcloudFEAngular/src/app/pages/dashboard/mant/mant-empleado/mant-empleado-contract-history/mant-empleado-contract-history.component.html#L18) | Add either an 'id' or a 'scope' attribute to this <th> tag. | `db183455-db7…` |
| 27 | **FE** | `MAJOR` · `BUG` | `Web:TableHeaderHasIdOrScopeCheck` | [`mant-empleado-contract-history.component.html:19`](../../../../CIcloudFEAngular/src/app/pages/dashboard/mant/mant-empleado/mant-empleado-contract-history/mant-empleado-contract-history.component.html#L19) | Add either an 'id' or a 'scope' attribute to this <th> tag. | `f284daff-28f…` |
| 28 | **FE** | `MAJOR` · `BUG` | `Web:TableHeaderHasIdOrScopeCheck` | [`mant-empleado-contract-history.component.html:20`](../../../../CIcloudFEAngular/src/app/pages/dashboard/mant/mant-empleado/mant-empleado-contract-history/mant-empleado-contract-history.component.html#L20) | Add either an 'id' or a 'scope' attribute to this <th> tag. | `274cf3bc-d3b…` |
| 29 | **FE** | `MAJOR` · `BUG` | `Web:TableHeaderHasIdOrScopeCheck` | [`mant-empleado-contract-history.component.html:21`](../../../../CIcloudFEAngular/src/app/pages/dashboard/mant/mant-empleado/mant-empleado-contract-history/mant-empleado-contract-history.component.html#L21) | Add either an 'id' or a 'scope' attribute to this <th> tag. | `ac4c7a16-ff7…` |
| 30 | **FE** | `MAJOR` · `BUG` | `Web:TableHeaderHasIdOrScopeCheck` | [`mant-empleado-contract-history.component.html:22`](../../../../CIcloudFEAngular/src/app/pages/dashboard/mant/mant-empleado/mant-empleado-contract-history/mant-empleado-contract-history.component.html#L22) | Add either an 'id' or a 'scope' attribute to this <th> tag. | `16287a42-b15…` |
| 31 | **FE** | `MAJOR` · `BUG` | `Web:TableHeaderHasIdOrScopeCheck` | [`mant-empleado-contract-history.component.html:23`](../../../../CIcloudFEAngular/src/app/pages/dashboard/mant/mant-empleado/mant-empleado-contract-history/mant-empleado-contract-history.component.html#L23) | Add either an 'id' or a 'scope' attribute to this <th> tag. | `f2fc08cb-4bf…` |
| 32 | **FE** | `MAJOR` · `BUG` | `Web:TableHeaderHasIdOrScopeCheck` | [`mant-empleado-contract-history.component.html:24`](../../../../CIcloudFEAngular/src/app/pages/dashboard/mant/mant-empleado/mant-empleado-contract-history/mant-empleado-contract-history.component.html#L24) | Add either an 'id' or a 'scope' attribute to this <th> tag. | `5075db0a-c2f…` |
| 33 | **FE** | `MAJOR` · `BUG` | `Web:TableHeaderHasIdOrScopeCheck` | [`mant-empleado-contract-history.component.html:25`](../../../../CIcloudFEAngular/src/app/pages/dashboard/mant/mant-empleado/mant-empleado-contract-history/mant-empleado-contract-history.component.html#L25) | Add either an 'id' or a 'scope' attribute to this <th> tag. | `ac87a59b-162…` |
| 34 | **FE** | `MAJOR` · `BUG` | `Web:TableHeaderHasIdOrScopeCheck` | [`mant-empleado.component.html:48`](../../../../CIcloudFEAngular/src/app/pages/dashboard/mant/mant-empleado/mant-empleado.component.html#L48) | Add either an 'id' or a 'scope' attribute to this <th> tag. | `5edf4514-3a4…` |
| 35 | **FE** | `MAJOR` · `BUG` | `Web:TableHeaderHasIdOrScopeCheck` | [`mant-empleado.component.html:49`](../../../../CIcloudFEAngular/src/app/pages/dashboard/mant/mant-empleado/mant-empleado.component.html#L49) | Add either an 'id' or a 'scope' attribute to this <th> tag. | `c7db704f-a7b…` |
| 36 | **FE** | `MAJOR` · `BUG` | `Web:TableHeaderHasIdOrScopeCheck` | [`mant-empleado.component.html:50`](../../../../CIcloudFEAngular/src/app/pages/dashboard/mant/mant-empleado/mant-empleado.component.html#L50) | Add either an 'id' or a 'scope' attribute to this <th> tag. | `caf6066b-1c4…` |
| 37 | **FE** | `MAJOR` · `BUG` | `Web:TableHeaderHasIdOrScopeCheck` | [`mant-empleado.component.html:51`](../../../../CIcloudFEAngular/src/app/pages/dashboard/mant/mant-empleado/mant-empleado.component.html#L51) | Add either an 'id' or a 'scope' attribute to this <th> tag. | `7272d53f-e7e…` |
| 38 | **FE** | `MAJOR` · `BUG` | `Web:TableHeaderHasIdOrScopeCheck` | [`mant-empleado.component.html:52`](../../../../CIcloudFEAngular/src/app/pages/dashboard/mant/mant-empleado/mant-empleado.component.html#L52) | Add either an 'id' or a 'scope' attribute to this <th> tag. | `4ba488ae-bab…` |
| 39 | **FE** | `MAJOR` · `BUG` | `Web:TableHeaderHasIdOrScopeCheck` | [`mant-empleado.component.html:53`](../../../../CIcloudFEAngular/src/app/pages/dashboard/mant/mant-empleado/mant-empleado.component.html#L53) | Add either an 'id' or a 'scope' attribute to this <th> tag. | `81056d43-65c…` |
| 40 | **FE** | `MAJOR` · `BUG` | `Web:TableHeaderHasIdOrScopeCheck` | [`mant-empleado.component.html:54`](../../../../CIcloudFEAngular/src/app/pages/dashboard/mant/mant-empleado/mant-empleado.component.html#L54) | Add either an 'id' or a 'scope' attribute to this <th> tag. | `cf710e33-ae9…` |
| 41 | **FE** | `MAJOR` · `BUG` | `Web:TableHeaderHasIdOrScopeCheck` | [`mant-empleado.component.html:55`](../../../../CIcloudFEAngular/src/app/pages/dashboard/mant/mant-empleado/mant-empleado.component.html#L55) | Add either an 'id' or a 'scope' attribute to this <th> tag. | `73ce7682-29d…` |
| 42 | **FE** | `MAJOR` · `BUG` | `Web:TableHeaderHasIdOrScopeCheck` | [`mant-empleado.component.html:56`](../../../../CIcloudFEAngular/src/app/pages/dashboard/mant/mant-empleado/mant-empleado.component.html#L56) | Add either an 'id' or a 'scope' attribute to this <th> tag. | `8b47472d-288…` |
| 43 | **FE** | `MAJOR` · `BUG` | `Web:TableHeaderHasIdOrScopeCheck` | [`mant-empleado.component.html:57`](../../../../CIcloudFEAngular/src/app/pages/dashboard/mant/mant-empleado/mant-empleado.component.html#L57) | Add either an 'id' or a 'scope' attribute to this <th> tag. | `d1d44837-c3b…` |
| 44 | **FE** | `MAJOR` · `BUG` | `Web:TableHeaderHasIdOrScopeCheck` | [`mant-empleado.component.html:58`](../../../../CIcloudFEAngular/src/app/pages/dashboard/mant/mant-empleado/mant-empleado.component.html#L58) | Add either an 'id' or a 'scope' attribute to this <th> tag. | `464c05fd-c71…` |
| 45 | **FE** | `MAJOR` · `BUG` | `Web:TableHeaderHasIdOrScopeCheck` | [`mant-empleado.component.html:59`](../../../../CIcloudFEAngular/src/app/pages/dashboard/mant/mant-empleado/mant-empleado.component.html#L59) | Add either an 'id' or a 'scope' attribute to this <th> tag. | `3f3887cb-a5b…` |

---

## 3. 🔧 Plan de Corrección Paso a Paso

> [!IMPORTANT]
> Antes de editar, respeta las reglas locales del repositorio modificado ([`CicloudBE/AGENTS.md`](../../../../CicloudBE/AGENTS.md) y/o [`CIcloudFEAngular/AGENTS.md`](../../../../CIcloudFEAngular/AGENTS.md)): cero entidades `DbModel` expuestas en HTTP, cabecera `Institucion` intacta, textos nuevos en español y soporte modo claro/oscuro (`.app-dark`).

1. **`EmpleadoRepository.cs` y `EmpleadoContratoRepository.cs` (4 Bugs `S1764`):** reemplazar `.Where(x => x.Id == x.Id)` por `.AsQueryable()` en `EmpleadoRepository.cs` (`L82, 127`) y `EmpleadoContratoRepository.cs:45`. En `EmpleadoContratoRepository.cs:59`, corregir `x.IdEmpleado == id || x.IdEmpleado == id` (dejar `x.IdEmpleado == id` o diferenciar `case "id": x.Id == id` vs `case "idempleado": x.IdEmpleado == id`). Resolver `CS8601` en `EmpleadoRepository.cs:442` y limpiar `CA1862`.
2. **`EmpleadoBussnies.cs` (`L536, 537, 566`):** declarar variables anulables donde corresponda (`CS8600`), proteger desreferencia nula (`CS8602`) y cambiar `.StartsWith("...")` de 1 carácter por `.StartsWith('...')` (`CA1866`).
3. **Reportes Excel de Empleados (`S6966` x3, `CS0168` x1):** cambiar `SaveAs` por `await SaveAsAsync` en `ReporteEmpleadosBussnies.cs:261`, `ReporteCargaMasivaEmpleado.cs:88` y `ReporteColaboradoresExcel.cs:93`, y limpiar `catch (Exception)` en `ReporteColaboradoresExcel.cs:106`.
4. **`mant-empleado.component.html` y `mant-empleado-contract-history.component.html`:** añadir `scope="col"` a los 25 encabezados `<th>` (12 + 13).

---

## 4. ✅ Validación Funcional, Escáner y Cierre del Plan

### 4.1 Compilación Rápida
```bash
dotnet build /home/flehuar/Proyectos/CICLOUD/CicloudBE/CicloudBE.sln --no-restore -v minimal --nologo
npm --prefix /home/flehuar/Proyectos/CICLOUD/CIcloudFEAngular run build
```

### 4.2 Prueba Funcional de Regresión
- [ ] Abrir **Mantenimiento ➔ Empleados**, filtrar por empleado/documento, abrir el **Historial de Contratos**, filtrar contratos y exportar el Excel de empleados/colaboradores.

### 4.3 Verificación en SonarQube (`total == 0`)
```bash
bash /home/flehuar/Proyectos/CICLOUD/CicloudBE/.sonar/sonar.sh
source /home/flehuar/Proyectos/CICLOUD/CicloudBE/.sonar/.sonar.env
curl -sS -H "Authorization: Bearer $SONAR_TOKEN" "http://localhost:9000/api/issues/search?componentKeys=Cicloud_BE:Bussnies/Empleado/EmpleadoBussnies.cs,Cicloud_BE:Repository/EmpleadoRepository.cs,Cicloud_BE:Repository/EmpleadoContratoRepository.cs,Cicloud_BE:Bussnies/ReporteB/ReporteEmpleadosBussnies.cs,Cicloud_BE:Bussnies/ReporteB/ReporteCargaMasivaEmpleado.cs,Cicloud_BE:Bussnies/ReporteB/ReporteColaboradoresExcel.cs&resolved=false" | jq '.total'
bash /home/flehuar/Proyectos/CICLOUD/CIcloudFEAngular/.sonar/sonar.sh
source /home/flehuar/Proyectos/CICLOUD/CIcloudFEAngular/.sonar/.sonar.env
curl -sS -H "Authorization: Bearer $SONAR_TOKEN" "http://localhost:9000/api/issues/search?componentKeys=Cicloud_Angular:src/app/pages/dashboard/mant/mant-empleado/mant-empleado.component.html,Cicloud_Angular:src/app/pages/dashboard/mant/mant-empleado/mant-empleado-contract-history/mant-empleado-contract-history.component.html&resolved=false" | jq '.total'
```

### 4.4 Eliminación del Plan Completado
Una vez comprobada la funcionalidad y que el contador de SonarQube devuelve `0` para estos archivos, elimina este plan:
```bash
rm /home/flehuar/Proyectos/CICLOUD/cilcloudAgents/docs/plans/sonar/SNR-33-e2e-empleados-y-contratos.md
```
