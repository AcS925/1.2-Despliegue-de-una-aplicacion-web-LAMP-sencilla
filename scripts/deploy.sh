#!/bin/bash

set -ex

APP_DIR="/var/www/lamp-practica"

# Comprobamos que los servicios necesarios están instalados y activos
systemctl is-active --quiet apache2
systemctl is-active --quiet mysql

# Creamos el directorio de la aplicación
mkdir -p "$APP_DIR"

# Copiamos los archivos PHP de la aplicación
cp -r ../src/. "$APP_DIR/"

# Configuramos el propietario y los permisos
chown -R www-data:www-data "$APP_DIR"
find "$APP_DIR" -type d -exec chmod 755 {} \;
find "$APP_DIR" -type f -exec chmod 644 {} \;

# Configuracios el acceso a través de Apache
cat > /etc/apache2/conf-available/lamp-practica.conf <<'EOF'
Alias /lamp-practica /var/www/lamp-practica

<Directory /var/www/lamp-practica>
    Options FollowSymLinks
    AllowOverride All
    Require all granted
</Directory>
EOF

# Activamos la configuración de Apache
a2enconf lamp-practica

# Comprobamos que la configuración de Apache es correcta
apache2ctl configtest

# Recargamos Apache
systemctl reload apache2

echo "Despliegue de la aplicación LAMP completado correctamente."