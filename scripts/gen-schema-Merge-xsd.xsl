<?xml version="1.0" encoding="UTF-8"?>
<xsl:stylesheet xmlns:xsl="http://www.w3.org/1999/XSL/Transform" version="1.0" xmlns:xsd="http://www.w3.org/2001/XMLSchema">
    <xsl:strip-space elements="*"/>
    <xsl:output method="xml" version="1.0" encoding="UTF-8"/>
    <xsl:template match="data | file | xsd:schema | xsd:include | xsd:element | xsd:group | @*">
        <xsl:copy>
            <xsl:apply-templates select="@* | node()"/>
        </xsl:copy>
    </xsl:template>
    <xsl:template match="xsd:complexType | xsd:simpleType">
        <xsl:copy>
            <xsl:apply-templates select="@* | node()"/>
        </xsl:copy>
    </xsl:template>
    <xsl:template match="comment()"/>
    <xsl:template match="xsd:include"/>
    <xsl:template match="xsd:annotation"/>
    <xsl:template match="xsd:documentation"/>
    <!--xsl:template match="xsd:complexContent">
            <xsl:attribute name="base"><xsl:value-of select="xsd:extension/@base"/></xsl:attribute>
    </xsl:template-->
    <xsl:template match="xsd:extension"/>
    <xsl:template match="xsd:sequence"/>
    <xsl:template match="xsd:choice"/>
    <xsl:template match="xsd:simpleContent"/>
</xsl:stylesheet>
