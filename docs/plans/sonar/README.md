🏠 [**Inicio**](../../../README.md) · 🏗️ [**Arquitectura**](../../00-arquitectura-general.md) · 🗄️ [**Base de Datos**](../../01-base-de-datos/README.md) · 🔌 [**Contratos API**](../../02-contratos-api/README.md) · 📦 [**Proyectos**](../../04-proyectos/README.md) · 📐 [**ADRs**](../../05-decisiones-adr/README.md) · 📋 [**Planes**](../README.md) · 🛡️ [**SonarQube**](./README.md)

# 🛡️ Plan Maestro de Reducción de Código Duplicado (`Cicloud_BE` + `Cicloud_Angular`)

<span style="background:#1d4ed8;color:#ffffff;padding:2px 9px;border-radius:12px;font-size:0.82em;font-weight:700">2 Planes por Proyecto</span> <span style="background:#047857;color:#ffffff;padding:2px 9px;border-radius:12px;font-size:0.82em;font-weight:700">0 Bugs · 0 Vulns · 0 Smells</span> <span style="background:#b45309;color:#ffffff;padding:2px 9px;border-radius:12px;font-size:0.82em;font-weight:700">BE: 13.3% → &lt;1.5%</span> <span style="background:#be123c;color:#ffffff;padding:2px 9px;border-radius:12px;font-size:0.82em;font-weight:700">FE: 3.2% → &lt;0.5%</span>

Tablero maestro generado a partir del análisis real de **SonarQube (`http://localhost:9000`)** al `2026-12-04`. Ambos proyectos ya están limpios de bugs, vulnerabilidades, code smells y security hotspots; el objetivo de esta iniciativa es **reducir la duplicación por debajo del umbral de calidad (`≤ 3.0%`)** en código global y código nuevo (`new_duplicated_lines_density`).

---

## 1. 📊 Línea Base Actual en SonarQube

| Métrica | `Cicloud_BE` (.NET 8) | `Cicloud_Angular` (Angular 20) | Umbral Objetivo |
| :--- | :---: | :---: | :---: |
| **Quality Gate Actual** | `ERROR` | `ERROR` | `OK` *(en duplicación)* |
| **Densidad global duplicada** | **13.3%** (`6,385` / `48,077` L) | **3.2%** (`901` / `27,825` L) | **≤ 3.0%** |
| **Bloques / Archivos duplicados** | `310` bloques · `127` archivos | `33` bloques · `24` archivos | Mínimo residual |
| **Densidad en código nuevo** | **10.88%** (`87` / `800` L · `52` blk) | **4.31%** (`24` / `557` L · `4` blk) | **0.0%** *(≤ 3.0%)* |
| **Issues abiertos (B / V / S / H)** | `0 / 0 / 0 / 0` | `0 / 0 / 0 / 0` | `0 / 0 / 0 / 0` |

> [!NOTE]
> `cicloud_movil` no se encuentra registrado actualmente en SonarQube (`localhost:9000`). En `Cicloud_BE`, además de duplicación, el Quality Gate evalúa `new_coverage` (`0.0% < 80%`), lo cual corresponde a cobertura de pruebas unitarias (fuera del alcance de estos planes de duplicación).

---

## 2. 🗂️ Planes de Implementación por Proyecto

| Plan | Proyecto | Fases | Alcance Exacto | Meta Estimada |
| :--- | :---: | :---: | :--- | :---: |
| 🛡️ [**`DUP-BE`** — Reducción de Código Duplicado Backend (.NET 8)](./DUP-BE-plan-reduccion-duplicados.md) | `CicloudBE` | **5 fases** | `127` archivos (`46` `DbModel` + `20` `Bussnies` + `27` `Repository` + `34` `Model`) | `13.3%` → **`< 1.5%`**<br>Nuevo: `10.88%` → **`0.0%`** |
| 💻 [**`DUP-FE`** — Reducción de Código Duplicado Frontend (Angular 20)](./DUP-FE-plan-reduccion-duplicados.md) | `CIcloudFEAngular` | **4 fases** | `24` archivos (`12` clústeres: `pages`, `layout`, `models`, `shared`) | `3.2%` → **`< 0.5%`**<br>Nuevo: `4.31%` → **`0.0%`** |
| 🧪 [**`DUP-UAT`** — Plan de Pruebas de Usuario (E2E BE ↔ FE)](./DUP-plan-pruebas-usuario.md) | `BE + FE` | **8 módulos** | `26` casos de prueba funcionales + validación SonarQube | Regresión `0` · QG `OK` |

---

## 3. 🧭 Orden Recomendado de Ejecución

```mermaid
flowchart LR
    A["1. DUP-FE Fase 1\n(-24L nuevas -> QG Angular OK)"] --> B["2. DUP-FE Fases 2-4\n(Angular < 0.5%)"]
    B --> C["3. DUP-BE Fase 1\n(Exclusión DbModel + AuthBussnies)"]
    C --> D["4. DUP-BE Fases 2-4\n(Bussnies + Reportes + Repositories)"]
    D --> E["5. DUP-BE Fase 5\n(DTOs base sin breaking changes)"]
```

> [!IMPORTANT]
> **Seguridad del User Token local:** Asegúrate de agregar `.sonar.user.env` a `CicloudBE/.gitignore` (actualmente solo figura `.sonar.env`) para evitar subir el token `squ_` a Git.

---

## 4. 📡 Comandos de Validación (Ejecución por el Usuario)

```bash
# 1. Compilación Backend y Frontend
dotnet build /home/flehuar/Proyectos/CICLOUD/CicloudBE/CicloudBE.sln --no-restore -v minimal --nologo
npm --prefix /home/flehuar/Proyectos/CICLOUD/CIcloudFEAngular run build

# 2. Publicar resultados en SonarQube
bash /home/flehuar/Proyectos/CICLOUD/CicloudBE/.sonar/sonar.sh
bash /home/flehuar/Proyectos/CICLOUD/CIcloudFEAngular/.sonar/sonar.sh

# 3. Consultar métricas de duplicación actualizadas vía API
source /home/flehuar/Proyectos/CICLOUD/CicloudBE/.sonar/.sonar.user.env
curl -sS -H "Authorization: Bearer $SONAR_USER_TOKEN" \
  "http://localhost:9000/api/measures/component?component=Cicloud_BE&metricKeys=duplicated_lines_density,duplicated_lines,duplicated_blocks,new_duplicated_lines_density" | jq .
curl -sS -H "Authorization: Bearer $SONAR_USER_TOKEN" \
  "http://localhost:9000/api/measures/component?component=Cicloud_Angular&metricKeys=duplicated_lines_density,duplicated_lines,duplicated_blocks,new_duplicated_lines_density" | jq .
```
