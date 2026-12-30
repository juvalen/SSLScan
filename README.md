# SSLScan

## Objeto

*Script* para extraer fechas de expiración de certificados TLS a partir de una lista de direcciones

## Instalación

Clonar o descargar este repositorio en una carpeta de trabajo. Cambiar al directorio *Scripts/* y ejecutar este *script* para hacerlo disponible a nivel de sistema

* cd Scripts
* sudo ./global.sh

## Requisitos

Se necesita instalar previamente **sslscan** y **xsltproc**:

* https://github.com/rbsec/sslscan/tree/master
* *$ sudo dnf install xsltproc* # Para Debian cambiar dnf --> apt

## Uso

- **check_certificates.sh [-i FILE] [-o DIR] [-h] [-q] [-Q]**

Si no se especifican las opciones -i y -o las pide por pantalla, con valores por defecto *input.list* y *Salida* respectivamente.

## Ficheros

* **input.list**	 (lista de entrada de direcciones a recorrer)
* **Salida/** (directorio por defecto para los ficheros de salida)
* **Scripts/** (Ficheros para instalación)

Contenido de **Scripts/**:

* **certificates.xsl** (filtro para extraccion en XML)
* **check_certificates.sh** (ejecutable)
* **csv.xsl** (filtro para extraccion en CSV)

Contenido de **Salida/** tras la ejecución:

* **certificates.csv**
* **certificates.xml**
* **output.xml** (salida en bruto)

