🏠 [**Inicio**](../../README.md) · 🏗️ [**Arquitectura**](../00-arquitectura-general.md) · 🗄️ [**Base de Datos**](../01-base-de-datos/README.md) · 🔌 [**Contratos API**](../02-contratos-api/README.md) · 📦 [**Proyectos**](../04-proyectos/README.md) · 📐 [**ADRs**](../05-decisiones-adr/README.md) · 📋 [**Planes**](./README.md)

# 📋 Planes de Implementación y Mejora Continua

<span style="background:#1d4ed8;color:#ffffff;padding:2px 9px;border-radius:12px;font-size:0.82em;font-weight:700">Ejecución Incremental</span> <span style="background:#047857;color:#ffffff;padding:2px 9px;border-radius:12px;font-size:0.82em;font-weight:700">Validación E2E BE ↔ FE</span> <span style="background:#6d28d9;color:#ffffff;padding:2px 9px;border-radius:12px;font-size:0.82em;font-weight:700">Auto-Limpieza por Avance</span>

Espacio centralizado dentro de `cilcloudAgents/docs/plans/` para gestionar planes técnicos accionables del ecosistema **CICLOUD**.

> [!IMPORTANT]
> **Dinámica de trabajo (Plan Ejecutado = Archivo Eliminado):**
> Cada plan dentro de sus subcarpetas representa una unidad funcional verificable. Una vez implementados los cambios, validada la pantalla/flujo impactado y confirmado el resultado con las herramientas de calidad, **se elimina el archivo `.md` del plan resuelto** hasta dejar la bandeja limpia.

---

## 🗂️ Iniciativas Activas

| Carpeta | Propósito | Alcance Inicial | Acceso |
| :--- | :--- | :--- | :---: |
| 🛡️ [**`sonar/`**](./sonar/README.md) | Corrección integral de vulnerabilidades, bugs y code smells reportados por SonarQube (`localhost:9000`) | **45 planes** (**730 issues**: `287` Backend + `443` Angular) | [**Abrir Tablero**](./sonar/README.md) |

---

## 🧭 Verificación Rápida de Avance

```bash
# Ver cuántos planes de SonarQube quedan pendientes por ejecutar/validar
ls -1 /home/flehuar/Proyectos/CICLOUD/cilcloudAgents/docs/plans/sonar/SNR-*.md 2>/dev/null | wc -l
```
