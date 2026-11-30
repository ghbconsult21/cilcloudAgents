🏠 [**Inicio**](../../../README.md) · 🏗️ [**Arquitectura**](../../00-arquitectura-general.md) · 🗄️ [**Base de Datos**](../../01-base-de-datos/README.md) · 🔌 [**Contratos API**](../../02-contratos-api/README.md) · 📦 [**Proyectos**](../../04-proyectos/README.md) · 📐 [**ADRs**](../../05-decisiones-adr/README.md) · 📋 [**Planes**](../README.md) · 🛡️ [**SonarQube**](./README.md)

# 🛠️ SNR-16 — Mantenimiento de MicroRedes (BE + FE)

<span style="background:#6d28d9;color:#fff;padding:2px 8px;border-radius:10px;font-size:0.78em;font-weight:700">E2E · BE ↔ FE</span> <span style="background:#b45309;color:#fff;padding:2px 8px;border-radius:10px;font-size:0.78em;font-weight:700">MAJOR</span> <span style="background:#1e40af;color:#fff;padding:2px 8px;border-radius:10px;font-size:0.78em;font-weight:700">6 Issues (1 BE / 5 FE)</span> <span style="background:#0f766e;color:#fff;padding:2px 8px;border-radius:10px;font-size:0.78em;font-weight:700">P2 · Alta (Bug)</span>

## 1. 🎯 Funcionalidad Impactada y Alcance

| Atributo | Detalle |
| :--- | :--- |
| **Dominio** | **Estructura Organizacional** |
| **Funcionalidad a Validar** | Bandeja y filtro de MicroRedes (`MicroRedRepository` ↔ `mant-microred`). |
| **Criterio de Agrupación** | Agrupa el Bug `S1764` de `MicroRedRepository.cs:40` con los 5 `<th>` de `mant-microred.component.html`. |
| **Resumen de Hallazgos** | **6 issues** (6 Bug) |

### Archivos Involucrados
- 🛡️ **Backend:** [`CicloudBE/Repository/MicroRedRepository.cs`](../../../../CicloudBE/Repository/MicroRedRepository.cs)
- 💻 **Frontend:** [`CIcloudFEAngular/src/app/pages/dashboard/mant/mant-microred/mant-microred.component.html`](../../../../CIcloudFEAngular/src/app/pages/dashboard/mant/mant-microred/mant-microred.component.html)

---

## 2. 📋 Inventario Exacto de Issues SonarQube (6)

| # | Capa | Severidad / Tipo | Regla | Archivo y Línea | Mensaje SonarQube | Issue Key |
| :-: | :-: | :--- | :--- | :--- | :--- | :--- |
| 1 | **BE** | `MAJOR` · `BUG` | `csharpsquid:S1764` | [`MicroRedRepository.cs:40`](../../../../CicloudBE/Repository/MicroRedRepository.cs#L40) | Correct one of the identical expressions on both sides of operator '=='. | `87a56a92-b6c…` |
| 2 | **FE** | `MAJOR` · `BUG` | `Web:TableHeaderHasIdOrScopeCheck` | [`mant-microred.component.html:75`](../../../../CIcloudFEAngular/src/app/pages/dashboard/mant/mant-microred/mant-microred.component.html#L75) | Add either an 'id' or a 'scope' attribute to this <th> tag. | `ce9dda62-925…` |
| 3 | **FE** | `MAJOR` · `BUG` | `Web:TableHeaderHasIdOrScopeCheck` | [`mant-microred.component.html:76`](../../../../CIcloudFEAngular/src/app/pages/dashboard/mant/mant-microred/mant-microred.component.html#L76) | Add either an 'id' or a 'scope' attribute to this <th> tag. | `b260fd7c-17b…` |
| 4 | **FE** | `MAJOR` · `BUG` | `Web:TableHeaderHasIdOrScopeCheck` | [`mant-microred.component.html:77`](../../../../CIcloudFEAngular/src/app/pages/dashboard/mant/mant-microred/mant-microred.component.html#L77) | Add either an 'id' or a 'scope' attribute to this <th> tag. | `10f13256-c85…` |
| 5 | **FE** | `MAJOR` · `BUG` | `Web:TableHeaderHasIdOrScopeCheck` | [`mant-microred.component.html:78`](../../../../CIcloudFEAngular/src/app/pages/dashboard/mant/mant-microred/mant-microred.component.html#L78) | Add either an 'id' or a 'scope' attribute to this <th> tag. | `22b532f5-4bf…` |
| 6 | **FE** | `MAJOR` · `BUG` | `Web:TableHeaderHasIdOrScopeCheck` | [`mant-microred.component.html:79`](../../../../CIcloudFEAngular/src/app/pages/dashboard/mant/mant-microred/mant-microred.component.html#L79) | Add either an 'id' or a 'scope' attribute to this <th> tag. | `872f8fa0-3a2…` |

---

## 3. 🔧 Plan de Corrección Paso a Paso

> [!IMPORTANT]
> Antes de editar, respeta las reglas locales del repositorio modificado ([`CicloudBE/AGENTS.md`](../../../../CicloudBE/AGENTS.md) y/o [`CIcloudFEAngular/AGENTS.md`](../../../../CIcloudFEAngular/AGENTS.md)): cero entidades `DbModel` expuestas en HTTP, cabecera `Institucion` intacta, textos nuevos en español y soporte modo claro/oscuro (`.app-dark`).

1. **`MicroRedRepository.cs:40` (`csharpsquid:S1764`):** reemplazar `.Where(x => x.Id == x.Id)` por `.AsQueryable()`.
2. **`mant-microred.component.html`:** añadir `scope="col"` a los 5 `<th>` (`L75–79`).

---

## 4. ✅ Validación Funcional, Escáner y Cierre del Plan

### 4.1 Compilación Rápida
```bash
dotnet build /home/flehuar/Proyectos/CICLOUD/CicloudBE/CicloudBE.sln --no-restore -v minimal --nologo
npm --prefix /home/flehuar/Proyectos/CICLOUD/CIcloudFEAngular run build
```

### 4.2 Prueba Funcional de Regresión
- [ ] Abrir **Mantenimiento ➔ MicroRed**, listar registros, aplicar filtro de búsqueda y comprobar resultados.

### 4.3 Verificación en SonarQube (`total == 0`)
```bash
bash /home/flehuar/Proyectos/CICLOUD/CicloudBE/.sonar/sonar.sh
source /home/flehuar/Proyectos/CICLOUD/CicloudBE/.sonar/.sonar.env
curl -sS -H "Authorization: Bearer $SONAR_TOKEN" "http://localhost:9000/api/issues/search?componentKeys=Cicloud_BE:Repository/MicroRedRepository.cs&resolved=false" | jq '.total'
bash /home/flehuar/Proyectos/CICLOUD/CIcloudFEAngular/.sonar/sonar.sh
source /home/flehuar/Proyectos/CICLOUD/CIcloudFEAngular/.sonar/.sonar.env
curl -sS -H "Authorization: Bearer $SONAR_TOKEN" "http://localhost:9000/api/issues/search?componentKeys=Cicloud_Angular:src/app/pages/dashboard/mant/mant-microred/mant-microred.component.html&resolved=false" | jq '.total'
```

### 4.4 Eliminación del Plan Completado
Una vez comprobada la funcionalidad y que el contador de SonarQube devuelve `0` para estos archivos, elimina este plan:
```bash
rm /home/flehuar/Proyectos/CICLOUD/cilcloudAgents/docs/plans/sonar/SNR-16-e2e-microred.md
```
