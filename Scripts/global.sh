#!/usr/bin/bash
install -m 755 check_certificates.sh /usr/local/bin
install -D -m 644 -t /usr/local/share/check_certificates/ certificates.xsl csv.xsl
