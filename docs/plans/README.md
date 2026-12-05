🏠 [**Inicio**](../../README.md) · 🏗️ [**Arquitectura**](../00-arquitectura-general.md) · 🗄️ [**Base de Datos**](../01-base-de-datos/README.md) · 🔌 [**Contratos API**](../02-contratos-api/README.md) · 📦 [**Proyectos**](../04-proyectos/README.md) · 📐 [**ADRs**](../05-decisiones-adr/README.md) · 📋 [**Planes**](./README.md)

# 📋 Planes de Implementación y Mejora Continua

<span style="background:#1d4ed8;color:#ffffff;padding:2px 9px;border-radius:12px;font-size:0.82em;font-weight:700">Ejecución Incremental</span> <span style="background:#047857;color:#ffffff;padding:2px 9px;border-radius:12px;font-size:0.82em;font-weight:700">Validación E2E BE ↔ FE</span> <span style="background:#6d28d9;color:#ffffff;padding:2px 9px;border-radius:12px;font-size:0.82em;font-weight:700">Auto-Limpieza por Avance</span>

Espacio centralizado dentro de `cilcloudAgents/docs/plans/` para gestionar planes técnicos accionables del ecosistema **CICLOUD**.

> [!IMPORTANT]
> **Dinámica de trabajo (Plan Ejecutado = Archivo Eliminado + Control Estricto de SQL):**
> 1. Cada plan dentro de sus subcarpetas representa una unidad funcional verificable. Una vez implementados los cambios, validada la pantalla/flujo impactado y confirmado el resultado con las herramientas de calidad, **se elimina el archivo `.md` del plan resuelto** hasta dejar la bandeja limpia. El **`commit`/`push` de los 3 proyectos de código solo se ejecuta después** de que tú confirmes las pruebas manuales; hasta entonces los cambios quedan en el *working tree*.
> 2. **Scripts de Base de Datos (ejecución exclusiva por el usuario):** el agente **nunca** ejecuta cambios (`DDL`/`DML`) en SQL Server. Si un plan requiere ejecutar algún query o ajuste en base de datos, se debe generar un archivo `.sql` idempotente (indicando si aplica a `GhbClientes` o a las BDs tenant `CICLOUD_*`) para que **tú lo ejecutes directamente** en local y luego en el servidor de producción.

---

## 🗂️ Iniciativas Activas

| Carpeta | Propósito | Alcance Inicial | Acceso |
| :--- | :--- | :--- | :---: |
| 🛡️ [**`sonar/`**](./sonar/README.md) | Reducción de código duplicado reportado por SonarQube (`localhost:9000`) | **2 planes** (`DUP-BE`: `13.3%` · `6,385 L` en `127` archivos · `DUP-FE`: `3.2%` · `901 L` en `24` archivos) | [**Abrir Tablero**](./sonar/README.md) |

---

## 🧭 Verificación Rápida de Avance

```bash
# Ver cuántos planes de SonarQube quedan pendientes por ejecutar/validar
ls -1 /home/flehuar/Proyectos/CICLOUD/cilcloudAgents/docs/plans/sonar/DUP-*.md 2>/dev/null | wc -l
```
