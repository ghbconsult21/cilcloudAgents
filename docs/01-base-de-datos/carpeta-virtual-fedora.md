🏠 [**Inicio**](../../README.md) · 🏗️ [**Arquitectura**](../00-arquitectura-general.md) · 🗄️ [**Índice BD**](./README.md) · 🔌 [**Contratos API**](../02-contratos-api/README.md) · 📦 [**Proyectos**](../04-proyectos/README.md) · 📐 [**ADRs**](../05-decisiones-adr/README.md)

# 🐧 Carpeta Virtual de Reportes en Fedora Linux

<span style="background:#1d4ed8;color:#ffffff;padding:2px 9px;border-radius:12px;font-size:0.82em;font-weight:700">Fedora Linux</span> <span style="background:#047857;color:#ffffff;padding:2px 9px;border-radius:12px;font-size:0.82em;font-weight:700">Apache httpd + SELinux</span> <span style="background:#b45309;color:#ffffff;padding:2px 9px;border-radius:12px;font-size:0.82em;font-weight:700">GhbClientes.dbo.reportes_institucion</span>

Guía práctica para replicar en **Fedora Linux** el directorio físico `C:\Archivos\Cicloud\` y la carpeta virtual de IIS **`/ArchivoCicloud/Generado/`**, utilizados por `CicloudBE` para generar y servir reportes Excel/PDF temporales.

---

## 🔎 ¿Cómo utiliza `CicloudBE` cada columna de `reportes_institucion`?

| Columna | Ejemplo Original (Windows / IIS) | Ejemplo Local (Fedora Linux) | Comportamiento en `CicloudBE` |
| :--- | :--- | :--- | :--- |
| **`ruta_origen`** | `C:\Archivos\Cicloud\Plantilla\HospAyacucho\ReporteEmpleado.xlsm` | `/srv/cicloud/Archivos/Cicloud/Plantilla/HospAyacucho/ReporteEmpleado.xlsm` | Plantilla base `.xlsx`/`.xlsm` abierta con EPPlus |
| **`ruta_destino`** | `C:\Archivos\Cicloud\Generado\` | `/srv/cicloud/Archivos/Cicloud/Generado/` | Guarda el reporte temporal y lo **elimina tras ~4 min** (`EliminarArchivoAsync`) |
| **`url_archivo`** | `https://cicloudghb.com/ArchivoCicloud/Generado/` | `http://localhost/ArchivoCicloud/Generado/` | URL devuelta al Frontend para descargar el archivo |

> [!WARNING]
> **Dos detalles críticos en Linux:**
> 1. **`/` final obligatoria:** `CicloudBE` concatena usando `string.Concat(RutaDestino, nombreArchivo)` y `string.Concat(UrlArchivo, nombreArchivo)`. Tanto **`ruta_destino`** como **`url_archivo`** deben terminar siempre en **`/`**.
> 2. **Sensibilidad a mayúsculas (*Case-Sensitive*):** `ReporteEmpleado.xlsm` ≠ `reporteempleado.xlsm`. Conserva exactamente los nombres originales al copiar la carpeta `Plantilla/`.

---

## 🚀 Opción 1 (Recomendada): Apache `httpd` — Equivalente Exacto a IIS

En IIS se usa un *Virtual Directory*; en Fedora con **Apache (`httpd`)** su equivalente directo es un **`Alias`**.

> [!TIP]
> **Instalación automática en 1 comando:** ejecuta el script incluido en este repositorio (crea carpetas en `/srv/cicloud`, configura permisos, aplica SELinux, crea el `.conf` y valida HTTP `200`):
> ```bash
> bash /home/flehuar/Proyectos/CICLOUD/cicloud_agentes/scripts/configurar-apache-fedora.sh
> ```
> 📄 Ver script: [**`scripts/configurar-apache-fedora.sh`**](../../scripts/configurar-apache-fedora.sh)

### Pasos manuales (referencia de lo que ejecuta el script)

| Paso | Comando / Archivo | Propósito |
| :---: | :--- | :--- |
| **1** | `sudo mkdir -p /srv/cicloud/Archivos/Cicloud/{Plantilla,Generado}`<br>`sudo chown -R $USER:apache /srv/cicloud && sudo chmod -R 2775 /srv/cicloud` | Crea directorios fuera de `/home` (evita bloqueos de SELinux) y da acceso a tu usuario + Apache |
| **2** | `sudo semanage fcontext -a -t httpd_sys_rw_content_t "/srv/cicloud(/.*)?"`<br>`sudo restorecon -Rv /srv/cicloud` | Autoriza lectura/escritura en **SELinux** de Fedora |
| **3** | `/etc/httpd/conf.d/cicloud-archivos.conf` *(ver bloque abajo)* | Publica `/ArchivoCicloud/Generado/` con cabeceras CORS habilitadas |
| **4** | `sudo httpd -t && sudo systemctl enable --now httpd && sudo systemctl reload httpd` | Valida sintaxis y activa el servicio |

```apache
Alias /ArchivoCicloud "/srv/cicloud/Archivos/Cicloud"

<Directory "/srv/cicloud/Archivos/Cicloud/Generado">
    Options -Indexes +FollowSymLinks
    AllowOverride None
    Require all granted
    Header always set Access-Control-Allow-Origin "*"
</Directory>
```

---

## ⚡ Opción 2 (Alternativa Rápida sin `sudo` ni SELinux): Servidor Local con Python

Ideal para una prueba rápida desde tu propio directorio de trabajo en el puerto `8090`:

```bash
mkdir -p /home/flehuar/Proyectos/CICLOUD/Archivos/Cicloud/{Plantilla,Generado}
ln -sfn /home/flehuar/Proyectos/CICLOUD/Archivos/Cicloud /home/flehuar/Proyectos/CICLOUD/Archivos/ArchivoCicloud
python3 -m http.server 8090 --directory /home/flehuar/Proyectos/CICLOUD/Archivos
```
*(Si usas esta opción, descomenta las variables alternativas de puerto `8090` en la cabecera del script SQL).*

---

## 🔄 Actualizar Rutas en SQL Server tras Restaurar `GhbClientes`

Cada vez que restaures un backup `.bak` de `GhbClientes`, ejecuta manualmente desde DBeaver, DataGrip o `sqlcmd`:

- 📜 [**`scripts/actualizar-rutas-ghbclientes.sql`**](../../scripts/actualizar-rutas-ghbclientes.sql) *(transaccional, idempotente e incluye `SELECT` final de verificación)*.
