<?xml version="1.0" ?>
<!-- Author: Steven Lord -->
<!DOCTYPE xsl:stylesheet [
<!ENTITY nbsp "&#160;">
]>
<xsl:stylesheet version="1.0"
	xmlns:xsl="http://www.w3.org/1999/XSL/Transform"
	xmlns:fo="http://www.w3.org/1999/XSL/Format">
 	<xsl:import href="sharedTemplatesFO.xsl"/>
	<xsl:template match="documentBase">
	<fo:root xmlns:fo="http://www.w3.org/1999/XSL/Format"
			xmlns:fox="http://xml.apache.org/fop/extensions">
		<fo:layout-master-set>

			<!-- layout for the first page -->
			<fo:simple-page-master master-name="first"
				page-height="29.7cm"	page-width="21cm"
				margin-top="1cm"		margin-bottom="1cm"
				margin-left="1cm"		margin-right="1cm">

				<fo:region-before extent="1cm"/>
				<fo:region-body margin-top="2cm" margin-bottom="2cm"/>
				<fo:region-after extent="1cm"/>

			</fo:simple-page-master>

			<!-- layout for the other pages -->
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
			<fo:table-column column-width="3cm"/>
			<fo:table-column column-width="15cm"/>
			<fo:table-column column-width="1cm"/>
			<fo:table-body font-size="{$DEFAULT_FONT_SIZE}" font-family="sans-serif">

			<xsl:for-each select="section">
				<xsl:apply-templates select="." mode="toc">
					<xsl:with-param name="level" select="$startLevel"/>
					<xsl:with-param name="sectionNumber" select="position()"/>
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
	</fo:flow>

	</fo:page-sequence>
	</fo:root>
</xsl:template>

</xsl:stylesheet>
