<?xml version="1.0" encoding="UTF-8"?>
<xsl:stylesheet xmlns:xsl="http://www.w3.org/1999/XSL/Transform" version="3.0" 
	xmlns="http://fpml.org/dtccgtr"
	xpath-default-namespace="http://www.fpml.org/FpML-5/regreporting"
	xmlns:rec="http://www.fpml.org/FpML-5/regreporting"
	xmlns:mapp="http://www.fpml.org/dtccmapping"
	xmlns:common="http://exslt.org/common" 
	xmlns:xsd="http://www.w3.org/2001/XMLSchema"
	xmlns:xsi="http://www.w3.org/2001/XMLSchema-instance" 
	xmlns:prod="http://fpml.org/product-definition" 
	xmlns:saxon="http://saxon.sf.net/" 
	exclude-result-prefixes="common xsd xsi saxon prod rec mapp"
	>

	<xsl:import href="recordkeeping-utils.xsl"/>

	<xsl:strip-space elements="*"/>
	<xsl:output method="xml" version="1.0" encoding="UTF-8" indent="yes" standalone="yes"/>

	<xsl:param name="xpathdir" select="'../src/regreporting-view-examples'"/>
	<xsl:param name="mappings-file" select="concat(translate($xpathdir,'\','/'), '/mapping.xml')"/>
	<xsl:param name="productDefs-file" select="concat(translate($xpathdir,'\','/'), '/ProductData.xml')"/>

	<xsl:variable name="mappings" select="document($mappings-file)/mapp:mappings"/>
	<xsl:variable name="productDefs" select="document($productDefs-file)/prod:productValidationSet"/>

	<xsl:variable name="target.ns" select="'http://fpml.org/dtccgtr'"/>

	<xsl:template match="node() | @*" priority="-1">
		<xsl:copy>
			<xsl:apply-templates select="@*|node()"/>
		</xsl:copy>
	</xsl:template>	

	<!-- prepend newline on initial comment -->
	<xsl:template match="comment()[contains(.,'Copyright')]" />

	<xsl:template match="regulatorReport" >
		<xsl:comment>count = <xsl:value-of select="count($mappings/*)"/> </xsl:comment>
		<record xmlns:xsi="http://www.w3.org/2001/XMLSchema-instance" xsi:schemaLocation="http://fpml.org/dtccgtr ../dtccgtr.xsd">
			<xsl:apply-templates mode="convert-message" select="."/>
		</record>
	</xsl:template>	

	<xsl:template match="regulatorReport" mode="convert-message">
		<xsl:apply-templates mode="fill-template" select="$mappings/*">
			<xsl:with-param name="doc" select=".."/>
		</xsl:apply-templates>
	</xsl:template>	

	<!-- do full product version -->
	<xsl:template match="regulatorReport[productInformation/*/productType]" mode="convert-message" priority="10">
		<xsl:variable name="product" select="productInformation/*/productType[contains(@productTypeScheme, 'taxonomy')]"/>
		<!--
		<xsl:comment>Product is <xsl:value-of select="$product"/></xsl:comment>
		-->
		<xsl:apply-templates mode="fill-product-template" select="$mappings/*">
			<xsl:with-param name="doc" select=".."/>
			<xsl:with-param name="product" select="$product"/>
		</xsl:apply-templates>
	</xsl:template>	


	<xsl:template match="mapp:element[@prodxpath]" mode="fill-product-template" >
		<xsl:param name="doc"/>
		<xsl:apply-templates mode="fill-template" select=".">
			<xsl:with-param name="doc" select="$doc"/>
			<xsl:with-param name="xpath" select="@prodxpath"/>
		</xsl:apply-templates>
	</xsl:template>	
	
	<xsl:template match="mapp:element[@prodfield]" mode="fill-product-template" >
		<xsl:param name="doc"/>
		<xsl:param name="product"/>
		<xsl:variable name="defs" select="$productDefs/prod:product[@product=$product][1]"/>
		<xsl:variable name="fieldname" select="@prodfield"/>
		<xsl:variable name="xpath" select="$defs/prod:section/prod:field[@name=$fieldname]"/>
		<!--
		<xsl:comment>For <xsl:value-of select="$fieldname"/> got <xsl:value-of select="$xpath"/></xsl:comment>
		-->
		<xsl:apply-templates mode="fill-template" select=".">
			<xsl:with-param name="doc" select="$doc"/>
			<xsl:with-param name="name" select="$fieldname"/>
			<xsl:with-param name="xpath" select="$xpath"/>
		</xsl:apply-templates>
	</xsl:template>	
	
	<xsl:template match="mapp:element" mode="fill-product-template" >
		<xsl:param name="doc"/>
		<xsl:apply-templates mode="fill-template" select=".">
			<xsl:with-param name="doc" select="$doc"/>
		</xsl:apply-templates>
	</xsl:template>	
	

	<xsl:template match="mapp:element[@multiple='true']" mode="fill-template" >
		<xsl:param name="doc"/>
		<xsl:variable name="fieldname" select="@name"/>
		<xsl:variable name="xpath" select="@xpath"/>
		<!--
		<xsl:comment>Field=<xsl:value-of select="$fieldname"/>, path = <xsl:value-of select="$xpath"/></xsl:comment>
		-->

		<xsl:apply-templates mode="get-xpath-values" select="$doc">
			<xsl:with-param name="defs" select="$doc"/>
			<xsl:with-param name="xpath" select="$xpath"/>
			<xsl:with-param name="elem" select="$fieldname"/>
		</xsl:apply-templates>
	</xsl:template>	


	<xsl:template match="mapp:element" mode="fill-template" >
		<xsl:param name="doc"/>
		<xsl:param name="xpath" select="@xpath"/>
		<xsl:variable name="fieldname" select="@name"/>
		<!--
		<xsl:comment>Field=<xsl:value-of select="$fieldname"/>, path = <xsl:value-of select="$xpath"/></xsl:comment>
		-->
		<xsl:apply-templates mode="get-xpath-value" select="$doc">
			<xsl:with-param name="defs" select="$doc"/>
			<xsl:with-param name="xpath" select="$xpath"/>
			<xsl:with-param name="elem" select="$fieldname"/>
		</xsl:apply-templates>
	</xsl:template>	

	<xsl:template match="*" mode="get-xpath-value-xx" >
		<xsl:param name="defs"/>
		<xsl:param name="xpath"/>
		<xsl:param name="elem"/>
		<!--
		<xsl:comment> Processing <xsl:value-of select="$elem"/>, xpath = <xsl:value-of select="$xpath"/>, local name=<xsl:value-of select="local-name(.)"/></xsl:comment>
		-->

		<xsl:if test="string-length($xpath) &gt; 1">
			<xsl:variable name="xp2" select="replace($xpath, '`', '')"/>
			<!--
			<xsl:if test = "contains($xp2, '''')">
				<xsl:message>QUOT: <xsl:value-of select="$xp2"/></xsl:message>
			</xsl:if>
			<xsl:variable name="xp3" select="replace($xp2, '''', '')"/>
			<xsl:variable name="xp2" select="replace($xpath, 'rec:nonpublicExecutionReport/', '')"/>
			<xsl:variable name="xp3" select="replace($xp2, 'rec:trade', 'rec:productInformation')"/>
			<xsl:variable name="val" select="saxon:evaluate($xp3)"/>
			-->
			<xsl:variable name="val">
				<xsl:apply-templates select="." mode="evaluate-xpath">
					<xsl:with-param name="xpath" select="$xp2"/>
				</xsl:apply-templates>
			</xsl:variable>

			<!--
			<xsl:comment>For <xsl:value-of select="$elem"/>, xpath is <xsl:value-of select="$xpath"/>, tweaked is <xsl:value-of select="$xp3"/> </xsl:comment>
			<xsl:comment>Current node is <xsl:value-of select="local-name(.)"/></xsl:comment>
			<xsl:comment>Child node is <xsl:value-of select="local-name(*[1])"/></xsl:comment>
			<xsl:comment>value= <xsl:value-of select="$val"/></xsl:comment>
			<xsl:comment>element name= <xsl:value-of select="$elem"/></xsl:comment>
			-->

			<xsl:if test="string-length($val) &gt; 0">
				<xsl:element name="{$elem}"><xsl:value-of select="$val"/></xsl:element>
			</xsl:if>
		</xsl:if>
	</xsl:template>

	<xsl:template match="*" mode="evaluate-xpath" >
		<xsl:param name="xpath"/>
		<xsl:variable name="xp2" select="replace($xpath, 'rec:nonpublicExecutionReport/', '')"/>
		<xsl:variable name="xp21" select="replace($xp2, 'rec:trade/rec:tradeHeader', 'rec:transactionIdentification')"/> <!-- for trade date -->
		<xsl:variable name="xp3" select="replace($xp21, 'rec:trade/', 'rec:productInformation/')"/>
		<xsl:variable name="xp4" select="$xp3"/>
			<!--
		<xsl:comment>LOCAL NAME=<xsl:value-of select="local-name(.)"/></xsl:comment>
		<xsl:variable name="xp4">
			<xsl:call-template name="map-xpath-variables">
				<xsl:with-param name="xpath" select="$xp3"/>
			</xsl:call-template>
		</xsl:variable>
			-->
<!--
		<xsl:if test="contains($xpath, 'tradeHeader')">
			<xsl:message>********* got <xsl:value-of select="$xp3"/>, <xsl:value-of select="$xp4"/> ****** <xsl:value-of select="saxon:evaluate($xp4)"/> </xsl:message>
		</xsl:if>
-->
		<xsl:choose>
			<xsl:when test="contains($xp4, 'if(')">
				<xsl:message>**** evaluating <xsl:value-of select="$xp4"/> ****</xsl:message>
				<xsl:apply-templates mode="evaluate-if-xpath" select=".">
					<xsl:with-param name="xpath" select="$xp4"/>
				</xsl:apply-templates>
			</xsl:when>
			<xsl:otherwise>
				<!--
				<xsl:value-of select="saxon:evaluate('/rec:regulatorReport/rec:header/rec:messageId')"/>
				<xsl:value-of select="saxon:evaluate('/regulatorReport/header/messageId')"/>
				<xsl:if test="contains($xp4, 'productType')">
					<xsl:message>%%%* evaluating <xsl:value-of select="$xp4"/>, get <xsl:value-of select="saxon:evaluate($xp4)"/> ****</xsl:message>
				</xsl:if>
				-->
				<xsl:variable name="val" select="saxon:evaluate($xp4)"/>
				<xsl:message>%%%* evaluating <xsl:value-of select="$xp4"/>, get <xsl:value-of select="$val"/> ****</xsl:message>
				<xsl:value-of select="$val"/>
			</xsl:otherwise>
		</xsl:choose>
	</xsl:template>

	<xsl:template match="*" mode="get-xpath-values" >
		<xsl:param name="defs"/>
		<xsl:param name="xpath"/>
		<xsl:param name="elem"/>
		<!--
		<xsl:comment> Processing <xsl:value-of select="$elem"/>, xpath = <xsl:value-of select="$xpath"/>, local name=<xsl:value-of select="local-name(.)"/></xsl:comment>
		-->

		<xsl:if test="string-length($xpath) &gt; 1">
			<xsl:variable name="xp2" select="replace($xpath, '`', '')"/>
			<xsl:variable name="xp3" select="replace($xp2, '''', '')"/>
			<!--
			<xsl:variable name="xp2" select="replace($xpath, 'rec:nonpublicExecutionReport/', '')"/>
			<xsl:variable name="xp3" select="replace($xp2, 'rec:trade', 'rec:productInformation')"/>
			<xsl:variable name="val" select="saxon:evaluate($xp3)"/>
			-->
			<xsl:variable name="val">
				<xsl:apply-templates select="." mode="evaluate-xpath">
					<xsl:with-param name="xpath" select="$xp3"/>
				</xsl:apply-templates>
			</xsl:variable>

			<!--
			<xsl:comment>vals has = <xsl:value-of select="count($val)"/>, <xsl:value-of select="$val"/></xsl:comment>
			<xsl:comment>For <xsl:value-of select="$elem"/>, xpath is <xsl:value-of select="$xpath"/>, tweaked is <xsl:value-of select="$xp3"/> </xsl:comment>
			<xsl:comment>Current node is <xsl:value-of select="local-name(.)"/></xsl:comment>
			<xsl:comment>Child node is <xsl:value-of select="local-name(*[1])"/></xsl:comment>
			<xsl:comment>value= <xsl:value-of select="$val"/></xsl:comment>
			<xsl:comment>element name= <xsl:value-of select="$elem"/></xsl:comment>
			-->
			<xsl:if test="string-length($val) &gt; 0">
				<xsl:element name="{$elem}">
					<xsl:for-each select="tokenize($val, ' ')">
						<xsl:element name="value"><xsl:value-of select="."/></xsl:element>
					</xsl:for-each>
				</xsl:element>
			</xsl:if>
		</xsl:if>
	</xsl:template>

</xsl:stylesheet>
