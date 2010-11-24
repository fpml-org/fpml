<?xml version="1.0" encoding="UTF-8"?>
<xsl:stylesheet xmlns:xsl="http://www.w3.org/1999/XSL/Transform" version="1.0" xmlns:xsd="http://www.w3.org/2001/XMLSchema">
	<xsl:strip-space elements="*"/>
	<xsl:output method="xml" version="1.0" encoding="UTF-8" indent="yes" standalone="yes"/>
	
	<xsl:template match="node() | @*">
		<xsl:copy>
			<xsl:apply-templates select="@*|node()"/>
		</xsl:copy>
	</xsl:template>	

	<!-- flaten the XML structure (discard file, xsd:schema) -->

	<xsl:template match="data">
		<xsd:schema  
			xmlns="http://www.fpml.org/2010/FpML-4-9" 
			xmlns:dsig="http://www.w3.org/2000/09/xmldsig#" 
			xmlns:fpml="http://www.fpml.org/2010/FpML-4-9" 
			xmlns:ecore="http://www.eclipse.org/emf/2002/Ecore" 
			ecore:nsPrefix="fpml" ecore:package="org.fpml" 
			ecore:documentRoot="FpML" 
			targetNamespace="http://www.fpml.org/2010/FpML-4-9" 
			attributeFormDefault="unqualified"
			elementFormDefault="qualified"
			xmlns:fpml-annotation="http://www.fpml.org/annotation">
			
			<!-- copy any xsd:import at the top of the schema -->
			<xsl:copy-of select="//xsd:import"/>

			<!-- copy the content of each subschema inside the new schema root element -->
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
