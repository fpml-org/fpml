<?xml version="1.0" encoding="UTF-8"?>
<xsl:stylesheet xmlns:xsl="http://www.w3.org/1999/XSL/Transform" version="1.0" 
	xmlns:common="http://exslt.org/common" 
	xmlns:xsd="http://www.w3.org/2001/XMLSchema">
	<xsl:import href="add-version.xsl"/>

	<xsl:strip-space elements="*"/>
	<xsl:output method="xml" version="1.0" encoding="UTF-8" indent="yes" standalone="yes"/>

	
	<xsl:template match="node() | @*">
		<xsl:copy>
			<xsl:apply-templates select="@*|node()"/>
		</xsl:copy>
	</xsl:template>	

	<xsl:param name="version" select=".//schema[1]/@version"/>
	<!-- flaten the XML structure (discard file, xsd:schema) -->

	<xsl:template match="data">
		<xsl:variable name="ns-node">
			<xsl:element name="ns-element" namespace="{$ns}"/>
		</xsl:variable>
		<xsl:variable name="fpml-ns-node">
			<xsl:element name="fpml:fpml-ns-element" namespace="{$ns}"/>
		</xsl:variable>
		<xsd:schema>
			<xsl:copy-of select="common:node-set($ns-node)/*/namespace::*[local-name()='']"/>
			<xsl:if test="./namespace::*[local-name()='fpml']">
				<xsl:copy-of select="common:node-set($fpml-ns-node)/*/namespace::*[local-name()='fpml']"/>
			</xsl:if>
			<xsl:copy-of select="./namespace::*[local-name()='dsig']"/>
			<!--
			<xsl:copy-of select="./namespace::*[local-name()='fpml']"/>
			-->
			<xsl:copy-of select="./namespace::*[local-name()='ecore']"/>
			<xsl:copy-of select="./namespace::*[local-name()='fpml-annotation']"/>
			<!--
			<xsl:copy-of select="common:node-set($ns-node)/*/namespace::*"/>
			<xsl:copy-of select="common:node-set($ns-node)/*/namespace::*[local-name()='fpml']"/>
			<xsl:copy-of select="./namespace::*[local-name()='dsig']"/>
			-->
			<!--ecore attributes-->
			<xsl:attribute name="ecore:nsPrefix" namespace="http://www.eclipse.org/emf/2002/Ecore">fpml</xsl:attribute>
			<xsl:attribute name="ecore:package" namespace="http://www.eclipse.org/emf/2002/Ecore">org.fpml</xsl:attribute>
			<xsl:attribute name="ecore:documentRoot" namespace="http://www.eclipse.org/emf/2002/Ecore">FpML</xsl:attribute>
			<!-- end of ecore attributes -->
			<xsl:attribute name="targetNamespace"><xsl:value-of select="$ns"/></xsl:attribute>
			<xsl:copy-of select="@version"/>
			<xsl:copy-of select="@attributeFormDefault"/>
			<xsl:copy-of select="@elementFormDefault"/>

			<xsl:for-each select="file/xsd:schema">
				<xsl:apply-templates/>
			</xsl:for-each>
		</xsd:schema>
	</xsl:template>

	<!-- discard any inclusion of other subschema xsds  -->
	<xsl:template match="xsd:include"/>

	<!-- discard any occurence of xsd:import (only allowed at the top of the schema element  -->
	<xsl:template match="xsd:import"/>

</xsl:stylesheet>
