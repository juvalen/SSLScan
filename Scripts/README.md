Para permitir invocar check_certificates.sh desde cualquier usuario, hay que ejecutar este comando:
* sudo ./global.sh

Que ejecuta estos comandos:
* install -m 755 check_certificates.sh /usr/local/bin # mueve el propio script
* install -D -m 644 -t /usr/local/share/check_certificates/ certificates.xsl csv.xsl # muevo los filtros XSL
