<?xml version="1.0" encoding="UTF-8"?>

<xsl:stylesheet version="1.0" xmlns:xsl	= "http://www.w3.org/1999/XSL/Transform" xmlns:saxon="http://icl.com/saxon">

<xsl:output method="xml" encoding="UTF-8" indent="yes" saxon:line-length="1000"/>
<xsl:variable name="smallcase" select="'abcdefghijklmnopqrstuvwxyz'" />
<xsl:variable name="uppercase" select="'ABCDEFGHIJKLMNOPQRSTUVWXYZ'" />

<xsl:template match = "@*|node()">
	
	<xsl:copy>
		<xsl:apply-templates select = "@*|node()" />
	</xsl:copy>
</xsl:template>

<xsl:template match = "SimpleCodeList">
	<xsl:copy>
		<xsl:apply-templates select = "Row">
			<xsl:sort select = "translate(Value[1],$smallcase,$uppercase)" data-type="text" order="ascending" />
		</xsl:apply-templates>
	</xsl:copy>
</xsl:template>
	
</xsl:stylesheet>
