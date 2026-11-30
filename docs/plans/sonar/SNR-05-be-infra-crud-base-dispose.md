🏠 [**Inicio**](../../../README.md) · 🏗️ [**Arquitectura**](../../00-arquitectura-general.md) · 🗄️ [**Base de Datos**](../../01-base-de-datos/README.md) · 🔌 [**Contratos API**](../../02-contratos-api/README.md) · 📦 [**Proyectos**](../../04-proyectos/README.md) · 📐 [**ADRs**](../../05-decisiones-adr/README.md) · 📋 [**Planes**](../README.md) · 🛡️ [**SonarQube**](./README.md)

# 🛠️ SNR-05 — Saneamiento de Dispose() en Clases Base CrudRepository y CrudGhbCliente

<span style="background:#047857;color:#fff;padding:2px 8px;border-radius:10px;font-size:0.78em;font-weight:700">Backend · .NET 8</span> <span style="background:#991b1b;color:#fff;padding:2px 8px;border-radius:10px;font-size:0.78em;font-weight:700">BLOCKER</span> <span style="background:#1e40af;color:#fff;padding:2px 8px;border-radius:10px;font-size:0.78em;font-weight:700">4 Issues (4 BE / 0 FE)</span> <span style="background:#0f766e;color:#fff;padding:2px 8px;border-radius:10px;font-size:0.78em;font-weight:700">P1 · Bloqueante</span>

## 1. 🎯 Funcionalidad Impactada y Alcance

| Atributo | Detalle |
| :--- | :--- |
| **Dominio** | **Acceso a Datos Base (EF Core)** |
| **Funcionalidad a Validar** | Operaciones CRUD genéricas heredadas por todos los repositorios de `CICLOUD_*` (`CrudRepository<T>`) y `GhbClientes` (`CrudGhbCliente<T>`). |
| **Criterio de Agrupación** | Agrupa los 2 Code Smells `BLOCKER` (`csharpsquid:S2953`) y sus 2 avisos asociados (`external_roslyn:CA1816`) sobre el método `Dispose()` idéntico en ambas clases base. |
| **Resumen de Hallazgos** | **4 issues** (4 Smell) |

### Archivos Involucrados
- 🛡️ **Backend:** [`CicloudBE/Repository/CrudRepository.cs`](../../../../CicloudBE/Repository/CrudRepository.cs)
- 🛡️ **Backend:** [`CicloudBE/Repository/CrudGhbCliente.cs`](../../../../CicloudBE/Repository/CrudGhbCliente.cs)

---

## 2. 📋 Inventario Exacto de Issues SonarQube (4)

| # | Capa | Severidad / Tipo | Regla | Archivo y Línea | Mensaje SonarQube | Issue Key |
| :-: | :-: | :--- | :--- | :--- | :--- | :--- |
| 1 | **BE** | `BLOCKER` · `CODE_SMELL` | `csharpsquid:S2953` | [`CrudGhbCliente.cs:24`](../../../../CicloudBE/Repository/CrudGhbCliente.cs#L24) | Either implement 'IDisposable.Dispose', or totally rename this method to prevent confusion. | `af0f21b7-9ad…` |
| 2 | **BE** | `BLOCKER` · `CODE_SMELL` | `csharpsquid:S2953` | [`CrudRepository.cs:26`](../../../../CicloudBE/Repository/CrudRepository.cs#L26) | Either implement 'IDisposable.Dispose', or totally rename this method to prevent confusion. | `9641539c-054…` |
| 3 | **BE** | `INFO` · `CODE_SMELL` | `external_roslyn:CA1816` | [`CrudGhbCliente.cs:26`](../../../../CicloudBE/Repository/CrudGhbCliente.cs#L26) | CrudGhbCliente<TEntity>.Dispose() llama a GC.SuppressFinalize(object), un método al que normalmente solo se llama en una implementac... | `cdc6748b-988…` |
| 4 | **BE** | `INFO` · `CODE_SMELL` | `external_roslyn:CA1816` | [`CrudRepository.cs:28`](../../../../CicloudBE/Repository/CrudRepository.cs#L28) | CrudRepository<TEntity>.Dispose() llama a GC.SuppressFinalize(object), un método al que normalmente solo se llama en una implementac... | `be9a4cbf-5b7…` |

---

## 3. 🔧 Plan de Corrección Paso a Paso

> [!IMPORTANT]
> Antes de editar, respeta las reglas locales del repositorio modificado ([`CicloudBE/AGENTS.md`](../../../../CicloudBE/AGENTS.md) y/o [`CIcloudFEAngular/AGENTS.md`](../../../../CIcloudFEAngular/AGENTS.md)): cero entidades `DbModel` expuestas en HTTP, cabecera `Institucion` intacta, textos nuevos en español y soporte modo claro/oscuro (`.app-dark`).

1. **Verificar referencias a `.Dispose()` en repositorios:** comprobar con `grep -rn "\.Dispose(" CicloudBE/` que ningún servicio llame manualmente `Dispose()` sobre un repositorio.
2. **Eliminar `public void Dispose()` en `CrudRepository.cs:26` y `CrudGhbCliente.cs:24`:** dado que `_CicloudContext` y `_GhbClientesContext` son inyectados por el contenedor DI de ASP.NET Core con ciclo de vida `Scoped`, el contenedor gestiona su liberación al finalizar cada request HTTP. Eliminar ese método engañoso resuelve los 4 issues sin alterar la vida del `DbContext`.

---

## 4. ✅ Validación Funcional, Escáner y Cierre del Plan

### 4.1 Compilación Rápida
```bash
dotnet build /home/flehuar/Proyectos/CICLOUD/CicloudBE/CicloudBE.sln --no-restore -v minimal --nologo
```

### 4.2 Prueba Funcional de Regresión
- [ ] Compilar toda la solución `CicloudBE.sln` y ejecutar operaciones de listado y guardado en un catálogo tenant y en `Institucion` (`GhbClientes`).

### 4.3 Verificación en SonarQube (`total == 0`)
```bash
bash /home/flehuar/Proyectos/CICLOUD/CicloudBE/.sonar/sonar.sh
source /home/flehuar/Proyectos/CICLOUD/CicloudBE/.sonar/.sonar.env
curl -sS -H "Authorization: Bearer $SONAR_TOKEN" "http://localhost:9000/api/issues/search?componentKeys=Cicloud_BE:Repository/CrudRepository.cs,Cicloud_BE:Repository/CrudGhbCliente.cs&resolved=false" | jq '.total'
```

### 4.4 Eliminación del Plan Completado
Una vez comprobada la funcionalidad y que el contador de SonarQube devuelve `0` para estos archivos, elimina este plan:
```bash
rm /home/flehuar/Proyectos/CICLOUD/cilcloudAgents/docs/plans/sonar/SNR-05-be-infra-crud-base-dispose.md
```
