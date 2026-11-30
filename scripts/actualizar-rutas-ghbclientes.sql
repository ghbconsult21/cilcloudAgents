/* ============================================================================
   Script manual post-restauración: Actualizar rutas Windows -> Fedora Linux
   Base de datos: GhbClientes
   Tabla:         dbo.reportes_institucion
   Uso:           Ejecutar en DBeaver / DataGrip / Azure Data Studio / sqlcmd
                  cada vez que se restaure el backup de GhbClientes.
   ============================================================================ */

USE [GhbClientes];
GO

SET NOCOUNT ON;

-- ============================================================================
-- 1. CONFIGURA AQUÍ TUS RUTAS LOCALES EN FEDORA (terminar SIEMPRE con '/')
--    IMPORTANTE: CicloudBE concatena con string.Concat(RutaDestino, nombreArchivo)
--    y string.Concat(UrlArchivo, nombreArchivo), por lo que la '/' final es obligatoria.
-- ============================================================================
DECLARE @RutaBaseWindows NVARCHAR(200) = N'C:\Archivos\Cicloud\';

-- Si usas Apache (httpd) en Fedora (recomendado fuera de /home por SELinux):
DECLARE @RutaBaseLinux   NVARCHAR(200) = N'/srv/cicloud/Archivos/Cicloud/';
DECLARE @UrlLocal        NVARCHAR(200) = N'http://localhost/ArchivoCicloud/Generado/';

-- (Alternativa sin Apache, si sirves desde tu carpeta de proyecto con puerto 8090):
-- DECLARE @RutaBaseLinux NVARCHAR(200) = N'/home/flehuar/Proyectos/CICLOUD/Archivos/Cicloud/';
-- DECLARE @UrlLocal      NVARCHAR(200) = N'http://localhost:8090/ArchivoCicloud/Generado/';
-- ============================================================================

-- Garantizar barra final '/'
IF RIGHT(@RutaBaseLinux, 1) <> N'/' SET @RutaBaseLinux = @RutaBaseLinux + N'/';
IF RIGHT(@UrlLocal, 1)      <> N'/' SET @UrlLocal      = @UrlLocal + N'/';

BEGIN TRANSACTION;

-- 2. Actualizar ruta_origen (reemplaza prefijo Windows C:\Archivos\Cicloud\ y convierte '\' -> '/')
UPDATE dbo.reportes_institucion
SET ruta_origen = REPLACE(
        REPLACE(ruta_origen, @RutaBaseWindows, @RutaBaseLinux),
        N'\', N'/'
    )
WHERE ruta_origen IS NOT NULL
  AND (ruta_origen LIKE N'C:\Archivos\Cicloud\%' OR CHARINDEX(N'\', ruta_origen) > 0);

-- 3. Actualizar ruta_destino (apunta a <RutaBaseLinux>Generado/ con '/' al final)
UPDATE dbo.reportes_institucion
SET ruta_destino = @RutaBaseLinux + N'Generado/'
WHERE ruta_destino IS NOT NULL;

-- 4. Actualizar url_archivo (reemplaza URLs de producción cicloudghb.com / IP por URL local)
UPDATE dbo.reportes_institucion
SET url_archivo = @UrlLocal
WHERE url_archivo IS NOT NULL;

COMMIT TRANSACTION;

-- 5. Verificación rápida del resultado
SELECT
    id,
    id_reporte,
    id_institucion,
    ruta_origen,
    ruta_destino,
    url_archivo
FROM dbo.reportes_institucion
ORDER BY id;
GO
