# Actividad 1.2: Despliegue de una aplicación web LAMP sencilla

En esta práctica vamos a usar el script install_lamp.sh para desplegar la aplicación proporcionada.

Para poder desplegar la aplicación y que no nos de conflicto con prácticas futuras he aprovechado la infraestructura de la primera práctica con la instalación LAMP que ya hicimos.

Dentro de var/www/ he creado un directorio específico para esta práctica separado de la práctica de wordpresss, así, para poder comprobar que funciona, en vez de abrir Wordpress introduciendo la ip elástica o el dominio de la práctica principal, introducimos la ip elástica + /lamp-practica/ y nos debe de llevar a la interfaz de la app con la que estamos trabajando en esta práctica:

![alt text](capturas/appdesplegada.png)

el script para istalar LAMP es el siguiente:
```
#!/bin/bash

# Configuramos el script para que se muestren los comandos
# y finalice cuando hay un error en la ejecución
set -ex

# Actualiza la lista de paquetes
apt update

# Actualizamos los paquetes del sistema operativo
apt upgrade -y

# Instalamos el servidor web Apache
apt install apache2 -y

# Copiamos nuestro archivo de configuración de VirtualHost
cp ../conf/000-default.conf /etc/apache2/sites-available

# Instalamos los paquetes necesarios para tener PHP
apt install php libapache2-mod-php php-mysql -y

# Habilitamos el módulo rewrite de Apache
a2enmod rewrite

# Reiniciamos el servicio de Apache
systemctl restart apache2

# Copiar el archivo php/index.php a /var/www/html
cp ../php/index.php /var/www/html

# Modificamos el propietario del diretoro /var/www/html
chown -R www-data:www-data /var/www/html

# Instalamos MySQL Server
apt install mysql-server -y
```
Hay que tener en cuenta que como este script es el de la práctica 1.1, tendríamos en este caso que reemplazar el /var/www/html por var/www/lamp-practica

En el archivo de configuración haremos lo mismo:
```
<VirtualHost *:80>
    #ServerName www.example.com
    ServerAdmin webmaster@localhost
    DocumentRoot /var/www/lamp-practica/
    DirectoryIndex index.php index.html

    <Directory /var/www/html>
        AllowOverride All
    </Directory>

    ErrorLog ${APACHE_LOG_DIR}/error.log
    CustomLog ${APACHE_LOG_DIR}/access.log combined
</VirtualHost>
```

Script para el despliegue de la aplicación adaptado a la práctica actual:
```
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
```
Vamos a introducir un usuario para probar que funciona:
![alt text](capturas/insercion.png)

Así queda editado:
![alt text](capturas/edicion.png)

Si pulsamos en delete el usuario creado se borra:
![alt text](capturas/borrado.png)
