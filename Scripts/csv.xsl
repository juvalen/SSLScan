<?xml version="1.0" encoding="UTF-8"?>
<xsl:stylesheet version="1.0" xmlns:xsl="http://www.w3.org/1999/XSL/Transform">
  <xsl:output method="text" encoding="UTF-8"/>

  <xsl:template match="/">
    <xsl:text>subject,not-valid-after,expired&#10;</xsl:text>
    <xsl:for-each select="//certificate">
      <xsl:value-of select="concat('&quot;', subject, '&quot;,&quot;',
                                   not-valid-after, '&quot;,&quot;',
                                   expired, '&quot;&#10;')"/>
    </xsl:for-each>
  </xsl:template>
</xsl:stylesheet>
