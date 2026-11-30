#!/usr/bin/env bash
# ==============================================================================
# Configura la carpeta física y carpeta virtual /ArchivoCicloud en Fedora (httpd)
# Uso: bash /home/flehuar/Proyectos/CICLOUD/cicloud_agentes/scripts/configurar-apache-fedora.sh
# ==============================================================================
set -euo pipefail

USUARIO_DEV="${SUDO_USER:-$USER}"
BASE_DIR="/srv/cicloud"
CICLOUD_DIR="${BASE_DIR}/Archivos/Cicloud"
CONF_FILE="/etc/httpd/conf.d/cicloud-archivos.conf"

echo "1/5 Creando directorios en ${CICLOUD_DIR}..."
sudo mkdir -p "${CICLOUD_DIR}/Plantilla" "${CICLOUD_DIR}/Generado"
sudo chown -R "${USUARIO_DEV}:apache" "${BASE_DIR}"
sudo chmod -R 2775 "${BASE_DIR}"

echo "2/5 Configurando contexto SELinux para httpd..."
if sudo semanage fcontext -l | grep -q "^${BASE_DIR}(/.*)? "; then
    sudo semanage fcontext -m -t httpd_sys_rw_content_t "${BASE_DIR}(/.*)?"
else
    sudo semanage fcontext -a -t httpd_sys_rw_content_t "${BASE_DIR}(/.*)?"
fi
sudo restorecon -Rv "${BASE_DIR}" >/dev/null

echo "3/5 Creando ${CONF_FILE}..."
sudo tee "${CONF_FILE}" >/dev/null <<'EOF'
Alias /ArchivoCicloud "/srv/cicloud/Archivos/Cicloud"

<Directory "/srv/cicloud/Archivos/Cicloud/Generado">
    Options -Indexes +FollowSymLinks
    AllowOverride None
    Require all granted
    Header always set Access-Control-Allow-Origin "*"
</Directory>
EOF

echo "4/5 Validando sintaxis de Apache y activando servicio..."
sudo httpd -t
sudo systemctl enable --now httpd
sudo systemctl reload httpd

echo "5/5 Verificando acceso HTTP local..."
TEST_FILE="${CICLOUD_DIR}/Generado/_test_ok.txt"
echo "ok" > "${TEST_FILE}"
HTTP_CODE=$(curl -s -o /dev/null -w "%{http_code}" "http://localhost/ArchivoCicloud/Generado/_test_ok.txt")
rm -f "${TEST_FILE}"

if [[ "${HTTP_CODE}" == "200" ]]; then
    echo "Listo: http://localhost/ArchivoCicloud/Generado/ responde HTTP 200."
else
    echo "Advertencia: la prueba devolvió HTTP ${HTTP_CODE}. Revisa 'sudo journalctl -u httpd -n 30'."
    exit 1
fi
