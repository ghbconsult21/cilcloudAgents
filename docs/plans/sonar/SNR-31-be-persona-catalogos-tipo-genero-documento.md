🏠 [**Inicio**](../../../README.md) · 🏗️ [**Arquitectura**](../../00-arquitectura-general.md) · 🗄️ [**Base de Datos**](../../01-base-de-datos/README.md) · 🔌 [**Contratos API**](../../02-contratos-api/README.md) · 📦 [**Proyectos**](../../04-proyectos/README.md) · 📐 [**ADRs**](../../05-decisiones-adr/README.md) · 📋 [**Planes**](../README.md) · 🛡️ [**SonarQube**](./README.md)

# 🛠️ SNR-31 — Namespaces en Dominio PersonType y Repositorios de Género / Tipo Documento

<span style="background:#047857;color:#fff;padding:2px 8px;border-radius:10px;font-size:0.78em;font-weight:700">Backend · .NET 8</span> <span style="background:#b45309;color:#fff;padding:2px 8px;border-radius:10px;font-size:0.78em;font-weight:700">MAJOR</span> <span style="background:#1e40af;color:#fff;padding:2px 8px;border-radius:10px;font-size:0.78em;font-weight:700">15 Issues (15 BE / 0 FE)</span> <span style="background:#0f766e;color:#fff;padding:2px 8px;border-radius:10px;font-size:0.78em;font-weight:700">P2 · Alta (Bug)</span>

## 1. 🎯 Funcionalidad Impactada y Alcance

| Atributo | Detalle |
| :--- | :--- |
| **Dominio** | **Personas y Datos Demográficos** |
| **Funcionalidad a Validar** | Catálogos de Tipo de Persona, Género y Tipo de Documento de Identidad (DNI/CE/Pasaporte) usados en el formulario de Persona. |
| **Criterio de Agrupación** | Los 5 archivos de `PersonType` (`IPersonTypeBussnies`, `PersonTypeRequest`, `PersonTypeResponse`, `VPersonType`, `PersonTypeRepository`) comparten tipos en el namespace global (`S3903` + `CA1050`) y **deben moverse juntos** a sus namespaces para no romper compilación ni el registro automático de Scrutor; se incluyen los 2 catálogos hermanos de `Repository/Persona/`. |
| **Resumen de Hallazgos** | **15 issues** (5 Bug · 10 Smell) |

### Archivos Involucrados
- 🛡️ **Backend:** [`CicloudBE/IBussnies/IPersonTypeBussnies.cs`](../../../../CicloudBE/IBussnies/IPersonTypeBussnies.cs)
- 🛡️ **Backend:** [`CicloudBE/Model/RequestResponse/Persona/PersonTypeRequest.cs`](../../../../CicloudBE/Model/RequestResponse/Persona/PersonTypeRequest.cs)
- 🛡️ **Backend:** [`CicloudBE/Model/RequestResponse/Persona/PersonTypeResponse.cs`](../../../../CicloudBE/Model/RequestResponse/Persona/PersonTypeResponse.cs)
- 🛡️ **Backend:** [`CicloudBE/Model/RequestResponse/VPersonType.cs`](../../../../CicloudBE/Model/RequestResponse/VPersonType.cs)
- 🛡️ **Backend:** [`CicloudBE/Repository/Persona/PersonTypeRepository.cs`](../../../../CicloudBE/Repository/Persona/PersonTypeRepository.cs)
- 🛡️ **Backend:** [`CicloudBE/Repository/Persona/PersonGenderRepository.cs`](../../../../CicloudBE/Repository/Persona/PersonGenderRepository.cs)
- 🛡️ **Backend:** [`CicloudBE/Repository/Persona/PersonTypeDocumentRepository.cs`](../../../../CicloudBE/Repository/Persona/PersonTypeDocumentRepository.cs)

---

## 2. 📋 Inventario Exacto de Issues SonarQube (15)

| # | Capa | Severidad / Tipo | Regla | Archivo y Línea | Mensaje SonarQube | Issue Key |
| :-: | :-: | :--- | :--- | :--- | :--- | :--- |
| 1 | **BE** | `MAJOR` · `BUG` | `csharpsquid:S3903` | [`IPersonTypeBussnies.cs:3`](../../../../CicloudBE/IBussnies/IPersonTypeBussnies.cs#L3) | Move 'IPersonTypeBussnies' into a named namespace. | `eb8a91b1-d48…` |
| 2 | **BE** | `MAJOR` · `BUG` | `csharpsquid:S3903` | [`PersonTypeRequest.cs:1`](../../../../CicloudBE/Model/RequestResponse/Persona/PersonTypeRequest.cs#L1) | Move 'PersonTypeRequest' into a named namespace. | `e8c9c43d-b45…` |
| 3 | **BE** | `MAJOR` · `BUG` | `csharpsquid:S3903` | [`PersonTypeResponse.cs:1`](../../../../CicloudBE/Model/RequestResponse/Persona/PersonTypeResponse.cs#L1) | Move 'PersonTypeResponse' into a named namespace. | `3ad70d95-76a…` |
| 4 | **BE** | `MAJOR` · `BUG` | `csharpsquid:S3903` | [`VPersonType.cs:1`](../../../../CicloudBE/Model/RequestResponse/VPersonType.cs#L1) | Move 'VPersonType' into a named namespace. | `45ee66cd-790…` |
| 5 | **BE** | `MAJOR` · `BUG` | `csharpsquid:S3903` | [`PersonTypeRepository.cs:9`](../../../../CicloudBE/Repository/Persona/PersonTypeRepository.cs#L9) | Move 'PersonTypeRepository' into a named namespace. | `7d4bd65f-2b0…` |
| 6 | **BE** | `INFO` · `CODE_SMELL` | `external_roslyn:CA1050` | [`IPersonTypeBussnies.cs:3`](../../../../CicloudBE/IBussnies/IPersonTypeBussnies.cs#L3) | Declarar tipos en espacios de nombres | `4a90331b-708…` |
| 7 | **BE** | `INFO` · `CODE_SMELL` | `external_roslyn:CA1050` | [`PersonTypeRequest.cs:1`](../../../../CicloudBE/Model/RequestResponse/Persona/PersonTypeRequest.cs#L1) | Declarar tipos en espacios de nombres | `6b9b9ffc-393…` |
| 8 | **BE** | `INFO` · `CODE_SMELL` | `external_roslyn:CA1050` | [`PersonTypeResponse.cs:1`](../../../../CicloudBE/Model/RequestResponse/Persona/PersonTypeResponse.cs#L1) | Declarar tipos en espacios de nombres | `2f126e4c-83e…` |
| 9 | **BE** | `INFO` · `CODE_SMELL` | `external_roslyn:CA1050` | [`VPersonType.cs:1`](../../../../CicloudBE/Model/RequestResponse/VPersonType.cs#L1) | Declarar tipos en espacios de nombres | `d9a6a122-cba…` |
| 10 | **BE** | `INFO` · `CODE_SMELL` | `external_roslyn:CA1862` | [`PersonGenderRepository.cs:26`](../../../../CicloudBE/Repository/Persona/PersonGenderRepository.cs#L26) | Prefiera la sobrecarga de método de comparación de cadenas de "string.Contains(string)" que toma un valor de enumeración "StringComp... | `76a390ac-632…` |
| 11 | **BE** | `INFO` · `CODE_SMELL` | `external_roslyn:CA1862` | [`PersonGenderRepository.cs:27`](../../../../CicloudBE/Repository/Persona/PersonGenderRepository.cs#L27) | Prefiera la sobrecarga de método de comparación de cadenas de "string.Contains(string)" que toma un valor de enumeración "StringComp... | `222d1f2e-e63…` |
| 12 | **BE** | `INFO` · `CODE_SMELL` | `external_roslyn:CA1862` | [`PersonTypeDocumentRepository.cs:26`](../../../../CicloudBE/Repository/Persona/PersonTypeDocumentRepository.cs#L26) | Prefiera la sobrecarga de método de comparación de cadenas de "string.Contains(string)" que toma un valor de enumeración "StringComp... | `aa6e07d0-03d…` |
| 13 | **BE** | `INFO` · `CODE_SMELL` | `external_roslyn:CA1862` | [`PersonTypeDocumentRepository.cs:27`](../../../../CicloudBE/Repository/Persona/PersonTypeDocumentRepository.cs#L27) | Prefiera la sobrecarga de método de comparación de cadenas de "string.Contains(string)" que toma un valor de enumeración "StringComp... | `059cc910-30f…` |
| 14 | **BE** | `INFO` · `CODE_SMELL` | `external_roslyn:CA1050` | [`PersonTypeRepository.cs:9`](../../../../CicloudBE/Repository/Persona/PersonTypeRepository.cs#L9) | Declarar tipos en espacios de nombres | `2547fa9c-421…` |
| 15 | **BE** | `INFO` · `CODE_SMELL` | `external_roslyn:CA1862` | [`PersonTypeRepository.cs:19`](../../../../CicloudBE/Repository/Persona/PersonTypeRepository.cs#L19) | Prefiera la sobrecarga de método de comparación de cadenas de "string.Contains(string)" que toma un valor de enumeración "StringComp... | `b984793c-11b…` |

---

## 3. 🔧 Plan de Corrección Paso a Paso

> [!IMPORTANT]
> Antes de editar, respeta las reglas locales del repositorio modificado ([`CicloudBE/AGENTS.md`](../../../../CicloudBE/AGENTS.md) y/o [`CIcloudFEAngular/AGENTS.md`](../../../../CIcloudFEAngular/AGENTS.md)): cero entidades `DbModel` expuestas en HTTP, cabecera `Institucion` intacta, textos nuevos en español y soporte modo claro/oscuro (`.app-dark`).

1. **Declarar namespaces explícitos (`S3903` + `CA1050`):** asignar `namespace IBussnies`, `namespace Model.RequestResponse.Persona`, `namespace Model.RequestResponse` y `namespace Repository.Persona`, añadiendo los `using` necesarios en `PersonTypeBussnies`, `PersonTypeController`, `AutoMapper` y `ServiceCollectionExtensions` (verificando que Scrutor siga resolviendo `IPersonTypeBussnies` y `IPersonTypeRepository`).
2. **Limpiar `CA1862`** en `PersonTypeRepository.cs:19`, `PersonGenderRepository.cs` (`L26–27`) y `PersonTypeDocumentRepository.cs` (`L26–27`).

---

## 4. ✅ Validación Funcional, Escáner y Cierre del Plan

### 4.1 Compilación Rápida
```bash
dotnet build /home/flehuar/Proyectos/CICLOUD/CicloudBE/CicloudBE.sln --no-restore -v minimal --nologo
```

### 4.2 Prueba Funcional de Regresión
- [ ] Abrir el formulario Nuevo/Editar Persona en Angular y verificar que cargan correctamente los combos Tipo de Documento, Género y Tipo de Persona.

### 4.3 Verificación en SonarQube (`total == 0`)
```bash
bash /home/flehuar/Proyectos/CICLOUD/CicloudBE/.sonar/sonar.sh
source /home/flehuar/Proyectos/CICLOUD/CicloudBE/.sonar/.sonar.env
curl -sS -H "Authorization: Bearer $SONAR_TOKEN" "http://localhost:9000/api/issues/search?componentKeys=Cicloud_BE:IBussnies/IPersonTypeBussnies.cs,Cicloud_BE:Model/RequestResponse/Persona/PersonTypeRequest.cs,Cicloud_BE:Model/RequestResponse/Persona/PersonTypeResponse.cs,Cicloud_BE:Model/RequestResponse/VPersonType.cs,Cicloud_BE:Repository/Persona/PersonTypeRepository.cs,Cicloud_BE:Repository/Persona/PersonGenderRepository.cs,Cicloud_BE:Repository/Persona/PersonTypeDocumentRepository.cs&resolved=false" | jq '.total'
```

### 4.4 Eliminación del Plan Completado
Una vez comprobada la funcionalidad y que el contador de SonarQube devuelve `0` para estos archivos, elimina este plan:
```bash
rm /home/flehuar/Proyectos/CICLOUD/cilcloudAgents/docs/plans/sonar/SNR-31-be-persona-catalogos-tipo-genero-documento.md
```
