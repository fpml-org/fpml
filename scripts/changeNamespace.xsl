<?xml version="1.0" encoding="UTF-8"?>

<!--Script to change the namespace version of an FpML instance document, Not being used for any script yet-->
<xsl:stylesheet version="1.0" xmlns:xsl="http://www.w3.org/1999/XSL/Transform" xmlns:fpml="http://www.fpml.org/2004/FpML-4-1" xmlns:fo="http://www.w3.org/1999/XSL/Format" exclude-result-prefixes="fo fpml">
        <xsl:output method="xml" version="1.0" encoding="UTF-8" indent="yes"></xsl:output>
        <xsl:template match="/">
                <xsl:comment> 
 == Copyright (c) 2002-2005. All rights reserved. 
 == Financial Products Markup Language is subject to the FpML public license. 
 == A copy of this license is available at http://www.fpml.org/documents/license</xsl:comment>
                <xsl:apply-templates select="fpml:FpML"></xsl:apply-templates>
        </xsl:template>
        <xsl:template match="fpml:FpML">
                <FpML version="4-2" xmlns="http://www.fpml.org/2005/FpML-4-2" xmlns:xsi="http://www.w3.org/2001/XMLSchema-instance" xsi:schemaLocation="http://www.fpml.org/2005/FpML-4-2 ../fpml-main-4-2.xsd http://www.w3.org/2000/09/xmldsig# xmldsig-core-schema.xsd" xsi:type="DataDocument">
                        <xsl:apply-templates select="./fpml:*"></xsl:apply-templates>
                </FpML>
        </xsl:template>
        <xsl:template match="fpml:*">
                <xsl:element name="{local-name()}" namespace="http://www.fpml.org/2005/FpML-4-2">
                        <xsl:copy-of select="@*"></xsl:copy-of>
                        <xsl:apply-templates></xsl:apply-templates>
                </xsl:element>
        </xsl:template>
</xsl:stylesheet>
