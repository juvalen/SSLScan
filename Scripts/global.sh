#!/usr/bin/bash
install -m 755 check_certificates.sh /usr/local/bin
install -D -m 644 -t /usr/local/share/check_certificates/ certificates.xsl csv.xsl
install -D -m 644 check_certificates.sh.1 /usr/local/share/man/man1/check_certificates.sh.1
