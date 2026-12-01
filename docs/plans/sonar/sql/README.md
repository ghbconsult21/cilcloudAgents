🏠 [**Inicio**](../../../../README.md) · 📋 [**Planes**](../../README.md) · 🛡️ [**SonarQube**](../README.md) · 🗄️ [**Scripts SQL**](./README.md)

# 🗄️ Scripts SQL de Despliegue — Planes SonarQube

<span style="background:#be123c;color:#ffffff;padding:2px 9px;border-radius:12px;font-size:0.82em;font-weight:700">Ejecución Manual Exclusiva del Usuario</span> <span style="background:#047857;color:#ffffff;padding:2px 9px;border-radius:12px;font-size:0.82em;font-weight:700">Idempotentes para Producción</span>

Esta carpeta almacena cualquier script `.sql` generado durante la ejecución de los planes `SNR-XX`, de modo que **aunque elimines el archivo `SNR-XX-*.md` tras validar en local, los scripts `.sql` permanezcan ordenados aquí para tu pase al servidor de Producción**.

> [!CAUTION]
> **Regla estricta para Agentes IA:**
> Ningún agente tiene permitido ejecutar sentencias `DDL` o `DML` directamente contra SQL Server. Cuando un plan requiera ajustes en base de datos, el agente únicamente debe crear aquí el archivo `SNR-XX-<descripcion>.sql`, notificarte su ubicación y esperar tu confirmación de ejecución.

---

## 📋 Estándar Obligatorio de cada Archivo `.sql`

Todo script depositado en esta carpeta debe:
1. Nombrarse con el prefijo del plan: `SNR-XX-<descripcion>.sql`.
2. Incluir cabecera explícita con:
   - **Base(s) de datos objetivo:** `GhbClientes` *(central)* o **Todas las BDs Tenant** (`CICLOUD_HSP_REG_AYACUCHO`, `CICLOUD_RIS_PANGOA`, `CICLOUD_RS_JUNIN`, etc.).
   - **Momento de ejecución:** *Antes* o *Después* de publicar los binarios de `CicloudBE`.
3. Ser **100 % idempotente** (`CREATE OR ALTER PROCEDURE`, `IF COL_LENGTH(...) IS NULL`, transacciones controladas) para poder ejecutarse sin riesgo en Producción.

---

## 📊 Estado Actual de Scripts Requeridos

| Plan | ¿Requiere Script SQL en Producción? | Detalle |
| :--- | :---: | :--- |
| **`SNR-01`** *(Cripto `v2$` + Login)* | **No** | `access.user.password` ya es `nvarchar(MAX)` y el backend migra cada clave automáticamente al iniciar sesión. |
| **`SNR-02` a `SNR-45`** *(Planificación inicial)* | **No previsto** | Todas las observaciones detectadas por SonarQube corresponden a código C#, TypeScript, HTML y CSS *(incluyendo `SNR-30` y `SNR-40`, donde solo se corrigen `namespace` y nulabilidad en clases C# de `DbModel`)*. |
