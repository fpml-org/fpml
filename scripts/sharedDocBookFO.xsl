<?xml version="1.0" ?>
<!-- Author: Steven Lord -->
<!-- Modified by Brian Lynn, Gem Soup LLC for ISDA -->
<!-- support for DocBook format and Andrew Jacobs' schema documentation scripts -->
<xsl:stylesheet version="1.0"
	xmlns:xsl="http://www.w3.org/1999/XSL/Transform"
	xmlns:fmt="xalan://com.ibm.fpml.xslt.Format"
	xmlns:fo="http://www.w3.org/1999/XSL/Format"
	xmlns:fox="http://xml.apache.org/fop/extensions"
	exclude-result-prefixes="xsl fmt">

	<!--<xsl:output cdata-section-elements="fo:block"/>  -->
	<!-- for formatting text fragments -->

	<xsl:param name="builddate" />
	<xsl:param name="buildtime" />
	<xsl:param name="filename"/>
	<xsl:param name="baseurl" select="/chapter/version/latestVersion/@url"/>
	<xsl:param name="view" select="'Master'"/>

	<!-- Some global variables -->
	<xsl:variable name="startLevel" select="'1'"/>
	<xsl:variable name="pageBreakLevel" select="'3'"/> 
	<xsl:variable name="space" select="' '"/>
	<xsl:variable name="imageBaseDir" select="concat('../html/',$view,'/')"/>
	<xsl:variable name="svgDir" select="concat('../html/',$view,'/')"/>
	<xsl:variable name="jpgDir" select="concat('../tmp/',$view,'/')"/>

<!-- 	Set up some variables for fonts and font sizes - make it easier to change globally
		across the whole document -->
	<xsl:variable name="TITLE_FONT_SIZE" select="'24pt'"/>
	<xsl:variable name="SUBTITLE_FONT_SIZE" select="'20pt'"/>
	<xsl:variable name="HEADING1_FONT_SIZE" select="'18pt'"/>
	<xsl:variable name="HEADING2_FONT_SIZE" select="'16pt'"/>
	<xsl:variable name="HEADING3_FONT_SIZE" select="'14pt'"/>
	<xsl:variable name="HEADING4_FONT_SIZE" select="'12pt'"/>
	<xsl:variable name="DEFAULT_FONT_SIZE" select="'11pt'"/>
	<xsl:variable name="HEADER_FONT_SIZE" select="'10pt'"/>
	<xsl:variable name="LISTING_FONT_SIZE" select="'10pt'"/>
	<xsl:variable name="STD_INDENT" select="'25pt'"/>
	<xsl:variable name="TABLE_LINE_HEIGHT" select="'12pt'"/>
	<xsl:variable name="TABLE_BORDER_WIDTH" select="'0.5mm'"/>
	<xsl:variable name="CELL_BORDER_WIDTH" select="'0.15mm'"/>
	<xsl:variable name="TABLE_BORDER_STYLE" select="'solid'"/>
	<xsl:variable name="TABLE_BACKGROUND_COLOUR" select="'rgb(200,200,200)'"/>


<!-- Templates to call for headings -->

<xsl:template match="version" mode="firstPage">
	<xsl:param name="title" select="../title"/>
    <!-- header -->
    <xsl:call-template name="PageHeader">
    	<xsl:with-param name="headerText">
    		<xsl:call-template name="title" >
		       	<xsl:with-param name="date" select="@date"/>
		       	<xsl:with-param name="status" select="@status"/>
		       	<xsl:with-param name="title" select="$title"/>
        	</xsl:call-template>
    	</xsl:with-param>
    </xsl:call-template>

	<fo:flow flow-name="xsl-region-body">
		<xsl:if test="@logoURL">
			<xsl:variable name="logo" select="@logoURL"/>
		  	<fo:block space-after.optimum="10pt">
		  		<fo:external-graphic src="file:{$imageBaseDir}{$logo}"/>
		  	</fo:block>
		</xsl:if>
		<xsl:call-template name="heading1">
			<xsl:with-param name="sectionName" select="$title"/>
			<xsl:with-param name="pageBreak" select="0"/>
		</xsl:call-template>
		<xsl:apply-templates select="."/>
	</fo:flow>
</xsl:template>

<xsl:template match="version" mode="otherPages">
	<xsl:param name="title" select="../title"/>
    <!-- header -->
    <xsl:call-template name="PageHeader">
    	<xsl:with-param name="headerText">
    		<xsl:call-template name="title" >
		       	<xsl:with-param name="date" select="@date"/>
		       	<xsl:with-param name="status" select="@status"/>
		       	<xsl:with-param name="title" select="$title"/>
        	</xsl:call-template>
    	</xsl:with-param>
    </xsl:call-template>
</xsl:template>

	<xsl:template name="TITLE">
		<xsl:param name="title"/>
		<fo:block font-size="{$TITLE_FONT_SIZE}"
			font-family="sans-serif"
			font-weight="bold"
			line-height="{$TITLE_FONT_SIZE}"
			space-before.optimum="30pt"
			space-after.optimum="15pt"
			color="black"
			text-align="start"
			padding-top="3pt">
			<xsl:value-of select="$title"/>
		</fo:block>
	</xsl:template>

	<xsl:template name="SUBTITLE">
		<xsl:param name="title"/>
		<fo:block font-size="{$SUBTITLE_FONT_SIZE}"
			font-family="sans-serif"
			line-height="{$SUBTITLE_FONT_SIZE}"
			font-weight="bold"
			space-before.optimum="30pt"
			space-after.optimum="15pt"
			color="black"
			text-align="start"
			padding-top="3pt">
			<xsl:value-of select="$title"/>
		</fo:block>
	</xsl:template>

	<xsl:template name="heading1">
		<xsl:param name="sectionName"/>
		<xsl:param name="pageBreak" select="$pageBreakLevel &gt;= 1"/>
		<fo:block font-size="{$HEADING1_FONT_SIZE}"
			font-family="sans-serif"
			font-weight="bold"
			line-height="{$HEADING1_FONT_SIZE}"
			space-before.optimum="10pt"
			space-after.optimum="10pt"
			color="black"
			text-align="start"
			padding-top="3pt">
				<xsl:if test="$pageBreak">
					<xsl:attribute name="break-before">page</xsl:attribute>
				</xsl:if>
				<xsl:value-of select="$sectionName"/>
		</fo:block>
	</xsl:template>

	<!-- this will add an id since the section name is unique which will allow an outline to be created -->
	<xsl:template name="heading1SectionNameUnique">
		<xsl:param name="sectionName"/>
		<fo:block id="{$sectionName}"
			font-size="{$HEADING1_FONT_SIZE}"
			font-family="sans-serif"
			font-weight="bold"
			line-height="{$HEADING1_FONT_SIZE}"
			break-before="page"
			space-before.optimum="10pt"
			space-after.optimum="10pt"
			color="black"
			text-align="start"
			padding-top="3pt">
				<xsl:value-of select="$sectionName"/>
		</fo:block>
	</xsl:template>

	<xsl:template name="heading1WithSectionNumber">
		<xsl:param name="sectionName"/>
		<xsl:param name="sectionNumber"/>
		<fo:block id="{$sectionNumber}"
			font-size="{$HEADING1_FONT_SIZE}"
			font-family="sans-serif"
			font-weight="bold"
			line-height="{$HEADING1_FONT_SIZE}"
			break-before="page"
			space-before.optimum="10pt"
			space-after.optimum="10pt"
			color="black"
			text-align="start"
			padding-top="3pt">
				<xsl:value-of select="$sectionNumber"/><xsl:value-of select="$space"/><xsl:value-of select="$sectionName"/>
		</fo:block>
	</xsl:template>

	<xsl:template name="heading2">
		<xsl:param name="sectionName"/>
		<fo:block font-size="{$HEADING2_FONT_SIZE}"
			font-family="sans-serif"
			font-weight="bold"
			font-style="oblique"
			line-height="{$HEADING2_FONT_SIZE}"
			break-before="page"
			space-before.optimum="7pt"
			space-after.optimum="7pt"
			color="black"
			text-align="start"
			padding-top="3pt">
				<xsl:value-of select="$sectionName"/>
		</fo:block>
	</xsl:template>

	<xsl:template name="heading2WithSectionNumber">
		<xsl:param name="sectionName"/>
		<xsl:param name="sectionNumber"/>
		<fo:block id="{$sectionNumber}"
			font-size="{$HEADING2_FONT_SIZE}"
			font-family="sans-serif"
			font-weight="bold"
			font-style="oblique"
			break-before="page"
			line-height="{$HEADING2_FONT_SIZE}"
			space-before.optimum="7pt"
			space-after.optimum="7pt"
			color="black"
			text-align="start"
			padding-top="3pt">
				<xsl:value-of select="$sectionNumber"/><xsl:value-of select="$space"/><xsl:value-of select="$sectionName"/>
		</fo:block>
	</xsl:template>

	<xsl:template name="heading3">
		<xsl:param name="sectionName"/>
		<xsl:param name="pageBreak" select="$pageBreakLevel &gt;= 3"/>
		<fo:block font-size="{$HEADING3_FONT_SIZE}"
			font-family="sans-serif"
			font-weight="bold"
			line-height="{$HEADING3_FONT_SIZE}"
			space-before.optimum="5pt"
			space-after.optimum="5pt"
			color="black"
			text-align="start"
			padding-top="3pt">
				<xsl:if test="$pageBreak">
					<xsl:attribute name="break-before">page</xsl:attribute>
				</xsl:if>
				<xsl:value-of select="$sectionName"/>
		</fo:block>
	</xsl:template>

	<xsl:template name="heading3WithSectionNumber">
		<xsl:param name="sectionName"/>
		<xsl:param name="sectionNumber"/>
		<fo:block id="{$sectionNumber}"
			font-size="{$HEADING3_FONT_SIZE}"
			font-family="sans-serif"
			font-weight="bold"
			line-height="{$HEADING3_FONT_SIZE}"
			break-before="page"
			space-before.optimum="5pt"
			space-after.optimum="5pt"
			color="black"
			text-align="start"
			padding-top="3pt">
				<xsl:value-of select="$sectionNumber"/><xsl:value-of select="$space"/><xsl:value-of select="$sectionName"/>
		</fo:block>
	</xsl:template>

	<xsl:template name="heading4">
		<xsl:param name="sectionName"/>
		<fo:block font-size="{$HEADING4_FONT_SIZE}"
			font-family="sans-serif"
			font-weight="bold"
			line-height="{$HEADING4_FONT_SIZE}"
			space-before.optimum="3pt"
			space-after.optimum="3pt"
			color="black"
			text-align="start"
			padding-top="3pt">
				<xsl:value-of select="$sectionName"/>
		</fo:block>
	</xsl:template>

	<xsl:template name="heading4WithSectionNumber">
		<xsl:param name="sectionName"/>
		<xsl:param name="sectionNumber"/>
		<fo:block id="{$sectionNumber}"
			font-size="{$HEADING4_FONT_SIZE}"
			font-family="sans-serif"
			font-weight="bold"
			line-height="{$HEADING4_FONT_SIZE}"
			space-before.optimum="3pt"
			space-after.optimum="3pt"
			color="black"
			text-align="start"
			padding-top="3pt">
				<xsl:value-of select="$sectionNumber"/><xsl:value-of select="$space"/><xsl:value-of select="$sectionName"/>
		</fo:block>
	</xsl:template>

	<xsl:template name="DEFAULT">
		<xsl:param name="text"/>
		<fo:block font-size="{$DEFAULT_FONT_SIZE}"
			font-family="sans-serif"
			line-height="{$DEFAULT_FONT_SIZE}"
			space-before.optimum="1pt"
			space-after.optimum="1pt"
			color="black"
			text-align="start"
			padding-top="3pt">
			<xsl:value-of select="$text"/>
		</fo:block>
	</xsl:template>

	<xsl:template name="ListItem">
		<xsl:param name="text"/>
		<fo:block font-size="{$DEFAULT_FONT_SIZE}"
			font-family="sans-serif"
			line-height="{$DEFAULT_FONT_SIZE}"
			color="black"
			text-align="start">
			<xsl:value-of select="$text"/>
		</fo:block>
	</xsl:template>

	<xsl:template match="bullets|itemizedlist">
		<fo:list-block space-before.optimum="5pt" space-after.optimum="5pt">
		<xsl:apply-templates/>
		</fo:list-block>
	</xsl:template>

	<xsl:template match="bullet|listitem">
		<fo:list-item>
		<fo:list-item-label end-indent="label-end()">
			<fo:block>
				<!--<fo:inline font-family="Symbol">&#x2022;</fo:inline> -->
				<fo:inline>&#x2022;</fo:inline>
			</fo:block>
		</fo:list-item-label>
		<fo:list-item-body start-indent="body-start()">
			<fo:block>
				<xsl:apply-templates select="node()"/>
			</fo:block>
		</fo:list-item-body>
		</fo:list-item>
	</xsl:template>

<!--
	<xsl:template match="link">
			<fo:basic-link internal-destination="{@linkend}">
				<xsl:value-of select="."/>
			</fo:basic-link>
	</xsl:template>
-->

	<xsl:template match="link">
		<!-- <fo:block> -->
		<xsl:variable name="link" select="@linkend"/>
		<xsl:variable name="linkfile" select="substring-before($link, 'html')"/>
		<xsl:choose>
			<xsl:when test="$linkfile = $filename">
				<xsl:variable name="linkend" 
					select="substring-after($link,'html')"/>
				<fo:basic-link internal-destination="{normalize-space($linkend)}">
					<xsl:value-of select="."/>
				</fo:basic-link>
			</xsl:when>
			<xsl:otherwise>
				<fo:basic-link external-destination="{$baseurl}/html/{normalize-space($link)}">
					<xsl:value-of select="."/>
				</fo:basic-link>
			</xsl:otherwise>
		</xsl:choose>
		<!-- </fo:block> -->
	</xsl:template>

	<!-- do nothing for section in default mode -->
	<xsl:template match="section"></xsl:template>

	<xsl:template match="section" mode="main">
		<xsl:param name="level"/>
		<xsl:param name="sectionNumber"/>
		<!-- <xsl:variable name="name" select="@name"/> -->
		<xsl:variable name="name" select="title"/>
		<xsl:choose>
			<xsl:when test="$level=1">
				<xsl:call-template name="heading1WithSectionNumber">
					<xsl:with-param name="sectionName" select="$name"/>
					<xsl:with-param name="sectionNumber" select="$sectionNumber"/>
				</xsl:call-template>
			</xsl:when>
			<xsl:when test="$level=2">
				<xsl:call-template name="heading2WithSectionNumber">
					<xsl:with-param name="sectionName" select="$name"/>
					<xsl:with-param name="sectionNumber" select="$sectionNumber"/>
				</xsl:call-template>
			</xsl:when>
			<xsl:when test="$level=3">
				<xsl:call-template name="heading3WithSectionNumber">
					<xsl:with-param name="sectionName" select="$name"/>
					<xsl:with-param name="sectionNumber" select="$sectionNumber"/>
				</xsl:call-template>
			</xsl:when>
			<xsl:otherwise>
				<xsl:call-template name="heading4WithSectionNumber">
					<xsl:with-param name="sectionName" select="$name"/>
					<xsl:with-param name="sectionNumber" select="$sectionNumber"/>
				</xsl:call-template>
			</xsl:otherwise>
		</xsl:choose>
		<!--
		<xsl:if test="@id">
			<fo:block id="{@id}"><xsl:apply-templates/></fo:block>
		</xsl:if>
		<xsl:if test="not(@id)">
			<xsl:apply-templates/>
		</xsl:if>
		-->
		<xsl:apply-templates/>

		<fo:block>
			<xsl:if test="@id">
				<xsl:attribute name="id"><xsl:value-of select="@id"/></xsl:attribute>
			</xsl:if>
			
			<xsl:for-each select="section">
				<xsl:apply-templates select="." mode="main">
					<xsl:with-param name="level" select="number($level)+1"/>
					<xsl:with-param name="sectionNumber" select="concat($sectionNumber,'.',position())"/>
				</xsl:apply-templates>
			</xsl:for-each>
		</fo:block>

	</xsl:template>

	<xsl:template match="section" mode="outline">
		<xsl:param name="sectionNumber"/>
		<xsl:param name="sectionName"/>
		<fox:outline internal-destination="{$sectionNumber}">
			<fox:label><xsl:value-of select="$sectionName"/></fox:label>

			<xsl:for-each select="section">
				<xsl:variable name="name" select="title"/>
				<xsl:apply-templates select="." mode="outline">
					<xsl:with-param name="sectionName" select="$name"/>
					<xsl:with-param name="sectionNumber" select="concat($sectionNumber,'.',position())"/>
				</xsl:apply-templates>
			</xsl:for-each>

		</fox:outline>
	</xsl:template>


	<xsl:template match="graphic">
	  <fo:block
			space-before.optimum="30pt"
			space-after.optimum="15pt">
	    <xsl:variable name="svgfile" select="concat($svgDir,@fileref)"/>
	    <xsl:variable name="len" select="string-length(@fileref)-6"/>
	    <!-- chop svg from front and back -->
	    <xsl:variable name="choppedfile" select="substring(@fileref,4,$len)"/>
	    <xsl:variable name="jpgfile" select="concat('jpg',$choppedfile,'jpg')"/>
	    <fo:block></fo:block>
	    <!--
	    <fo:external-graphic src="file:{$jpgDir}{$jpgfile}"/>
	    -->
	    <fo:external-graphic src="file:{$svgDir}{@fileref}"/>
	  </fo:block>
	</xsl:template>

	<xsl:template match="diagram">
	  <fo:block>
	    <fo:external-graphic src="file:{$imageBaseDir}{@imageSource}"/>
	  </fo:block>
	</xsl:template>

	<xsl:template name="image">
		<xsl:param name="imageSource"/>
	  <fo:block>
	    <fo:external-graphic src="file:{$imageBaseDir}{$imageSource}"/>
	  </fo:block>
	</xsl:template>

	<!-- Table of Contents Templates -->
	<xsl:template match="section" mode="toc">
		<xsl:param name="level"/>
		<xsl:param name="sectionNumber"/>
		<xsl:variable name="name" select="title"/>
		<xsl:choose>
			<xsl:when test="$level=1">
				<xsl:call-template name="tocHeading1">
					<xsl:with-param name="sectionName" select="$name"/>
					<xsl:with-param name="sectionNumber" select="$sectionNumber"/>
				</xsl:call-template>
			</xsl:when>
			<xsl:when test="$level=2">
				<xsl:call-template name="tocHeading2">
					<xsl:with-param name="sectionName" select="$name"/>
					<xsl:with-param name="sectionNumber" select="$sectionNumber"/>
				</xsl:call-template>
			</xsl:when>
			<xsl:when test="$level=3">
				<xsl:call-template name="tocHeading3">
					<xsl:with-param name="sectionName" select="$name"/>
					<xsl:with-param name="sectionNumber" select="$sectionNumber"/>
				</xsl:call-template>
			</xsl:when>
			<xsl:otherwise>
				<xsl:call-template name="tocHeading4">
					<xsl:with-param name="sectionName" select="$name"/>
					<xsl:with-param name="sectionNumber" select="$sectionNumber"/>
				</xsl:call-template>
			</xsl:otherwise>
		</xsl:choose>

		<xsl:for-each select="section">
			<xsl:apply-templates select="." mode="toc">
				<xsl:with-param name="level" select="number($level)+1"/>
				<xsl:with-param name="sectionNumber" select="concat($sectionNumber,'.',position())"/>
			</xsl:apply-templates>
		</xsl:for-each>

	</xsl:template>

	<xsl:template match="b" mode="paragraph">
		<fo:inline font-weight="bold">
			<xsl:apply-templates/>
		</fo:inline>
	</xsl:template>


	<xsl:template match="table">
		<fo:table border-width="0.5mm" border-style="solid">
			<xsl:apply-templates select="tc" mode="table-head"/>
			<fo:table-body>
				<xsl:apply-templates/>
			</fo:table-body>
		</fo:table>
	</xsl:template>

	<xsl:template match="tc" mode="table-head">
		<fo:table-column>
			<xsl:copy-of select="@*"/>
		</fo:table-column>
	</xsl:template>

	<xsl:template match="tc">
	</xsl:template>

	<xsl:template match="tr">
		<fo:table-row line-height="{$TABLE_LINE_HEIGHT}">
			<xsl:apply-templates/>
		</fo:table-row>
	</xsl:template>

	<xsl:template match="td">
		<fo:table-cell border-width="{$CELL_BORDER_WIDTH}" border-style="{$TABLE_BORDER_STYLE}" background-color="{$TABLE_BACKGROUND_COLOUR}">
			<fo:block>
				<xsl:apply-templates/>
			</fo:block>
		</fo:table-cell>
	</xsl:template>

	<xsl:template name="tocHeading1">
		<xsl:param name="sectionName"/>
		<xsl:param name="sectionNumber"/>

		<fo:table-row line-height="{$DEFAULT_FONT_SIZE}">
			<fo:table-cell><fo:block text-align="start">
				<xsl:value-of select="$sectionNumber"/>
			</fo:block></fo:table-cell>
			<fo:table-cell><fo:block text-align="start">
				<fo:basic-link internal-reference="{$sectionNumber}">
					<xsl:value-of select="$sectionName"/>
				</fo:basic-link>
				<!-- <fo:leader leader-pattern="dots" leader-length.maximum="100%" leader-pattern-width="8pt" leader-alignment="reference-area"/> -->
			</fo:block></fo:table-cell>
			<fo:table-cell><fo:block text-align="start">
				<fo:page-number-citation ref-id="{$sectionNumber}"/>
			</fo:block></fo:table-cell>
		</fo:table-row>
	</xsl:template>

	<xsl:template name="tocHeading2">
		<xsl:param name="sectionName"/>
		<xsl:param name="sectionNumber"/>
		<fo:table-row line-height="{$DEFAULT_FONT_SIZE}">
			<fo:table-cell><fo:block text-align="start" font-size="from-parent(font-size) - 1pt"
				start-indent="5pt">
				<xsl:value-of select="$sectionNumber"/>
			</fo:block></fo:table-cell>
			<fo:table-cell><fo:block text-align="start" font-size="from-parent(font-size) - 1pt"
				 start-indent="5pt">
				<xsl:value-of select="$sectionName"/>
			</fo:block></fo:table-cell>
			<fo:table-cell><fo:block text-align="start" font-size="from-parent(font-size) - 1pt">
				<fo:page-number-citation ref-id="{$sectionNumber}"/>
			</fo:block></fo:table-cell>
		</fo:table-row>
	</xsl:template>

	<xsl:template name="tocHeading3">
		<xsl:param name="sectionName"/>
		<xsl:param name="sectionNumber"/>
		<fo:table-row line-height="{$DEFAULT_FONT_SIZE}">
			<fo:table-cell><fo:block text-align="start" font-size="from-parent(font-size) - 2pt"
				start-indent="10pt">
				<xsl:value-of select="$sectionNumber"/>
			</fo:block></fo:table-cell>
			<fo:table-cell><fo:block text-align="start" font-size="from-parent(font-size) - 2pt"
					 start-indent="10pt">
				<xsl:value-of select="$sectionName"/>
			</fo:block></fo:table-cell>
			<fo:table-cell><fo:block text-align="start" font-size="from-parent(font-size) - 2pt">
				<fo:page-number-citation ref-id="{$sectionNumber}"/>
			</fo:block></fo:table-cell>
		</fo:table-row>
	</xsl:template>

	<xsl:template name="tocHeading4">
		<xsl:param name="sectionName"/>
		<xsl:param name="sectionNumber"/>
		<fo:table-row line-height="{$DEFAULT_FONT_SIZE}">
			<fo:table-cell><fo:block text-align="start" font-size="from-parent(font-size) - 3pt"
				start-indent="5pt">
				<xsl:value-of select="$sectionNumber"/>
			</fo:block></fo:table-cell>
			<fo:table-cell><fo:block text-align="start" font-size="from-parent(font-size) - 3pt"
					 start-indent="15pt">
				<xsl:value-of select="$sectionName"/>
			</fo:block></fo:table-cell>
			<fo:table-cell><fo:block text-align="start" font-size="from-parent(font-size) - 3pt">
				<fo:page-number-citation ref-id="{$sectionNumber}"/>
			</fo:block></fo:table-cell>
		</fo:table-row>
	</xsl:template>

	<xsl:template match="paragraph|para">
		<xsl:if test="node()">
			<fo:block>
				<xsl:comment> match para </xsl:comment>
				<xsl:apply-templates select="." mode="paragraph"/>
			</fo:block>
		</xsl:if>
	</xsl:template>

	<xsl:template match="text()">
		<xsl:value-of select="."/>
	</xsl:template>

	<xsl:template match="node()" mode="paragraph">
		<!-- <xsl:apply-templates select="node()" /> -->
		<xsl:value-of select="." />
	</xsl:template>

	<xsl:template match="paragraph|para" mode="paragraph">
		<fo:block font-size="{$DEFAULT_FONT_SIZE}"
			font-family="sans-serif"
			line-height="{$DEFAULT_FONT_SIZE}"
			space-before.optimum="1pt"
			space-after.optimum="1pt"
			color="black"
			text-align="start"
			padding-top="3pt">
			<xsl:comment> mode = paragraph </xsl:comment>
			<xsl:apply-templates mode="paragraph" />
		</fo:block>
	</xsl:template>
	
	<xsl:template match="programlisting">
		<fo:block font-size="{$LISTING_FONT_SIZE}"
			font-family="monospace"
			line-height="{$LISTING_FONT_SIZE}"
			space-before.optimum="1em"
			space-before.minimum="0.8em"
			space-before.maximum="1.2em"
			space-after.optimum="1em"
			color="black"
			text-align="start"
			white-space-collapse="false"
			wrap-option="no-wrap"
			padding-top="3pt">
			<!-- linefeed-treatment="preserve"  [not implemented by FOP] -->
			<xsl:value-of select="."/>
		</fo:block>
	</xsl:template>
	
	<xsl:template match="title">
	</xsl:template>

<!-- HEADERS AND FOOTERS -->
	<xsl:template name="PageHeader">
		<xsl:param name="headerText"/>
	    <fo:static-content flow-name="xsl-region-before">
	      <fo:block text-align="end"
	            font-size="{$HEADER_FONT_SIZE}"
	            font-family="serif"
	            line-height="{$HEADER_FONT_SIZE}" >
	            <xsl:value-of select="$headerText"/>
	      </fo:block>
	    </fo:static-content>
	</xsl:template>

	<xsl:template name="PageFooter">
	    <fo:static-content flow-name="xsl-region-after">
	      <fo:block text-align="center"
	            font-size="{$HEADER_FONT_SIZE}"
	            font-family="serif"
	            line-height="{$HEADER_FONT_SIZE}" >
	        - p. <fo:page-number/> -
	      </fo:block>
	    </fo:static-content>
	</xsl:template>


<xsl:template match="disclaimer">
		<fo:block margin-top="10cm">
		<xsl:apply-templates/>
		</fo:block>
</xsl:template>

<xsl:template match="license">
		<xsl:apply-templates/>
		<xsl:if test="@uri and @url">
			<fo:block>
			A copy of this license is available at <xsl:value-of select="@uri"/>
			</fo:block>
		</xsl:if>
</xsl:template>


<xsl:template match="/chapter/title">
		<xsl:param name="date"/>
		<xsl:param name="status"/>
		<xsl:call-template name="TITLE">
			<xsl:with-param name="title" select="."/>
		</xsl:call-template>
		<xsl:if test="$date and $status">
			<xsl:call-template name="SUBTITLE">
				<xsl:with-param name="title">
		   			<xsl:choose>
						<xsl:when test="$status='wip'">Work In Progress </xsl:when>
						<xsl:when test="$status='wd'">Working Draft </xsl:when>
						<xsl:when test="$status='lcwd'">Last Call Working Draft </xsl:when>
						<xsl:when test="$status='tr'">Trial Recommendation </xsl:when>
						<xsl:when test="$status='rec'">Recommendation </xsl:when>
					</xsl:choose>
					<xsl:value-of select="$date"/>
				</xsl:with-param>
			</xsl:call-template>
		</xsl:if>
</xsl:template>

<xsl:template name="title" mode="header">
		<xsl:param name="date"/>
		<xsl:param name="status"/>
		<xsl:param name="title"/>
			<xsl:value-of select="$title"/>
			<xsl:if test="$date and $status">
				<xsl:choose>
					<xsl:when test="$status='wip'">Work In Progress </xsl:when>
					<xsl:when test="$status='wd'">Working Draft </xsl:when>
					<xsl:when test="$status='lcwd'">Last Call Working Draft </xsl:when>
					<xsl:when test="$status='tr'">Trial Recommendation </xsl:when>
					<xsl:when test="$status='rec'">Recommendation </xsl:when>
				</xsl:choose>
				<xsl:value-of select="$date"/>
			</xsl:if>
</xsl:template>

<xsl:template match="version">

	<xsl:apply-templates select="title">
		<xsl:with-param name="date" select="@date"/>
		<xsl:with-param name="status" select="@status"/>
	</xsl:apply-templates>

	<xsl:if test="subtitle">
		<xsl:call-template name="SUBTITLE">
			<xsl:with-param name="title" select="subtitle"/>
		</xsl:call-template>
	</xsl:if>

	<xsl:call-template name="heading2">
		<xsl:with-param name="sectionName">

			Version: <xsl:value-of select="@number"/>
			<xsl:if test="not(@status)">
				<xsl:value-of select="@date"/>
			</xsl:if>

		</xsl:with-param>
	</xsl:call-template>


	<xsl:call-template name="heading3">
		<xsl:with-param name="sectionName" select="'This Version:'"/>
		<xsl:with-param name="pageBreak" select="0"/>
	</xsl:call-template>

	<fo:block start-indent="{$STD_INDENT}">
		<xsl:call-template name="DEFAULT">
			<xsl:with-param name="text" select="@uri"/>
		</xsl:call-template>
	</fo:block>

	<xsl:call-template name="heading3">
		<xsl:with-param name="sectionName" select="'Latest Version:'"/>
		<xsl:with-param name="pageBreak" select="0"/>
	</xsl:call-template>

	<fo:block start-indent="{$STD_INDENT}">
		<xsl:call-template name="DEFAULT">
			<xsl:with-param name="text" select="latestVersion/@uri"/>
		</xsl:call-template>
	</fo:block>

	<xsl:call-template name="heading3">
		<xsl:with-param name="sectionName" select="'Previous Version:'"/>
		<xsl:with-param name="pageBreak" select="0"/>
	</xsl:call-template>

	<fo:block start-indent="{$STD_INDENT}">
		<xsl:call-template name="DEFAULT">
			<xsl:with-param name="text" select="previousVersion/@uri"/>
		</xsl:call-template>
	</fo:block>

	<xsl:call-template name="heading3">
		<xsl:with-param name="sectionName" select="'Errata For This Version:'"/>
		<xsl:with-param name="pageBreak" select="0"/>
	</xsl:call-template>

	<fo:block start-indent="{$STD_INDENT}">
		<xsl:call-template name="DEFAULT">
			<xsl:with-param name="text" select="errataForThisVersion/@uri"/>
		</xsl:call-template>
	</fo:block>
	<xsl:call-template name="heading3">
		<xsl:with-param name="sectionName" select="'Document built'"/>
		<xsl:with-param name="pageBreak" select="0"/>
	</xsl:call-template>
	<fo:block start-indent="{$STD_INDENT}">
		<xsl:value-of select="concat($builddate, ' ', $buildtime)"/>
	</fo:block>
</xsl:template>

</xsl:stylesheet>
