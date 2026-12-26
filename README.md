# SSLScan

## Objeto

*Script* para extraer fechas de expiración de certificados TLS a partir de una lista de direcciones

## Instalación

Cambiar al directorio *scripts/* y ejecutar estos comandos para hacerlo disponible a nivel de sistema

1. $ sudo install -m 755 check_certificates.sh /usr/local/bin
1. $ sudo install -D -m 644 -t /usr/local/share/check_certificates/ certificates.xsl csv.xsl

## Requisitos

Se necesita instalar previamente **sslscan** y **xalan-sc**:

* https://github.com/rbsec/sslscan/tree/master
* *$ sudo dnf install xalan-c*

## Uso

- **check_certificates.sh [-i FILE] [-o DIR] [-h]**

## Ficheros

* **input.list**	 (lista de entrada de direcciones a recorrer)
* **Salida/** (directorio por defecto para los ficheros de salida)
* **Scripts/** (Ficheros para instalación)

Contenido de **Scripts/**:

* **certificates.xsl** (código para extraccion en XML)
* **check_certificates.sh** (ejecutable)
* **csv.xsl** (código para extraccion en CSV)

Contenido de **Salida/** tras la ejecución:

* **certificates.csv**
* **certificates.xml**
* **output.xml** (salida en bruto)

