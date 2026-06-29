<?xml version="1.0" encoding="UTF-8"?>
<xsl:stylesheet xmlns:xsl="http://www.w3.org/1999/XSL/Transform"
    xmlns:xs="http://www.w3.org/2001/XMLSchema"
    xmlns:numlinkf="http://www.tradeheader.com/numlink/functions" exclude-result-prefixes="xs"
    version="3.0">
	<xsl:param name="excelSchemes" select="'default value'"/>
	
    <xsl:template match="schemeDefinitions">
        <xsl:copy>
			<xsl:apply-templates select="node()|@*" mode="copyInputSchemes"/>
			<xsl:call-template name="processEnhanced"/>
		</xsl:copy>
    </xsl:template>
	
	<xsl:template match="node()|@*" mode="copyInputSchemes">
		<xsl:copy>
			<xsl:apply-templates select="node()|@*" mode="copyInputSchemes"/>           
		</xsl:copy>
	</xsl:template>
	
	<xsl:template name="processEnhanced">
		<xsl:for-each select="document($excelSchemes)/codingSchemes/*[@inBasic='YES']">
            <!--<xsl:value-of select ="name(.)"/>-->

			<xsl:element name="scheme">
				<xsl:attribute name="uri"><xsl:value-of select ="./@uri"/></xsl:attribute>
				<xsl:attribute name="canonicalUri"><xsl:value-of select ="./@canUri"/></xsl:attribute>
				<xsl:attribute name="name"><xsl:value-of select ="concat(./@name, '-', ./@version)"/></xsl:attribute>
				<xsl:variable name="schemeBeingProcessedName" select="./@name"/>
				<xsl:element name="schemeValues">
					<xsl:for-each select="./*">
						<!--condition incomplete not($schemeBeingProcessedName = 'floatingRateIndexScheme') or  ($schemeBeingProcessedName = 'floatingRateIndexScheme' and ./supportedDefinition)-->
						<xsl:if test="./source">
							<xsl:element name="schemeValue">
								<xsl:attribute name="schemeValueSource"><xsl:value-of select ="./source"/></xsl:attribute>
								<xsl:attribute name="name"><xsl:call-template name="getNameValue"/></xsl:attribute>
								<xsl:element name="paragraph"><xsl:call-template name="getParagraphValue"/></xsl:element>
							</xsl:element>
						</xsl:if>
					</xsl:for-each>
				</xsl:element>
			</xsl:element>
        </xsl:for-each>
		

	</xsl:template>
	
	<xsl:template name="getParagraphValue">
		<xsl:choose>
			<xsl:when test="./descriptionBasic">
				<xsl:value-of select ="./descriptionBasic"/>
			</xsl:when>
			<xsl:when test="./definition1">
				<xsl:value-of select ="./definition1"/>
			</xsl:when>
			<xsl:when test="./definition">
				<xsl:value-of select ="./definition"/>
			</xsl:when>
			<xsl:when test="./description">
				<xsl:value-of select ="./description"/>
			</xsl:when>
		</xsl:choose>
	</xsl:template>
	
	<xsl:template name="getNameValue">
		<xsl:choose>
			<xsl:when test="./name">
				<xsl:value-of select ="./name"/>
			</xsl:when>
			<xsl:when test="./code">
				<xsl:value-of select ="./code"/>
			</xsl:when>
		</xsl:choose>
	</xsl:template>
</xsl:stylesheet>
