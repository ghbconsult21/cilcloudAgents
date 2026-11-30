🏠 [**Inicio**](../../README.md) · 🏗️ [**Arquitectura**](../00-arquitectura-general.md) · 🗄️ [**Base de Datos**](../01-base-de-datos/README.md) · 🔌 [**Contratos API**](../02-contratos-api/README.md) · 📦 [**Proyectos**](../04-proyectos/README.md) · 📐 [**Índice ADRs**](./README.md)

# 📐 ADR-001: Centro de Control `cicloud_agentes` y Estrategia de Ahorro de Tokens

<span style="background:#047857;color:#ffffff;padding:2px 9px;border-radius:12px;font-size:0.82em;font-weight:700">🟢 Aceptada</span> <span style="background:#1d4ed8;color:#ffffff;padding:2px 9px;border-radius:12px;font-size:0.82em;font-weight:700">Fecha: 2026-11-30</span> <span style="background:#6d28d9;color:#ffffff;padding:2px 9px;border-radius:12px;font-size:0.82em;font-weight:700">Alcance: Multi-Repositorio</span>

---

## 1. Contexto
El ecosistema **CICLOUD** está compuesto por **4 repositorios de aplicación independientes** (`CicloudBE`, `CIcloudFEAngular`, `cicloud_movil`, `CIcloudMapearDatabase`) más un quinto repositorio coordinador (`cicloud_agentes`) alojados bajo `/home/flehuar/Proyectos/CICLOUD/`. Adicionalmente, en SQL Server coexisten varias bases de datos *tenant* con estructura equivalente (`CICLOUD_HSP_REG_AYACUCHO`, `CICLOUD_RIS_PANGOA`, `CICLOUD_RS_JUNIN`) junto a una base central (`GhbClientes`).

Sin un índice centralizado, cualquier asistente de IA consumiría decenas de miles de tokens escaneando cientos de clases en `DbModel/` o consultando bases de datos idénticas en cada sesión.

---

## 2. Decisiones Adoptadas

| Eje | Decisión | Justificación |
| :--- | :--- | :--- |
| **1. Orquestación sin duplicación** | Centralizar lo transversal en `cicloud_agentes` y mantener las reglas de stack en el `AGENTS.md` de cada proyecto. | Evita contradicciones y mantiene liviano el presupuesto de reglas activas. |
| **2. Puente Raíz (Opción A)** | Abrir el workspace en `/home/flehuar/Proyectos/CICLOUD/` con `.agents/skills.json` y `AGENTS.md` apuntando a `cicloud_agentes/`, sin ensuciar `~/.gemini/config/`. | Da visibilidad simultánea a los 5 repositorios y conserva todo versionado en Git. |
| **3. Mapeo Canónico de BD** | Documentar **`CICLOUD_HSP_REG_AYACUCHO`** (`84` tablas, `36` vistas, `102` SPs) como plantilla única de tenants, más **`GhbClientes`** completa. | Elimina lecturas masivas a `DbModel/*.cs` y consultas triplicadas a SQL Server. |
| **4. Reglas de Ahorro de Tokens** | Formalizar `.agents/rules/token-optimization.md` con búsqueda quirúrgica (`grep -rn`), exclusión de directorios generados y builds silenciosos. | Reduce drásticamente latencia y consumo de ventana de contexto. |

---

## 3. Consecuencias e Impacto

> [!NOTE]
> Cada vez que se agreguen o modifiquen tablas, vistas o procedimientos almacenados en SQL Server, se debe ejecutar la skill [**`cicloud-db-sync`**](../../.agents/skills/cicloud-db-sync/SKILL.md) para mantener alineados `DbModel/` y la documentación en `docs/01-base-de-datos/`.
