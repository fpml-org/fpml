<?xml version="1.0" encoding="UTF-8"?>

<!--Script to add the version information to the schema and to example files, and translate for view-specific overrides -->
<xsl:stylesheet version="1.0" 
	xmlns:xsl="http://www.w3.org/1999/XSL/Transform" 
	xmlns:common="http://exslt.org/common" 
	xmlns:xsi="http://www.w3.org/2001/XMLSchema-instance" 
	xmlns:xsd="http://www.w3.org/2001/XMLSchema" 
	xmlns:view="http://www.fpml.org/views" 
	xmlns:ecore="http://www.eclipse.org/emf/2002/Ecore"
	exclude-result-prefixes="common xsd xsi view"
	>

	<xsl:param name="version" select="'4-2'"/>
	<xsl:param name="view" select="'confirmation'"/>
	<xsl:param name="bump.level" select="0"/>
	<xsl:param name="current.date" select="'Fri 05/20/2011'"/>
	<xsl:param name ="current.year" select="substring($current.date,11)"/>

	<xsl:variable name="prefix">
		<xsl:if test="$bump.level &gt; 0">../</xsl:if>
	</xsl:variable>
	<!-- BAL 2009-07-06 added for defaulting reporting view to optional-->
	<xsl:variable name="all.optional" select="$view = 'reporting' or $view = 'transparency' or $view='recordkeeping' or $view='pretrade' "/>
	<!-- BAL 2009-07-06 end addition -->
	<xsl:param name="target.ns" select="'http://www.fpml.org/FpML-5/master'"/>
        <xsl:output method="xml" version="1.0" encoding="UTF-8" indent="yes"></xsl:output>
	<!-- root template - generate for the target namespace -->
        <xsl:template match="/">
		<xsl:choose>
			<xsl:when test="$target.ns">
				<xsl:apply-templates select="node()" mode="convert-to-loose"/>
			</xsl:when>
			<xsl:otherwise>
				<xsl:message>Unknown version/view combination <xsl:value-of select="$version"/>/<xsl:value-of select="$view"/></xsl:message>
			</xsl:otherwise>
		</xsl:choose>
        </xsl:template>
	<!-- copy comments, PIs, etc. -->
	<xsl:template match="node()" mode="convert-to-loose" priority="-1">
		<xsl:copy-of select="."/>
        </xsl:template>
	<!-- update copyright notice -->
	<xsl:template match="comment()[contains(.,'Copyright (c) ')]" mode="convert-to-loose" >
		<xsl:variable name="front" select="substring-before(.,'Copyright (c) ')"/>
		<xsl:variable name="temp" select="substring-after(.,'Copyright (c) ')"/>
		<xsl:variable name="back" select="substring-after($temp, ' ')"/>
		<xsl:comment>
			<xsl:value-of select="$front"/>
			<xsl:text>Copyright (c) 2002-</xsl:text>
			<xsl:value-of select="$current.year"/>
			<xsl:text> </xsl:text>
			<xsl:value-of select="$back"/>
		</xsl:comment>
        </xsl:template>
	<!-- conversion for schema files -->
	<xsl:template match="xsd:schema" mode="convert-to-loose" >
		<xsl:copy>
			<xsl:copy-of select="@*"/>
			<xsl:apply-templates mode="convert-to-loose"/>
		</xsl:copy>
        </xsl:template>


	<!-- default conversion is copy recursively -->
	<xsl:template match="*" mode="convert-to-loose" >
		<xsl:copy>
			<xsl:copy-of select="@*"/>
			<xsl:apply-templates mode="convert-to-loose"/>
		</xsl:copy>
        </xsl:template>

	<xsl:template match="xsd:schema/*" mode="convert-to-loose" priority="200">
		<xsl:copy>
			<xsl:copy-of select="@*"/>
			<xsl:apply-templates mode="convert-to-loose"/>
		</xsl:copy>
        </xsl:template>


	<!-- *************** xsd:choice structures ***************************** -->

	<!-- ensure choices at the top of groups or complex types are left as-is -->
	<xsl:template match="xsd:group/xsd:choice|xsd:complexType/xsd:choice" mode="convert-to-loose" priority="100" >
		<xsl:copy>
			<xsl:copy-of select="@*"/>
			<xsl:apply-templates mode="convert-to-loose"/>
		</xsl:copy>
        </xsl:template>


	<!-- if there is a master view directive, keep it and leave the component mandatory in the master schema -->
	<xsl:template match="xsd:choice[xsd:annotation/xsd:appinfo/view:*[@view = 'master' and @minOccurs &gt;= '1']]" mode="convert-to-loose" priority="200">
		<xsl:copy>
			<xsl:copy-of select="@*"/>
			<xsl:apply-templates mode="convert-to-loose"/>
		</xsl:copy>
        </xsl:template>

	<!-- if there is a confirmation view directive, keep it and make the component optional in the master schema -->
	<xsl:template match="xsd:choice[xsd:annotation/xsd:appinfo/view:*[@view = 'confirmation' and @minOccurs]]" mode="convert-to-loose" priority="100">
		<xsl:copy>
			<xsl:copy-of select="@*[local-name(.) != 'minOccurs']"/>
			<xsl:attribute name="minOccurs">0</xsl:attribute>
			<xsl:apply-templates mode="convert-to-loose"/>
		</xsl:copy>
        </xsl:template>


	<!-- this template could maybe be merged with the element template -->
	<xsl:template match="xsd:choice" mode="convert-to-loose" priority="10"> 
		<xsl:variable name="num">
			<xsl:choose>
				<xsl:when test="@minOccurs"><xsl:value-of select="@minOccurs"/></xsl:when>
				<xsl:otherwise>1</xsl:otherwise>
			</xsl:choose>
		</xsl:variable>
		<xsl:copy>
			<xsl:copy-of select="@*[local-name(.) != 'minOccurs']"/>
			<xsl:attribute name="minOccurs">0</xsl:attribute>
			<xsl:if test="not(xsd:annotation)">
				<xsd:annotation>
					<xsd:appinfo>
						<view:override view="confirmation" minOccurs="{$num}"/>
						<view:override view="legal" minOccurs="{$num}"/>
					</xsd:appinfo>
				</xsd:annotation>
			</xsl:if>
			<!--
			<xsl:copy-of select="comment()"/>
			<xsd:annotation>
				<xsl:copy-of select="xsd:annotation/comment()"/>
				<xsl:copy-of select="xsd:annotation/*[local-name(.) != 'appinfo']"/>
				<xsd:appinfo>
					<xsl:copy-of select="xsd:annotation/xsd:appinfo/comment()"/>
					<xsl:copy-of select="xsd:annotation/xsd:appinfo/*[@view != 'confirmation']"/>
					<view:override view="confirmation" minOccurs="{$num}"/>
					<xsl:copy-of select="xsd:annotation/xsd:appinfo/*[@view = 'confirmation' and not(@minOccurs)]"/>
				</xsd:appinfo>
			</xsd:annotation>
			--> 
			<xsl:apply-templates mode="replace-annotation" >
				<xsl:with-param name="num" select="$num"/>
			</xsl:apply-templates>
		</xsl:copy>
        </xsl:template>

	<xsl:template mode="replace-annotation" match="comment()"><xsl:copy-of select="."/></xsl:template>

	<xsl:template mode="replace-annotation" match="xsd:annotation" priority="10">
		<xsl:param name="num"/>
		<xsd:annotation>
			<xsl:copy-of select="comment()"/>
			<xsl:copy-of select="*[local-name(.) != 'appinfo']"/>
			<xsd:appinfo>
				<xsl:copy-of select="xsd:appinfo/comment()"/>
				<xsl:copy-of select="xsd:appinfo/*[@view != 'confirmation' and @view != 'legal']"/>
				<view:override view="confirmation" minOccurs="{$num}"/>
				<view:override view="legal" minOccurs="{$num}"/>
				<xsl:copy-of select="xsd:appinfo/*[@view = 'confirmation' and not(@minOccurs)]"/>
			</xsd:appinfo>
		</xsd:annotation>
	</xsl:template>

	<xsl:template mode="replace-annotation" match="*">
		<xsl:apply-templates mode="convert-to-loose" select="."/>
	</xsl:template>




	<!-- ***************  one or both of structures ***************************** -->

	<!-- if there is a one-or-both-of structure, don't force the first element to be optional -->
	<xsl:template match="xsd:choice/xsd:sequence[xsd:element[2]/@name = ../*[local-name(.)='sequence' or local-name(.)='element'][2]/@name]/xsd:element[1]" mode="convert-to-loose" priority="110">
		<xsl:copy>
			<xsl:copy-of select="@*"/>
			<xsl:apply-templates mode="convert-to-loose"/>
		</xsl:copy>
        </xsl:template>

	<xsl:template match="xsd:choice/xsd:sequence[xsd:element[3]/@name = ../*[local-name(.)='sequence' or local-name(.)='element'][2]/@name]/xsd:element[1]" mode="convert-to-loose" priority="110">
		<xsl:copy>
			<xsl:copy-of select="@*"/>
			<xsl:apply-templates mode="convert-to-loose"/>
		</xsl:copy>
        </xsl:template>

	<!-- where there is a model group in the one-or-both structure -->
	<xsl:template match="xsd:choice/xsd:sequence[*[2]/@ref = ../xsd:group/@ref]/xsd:element[1]" mode="convert-to-loose" priority="110">
		<!--  <xsl:comment>  Model group one-or-both-of </xsl:comment> -->
		<xsl:copy>
			<xsl:copy-of select="@*"/>
			<xsl:apply-templates mode="convert-to-loose"/>
		</xsl:copy>
        </xsl:template>


	<!-- same as above but when the second branch of the choice is a sequence -->
	<xsl:template match="xsd:choice/xsd:sequence[xsd:element[2]/@name = ../*[local-name(.)='sequence' or local-name(.)='element'][2]/xsd:element[1]/@name]/xsd:element[1]" mode="convert-to-loose" priority="110">
		<xsl:copy>
			<xsl:copy-of select="@*"/>
			<xsl:apply-templates mode="convert-to-loose"/>
		</xsl:copy>
        </xsl:template>

	<!-- if there is a one-or-both-of structure done the opposite way around, don't force the element to be optional in the second branch of the choice -->
	<xsl:template match="xsd:choice/xsd:sequence[xsd:element[2]/@name = ../*[local-name(.)='sequence' or local-name(.)='element'][1]/@name]/xsd:element[1]" mode="convert-to-loose" priority="110">
		<xsl:copy>
			<xsl:copy-of select="@*"/>
			<xsl:apply-templates mode="convert-to-loose"/>
		</xsl:copy>
        </xsl:template>

	<!-- if there is a master view directive, keep it and leave the component mandatory in the master schema -->
	<xsl:template match="xsd:element[xsd:annotation/xsd:appinfo/view:*[@view = 'master' and @minOccurs &gt;= '1']]" mode="convert-to-loose" priority="200">
		<xsl:copy>
			<xsl:copy-of select="@*"/>
			<xsl:apply-templates mode="convert-to-loose"/>
		</xsl:copy>
        </xsl:template>

	<!-- if there is a confirmation view directive, keep it and make the component optional in the master schema -->
	<xsl:template match="xsd:element[xsd:annotation/xsd:appinfo/view:*[@view = 'confirmation' and @minOccurs]]" mode="convert-to-loose" priority="100">
		<xsl:copy>
			<xsl:copy-of select="@*[local-name(.) != 'minOccurs']"/>
			<xsl:attribute name="minOccurs">0</xsl:attribute>
			<xsl:apply-templates mode="convert-to-loose"/>
		</xsl:copy>
        </xsl:template>


	<!-- if this is a non-optional element or group reference, make it optional and add a view directive -->

	<xsl:template match="xsd:element[not(@minOccurs=0) and not(local-name(..) = 'choice')]" mode="convert-to-loose" priority="10"> 
		<xsl:variable name="num">
			<xsl:choose>
				<xsl:when test="@minOccurs"><xsl:value-of select="@minOccurs"/></xsl:when>
				<xsl:otherwise>1</xsl:otherwise>
			</xsl:choose>
		</xsl:variable>
		<xsl:copy>
			<xsl:copy-of select="@*[local-name(.) != 'minOccurs']"/>
			<xsl:attribute name="minOccurs">0</xsl:attribute>
			<xsl:if test="not(xsd:annotation)">
				<xsd:annotation>
					<xsd:appinfo>
						<view:override view="confirmation" minOccurs="{$num}"/>
						<view:override view="legal" minOccurs="{$num}"/>
					</xsd:appinfo>
				</xsd:annotation>
			</xsl:if>
			<!--
			<xsl:copy-of select="comment()"/>
			<xsd:annotation>
				<xsl:copy-of select="xsd:annotation/comment()"/>
				<xsl:copy-of select="xsd:annotation/*[local-name(.) != 'appinfo']"/>
				<xsd:appinfo>
					<xsl:copy-of select="xsd:annotation/xsd:appinfo/comment()"/>
					<xsl:copy-of select="xsd:annotation/xsd:appinfo/*[@view != 'confirmation']"/>
					<view:override view="confirmation" minOccurs="{$num}"/>
					<xsl:copy-of select="xsd:annotation/xsd:appinfo/*[@view = 'confirmation' and not(@minOccurs)]"/>
				</xsd:appinfo>
			</xsd:annotation>
			<xsl:apply-templates mode="convert-to-loose" select="*[local-name(.) != 'annotation']"/>
			-->
			<xsl:apply-templates mode="replace-annotation">
				<xsl:with-param name="num" select="$num"/>
			</xsl:apply-templates>
		</xsl:copy>
        </xsl:template>

	<!-- if there is a master view directive, keep it and leave the component mandatory in the master schema -->
	<xsl:template match="xsd:group[xsd:annotation/xsd:appinfo/view:*[@view = 'master' and @minOccurs = '1']]" mode="convert-to-loose" priority="200">
		<xsl:copy>
			<xsl:copy-of select="@*"/>
			<xsl:apply-templates mode="convert-to-loose"/>
		</xsl:copy>
        </xsl:template>

	<xsl:template match="xsd:group[xsd:annotation/xsd:appinfo/view:*[@view = 'master' and @minOccurs = '0']]" mode="convert-to-loose" priority="200">
		<xsl:copy>
			<xsl:copy-of select="@*[not(local-name(.) = 'minOccurs')]"/>
			<xsl:attribute name="minOccurs">0</xsl:attribute>
			<xsl:apply-templates mode="copy-directives" />
		</xsl:copy>
        </xsl:template>

	<!--
	<xsl:template match="xsd:group[@ref and not(@minOccurs=0) and not(local-name(..) = 'choice')]" mode="convert-to-loose" priority="10"> 
		<xsl:variable name="num">
			<xsl:choose>
				<xsl:when test="@minOccurs"><xsl:value-of select="@minOccurs"/></xsl:when>
				<xsl:otherwise>1</xsl:otherwise>
			</xsl:choose>
		</xsl:variable>
		<xsl:copy>
			<xsl:copy-of select="@*[local-name(.) != 'minOccurs']"/>
			<xsl:attribute name="minOccurs">0</xsl:attribute>
			<xsl:copy-of select="comment()"/>
			<xsd:annotation>
				<xsl:copy-of select="xsd:annotation/comment()"/>
				<xsl:copy-of select="xsd:annotation/*[local-name(.) != 'appinfo']"/>
				<xsd:appinfo>
					<xsl:copy-of select="xsd:annotation/xsd:appinfo/comment()"/>
					<xsl:copy-of select="xsd:annotation/xsd:appinfo/*[@view != 'confirmation']"/>
					<view:override view="confirmation" minOccurs="{$num}"/>
					<xsl:copy-of select="xsd:annotation/xsd:appinfo/*[@view = 'confirmation' and not(@minOccurs)]"/>
				</xsd:appinfo>
			</xsd:annotation>
			<xsl:apply-templates mode="convert-to-loose" select="*[local-name(.) != 'annotation']"/>
		</xsl:copy>
        </xsl:template>

-->

	<xsl:template match="xsd:attribute[xsd:annotation/xsd:appinfo/view:override[@view = 'master']/@use]" mode="convert-to-loose" priority="200">
		<xsd:attribute name="{@name}" use="{xsd:annotation/xsd:appinfo/view:override[@view='master']/@use}" >
			<xsl:copy-of select="@type"/>
			<xsl:apply-templates mode="copy-directives" />
		</xsd:attribute>
        </xsl:template>

	<xsl:template match="node()" mode="copy-directives" priority = "-1"><xsl:copy-of select="."/></xsl:template>

	<xsl:template match="xsd:annotation|xsd:appinfo" mode="copy-directives">
		<xsl:copy>
			<xsl:apply-templates mode="copy-directives"/>
		</xsl:copy>
        </xsl:template>

	<xsl:template match="view:override[@view='master']" mode="copy-directives" priority="10"/>
	<xsl:template match="view:override" mode="copy-directives"><xsl:copy-of select="."/></xsl:template>

</xsl:stylesheet>
