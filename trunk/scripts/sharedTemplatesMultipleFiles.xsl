<?xml version="1.0" ?>

<!-- Author: Steven Lord -->
<!--Modified by Marc Gratacos (ISDA)-->
<xsl:transform version="1.0" xmlns:xsl="http://www.w3.org/1999/XSL/Transform"
        xmlns="http://www.w3.org/1999/xhtml" xmlns:saxon="http://icl.com/saxon" exclude-result-prefixes="saxon">
        <!-- Some global variables -->
        <xsl:output method="xml" indent="yes" encoding="UTF-8"
                doctype-system="http://www.w3.org/TR/xhtml11/DTD/xhtml11.dtd" doctype-public="-//W3C//DTD XHTML 1.1//EN"/>
        <xsl:variable name="startLevel" select="'1'"/>
        <xsl:variable name="space" select="' '"/>
        <xsl:template match="bullets">
                <ul class="bulleted">
                        <xsl:apply-templates/>
                </ul>
        </xsl:template>
        <xsl:template match="bullet">
                <li>
                        <xsl:apply-templates/>
                </li>
        </xsl:template>
        <xsl:template match="link">
                <xsl:if test="@url and @uri">
                        <xsl:value-of select="."/>(<a href="{@url}">
                                <xsl:value-of select="@uri"/>
                        </a>) </xsl:if>
                <xsl:if test="@url and not(@uri)">
                        <a class="web" href="{@url}">
                                <xsl:value-of select="."/>
                        </a>
                </xsl:if>
                <xsl:if test="@href">
                        <a class="web" href="{@href}">
                                <xsl:value-of select="."/>
                        </a>
                </xsl:if>
        </xsl:template>
        <xsl:template match="section">
                <!-- do nothing -->
        </xsl:template>
        <xsl:template match="version">
                <xsl:param name="builddate"/>
                <xsl:param name="buildtime"/>
                <xsl:apply-templates select="title">
                        <xsl:with-param name="date" select="@date"/>
                        <xsl:with-param name="status" select="@status"/>
                </xsl:apply-templates>
                <xsl:apply-templates select="subtitle"/>
                <h2 class="abstractHeader">Version: <xsl:value-of select="@number"/>
                </h2>
                <xsl:if test="not(@status)">
                        <h2 class="abstractHeader">
                                <i>
                                        <xsl:value-of select="@date"/>
                                </i>
                        </h2>
                </xsl:if>
                <h4>This version: <i>
                                <xsl:value-of select="@uri"/>
                        </i>
                </h4>
                <xsl:apply-templates select="latestVersion"/>
                <xsl:apply-templates select="previousVersion"/>
                <xsl:apply-templates select="editor"/>
                <xsl:apply-templates select="errataForThisVersion"/>
                <p>Document built: <xsl:value-of select="concat($builddate, ' ', $buildtime)"/>
                </p>
                <p/>
                <xsl:apply-templates select="license"/>
                <p>
                        <br/>
                        <br/>
                        <br/>
                </p>
                <xsl:apply-templates select="disclaimer/paragraph"/>
                <p>
                        <br/>
                        <br/>
                </p>
        </xsl:template>
        <xsl:template match="license">
                <xsl:apply-templates/>
                <xsl:if test="@uri and @url">
                        <p> A copy of this license is available at <a href="{@url}">
                                        <xsl:value-of select="@uri"/>
                                </a>
                        </p>
                </xsl:if>
        </xsl:template>
        <xsl:template match="previousVersion">
                <h4>Previous version: <xsl:if test="@url">
                                <a href="{@url}">
                                        <i>
                                                <xsl:value-of select="@uri"/>
                                        </i>
                                </a>
                        </xsl:if>
                        <xsl:if test="not(@url)">
                                <i>
                                        <xsl:value-of select="@uri"/>
                                </i>
                        </xsl:if>
                </h4>
        </xsl:template>
        <xsl:template match="latestVersion">
                <h4>Latest version: <xsl:if test="@url">
                                <a href="{@url}">
                                        <i>
                                                <xsl:value-of select="@uri"/>
                                        </i>
                                </a>
                        </xsl:if>
                        <xsl:if test="not(@url)">
                                <i>
                                        <xsl:value-of select="@uri"/>
                                </i>
                        </xsl:if>
                </h4>
        </xsl:template>
        <xsl:template match="errataForThisVersion">
                <h4>Errata for this version: <xsl:if test="@url">
                                <a href="{@url}">
                                        <i>
                                                <xsl:value-of select="@uri"/>
                                        </i>
                                </a>
                        </xsl:if>
                        <xsl:if test="not(@url)">
                                <i>
                                        <xsl:value-of select="@uri"/>
                                </i>
                        </xsl:if>
                </h4>
        </xsl:template>
        <xsl:template match="title">
                <xsl:param name="date"/>
                <xsl:param name="status"/>
                <h1>
                        <xsl:value-of select="."/>
                        <xsl:if test="$date and $status">
                                <xsl:choose>
                                        <xsl:when test="$status='wip'"> Work In Progress </xsl:when>
                                        <xsl:when test="$status='wd'"> Working Draft </xsl:when>
                                        <xsl:when test="$status='lcwd'"> Last Call Working Draft </xsl:when>
                                        <xsl:when test="$status='tr'"> Trial Recommendation </xsl:when>
                                        <xsl:when test="$status='rec'"> Recommendation </xsl:when>
                                </xsl:choose>
                                <xsl:value-of select="$date"/>
                        </xsl:if>
                </h1>
        </xsl:template>
        <xsl:template match="subtitle">
                <h2>
                        <xsl:value-of select="."/>
                </h2>
        </xsl:template>
        <xsl:template match="paragraph">
                <p>
                        <xsl:apply-templates select="node()"/>
                </p>
        </xsl:template>
        <xsl:template match="table">
                <table>
                        <xsl:attribute name="class">table</xsl:attribute>
                        <xsl:apply-templates/>
                </table>
        </xsl:template>
        <xsl:template match="tc"/>
        <xsl:template match="tr">
                <tr>
                        <xsl:apply-templates/>
                </tr>
        </xsl:template>
        <xsl:template match="td">
                <td>
                        <xsl:apply-templates/>
                </td>
        </xsl:template>
        <xsl:template match="b|B">
                <b>
                        <xsl:value-of select="."/>
                </b>
        </xsl:template>
        <xsl:template match="programlisting">
                <pre>
                        <xsl:copy-of select="node()"/>
                </pre>
        </xsl:template>
        <xsl:template match="i|I">
                <i>
                        <xsl:value-of select="."/>
                </i>
        </xsl:template>
        <xsl:template match="text">
                <xsl:value-of select="."/>
        </xsl:template>
        <xsl:template match="editor">
                <h4>
                        <b>Document Editor: </b>
                        <xsl:value-of select="."/>
                        <xsl:if test="@email">
                                <I>(<a href="mailto:{@email}">
                                                <xsl:value-of select="@email"/>
                                        </a>)</I>
                        </xsl:if>
                </h4>
        </xsl:template>
        <xsl:template match="section" mode="main">
                <xsl:param name="level"/>
                <xsl:param name="sectionName"/>
                <xsl:param name="sectionNumber"/>
                <xsl:param name="pos" select="1"/>
                <div>
                        <xsl:choose>
                                <xsl:when test="$level=1">
                                        <xsl:call-template name="heading1">
                                                <xsl:with-param name="name" select="@name"/>
                                                <xsl:with-param name="sectionName" select="$sectionName"/>
                                                <xsl:with-param name="sectionNumber" select="$sectionNumber"/>
                                        </xsl:call-template>
                                </xsl:when>
                                <xsl:when test="$level=2">
                                        <xsl:call-template name="heading2">
                                                <xsl:with-param name="name" select="@name"/>
                                                <xsl:with-param name="sectionName" select="$sectionName"/>
                                                <xsl:with-param name="pos" select="$pos"/>
                                                <xsl:with-param name="sectionNumber" select="$sectionNumber"/>
                                        </xsl:call-template>
                                </xsl:when>
                                <xsl:when test="$level=3">
                                        <xsl:call-template name="heading3">
                                                <xsl:with-param name="name" select="@name"/>
                                                <xsl:with-param name="sectionName" select="$sectionName"/>
                                                <xsl:with-param name="sectionNumber" select="$sectionNumber"/>
                                        </xsl:call-template>
                                </xsl:when>
                                <xsl:otherwise>
                                        <xsl:call-template name="heading4">
                                                <xsl:with-param name="name" select="@name"/>
                                                <xsl:with-param name="sectionName" select="$sectionName"/>
                                                <xsl:with-param name="sectionNumber" select="$sectionNumber"/>
                                        </xsl:call-template>
                                </xsl:otherwise>
                        </xsl:choose>
                        <xsl:apply-templates/>
                        <xsl:for-each select="section">
				<xsl:apply-templates select="." mode="main">
					<xsl:with-param name="level" select="number($level)+1"/>
					<xsl:with-param name="pos" select="position()"/>
					<xsl:with-param name="sectionNumber" select="$sectionNumber"/>
						<xsl:with-param name="sectionName" select="concat($sectionNumber,'.',substring-after(concat($sectionName,'.',position()),'.'))"/>
				</xsl:apply-templates>
                        </xsl:for-each>
                </div>
        </xsl:template>
        <xsl:template name="heading1">
                <xsl:param name="name"/>
                <xsl:param name="sectionName"/>
                <xsl:param name="sectionNumber"/>
                <div>
                        <h2>
                                <a id="s{$sectionNumber}">
                                        <xsl:value-of select="$sectionNumber"/>
                                        <xsl:value-of select="$space"/>
                                        <xsl:value-of select="$name"/>
                                </a>
                        </h2>
                </div>
        </xsl:template>
        <xsl:template name="heading2">
                <xsl:param name="name"/>
                <xsl:param name="sectionName"/>
                <xsl:param name="pos"/>
                <xsl:choose>
                        <xsl:when test="$pos &gt; 1">
                                <div>
                                        <h3>
                                                <a id="s{$sectionName}">
                                                  <xsl:value-of select="$sectionName"/>
                                                  <xsl:value-of select="$space"/>
                                                  <xsl:value-of select="$name"/>
                                                </a>
                                        </h3>
                                </div>
                        </xsl:when>
                        <xsl:otherwise>
                                <h3>
                                        <a id="s{$sectionName}">
                                                <xsl:value-of select="$sectionName"/>
                                                <xsl:value-of select="$space"/>
                                                <xsl:value-of select="$name"/>
                                        </a>
                                </h3>
                        </xsl:otherwise>
                </xsl:choose>
        </xsl:template>
        <xsl:template name="heading3">
                <xsl:param name="name"/>
                <xsl:param name="sectionName"/>
                <xsl:param name="sectionNumber"/>                	
			<h4>
				<a id="s{$sectionName}">
					<xsl:value-of select="$sectionName"/>
					<xsl:value-of select="$space"/>
					<xsl:value-of select="$name"/>
				</a>
			</h4>
        </xsl:template>
        <xsl:template name="heading4">
                <xsl:param name="name"/>
                <xsl:param name="sectionName"/>
                <h5>
                        <a id="s{$sectionName}">
                                <xsl:value-of select="$sectionName"/>
                                <xsl:value-of select="$space"/>
                                <xsl:value-of select="$name"/>
                        </a>
                </h5>
        </xsl:template>
        <xsl:template match="object">
                <xsl:copy-of select="."/>
        </xsl:template>
        <xsl:template match="diagram">
                <xsl:choose>
                        <xsl:when test="contains(@imageSource,'.svg')">
                                <object type="image/svg+xml" data="{@imageSource}">
                                        <xsl:copy-of select="@width|@height"/>
                                </object>
                        </xsl:when>
                        <xsl:otherwise>
                                <a href="{@imageSource}">
                                        <img src="{@imageSource}" alt="{@imageSource}" class="image">
                                                <xsl:copy-of select="@width|@height"/>
                                        </img>
                                        
                                        <!-- Code for showing thumbnails instead of the whole image
                                        <img src="thumb/{@imageSource}" alt="thumb/{@imageSource}" class="image"/>
                                        -->
                                </a>
                        </xsl:otherwise>
                </xsl:choose>
        </xsl:template>
        <!-- Table of Contents Templates -->
        <xsl:template match="section" mode="toc">
                <xsl:param name="level"/>
                <xsl:param name="sectionName"/>
                <xsl:choose>
                        <xsl:when test="$level=1">
                                <xsl:call-template name="tocHeading1">
                                        <xsl:with-param name="name" select="@name"/>
                                        <xsl:with-param name="sectionName" select="$sectionName"/>
                                </xsl:call-template>
                        </xsl:when>
                        <xsl:when test="$level=2">
                                <xsl:call-template name="tocHeading2">
                                        <xsl:with-param name="name" select="@name"/>
                                        <xsl:with-param name="sectionName" select="$sectionName"/>
                                </xsl:call-template>
                        </xsl:when>
                        <xsl:when test="$level=3">
                                <xsl:call-template name="tocHeading3">
                                        <xsl:with-param name="name" select="@name"/>
                                        <xsl:with-param name="sectionName" select="$sectionName"/>
                                </xsl:call-template>
                        </xsl:when>
                        <xsl:otherwise>
                                <xsl:call-template name="tocHeading4">
                                        <xsl:with-param name="name" select="@name"/>
                                        <xsl:with-param name="sectionName" select="$sectionName"/>
                                </xsl:call-template>
                        </xsl:otherwise>
                </xsl:choose>
                <xsl:for-each select="section">
                        <xsl:apply-templates select="." mode="toc">
                                <xsl:with-param name="level" select="number($level)+1"/>
                                <xsl:with-param name="sectionName" select="concat($sectionName,'.',position())"/>
                        </xsl:apply-templates>
                </xsl:for-each>
        </xsl:template>
        <xsl:template name="tocHeading1">
                <xsl:param name="name"/>
                <xsl:param name="sectionName"/>
                <xsl:text disable-output-escaping="yes"><![CDATA[&nbsp;&nbsp;&nbsp;&nbsp;]]></xsl:text>
                <b>
                        <xsl:value-of select="$sectionName"/>
                        <xsl:value-of select="$space"/>
                        <a href="#s{$sectionName}">
                                <xsl:value-of select="$name"/>
                        </a>
                </b>
                <br/>
        </xsl:template>
        <xsl:template name="tocHeading2">
                <xsl:param name="name"/>
                <xsl:param name="sectionName"/>
                <xsl:text disable-output-escaping="yes"><![CDATA[&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;]]></xsl:text>
                <b>
                        <xsl:value-of select="$sectionName"/>
                        <xsl:value-of select="$space"/>
                        <a href="#s{$sectionName}">
                                <xsl:value-of select="$name"/>
                        </a>
                </b>
                <br/>
        </xsl:template>
        <xsl:template name="tocHeading3">
                <xsl:param name="name"/>
                <xsl:param name="sectionName"/>
                <xsl:text disable-output-escaping="yes"><![CDATA[&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;
    &nbsp;&nbsp;&nbsp;&nbsp;]]></xsl:text>
                <b>
                        <xsl:value-of select="$sectionName"/>
                        <xsl:value-of select="$space"/>
                        <a href="#s{$sectionName}">
                                <xsl:value-of select="$name"/>
                        </a>
                </b>
                <br/>
        </xsl:template>
        <xsl:template name="tocHeading4">
                <xsl:param name="name"/>
                <xsl:param name="sectionName"/>
                <xsl:text disable-output-escaping="yes"><![CDATA[&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;
    &nbsp;&nbsp;&nbsp;&nbsp;]]></xsl:text>
                <b>
                        <xsl:value-of select="$sectionName"/>
                        <xsl:value-of select="$space"/>
                        <a href="#s{$sectionName}">
                                <xsl:value-of select="$name"/>
                        </a>
                </b>
                <br/>
        </xsl:template>
</xsl:transform>
