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
	<xsl:apply-templates select="*" mode = "validate-schemes"/>
</xsl:template>
	
<xsl:template mode="validate-schemes" match="*">
	<xsl:apply-templates select="*" mode = "validate-schemes"/>
</xsl:template>

<xsl:template mode="validate-schemes" match="*[contains(local-name(@*),'Scheme')]">
	<xsl:variable name="scheme.attrib.name" select="local-name(@*[contains(local-name(.),'Scheme')])"/>
	<xsl:variable name="scheme">
		<xsl:choose>
			<xsl:when test="$scheme.attrib.name = 'quantityUnitScheme'">
				<xsl:text>priceQuoteUnitsScheme</xsl:text>
			</xsl:when>
			<xsl:when test="$scheme.attrib.name = 'quantityFrequencyScheme'">
				<xsl:text>commodityQuantityFrequencyScheme</xsl:text>
			</xsl:when>
			<xsl:when test="$scheme.attrib.name = 'lienScheme'">
				<xsl:text>designatedPriorityScheme</xsl:text>
			</xsl:when>
			<xsl:when test="$scheme.attrib.name = 'facilityTypeScheme'">
				<xsl:text>loanTypeScheme</xsl:text>
			</xsl:when>
			<xsl:when test="$scheme.attrib.name = 'mainPublicationScheme'">
				<xsl:text>inflationMainPublicationScheme</xsl:text>
			</xsl:when>
			<xsl:when test="$scheme.attrib.name = 'rateSourcePageScheme' and (local-name(..)='inflationRateCalculation')">
				<xsl:text>inflationIndexSourceScheme</xsl:text>
			</xsl:when>
			<xsl:when test="$scheme.attrib.name = 'floatingRateIndexScheme' and (local-name(..)='inflationRateCalculation')">
				<xsl:text>inflationIndexSourceScheme</xsl:text>
			</xsl:when>
			<xsl:otherwise>
				<xsl:value-of select="$scheme.attrib.name"/>
			</xsl:otherwise>
		</xsl:choose>
	</xsl:variable>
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

	<xsl:variable name="scheme.rec" select="$schemedata/scheme[@name=$scheme]"/>
	<xsl:variable name="scheme.contents" select="$scheme.rec/schemeValues"/>
	<xsl:choose>
		<xsl:when test="not(contains($uri, 'www.fpml.'))">
		</xsl:when>
		<xsl:when test="contains($uri, 'coding-scheme/external')">
		</xsl:when>
		<xsl:when test="contains($uri, 'fpml.org/ext')">
		</xsl:when>
		<xsl:when test="$scheme.rec/@external='yes'">
		</xsl:when>
		<xsl:when test="$scheme.rec/@uri != $uri and not(contains($uri, $scheme.rec/@canUri))">
*** <xsl:value-of select="$filename"/>: <xsl:value-of select="$scheme"/>,  bad URI=<xsl:value-of select="$uri"/></xsl:when>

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
*** <xsl:value-of select="$filename"/>: <xsl:value-of select="$scheme"/>, URI=<xsl:value-of select="$uri"/> not found</xsl:if>
		</xsl:when>
		<xsl:otherwise>
			<xsl:choose>
			<xsl:when test="$scheme.contents/schemeValue[@name=$val]">
<!-- found <xsl:value-of select="$val"/> in <xsl:value-of select="$scheme"/>
-->
			</xsl:when>
			<xsl:otherwise>
*** <xsl:value-of select="$filename"/>: Didn't find <xsl:value-of select="$val"/> in <xsl:value-of select="$scheme"/>
			</xsl:otherwise>
			</xsl:choose>
		</xsl:otherwise>
	</xsl:choose>
</xsl:template>

	


</xsl:stylesheet>

