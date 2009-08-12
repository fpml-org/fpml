<?xml version="1.0" encoding="UTF-8"?>
<!--Script to change the namespace version of an FpML instance document, Not being used for any script yet-->
<xsl:stylesheet version="1.0" xmlns:xsl="http://www.w3.org/1999/XSL/Transform" xmlns:fpml="http://www.fpml.org/2009/FpML-4-7" xmlns:fo="http://www.w3.org/1999/XSL/Format" exclude-result-prefixes="fo fpml">
        <xsl:strip-space elements="*"/>
        <xsl:output method="xml" version="1.0" encoding="UTF-8" indent="yes"></xsl:output>
        <xsl:param name="bump.level" select="0"/>
        <!--If there is more than one level of folders passes, concatenate extra "../"-->
        <xsl:variable name="prefix">
                <xsl:if test="$bump.level &gt; 1">../</xsl:if>
         </xsl:variable>
        <xsl:template match="/">
<!--                 <xsl:comment> 
== Copyright (c) 2002-2009. All rights reserved. 
== Financial Products Markup Language is subject to the FpML public license. 
== A copy of this license is available at http://www.fpml.org/license/license.html</xsl:comment>-->
                <xsl:apply-templates select="*|comment()"></xsl:apply-templates>
        </xsl:template>
        <xsl:template match="//*[name(.)='FpML']">
                <!--FpML xmlns="http://www.fpml.org/2007/FpML-4-5" xmlns:fpml="http://www.fpml.org/2007/FpML-4-5" xmlns:xsi="http://www.w3.org/2001/XMLSchema-instance" version="4-5" xsi:schemaLocation="http://www.fpml.org/2007/FpML-4-5 ../../../schema/fpml-main-4-5.xsd http://www.w3.org/2000/09/xmldsig# ../../../schema/xmldsig-core-schema.xsd" xsi:type="DataDocument"-->
                <FpML version="4-7" xmlns="http://www.fpml.org/2009/FpML-4-7" xmlns:fpml="http://www.fpml.org/2009/FpML-4-7" xmlns:xsi="http://www.w3.org/2001/XMLSchema-instance">
                        <xsl:attribute name="xsi:type"><xsl:value-of  select="@xsi:type"/></xsl:attribute>
                        <xsl:variable name="schemaloc" select="concat('http://www.fpml.org/2009/FpML-4-7 ', $prefix, '../fpml-main-4-7.xsd ', 'http://www.w3.org/2000/09/xmldsig# ', $prefix, '../xmldsig-core-schema.xsd')"/>                        
                        <xsl:attribute name="xsi:schemaLocation"><xsl:value-of  select="$schemaloc"/></xsl:attribute>
                        <xsl:apply-templates select="./*"></xsl:apply-templates>
                </FpML>                        
        </xsl:template>
        <xsl:template match="*">
                <xsl:element name="{name()}"  namespace="http://www.fpml.org/2009/FpML-4-7">
                        <xsl:copy-of select="@*"></xsl:copy-of>
                        <xsl:apply-templates/>
                </xsl:element>
        </xsl:template>
        <xsl:template match="comment()">
                <xsl:copy/>
        </xsl:template>
</xsl:stylesheet>
<!-- Lyteck note: alternate method = use <xsl:element> to construct the FpML root element...
        + use fpml-version.xml to retrieve values stored in fpml-version-entities.ent. e.g., version
        <xsl:variable name="verfile" select="document('../src/fpml-version.xml')"/>
        <xsl:param name="var_version" select="$verfile/wrapper/@version-dash"/>
        <xsl:element name="FpML"  xmlns="http://www.fpml.org/2005/FpML-4-2">
        <xsl:attribute name="version"><xsl:value-of select="$var_version"/></xsl:attribute>
        <xsl:attribute name="xsi:type">DataDocument</xsl:attribute>
        <xsl:attribute name="xsi:schemaLocation">http://www.fpml.org/2005/FpML-4-2 ../fpml-main-4-2.xsd http://www.w3.org/2000/09/xmldsig# xmldsig-core-schema.xsd</xsl:attribute>
        <xsl:apply-templates select="./*"></xsl:apply-templates>
        </xsl:element>-->
