<?xml version="1.0" encoding="UTF-8"?>

<!--Script to add the version information to the schema and to example files -->
<xsl:stylesheet version="1.0" 
	xmlns:xsl="http://www.w3.org/1999/XSL/Transform" 
	xmlns:common="http://exslt.org/common" 
	xmlns:xsi="http://www.w3.org/2001/XMLSchema-instance" 
	xmlns:xsd="http://www.w3.org/2001/XMLSchema" 
	xmlns:view="http://www.fpml.org/views" 
	exclude-result-prefixes="common xsd xsi view"
	>

	<xsl:param name="version" select="'4-2'"/>
	<xsl:param name="view" select="'confirmation'"/>
	<xsl:param name="bump.level" select="0"/>
	<xsl:variable name="prefix">
		<xsl:if test="$bump.level &gt; 0">../</xsl:if>
	</xsl:variable>
	<xsl:variable name="namespacesTF">
		<namespace ver="4-2" view="confirmation">http://www.fpml.org/2005/FpML-4-2</namespace>
		<namespace ver="4-3" view="confirmation">http://www.fpml.org/2007/FpML-4-3</namespace>
		<namespace ver="5-0" view="pretrade">http://www.fpml.org/FpML-5-0/pretrade</namespace>
		<namespace ver="5-0" view="confirmation">http://www.fpml.org/FpML-5-0/confirmation</namespace>
		<namespace ver="5-0" view="reporting">http://www.fpml.org/FpML-5-0/reporting</namespace>
	</xsl:variable>
	<xsl:variable name="namespaces" select="common:node-set($namespacesTF)"/>
	<xsl:variable name="ns" select="$namespaces/namespace[@ver=$version and @view=$view]/text()"/>
	<!--
        <xsl:output method="xml" version="1.0" encoding="UTF-8" indent="yes"></xsl:output>
	-->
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
	<!-- conversion for schema files -->
	<xsl:template match="xsd:schema" mode="add-version" >
		<xsl:comment>View is <xsl:value-of select="$view"/></xsl:comment>
		<xsl:variable name="overrides" select="xsd:annotation/xsd:appinfo/view:override[@name=$view]"/>
		<xsl:variable name="exclusives" select="xsd:annotation/xsd:appinfo/view:exclusive"/>
		<xsl:variable name="excluded" select="$exclusives and not($exclusives[@view=$view])"/>
		<xsl:choose>
			<xsl:when test="$excluded or $overrides[@skip='true']">
				<xsl:comment>!!!!!!! This subschema is not needed in this view !!!!!</xsl:comment>
				<xsl:message terminate="yes">not needed - skipping.</xsl:message>
			</xsl:when>
			<xsl:otherwise>
				<xsl:apply-templates mode="convert-root" select="."/>
			</xsl:otherwise>
		</xsl:choose>
        </xsl:template>
	<xsl:template match="xsd:schema" mode="convert-root" >
		<xsl:variable name="ns-node">
			<xsl:element name="ns-element" namespace="{$ns}"/>
		</xsl:variable>
		<xsd:schema>
			<xsl:copy-of select="common:node-set($ns-node)/*/namespace::*[local-name()='']"/>
			<xsl:copy-of select="./namespace::*[local-name()='dsig']"/>
			<xsl:copy-of select="./namespace::*[local-name()='fpml']"/>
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
			<!--
			<xsl:attribute name="view"><xsl:value-of select="$view"/></xsl:attribute>
			-->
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
		<xsl:variable name="overrides" select="xsd:annotation/xsd:appinfo/view:override[@view=$view]"/>
		<xsl:variable name="exclusives" select="xsd:annotation/xsd:appinfo/view:exclusive"/>
		<xsl:variable name="excluded" select="$exclusives and not($exclusives[@view=$view])"/>

		<xsl:if test="not($excluded) and not($overrides[@skip='true'])">
			<xsd:include>
				<xsl:attribute name="schemaLocation"><xsl:value-of select="$new.sl"/></xsl:attribute>
			</xsd:include>
		</xsl:if>
        </xsl:template>

	<xsl:template match="xsd:appinfo" mode="conv.schema" />

	<!-- remove annotations without documentation -->
	<xsl:template match="xsd:annotation[not(xsd:documentation)]" mode="conv.schema" />
	<xsl:template match="view:*" mode="conv.schema" />

	<xsl:template match="*" mode="conv.schema" priority="-1">
		<xsl:variable name="overrides" select="xsd:annotation/xsd:appinfo/view:override[@view=$view]"/>
		<xsl:variable name="exclusives" select="xsd:annotation/xsd:appinfo/view:exclusive"/>
		<xsl:variable name="excluded" select="$exclusives and not($exclusives[@view=$view])"/>

		<xsl:if test="$overrides">
			<xsl:comment>Has overrides</xsl:comment>
		</xsl:if>
		<xsl:if test="not($excluded) and not($overrides[@skip='true'])">
			<xsl:element name="xsd:{local-name(.)}" namespace="{namespace-uri(.)}">
				<xsl:apply-templates mode="conv.attrs" select="@*">
					<xsl:with-param name="overrides" select="$overrides"/>
				</xsl:apply-templates>
				<xsl:copy-of select="$overrides/@*[local-name(.)!='view']"/>
				<xsl:apply-templates mode="conv.schema" select="node()"/>
			</xsl:element>
		</xsl:if>
        </xsl:template>
	<xsl:template match="@*" mode="conv.attrs">
		<xsl:param name="overrides"/>
		<xsl:variable name="atname" select="local-name(.)"/>
		<xsl:variable name="override" select="$overrides/@*[local-name(.)=$atname]"/>
		<xsl:choose>
			<xsl:when test="$override">
				<!--
				<xsl:attribute name="{$atname}">
					<xsl:value-of select="$override"/>
				</xsl:attribute>
				<xsl:variable name="atval" select="$override/@*[local-name(.)=$atname]"/>
				-->
				<xsl:if test="not((($atname='minOccurs') or ($atname='maxOccurs')) and ($override = 1))">
					<xsl:attribute name="{$atname}">
						<xsl:value-of select="$override"/>
					</xsl:attribute>
				</xsl:if>
			</xsl:when>
			<xsl:otherwise>
				<xsl:copy-of select="."/>
				<!--
				<xsl:attribute name="{$atname}">
					<xsl:value-of select="."/>
				</xsl:attribute>
				-->
			</xsl:otherwise>
		</xsl:choose>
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
	<xsl:template match="node()" mode="conv.example" priority="-1">
		<xsl:copy-of select="."/>
        </xsl:template>
</xsl:stylesheet>
