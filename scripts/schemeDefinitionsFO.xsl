<?xml version="1.0" ?>
<!-- Author: Steven Lord -->
<xsl:stylesheet version="1.0"
	xmlns:xsl="http://www.w3.org/1999/XSL/Transform"
	xmlns:fo="http://www.w3.org/1999/XSL/Format"
	xmlns:fox="http://xml.apache.org/fop/extensions">
 	<xsl:import href="sharedTemplatesFO.xsl"/>
	<xsl:template match="schemeDefinitions">
		<xsl:variable name="schemeSectionNumber" select="count(section)+1"/>
		<xsl:variable name="schemeDefinitions" select="'Scheme Definitions'"/>
		<xsl:variable name="title" select="'FpML Scheme Definitions'"/>

		<fo:root xmlns:fo="http://www.w3.org/1999/XSL/Format"
			xmlns:fox="http://xml.apache.org/fop/extensions">

		<fo:layout-master-set>
			<!-- layout for the first page -->
			<!-- <fo:simple-page-master master-name="first" -->
			<fo:simple-page-master master-name="first"
				page-height="29.7cm"	page-width="21cm"
				margin-top="1cm"		margin-bottom="1cm"
				margin-left="1cm"		margin-right="1cm">

				<fo:region-before extent="1cm"/>
				<fo:region-body margin-top="2cm" margin-bottom="2cm"/>
				<fo:region-after extent="1cm"/>

			</fo:simple-page-master>

			<!-- layout for the other pages -->
			<!-- <fo:simple-page-master master-name="rest" -->
			<fo:simple-page-master master-name="rest"
				page-height="29.7cm"	page-width="21cm"
				margin-top="1cm"		margin-bottom="1cm"
				margin-left="1cm"		margin-right="1cm">

				<fo:region-before extent="1cm"/>
				<fo:region-body margin-top="2cm" margin-bottom="2cm"/>
				<fo:region-after extent="1cm"/>

			</fo:simple-page-master>

		</fo:layout-master-set>

<xsl:for-each select="section">
	<xsl:apply-templates select="." mode="outline">
		<xsl:with-param name="sectionNumber" select="position()"/>
		<xsl:with-param name="sectionName" select="@name"/>
	</xsl:apply-templates>
</xsl:for-each>

<fox:outline internal-destination="{$schemeSectionNumber}">
	<fox:label>
		<xsl:value-of select="$schemeDefinitions"/>
	</fox:label>

	<xsl:for-each select="scheme">
		<xsl:sort select="@name"/>
		<xsl:apply-templates select="." mode="outline">
			<xsl:with-param name="sectionNumber" select="$schemeSectionNumber"/>
			<xsl:with-param name="subSectionNumber" select="position()"/>
		</xsl:apply-templates>
	</xsl:for-each>

</fox:outline>


<fo:page-sequence master-reference="first">
 	<xsl:apply-templates select="version" mode="firstPage"/>
</fo:page-sequence>


<fo:page-sequence master-reference="rest">

    <!-- header -->
 	<xsl:apply-templates select="version" mode="otherPages"/>

    <!-- footer -->
    <xsl:call-template name="PageFooter"/>

	<fo:flow flow-name="xsl-region-body">

		<xsl:apply-templates select="version/license"/>
		<xsl:apply-templates select="version/disclaimer"/>

		<xsl:call-template name="heading1">
			<xsl:with-param name="sectionName" select="'Table Of Contents'"/>
		</xsl:call-template>

		<fo:table>
			<fo:table-column column-width="4cm"/>
			<fo:table-column column-width="14cm"/>
			<fo:table-column column-width="1cm"/>
			<fo:table-body font-size="{$DEFAULT_FONT_SIZE}" font-family="sans-serif">

			<xsl:for-each select="section">
				<xsl:apply-templates select="." mode="toc">
					<xsl:with-param name="level" select="$startLevel"/>
					<xsl:with-param name="sectionNumber" select="position()"/>
				</xsl:apply-templates>
			</xsl:for-each>

			<xsl:call-template name="tocHeading1">
				<xsl:with-param name="sctionName" select="$schemeDefinitions"/>
				<xsl:with-param name="sectionNumber" select="$schemeSectionNumber"/>
			</xsl:call-template>

			<xsl:for-each select="scheme">
				<xsl:sort select="@name"/>

				<xsl:apply-templates select="." mode="toc">
					<xsl:with-param name="sectionNumber" select="$schemeSectionNumber"/>
					<xsl:with-param name="subSectionNumber" select="position()"/>
				</xsl:apply-templates>
			</xsl:for-each>

			</fo:table-body>
		</fo:table>

		<xsl:for-each select="section">
			<xsl:apply-templates select="." mode="main">
				<xsl:with-param name="level" select="$startLevel"/>
				<xsl:with-param name="sectionNumber" select="position()"/>
			</xsl:apply-templates>
		</xsl:for-each>

		<xsl:call-template name="heading1WithSectionNumber">
			<xsl:with-param name="sectionName" select="$schemeDefinitions"/>
			<xsl:with-param name="sectionNumber" select="$schemeSectionNumber"/>
		</xsl:call-template>

		<xsl:for-each select="scheme">
			<xsl:sort select="@name"/>
			<!--
			<xsl:if test="position()>1">
				<fo:block break-before="page"/>
			</xsl:if>
			-->
			<xsl:apply-templates select="." mode="main">
				<xsl:with-param name="sectionNumber" select="$schemeSectionNumber"/>
				<xsl:with-param name="subSectionNumber" select="position()"/>
			</xsl:apply-templates>
		</xsl:for-each>

	</fo:flow>

	</fo:page-sequence>
	</fo:root>
</xsl:template>


<xsl:template match="scheme" mode="main">
	<xsl:param name="sectionNumber"/>
	<xsl:param name="subSectionNumber"/>

	<xsl:call-template name="heading2WithSectionNumber">
		<xsl:with-param name="sectionName" select="@name"/>
		<xsl:with-param name="sectionNumber" select="concat($sectionNumber,'.',$subSectionNumber)"/>
	</xsl:call-template>

	<xsl:call-template name="heading3">
		<xsl:with-param name="sectionName" select="'Definition:'"/>
	</xsl:call-template>

	<xsl:call-template name="DEFAULT">
		<xsl:with-param name="text" select="schemeDefinition"/>
	</xsl:call-template>

	<xsl:call-template name="heading3">
		<xsl:with-param name="sectionName" select="'URI:'"/>
	</xsl:call-template>

	<xsl:call-template name="DEFAULT">
		<xsl:with-param name="text" select="@uri"/>
	</xsl:call-template>

	<xsl:if test="schemeDescription">
		<xsl:apply-templates select="schemeDescription"/>
	</xsl:if>

	<xsl:apply-templates select="schemeValues"/>

	<xsl:if test="alternateURI">
		<fo:block></fo:block>
		<xsl:call-template name="heading3">
			<xsl:with-param name="sectionName" select="'Alternate URIs:'"/>
		</xsl:call-template>
		<fo:block font-style="oblique">
			<xsl:for-each select="alternateURI">
				<xsl:apply-templates select="."/>
			</xsl:for-each>
		</fo:block>
	</xsl:if>
</xsl:template>

<xsl:template match="scheme" mode="outline">
	<xsl:param name="sectionNumber"/>
	<xsl:param name="subSectionNumber"/>
	<xsl:variable name="sectionNum" select="concat($sectionNumber,'.',$subSectionNumber)"/>

	<fox:outline internal-destination="{$sectionNum}">
		<fox:label>
			<xsl:value-of select="@name"/>
		</fox:label>

	</fox:outline>

</xsl:template>

<xsl:template match="alternateURI">

		<xsl:call-template name="heading4">
			<xsl:with-param name="sectionName" select="'URI:'"/>
		</xsl:call-template>
		<xsl:call-template name="DEFAULT">
			<xsl:with-param name="text" select="@uri"/>
		</xsl:call-template>

		<xsl:if test="schemeDescription">
			<xsl:apply-templates select="schemeDescription"/>
		</xsl:if>

		<xsl:apply-templates select="schemeValues"/>

</xsl:template>

<xsl:template match="schemeValues">
	<xsl:if test="schemeValue">

	<xsl:call-template name="heading3">
		<xsl:with-param name="sectionName" select="'Coding Scheme'"/>
	</xsl:call-template>

	<fo:table border-width="{$TABLE_BORDER_WIDTH}" border-style="solid">
		<fo:table-column column-width="10cm"/>
		<fo:table-column column-width="2cm"/>
		<fo:table-column column-width="7cm"/>

		<fo:table-body font-size="{$DEFAULT_FONT_SIZE}" font-family="sans-serif">

			<fo:table-row line-height="{$TABLE_LINE_HEIGHT}">
				<fo:table-cell border-width="{$CELL_BORDER_WIDTH}" border-style="{$TABLE_BORDER_STYLE}" background-color="{$TABLE_BACKGROUND_COLOUR}">
					<fo:block font-weight="bold">CODE</fo:block>
				</fo:table-cell>
				<fo:table-cell border-width="{$CELL_BORDER_WIDTH}" border-style="{$TABLE_BORDER_STYLE}" background-color="{$TABLE_BACKGROUND_COLOUR}">
					<fo:block font-weight="bold">SOURCE</fo:block>
				</fo:table-cell>
				<fo:table-cell border-width="{$CELL_BORDER_WIDTH}" border-style="{$TABLE_BORDER_STYLE}" background-color="{$TABLE_BACKGROUND_COLOUR}">
					<fo:block font-weight="bold">DESCRIPTION</fo:block>
				</fo:table-cell>
			</fo:table-row>

			<xsl:for-each select="schemeValue">
				<xsl:sort select="@name"/>
				<fo:table-row line-height="{$TABLE_LINE_HEIGHT}">
					<fo:table-cell border-width="{$CELL_BORDER_WIDTH}" border-style="{$TABLE_BORDER_STYLE}" background-color="{$TABLE_BACKGROUND_COLOUR}">
						<fo:block><xsl:value-of select="@name"/></fo:block>
					</fo:table-cell>
					<fo:table-cell border-width="{$CELL_BORDER_WIDTH}" border-style="{$TABLE_BORDER_STYLE}" background-color="{$TABLE_BACKGROUND_COLOUR}">
						<fo:block><xsl:value-of select="@schemeValueSource"/></fo:block>
					</fo:table-cell>
					<fo:table-cell border-width="{$CELL_BORDER_WIDTH}" border-style="{$TABLE_BORDER_STYLE}" background-color="{$TABLE_BACKGROUND_COLOUR}">
						<fo:block><xsl:for-each select="paragraph">
							<xsl:apply-templates/>
						</xsl:for-each></fo:block>
					</fo:table-cell>
				</fo:table-row>
			</xsl:for-each>

		</fo:table-body>
	</fo:table>
	</xsl:if>

</xsl:template>

<xsl:template match="schemeDescription">
		<xsl:call-template name="heading3">
			<xsl:with-param name="sectionName" select="'Description'"/>
		</xsl:call-template>
		<xsl:apply-templates/>
</xsl:template>

<xsl:template match="scheme" mode="toc">
		<xsl:param name="sectionNumber"/>
		<xsl:param name="subSectionNumber"/>
		<xsl:variable name="schemeName"><xsl:value-of select="@name" /></xsl:variable>
		<xsl:variable name="sectionNum" select="concat($sectionNumber,'.',$subSectionNumber)"/>
		<xsl:call-template name="tocHeading2">
			<xsl:with-param name="sectionName" select="$schemeName"/>
			<xsl:with-param name="sectionNumber" select="$sectionNum"/>
		</xsl:call-template>
</xsl:template>

</xsl:stylesheet>
