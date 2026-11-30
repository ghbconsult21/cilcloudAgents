🏠 [**Inicio**](../../../README.md) · 🏗️ [**Arquitectura**](../../00-arquitectura-general.md) · 🗄️ [**Base de Datos**](../../01-base-de-datos/README.md) · 🔌 [**Contratos API**](../../02-contratos-api/README.md) · 📦 [**Proyectos**](../../04-proyectos/README.md) · 📐 [**ADRs**](../../05-decisiones-adr/README.md) · 📋 [**Planes**](../README.md) · 🛡️ [**SonarQube**](./README.md)

# 🛠️ SNR-11 — Mantenimiento de Usuarios (BE + FE)

<span style="background:#6d28d9;color:#fff;padding:2px 8px;border-radius:10px;font-size:0.78em;font-weight:700">E2E · BE ↔ FE</span> <span style="background:#b45309;color:#fff;padding:2px 8px;border-radius:10px;font-size:0.78em;font-weight:700">MAJOR</span> <span style="background:#1e40af;color:#fff;padding:2px 8px;border-radius:10px;font-size:0.78em;font-weight:700">28 Issues (19 BE / 9 FE)</span> <span style="background:#0f766e;color:#fff;padding:2px 8px;border-radius:10px;font-size:0.78em;font-weight:700">P2 · Alta</span>

## 1. 🎯 Funcionalidad Impactada y Alcance

| Atributo | Detalle |
| :--- | :--- |
| **Dominio** | **Seguridad y Usuarios** |
| **Funcionalidad a Validar** | Listado paginado, búsqueda, creación y edición de Usuarios (`mant-user` ↔ `UserBussnies` / `UserRepository`). |
| **Criterio de Agrupación** | Agrupa los issues de `UserBussnies.cs`, `UserRepository.cs` y la vista `mant-user.component.html` para validar el CRUD completo de usuarios en una sola prueba. |
| **Resumen de Hallazgos** | **28 issues** (9 Bug · 19 Smell) |

### Archivos Involucrados
- 🛡️ **Backend:** [`CicloudBE/Bussnies/UserBussnies.cs`](../../../../CicloudBE/Bussnies/UserBussnies.cs)
- 🛡️ **Backend:** [`CicloudBE/Repository/UserRepository.cs`](../../../../CicloudBE/Repository/UserRepository.cs)
- 💻 **Frontend:** [`CIcloudFEAngular/src/app/pages/dashboard/mant/mant-user/mant-user.component.html`](../../../../CIcloudFEAngular/src/app/pages/dashboard/mant/mant-user/mant-user.component.html)

---

## 2. 📋 Inventario Exacto de Issues SonarQube (28)

| # | Capa | Severidad / Tipo | Regla | Archivo y Línea | Mensaje SonarQube | Issue Key |
| :-: | :-: | :--- | :--- | :--- | :--- | :--- |
| 1 | **BE** | `MAJOR` · `CODE_SMELL` | `external_roslyn:CS8619` | [`UserBussnies.cs:44`](../../../../CicloudBE/Bussnies/UserBussnies.cs#L44) | La nulabilidad de los tipos de referencia en el valor de tipo "GeneralResponse<UserResponse?>" no coincide con el tipo de destino "G... | `afb44c3f-874…` |
| 2 | **BE** | `MAJOR` · `CODE_SMELL` | `external_roslyn:CS8619` | [`UserBussnies.cs:59`](../../../../CicloudBE/Bussnies/UserBussnies.cs#L59) | La nulabilidad de los tipos de referencia en el valor de tipo "GeneralResponse<UserResponse?>" no coincide con el tipo de destino "G... | `765975f4-9dc…` |
| 3 | **BE** | `MAJOR` · `CODE_SMELL` | `external_roslyn:CS8619` | [`UserBussnies.cs:63`](../../../../CicloudBE/Bussnies/UserBussnies.cs#L63) | La nulabilidad de los tipos de referencia en el valor de tipo "GeneralResponse<UserResponse?>" no coincide con el tipo de destino "G... | `671c5f71-79b…` |
| 4 | **BE** | `MAJOR` · `CODE_SMELL` | `external_roslyn:CS8619` | [`UserBussnies.cs:98`](../../../../CicloudBE/Bussnies/UserBussnies.cs#L98) | La nulabilidad de los tipos de referencia en el valor de tipo "GeneralResponse<UserResponse?>" no coincide con el tipo de destino "G... | `d65e6cd2-5b4…` |
| 5 | **BE** | `MAJOR` · `CODE_SMELL` | `external_roslyn:CS8619` | [`UserBussnies.cs:106`](../../../../CicloudBE/Bussnies/UserBussnies.cs#L106) | La nulabilidad de los tipos de referencia en el valor de tipo "GeneralResponse<UserResponse?>" no coincide con el tipo de destino "G... | `5a23b141-5c5…` |
| 6 | **BE** | `MAJOR` · `CODE_SMELL` | `external_roslyn:CS8619` | [`UserBussnies.cs:177`](../../../../CicloudBE/Bussnies/UserBussnies.cs#L177) | La nulabilidad de los tipos de referencia en el valor de tipo "GeneralResponse<UserResponse?>" no coincide con el tipo de destino "G... | `481623f8-8b4…` |
| 7 | **BE** | `INFO` · `CODE_SMELL` | `external_roslyn:CA1862` | [`UserRepository.cs:50`](../../../../CicloudBE/Repository/UserRepository.cs#L50) | Prefiera la sobrecarga de método de comparación de cadenas de "string.Contains(string)" que toma un valor de enumeración "StringComp... | `61db5864-f92…` |
| 8 | **BE** | `INFO` · `CODE_SMELL` | `external_roslyn:CA1860` | [`UserRepository.cs:67`](../../../../CicloudBE/Repository/UserRepository.cs#L67) | Es preferible comparar "Count" con 0 en lugar de usar "Any()", tanto por claridad como por rendimiento. | `20189288-13d…` |
| 9 | **BE** | `INFO` · `CODE_SMELL` | `external_roslyn:CA1862` | [`UserRepository.cs:77`](../../../../CicloudBE/Repository/UserRepository.cs#L77) | Prefiera la sobrecarga de método de comparación de cadenas de "string.Contains(string)" que toma un valor de enumeración "StringComp... | `493e2060-ca0…` |
| 10 | **BE** | `INFO` · `CODE_SMELL` | `external_roslyn:CA1862` | [`UserRepository.cs:85`](../../../../CicloudBE/Repository/UserRepository.cs#L85) | Prefiera la sobrecarga de método de comparación de cadenas de "string.Contains(string)" que toma un valor de enumeración "StringComp... | `6045032f-643…` |
| 11 | **BE** | `INFO` · `CODE_SMELL` | `external_roslyn:CA1862` | [`UserRepository.cs:86`](../../../../CicloudBE/Repository/UserRepository.cs#L86) | Prefiera la sobrecarga de método de comparación de cadenas de "string.Contains(string)" que toma un valor de enumeración "StringComp... | `c8c8cdf8-dcf…` |
| 12 | **BE** | `INFO` · `CODE_SMELL` | `external_roslyn:CA1862` | [`UserRepository.cs:87`](../../../../CicloudBE/Repository/UserRepository.cs#L87) | Prefiera la sobrecarga de método de comparación de cadenas de "string.Contains(string)" que toma un valor de enumeración "StringComp... | `3a70d372-0e0…` |
| 13 | **BE** | `INFO` · `CODE_SMELL` | `external_roslyn:CA1862` | [`UserRepository.cs:88`](../../../../CicloudBE/Repository/UserRepository.cs#L88) | Prefiera la sobrecarga de método de comparación de cadenas de "string.Contains(string)" que toma un valor de enumeración "StringComp... | `15fc9efb-5d9…` |
| 14 | **BE** | `INFO` · `CODE_SMELL` | `external_roslyn:CA1862` | [`UserRepository.cs:213`](../../../../CicloudBE/Repository/UserRepository.cs#L213) | Prefiera la sobrecarga de método de comparación de cadenas de "string.Contains(string)" que toma un valor de enumeración "StringComp... | `48dd52d7-74a…` |
| 15 | **BE** | `INFO` · `CODE_SMELL` | `external_roslyn:CA1862` | [`UserRepository.cs:214`](../../../../CicloudBE/Repository/UserRepository.cs#L214) | Prefiera la sobrecarga de método de comparación de cadenas de "string.Contains(string)" que toma un valor de enumeración "StringComp... | `652711ad-b8b…` |
| 16 | **BE** | `INFO` · `CODE_SMELL` | `external_roslyn:CA1862` | [`UserRepository.cs:215`](../../../../CicloudBE/Repository/UserRepository.cs#L215) | Prefiera la sobrecarga de método de comparación de cadenas de "string.Contains(string)" que toma un valor de enumeración "StringComp... | `b47f9f9c-32f…` |
| 17 | **BE** | `INFO` · `CODE_SMELL` | `external_roslyn:CA1862` | [`UserRepository.cs:242`](../../../../CicloudBE/Repository/UserRepository.cs#L242) | Prefiera la sobrecarga de método de comparación de cadenas de "string.Contains(string)" que toma un valor de enumeración "StringComp... | `8f7e5b65-953…` |
| 18 | **BE** | `INFO` · `CODE_SMELL` | `external_roslyn:CA1862` | [`UserRepository.cs:245`](../../../../CicloudBE/Repository/UserRepository.cs#L245) | Prefiera la sobrecarga de método de comparación de cadenas de "string.Contains(string)" que toma un valor de enumeración "StringComp... | `3bb0a39d-85b…` |
| 19 | **BE** | `INFO` · `CODE_SMELL` | `external_roslyn:CA1862` | [`UserRepository.cs:246`](../../../../CicloudBE/Repository/UserRepository.cs#L246) | Prefiera la sobrecarga de método de comparación de cadenas de "string.Contains(string)" que toma un valor de enumeración "StringComp... | `a81e93a1-2aa…` |
| 20 | **FE** | `MAJOR` · `BUG` | `Web:TableHeaderHasIdOrScopeCheck` | [`mant-user.component.html:183`](../../../../CIcloudFEAngular/src/app/pages/dashboard/mant/mant-user/mant-user.component.html#L183) | Add either an 'id' or a 'scope' attribute to this <th> tag. | `0e5ee8cf-4a0…` |
| 21 | **FE** | `MAJOR` · `BUG` | `Web:TableHeaderHasIdOrScopeCheck` | [`mant-user.component.html:184`](../../../../CIcloudFEAngular/src/app/pages/dashboard/mant/mant-user/mant-user.component.html#L184) | Add either an 'id' or a 'scope' attribute to this <th> tag. | `f01bd8b6-0ee…` |
| 22 | **FE** | `MAJOR` · `BUG` | `Web:TableHeaderHasIdOrScopeCheck` | [`mant-user.component.html:185`](../../../../CIcloudFEAngular/src/app/pages/dashboard/mant/mant-user/mant-user.component.html#L185) | Add either an 'id' or a 'scope' attribute to this <th> tag. | `8639a3e7-405…` |
| 23 | **FE** | `MAJOR` · `BUG` | `Web:TableHeaderHasIdOrScopeCheck` | [`mant-user.component.html:186`](../../../../CIcloudFEAngular/src/app/pages/dashboard/mant/mant-user/mant-user.component.html#L186) | Add either an 'id' or a 'scope' attribute to this <th> tag. | `0c9228b0-faf…` |
| 24 | **FE** | `MAJOR` · `BUG` | `Web:TableHeaderHasIdOrScopeCheck` | [`mant-user.component.html:187`](../../../../CIcloudFEAngular/src/app/pages/dashboard/mant/mant-user/mant-user.component.html#L187) | Add either an 'id' or a 'scope' attribute to this <th> tag. | `4094dcc0-6df…` |
| 25 | **FE** | `MAJOR` · `BUG` | `Web:TableHeaderHasIdOrScopeCheck` | [`mant-user.component.html:188`](../../../../CIcloudFEAngular/src/app/pages/dashboard/mant/mant-user/mant-user.component.html#L188) | Add either an 'id' or a 'scope' attribute to this <th> tag. | `e776187e-44c…` |
| 26 | **FE** | `MAJOR` · `BUG` | `Web:TableHeaderHasIdOrScopeCheck` | [`mant-user.component.html:189`](../../../../CIcloudFEAngular/src/app/pages/dashboard/mant/mant-user/mant-user.component.html#L189) | Add either an 'id' or a 'scope' attribute to this <th> tag. | `c32cecb9-a7a…` |
| 27 | **FE** | `MAJOR` · `BUG` | `Web:TableHeaderHasIdOrScopeCheck` | [`mant-user.component.html:190`](../../../../CIcloudFEAngular/src/app/pages/dashboard/mant/mant-user/mant-user.component.html#L190) | Add either an 'id' or a 'scope' attribute to this <th> tag. | `bb19a9ce-38f…` |
| 28 | **FE** | `MAJOR` · `BUG` | `Web:TableHeaderHasIdOrScopeCheck` | [`mant-user.component.html:191`](../../../../CIcloudFEAngular/src/app/pages/dashboard/mant/mant-user/mant-user.component.html#L191) | Add either an 'id' or a 'scope' attribute to this <th> tag. | `969cf26b-470…` |

---

## 3. 🔧 Plan de Corrección Paso a Paso

> [!IMPORTANT]
> Antes de editar, respeta las reglas locales del repositorio modificado ([`CicloudBE/AGENTS.md`](../../../../CicloudBE/AGENTS.md) y/o [`CIcloudFEAngular/AGENTS.md`](../../../../CIcloudFEAngular/AGENTS.md)): cero entidades `DbModel` expuestas en HTTP, cabecera `Institucion` intacta, textos nuevos en español y soporte modo claro/oscuro (`.app-dark`).

1. **`UserBussnies.cs` (`CS8619` x6):** alinear la nulabilidad del tipo devuelto `GeneralResponse<UserResponse>` (evitando instanciar `GeneralResponse<UserResponse?>` cuando el contrato espera `GeneralResponse<UserResponse>`).
2. **`UserRepository.cs` (`CA1860` x1, `CA1862` x12):** cambiar `.Any()` sobre lista en memoria (`L67`) por `.Count > 0`; limpiar `.ToLower()` innecesarios en `IQueryable` (cuidando NO pasar `StringComparison` a EF Core SQL).
3. **`mant-user.component.html` (`Web:TableHeaderHasIdOrScopeCheck` x9):** agregar `scope="col"` en los `<th>` (`L183–191`).

---

## 4. ✅ Validación Funcional, Escáner y Cierre del Plan

### 4.1 Compilación Rápida
```bash
dotnet build /home/flehuar/Proyectos/CICLOUD/CicloudBE/CicloudBE.sln --no-restore -v minimal --nologo
npm --prefix /home/flehuar/Proyectos/CICLOUD/CIcloudFEAngular run build
```

### 4.2 Prueba Funcional de Regresión
- [ ] Entrar a **Mantenimiento ➔ Usuarios**, filtrar por nombre/documento, crear o editar un usuario y verificar la tabla en modo claro y oscuro.

### 4.3 Verificación en SonarQube (`total == 0`)
```bash
bash /home/flehuar/Proyectos/CICLOUD/CicloudBE/.sonar/sonar.sh
source /home/flehuar/Proyectos/CICLOUD/CicloudBE/.sonar/.sonar.env
curl -sS -H "Authorization: Bearer $SONAR_TOKEN" "http://localhost:9000/api/issues/search?componentKeys=Cicloud_BE:Bussnies/UserBussnies.cs,Cicloud_BE:Repository/UserRepository.cs&resolved=false" | jq '.total'
bash /home/flehuar/Proyectos/CICLOUD/CIcloudFEAngular/.sonar/sonar.sh
source /home/flehuar/Proyectos/CICLOUD/CIcloudFEAngular/.sonar/.sonar.env
curl -sS -H "Authorization: Bearer $SONAR_TOKEN" "http://localhost:9000/api/issues/search?componentKeys=Cicloud_Angular:src/app/pages/dashboard/mant/mant-user/mant-user.component.html&resolved=false" | jq '.total'
```

### 4.4 Eliminación del Plan Completado
Una vez comprobada la funcionalidad y que el contador de SonarQube devuelve `0` para estos archivos, elimina este plan:
```bash
rm /home/flehuar/Proyectos/CICLOUD/cilcloudAgents/docs/plans/sonar/SNR-11-e2e-usuarios-mantenimiento.md
```
