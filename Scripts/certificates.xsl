<?xml version="1.0" encoding="UTF-8"?>
<xsl:stylesheet version="1.0" xmlns:xsl="http://www.w3.org/1999/XSL/Transform">
  <xsl:output method="xml" indent="yes" omit-xml-declaration="yes"
              cdata-section-elements="subject altnames issuer"/>
  <xsl:template match="/">
    <certificates>
      <xsl:copy-of select="//certificates/certificate"/>
    </certificates>
  </xsl:template>
</xsl:stylesheet>
