<?xml version="1.0" encoding="UTF-8"?>
<xsl:stylesheet xmlns:xsl="http://www.w3.org/1999/XSL/Transform"
    xmlns:xs="http://www.w3.org/2001/XMLSchema"
    xmlns:numlinkf="http://www.tradeheader.com/numlink/functions" exclude-result-prefixes="xs"
    version="3.0">
	<xsl:output method="text" omit-xml-declaration="yes" indent="no"/>
	
	<xsl:param name="generatedCodelistFile" select="'codelist/floating-rate-index-3-4.xml'"/>
	<xsl:param name="generatedMergedSchemesFile" select="'../merged-schemes/schemes5-12_basic.xml'"/>
	<xsl:key name="canonicalUriMergedSchemes" match="//scheme" use="@uri"/>
	<xsl:variable name="contextRoot" select="."/>
    <xsl:template match="/">
        
    	<!--<xsl:value-of select="$generatedCodelistFile"/>
		<xsl:text>&#xa;</xsl:text>
		<xsl:value-of select="$generatedMergedSchemesFile"/>-->
		<xsl:if test="not(contains($generatedCodelistFile,'set-of-schemes'))">
			<xsl:variable name="generatedCodelistFileRoot" select="document(concat('../',$generatedCodelistFile))"/>
			<xsl:variable name="generatedMergedSchemesFileRoot" select="document($generatedMergedSchemesFile)"/>
			
			<xsl:call-template name="processSheme">
	                <xsl:with-param name="generatedCodelistFileRoot" select="$generatedCodelistFileRoot"/>
					<xsl:with-param name="generatedMergedSchemesFileRoot" select="$generatedMergedSchemesFileRoot"/>
	        </xsl:call-template>
		</xsl:if>
		<!--<xsl:apply-templates select="$generatedCodelistFileRoot" mode="simplecodelist"/>-->
    </xsl:template>
	
	
	
	
	<xsl:template name="processSheme">
		<xsl:param name="generatedCodelistFileRoot"/>
		<xsl:param name="generatedMergedSchemesFileRoot"/>
		
		<xsl:variable name="canonicalVersionUri" select="$generatedCodelistFileRoot//Identification/CanonicalVersionUri"/>
		<xsl:variable name="schemeBeingProcessed" select="key('canonicalUriMergedSchemes',$canonicalVersionUri)"/>


		
		<xsl:if test="count($schemeBeingProcessed) != 1">
			<xsl:choose>
				<xsl:when test="count($schemeBeingProcessed) = 0">
					<xsl:text>Scheme not found in merged schemes: </xsl:text><xsl:value-of select="$canonicalVersionUri"/>
				</xsl:when>
				<xsl:otherwise>
					<xsl:text>Multiple ocurrences of scheme found in merged schemes: </xsl:text><xsl:value-of select="$canonicalVersionUri"/>
				</xsl:otherwise>
			</xsl:choose>
		</xsl:if>
		<!-- <xsl:variable name="valueToIterate" select="$generatedCodelistFileRoot//SimpleCodeList/Row/Value[1]"/>
		<xsl:for-each select="$generatedCodelistFileRoot//SimpleCodeList/Row/Value[1]">
			<xsl:variable name="contetxt" select="."/>
			<xsl:call-template name="processSchemeValues">
				<xsl:with-param name="schemeValue" select="."/>
				<xsl:with-param name="schemeBeingProcessed" select="$schemeBeingProcessed"/>
			</xsl:call-template>
		</xsl:for-each> -->
		<xsl:call-template name="processSchemeValues">
			<xsl:with-param name="simpleCodeListValues" select="$generatedCodelistFileRoot//SimpleCodeList/Row/Value[1]/SimpleValue"/>
			<xsl:with-param name="schemeBeingProcessed" select="$schemeBeingProcessed"/>
		</xsl:call-template>
		<!-- <xsl:for-each select="key('canonicalUriMergedSchemes',$canonicalVersionUri)">
			<xsl:text>&#xa;</xsl:text>
			<xsl:text>Cannonical Uri Found:</xsl:text>
			<xsl:text>&#xa;</xsl:text>
			<xsl:value-of select="."/>
		</xsl:for-each> -->
		
		
	</xsl:template>
	
	<xsl:template name="processSchemeValues">
		<xsl:param name="simpleCodeListValues"/>
		<xsl:param name="schemeBeingProcessed"/>
		
		
		<xsl:variable name="schemesBeingprocessed_schemeValues_number" select="count($schemeBeingProcessed/schemeValues/schemeValue/@name)"/>
		<xsl:variable name="simpleCodelist_number" select="count($simpleCodeListValues)"/>
		
		<xsl:if test="count($schemeBeingProcessed/schemeValues/schemeValue/@name) != count($simpleCodeListValues)">
			<xsl:text>Number of scheme values does not match: </xsl:text>
			<!-- <xsl:value-of select="count($schemeBeingProcessed/schemeValues/schemeValue)"/> -->
		</xsl:if>
		
		<xsl:for-each select="$schemeBeingProcessed/schemeValues/schemeValue/@name">
			<xsl:if test="not($simpleCodeListValues=.)">
				<xsl:value-of select="."/>
				<xsl:text>&#xa;</xsl:text>
			</xsl:if>
		</xsl:for-each>
		
		<xsl:for-each select="$simpleCodeListValues">
			<xsl:if test="not($schemeBeingProcessed/schemeValues/schemeValue/@name=.)">
				<xsl:value-of select="."/>
				<xsl:text>&#xa;</xsl:text>
			</xsl:if>
		</xsl:for-each>
		
	</xsl:template>
	
	
	
	
	
	
	
	
</xsl:stylesheet>
