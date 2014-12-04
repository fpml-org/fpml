<?xml version="1.0" encoding="UTF-8"?>

<!--Script to add the version information to the schema and to example files -->
<xsl:stylesheet version="1.0" 
	xmlns:xsl="http://www.w3.org/1999/XSL/Transform" 
	xmlns:common="http://exslt.org/common" 
	xmlns:xsi="http://www.w3.org/2001/XMLSchema-instance" 
	xmlns:xsd="http://www.w3.org/2001/XMLSchema" 
	exclude-result-prefixes="common xsd xsi"
	>
	<!-- reference version number directly from &fpml.version.number; in src/fpml-version-entities.ent-->
	<xsl:variable name="verfile" select="document('../src/fpml-version.xml')"/>
	<xsl:param name="version" select="$verfile/wrapper/@version-dash"/>
        	<xsl:output method="xml" version="1.0" encoding="UTF-8" indent="no"></xsl:output>

	<xsl:param name="view" select="'confirmation'"/>
	<xsl:param name="bump.level" select="0"/>
	<xsl:param name="current.date" select="'Mon 01/05/2014'"/>
	<xsl:param name ="current.year" select="substring($current.date,11)"/>

	<xsl:variable name="prefix">
		<xsl:if test="$bump.level &gt; 0">../</xsl:if>
	</xsl:variable>
	<xsl:variable name="namespacesTF">
		<namespace ver="4-2" view="confirmation">http://www.fpml.org/2005/FpML-4-2</namespace>
		<namespace ver="4-3" view="confirmation">http://www.fpml.org/2007/FpML-4-3</namespace>
		<namespace ver="4-4" view="confirmation">http://www.fpml.org/2007/FpML-4-4</namespace>
		<namespace ver="4-5" view="confirmation">http://www.fpml.org/2008/FpML-4-5</namespace>
		<namespace ver="4-6" view="confirmation">http://www.fpml.org/2009/FpML-4-6</namespace>
		<namespace ver="4-7" view="confirmation">http://www.fpml.org/2009/FpML-4-7</namespace>
		<namespace ver="4-8" view="confirmation">http://www.fpml.org/2010/FpML-4-8</namespace>
		<namespace ver="4-9" view="confirmation">http://www.fpml.org/2010/FpML-4-9</namespace>
		<namespace ver="4-10" view="confirmation">http://www.fpml.org/2014/FpML-4-10</namespace>
		<namespace ver="5-0" view="confirmation">http://www.fpml.org/FpML-5-0/confirmation</namespace>
		<namespace ver="5-0" view="reporting">http://www.fpml.org/FpML-5-0/reporting</namespace>
	</xsl:variable>
	<xsl:variable name="namespaces" select="common:node-set($namespacesTF)"/>
	<xsl:variable name="ns" select="$namespaces/namespace[@ver=$version and @view=$view]/text()"/>
        <xsl:template match="/">
		<xsl:choose>
			<xsl:when test="$ns">
				<xsl:apply-templates select="node()" mode="add-version"/>
			</xsl:when>
			<xsl:otherwise>
				<xsl:message>Unknown version <xsl:value-of select="$version"/></xsl:message>
			</xsl:otherwise>
		</xsl:choose>
        </xsl:template>
	<xsl:template match="node()" mode="add-version" priority="-1">
		<xsl:copy-of select="."/>
        </xsl:template>
	<!-- update copyright notice -->
	<xsl:template match="comment()[contains(.,'Copyright (c) ')]" mode="add-version" >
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
	<xsl:template match="xsd:schema" mode="add-version" >
		<xsl:variable name="ns-node">
			<xsl:element name="ns-element" namespace="{$ns}"/>
		</xsl:variable>
		<xsl:variable name="fpml-ns-node">
			<xsl:element name="fpml:fpml-ns-element" namespace="{$ns}"/>
		</xsl:variable>
		<xsd:schema>
			<xsl:copy-of select="common:node-set($ns-node)/*/namespace::*[local-name()='']"/>
			<xsl:if test="./namespace::*[local-name()='fpml']">
				<xsl:copy-of select="common:node-set($fpml-ns-node)/*/namespace::*[local-name()='fpml']"/>
			</xsl:if>
			<xsl:copy-of select="./namespace::*[local-name()='dsig']"/>
			<!--
			<xsl:copy-of select="./namespace::*[local-name()='fpml']"/>
			-->
			<xsl:copy-of select="./namespace::*[local-name()='ecore']"/>
			<xsl:copy-of select="./namespace::*[local-name()='fpml-annotation']"/>
			<!--
			<xsl:copy-of select="common:node-set($ns-node)/*/namespace::*"/>
			<xsl:copy-of select="common:node-set($ns-node)/*/namespace::*[local-name()='fpml']"/>
			<xsl:copy-of select="./namespace::*[local-name()='dsig']"/>
			-->
			<!--ecore attributes-->
			<xsl:attribute name="ecore:nsPrefix" namespace="http://www.eclipse.org/emf/2002/Ecore">fpml</xsl:attribute>
			<xsl:attribute name="ecore:package" namespace="http://www.eclipse.org/emf/2002/Ecore">org.fpml</xsl:attribute>
			<xsl:attribute name="ecore:documentRoot" namespace="http://www.eclipse.org/emf/2002/Ecore">FpML</xsl:attribute>
			<!-- end of ecore attributes -->
			<xsl:attribute name="targetNamespace"><xsl:value-of select="$ns"/></xsl:attribute>

			<xsl:copy-of select="@version"/>
			<xsl:copy-of select="@attributeFormDefault"/>
			<xsl:copy-of select="@elementFormDefault"/>
			<!--
			<xsl:comment>Version is <xsl:value-of select="$version"/></xsl:comment>
			<xsl:comment>Namespace is <xsl:value-of select="$ns"/></xsl:comment>
			-->
			<xsl:apply-templates select="node()" mode="conv.schema"/>
		</xsd:schema>
        </xsl:template>
	<xsl:template match="xsd:attributeGroup[@name='StandardAttributes.atts']" mode="conv.schema">
		<xsl:comment>Standard Attributes</xsl:comment>
		<xsl:apply-templates mode="upd.version" select="."/>
        </xsl:template>
	<xsl:template match="xsd:attributeGroup|xsd:simpleType|xsd:restriction|xsd:attribute[@name='version']" mode="upd.version">
		<!--
		<xsl:element name="xsd:{local-name(.)}" namespace="{namespace-uri(.)}">
			-->
		<xsl:copy>
			<xsl:copy-of select="@*"/>
			<xsl:apply-templates mode="upd.version" select="node()"/>
		</xsl:copy>
        </xsl:template>
	<xsl:template match="xsd:enumeration" mode="upd.version">
		<xsl:variable name="verno" select="translate($version, '-', '.')"/>
		<xsl:variable name="valno" select="translate(@value, '-', '.')"/>
		<xsl:choose>
			<xsl:when test="$valno &lt;= $verno">
				<xsl:copy-of select="."/>
			</xsl:when>
			<xsl:otherwise>
				<xsl:comment> Skipped version <xsl:value-of select="$valno"/>, not LE [<xsl:value-of select="$verno"/>]</xsl:comment>
			</xsl:otherwise>
		</xsl:choose>
        </xsl:template>
        <xsl:template match="node()" mode="upd.version" priority="-1">
		<xsl:apply-templates mode="conv.schema" select="."/>
        </xsl:template>
        <xsl:template match="xsd:include" mode="conv.schema">
		<xsl:variable name="sl" select="@schemaLocation"/>
		<xsl:variable name="len" select="string-length($sl)"/>
		<xsl:variable name="front" select="substring($sl, 1, $len - 4)"/>
		<xsl:variable name="new.sl" select="concat($front, '-', $version, '.xsd')"/>

		<xsd:include>
			<xsl:attribute name="schemaLocation"><xsl:value-of select="$new.sl"/></xsl:attribute>
		</xsd:include>
        </xsl:template>
	<xsl:template match="*" mode="conv.schema" priority="-1">
		<xsl:element name="xsd:{local-name(.)}" namespace="{namespace-uri(.)}">
			<xsl:copy-of select="@*"/>
			<xsl:apply-templates mode="conv.schema" select="node()"/>
		</xsl:element>
        </xsl:template>
	<xsl:template match="node()" mode="conv.schema" priority="-2">
		<xsl:copy-of select="."/>
        </xsl:template>
	<!-- conversion for example files -->
	<xsl:template match="node()[local-name(.)='FpML']" mode="add-version">
		<xsl:element name="FpML" namespace="{$ns}">
			<xsl:attribute name="version">
				<xsl:value-of select="$version"/>
			</xsl:attribute>
			<xsl:attribute name="xsi:schemaLocation">
				<xsl:value-of select="$ns"/>
				<xsl:text> </xsl:text>
				<xsl:value-of select="concat($prefix, '../fpml-main-',$version,'.xsd')"/>
			</xsl:attribute>
			<xsl:copy-of select="@xsi:type"/>
			<xsl:apply-templates mode="conv.example" select="node()"/>
		</xsl:element>
        </xsl:template>
	<!-- change namespace of elements -->
	<xsl:template match="*" mode="conv.example">
		<xsl:element name="{local-name(.)}" namespace="{$ns}">
			<!-- namespace="{$ns}"> -->
			<xsl:copy-of select="@*"/>
			<xsl:apply-templates mode="conv.example" select="node()"/>
		</xsl:element>
        </xsl:template>
	<!-- copy non-elements -->
	<xsl:template match="node()" mode="conv.example" priority="-1"><xsl:copy-of select="."/></xsl:template>
</xsl:stylesheet>
