# SSLScan

## Objeto

*Script* para extraer fechas de expiración de certificados TLS a partir de una lista de direcciones

## Instalación

Hacer el *script* disponible a nivel de sistema

1. $ sudo install -m 755 check_certificates.sh /usr/local/bin
1. $ sudo install -D -m 644 -t /usr/local/share/check_certificates/ certificates.xsl csv.xsl

## Uso

- **check_certificates.sh [-i FILE] [-o DIR] [-h]**

## Ficheros

* **certificates.xsl**		código para extraccion en XML
* **check_certificates.sh**	ejecutable
* **csv.xsl**			    código para extraccion en CSV
* **input.list**			    lista de entrada
* **Salida/**			    directorio por defecto para los ficheros de salida (certificates.csv, certificates.xml, output.xml)
* **Scripts/**              Ficheros para instalación

