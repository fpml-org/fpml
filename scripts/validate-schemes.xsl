<?xml version="1.0" encoding="utf-8" ?>

<!--
	Before you can run this script to generate the FpML documentation
	you must use XML Turbo to generate the schemaDoc images and run
	the 'fetch.bat' file to copy them to the svg directory
 -->

<!-- TODO: attributes -->

<xsl:stylesheet version="1.0"
	xmlns:xsl="http://www.w3.org/1999/XSL/Transform"
	xmlns:xsd="http://www.w3.org/2001/XMLSchema"
	exclude-result-prefixes="xsl xsd ">

<xsl:output method="text" /> 

<xsl:param name="schemefile" select="'../src/fpml-schemeDefinitions.xml'"/>
<xsl:variable name="schemedata" select="document($schemefile)/schemeDefinitions"/>
<xsl:param name="filename" />

<!-- The main template -->
<xsl:template match="/">
	<!-- <xsl:text>Validating schemes</xsl:text> -->
<xsl:value-of select="$filename"/>
	<xsl:apply-templates select="*" mode = "validate-schemes"/>
<xsl:text>
</xsl:text>
</xsl:template>
	
<xsl:template mode="validate-schemes" match="*">
	<xsl:apply-templates select="*" mode = "validate-schemes"/>
</xsl:template>

<xsl:template mode="validate-schemes" match="*[contains(local-name(@*),'Scheme')]">
	<xsl:variable name="scheme" select="local-name(@*[contains(local-name(.),'Scheme')])"/>
	<xsl:variable name="uri" select="@*[local-name(.)=$scheme]"/>
	<xsl:variable name="val" select="normalize-space(.)"/>

<!--
<xsl:text>
</xsl:text>
	<xsl:text>Found element </xsl:text><xsl:value-of select="local-name(.)"/>
	<xsl:text> and value=</xsl:text>
	<xsl:value-of select="$val"/>
	<xsl:text> and scheme=</xsl:text>
	<xsl:value-of select="$scheme"/>
	<xsl:text> and URI=</xsl:text>
	<xsl:value-of select="$uri"/>
	<xsl:text>
</xsl:text>
-->

	<xsl:variable name="scheme.contents" 
		select="$schemedata/scheme[@name=$scheme and @uri=$uri]/schemeValues"/>
	<xsl:choose>
		<xsl:when test="not($scheme.contents)">
			<xsl:if test="not($scheme = 'currencyScheme')
					and not($scheme = 'tradeIdScheme')
					and not($scheme = 'entityIdScheme')
					and not($scheme = 'instrumentIdScheme')
					and not($scheme = 'partyIdScheme')
					and not($scheme = 'exchangeIdScheme')
					and not($scheme = 'floatingRateIndexScheme')
					and not($scheme = 'messageIdScheme')
					and not($scheme = 'routingIdScheme')
					and not($scheme = 'productTypeScheme')
					" >
***<xsl:value-of select="$scheme"/> not found
			</xsl:if>
		</xsl:when>
		<xsl:otherwise>
			<xsl:choose>
			<xsl:when test="$scheme.contents/schemeValue[@name=$val]">
<!-- found <xsl:value-of select="$val"/> in <xsl:value-of select="$scheme"/>
-->
			</xsl:when>
			<xsl:otherwise>
Didn't find <xsl:value-of select="$val"/> in <xsl:value-of select="$scheme"/>
			</xsl:otherwise>
			</xsl:choose>
		</xsl:otherwise>
	</xsl:choose>
</xsl:template>

	


</xsl:stylesheet>

