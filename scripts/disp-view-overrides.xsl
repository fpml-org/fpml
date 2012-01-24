<?xml version="1.0" ?>
<xsl:stylesheet 
	xmlns:xsl="http://www.w3.org/1999/XSL/Transform" 
	xmlns:xsd="http://www.w3.org/2001/XMLSchema"
	xmlns:common="http://exslt.org/common"
	xmlns:view="http://www.fpml.org/views"
	exclude-result-prefixes="common"
	version="2.0">

<xsl:output method="html" />

<xsl:template match="/">
	<html>
		<xsl:call-template name="header"/>
		<body>
			<xsl:call-template name="title"/>
			<H2>Contents</H2>
			<xsl:apply-templates mode="toc" select="output/assetClassOverrides"/>
			<br/>
			<p>Total of <xsl:value-of select="count(output/assetClassOverrides/skipped/*)"/> elements skipped in Transparency view</p>
			<p>Total of <xsl:value-of select="count(output/assetClassOverrides/overridden/*)"/> elements overridden in Transparency view</p>
			<xsl:call-template name="explanations"/>

			<HR/>
			<xsl:apply-templates select="output/assetClassOverrides"/>
		</body>
	</html>
</xsl:template>

<xsl:template name="explanations">
	<H2>Explanation of rationales (for skipped elements)</H2>
	<li><b>DateAdjustments</b> - Date adjustments and other similar date calculations re out of scope of transparency view because they are typically fairly standardized and have minimal effect on the price of the product.</li>
	<li><b>Standardized</b> - Generally standard (default) values for this field apply for a standard product - products with other values are "nonstandard" and these out of scope of transparency view.</li>
	<li><b>NonStandardFeature</b> - This element represents a specialized feature of a non-standard product and should not occur in a non-customized product.</li>
	<li><b>Unsupported</b> - This product is unsupported in Transparency view.</li>
	<li> <b>Technical</b> - Skipped for technical reasons (e.g. as part of a choice block).  (Normally these elements are available by using a different element of the choice; they are omitted because if they are present the cause parsing non-determinism errors.)</li>
	<li><b>Documentation</b> - This is a documentation detail, not strongly price affecting, and so is omitted from Transparency view.</li>
	<li><b>PartySpecific</b> - This is party-specific or proprietary information, and so is omitted from Transparency view.</li>

</xsl:template>

<xsl:template name="header">
	<head>
		<title>Transparency Overrides</title>
	</head>
</xsl:template>

<xsl:template name="title">
	<H1>Transparency View Overrides by Asset Class</H1>
</xsl:template>

<xsl:template match="assetClassOverrides" mode="toc">
	<li><a href="#{@class}"><xsl:value-of select="@class"/></a></li>
</xsl:template>
<xsl:template match="assetClassOverrides">
	<H2 id="{@class}">Asset Class Overrides for <b><xsl:value-of select="@class"/></b></H2>
	<H3>Skipped <xsl:value-of select="count(skipped/*)"/> Elements in <xsl:value-of select="@class"/></H3>
	<xsl:apply-templates select="skipped/*"/>
	<H3>Overridden <xsl:value-of select="count(overridden/*)"/> Elements in <xsl:value-of select="@class"/></H3>
	<p>(These elements are mostly forced to be present [made mandatory] in Transparency view)</p>
	<xsl:apply-templates select="overridden/*"/>
	<p>Number skipped = <xsl:value-of select="count(skipped/*)"/></p>
	<p>Number overridden = <xsl:value-of select="count(overridden/*)"/></p>
	<hr/>

</xsl:template>

<xsl:template match="skipped[@within = preceding-sibling::*/@within and string-length(.) &gt; 0]">
	<li><b><xsl:value-of select="."/></b><xsl:if test="@rationale"> - Rationale: </xsl:if><xsl:value-of select="@rationale"/></li>
</xsl:template>

<xsl:template match="overridden[@within = preceding-sibling::*/@within and string-length(.) &gt; 0]">
	<li><xsl:value-of select="."/></li>
</xsl:template>

<xsl:template match="overridden[string-length(.) &gt; 0]" priority="-1">
	<p>Within <b><xsl:value-of select="@within"/></b></p>
	<li><xsl:value-of select="."/></li>
</xsl:template>

<xsl:template match="skipped[string-length(.) &gt; 0]" priority="-1">
	<p>Within <b><xsl:value-of select="@within"/></b></p>
	<li><b><xsl:value-of select="."/></b><xsl:if test="@rationale"> - Rationale: </xsl:if><xsl:value-of select="@rationale"/></li>
</xsl:template>

</xsl:stylesheet>
