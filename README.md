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
Vamos a introducir un usuario para probar que funciona:
![alt text](capturas/insercion.png)

Así queda editado:
![alt text](capturas/edicion.png)

Si pulsamos en delete el usuario creado se borra:
![alt text](capturas/borrado.png)
