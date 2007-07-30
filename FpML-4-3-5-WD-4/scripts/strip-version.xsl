<?xml version="1.0" encoding="UTF-8"?>

<!--Script to remove the version information from the schema files -->
<xsl:stylesheet version="1.0" xmlns:xsl="http://www.w3.org/1999/XSL/Transform" 
	xmlns:common="http://exslt.org/common" 
	xmlns:xsd="http://www.w3.org/2001/XMLSchema" 
	exclude-result-prefixes="common xsd"
	>
        <xsl:output method="xml" version="1.0" encoding="UTF-8" indent="no"></xsl:output>

	<xsl:variable name="generic.ns" select="'http://www.fpml.org/FpML/generic'"/>

        <xsl:template match="/">
		<xsl:apply-templates select="node()" mode="strip-version"/>
        </xsl:template>
	<xsl:template match="xsd:schema" mode="strip-version" >
		<xsl:element name="xsd:schema" >
			<!--
			<xsl:copy-of select="@*"/>	
			-->
			<xsl:copy-of select="./namespace::*[local-name()='dsig']"/>
			<xsl:copy-of select="@elementFormDefault"/>
			<xsl:copy-of select="@attributeFormDefault"/>
			<xsl:copy-of select="@version"/>
			<xsl:apply-templates select="node()" mode="strip-version"/>
		</xsl:element>
        </xsl:template>
        <xsl:template match="xsd:include" mode="strip-version">
		<xsl:variable name="sl" select="@schemaLocation"/>
		<xsl:variable name="len" select="string-length($sl)"/>
		<xsl:variable name="front" select="substring($sl, 1, $len - 8)"/>
		<xsl:variable name="new.sl" select="concat($front, '.xsd')"/>

		<xsd:include schemaLocation="{$new.sl}"/>
        </xsl:template>
	<xsl:template match="*" mode="strip-version" priority="-1">
		<!--
		<xsl:comment>Begin Element [<xsl:value-of select="local-name(.)"/>]</xsl:comment>
		-->
		<xsl:element name="xsd:{local-name(.)}" namespace="{namespace-uri(.)}">
			<xsl:copy-of select="@*"/>
			<xsl:apply-templates select="node()" mode="strip-version"/>
		</xsl:element>
        </xsl:template>
	<xsl:template match="node()" mode="strip-version" priority="-2"><xsl:copy-of select="."/></xsl:template>
</xsl:stylesheet>
