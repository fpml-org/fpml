<?xml version="1.0" encoding="UTF-8"?>
<xsl:stylesheet version="1.1" xmlns:xsl="http://www.w3.org/1999/XSL/Transform" xmlns:xhtml="http://www.w3.org/1999/xhtml">
	<xsl:output method="xml" version="1.0" encoding="UTF-8" indent="yes"/>
	
	<xsl:template match="text()"/>
	
	<xsl:template match="scheme">
		<xsl:document href="{@name}.xml">
			<scheme name="{@name}" uri="{@uri}" xmlns:xhtml="http://www.w3.org/1999/xhtml">
				<documentation>
					<description><xsl:value-of select="schemeDefinition"/></description>
					<xsl:if test="count(schemeDescription) &gt; 0">
						<longDescription>
							<xsl:apply-templates select="schemeDescription" mode="doc"/>
						</longDescription>
					</xsl:if>
				</documentation>
				
				<xsl:if test="count(alternateURI) &gt; 0">
					<alternatives>
						<xsl:apply-templates select="alternateURI"/>
					</alternatives>
				</xsl:if>
				
				<xsl:apply-templates select="schemeValues"/>
			</scheme>
		</xsl:document>	
	</xsl:template>
	
	<xsl:template match="alternateURI">
		<alternative>
			<uri><xsl:value-of select="@uri"/></uri>
			<description>
				<xsl:choose>
					<xsl:when test="count(schemeDescription/paragraph)=1">
						<xsl:value-of select="schemeDescription/paragraph"/>
					</xsl:when>
					<xsl:otherwise>
						<xsl:apply-templates select="schemeDescription/*" mode="doc"/>
					</xsl:otherwise>
				</xsl:choose>
			</description>
		</alternative>
	</xsl:template>
	
	<xsl:template match="schemeValues">
		<schemeValues>
			<xsl:apply-templates/>
		</schemeValues>
	</xsl:template>
	
	<xsl:template match="schemeValue">
		<schemeValue>
			<value><xsl:value-of select="@name"/></value>
			<source><xsl:value-of select="@schemeValueSource"/></source>
			<description>
				<xsl:choose>
					<xsl:when test="count(paragraph)=1">
						<xsl:value-of select="paragraph"/>
					</xsl:when>
					<xsl:otherwise>
						<xsl:apply-templates select="*" mode="doc"/>
					</xsl:otherwise>
				</xsl:choose>
			</description>
		</schemeValue>
	</xsl:template>
	
	<xsl:template match="schemeDescription" mode="doc">
		<xsl:apply-templates mode="doc"/>
	</xsl:template>
	
	<xsl:template match="paragraph" mode="doc">
		<xhtml:p>
			<xsl:apply-templates mode="doc"/>
		</xhtml:p>
	</xsl:template>
	
	<xsl:template match="bullets" mode="doc">
		<xhtml:ul>
			<xsl:apply-templates mode="doc"/>
		</xhtml:ul>
	</xsl:template>
	
	<xsl:template match="bullet" mode="doc">
		<xhtml:li>
			<xsl:apply-templates mode="doc"/>
		</xhtml:li>
	</xsl:template>

	<xsl:template match="text()" mode="doc">
		<xsl:copy/>
	</xsl:template>
	
</xsl:stylesheet>
