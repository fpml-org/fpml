<?xml version="1.0" encoding="utf-8" ?>

<!--
	Before you can run this script to generate the FpML documentation
	you must use XML Turbo to generate the schemaDoc images and run
	the 'fetch.bat' file to copy them to the svg directory
 -->

<!-- TODO: attributes -->
<xsl:stylesheet version="1.0" xmlns:xsl="http://www.w3.org/1999/XSL/Transform" xmlns:xsd="http://www.w3.org/2001/XMLSchema" xmlns:fmt="xalan://com.ibm.fpml.xslt.Format" exclude-result-prefixes="xsl xsd fmt">
	<xsl:output encoding="UTF-8" cdata-section-elements="programlisting"/>
	<!-- added BAL for formatting -->
	<xsl:param name="schema" select="'default value'"/>
	<xsl:param name="area" select="'Unknown'"/>
	<xsl:param name="date" select="'default value'"/>
	<xsl:param name="lang" select="'en'"/>
	<!-- Configuration parameters -->
	<xsl:variable name="imagePath" select="concat('svg/',substring-before ($schema,'.xsd'),'_xsd/')"/>
	<xsl:variable name="imageMap" select="document(concat('../html/',$imagePath,'id-map.xml'))"/>
	<!-- Create nodesets for the section to be processed -->
	<xsl:variable name="subschema" select="/data/file[@name=$schema]"/>
	<xsl:variable name="elements" select="$subschema/xsd:schema/xsd:element"/>
	<xsl:variable name="complexTypes" select="$subschema/xsd:schema/xsd:complexType"/>
	<xsl:variable name="simpleTypes" select="$subschema/xsd:schema/xsd:simpleType"/>
	<xsl:variable name="groups" select="$subschema/xsd:schema/xsd:group"/>
	<!-- Create nodesets for all global elements and type definitions -->
	<xsl:variable name="allElements" select="/data/file/xsd:schema/xsd:element"/>
	<xsl:variable name="allComplexTypes" select="/data/file/xsd:schema/xsd:complexType"/>
	<xsl:variable name="allSimpleTypes" select="/data/file/xsd:schema/xsd:simpleType"/>
	<xsl:variable name="allGroups" select="/data/file/xsd:schema/xsd:group"/>
	<!-- The main template -->
	<xsl:template match="/data">
		<!-- added BAL -->
		<xsl:variable name="verfile" select="document('../src/fpml-version.xml')/wrapper"/>
		<chapter>
			<title><xsl:value-of select="concat('FpML 4.2 - ',$area)"/> Component Definitions</title>
			<xsl:copy-of select="$verfile/*"/>
			<!-- added BAL - version file -->
			<xsl:call-template name="doSimpleTypes"/>
			<xsl:call-template name="doComplexTypes"/>
			<xsl:call-template name="doElements"/>
			<xsl:call-template name="doGroups"/>
			<xsl:call-template name="dumpSchema"/>
		</chapter>
	</xsl:template>
	<!-- Generate global elements documentation -->
	<xsl:template name="doElements">
		<xsl:if test="count($elements) != 0">
			<section>
				<title>Global Elements</title>
				<xsl:for-each select="$elements">
					<xsl:sort select="@name"/>
					<xsl:if test="position() != 1">
						<beginpage/>
					</xsl:if>
					<section id="Element.{@name}">
						<title>
							<xsl:value-of select="@name"/>
						</title>
						<section>
							<title>Description:</title>
							<para>
								<xsl:value-of select="xsd:annotation/xsd:documentation[@xml:lang=$lang]"/>
							</para>
						</section>
						<section>
							<title>Contents:</title>
							<xsl:call-template name="documentElement"/>
						</section>
						<section>
							<title>Used by:</title>
							<xsl:variable name="target" select="@name"/>
							<itemizedlist>
								<xsl:apply-templates mode="generateUse" select="$allComplexTypes[.//xsd:element/@ref = $target]">
									<xsl:sort select="@name"/>
								</xsl:apply-templates>
							</itemizedlist>
						</section>
						<section>
							<title>Substituted by:</title>
							<xsl:variable name="target" select="@name"/>
							<itemizedlist>
								<xsl:apply-templates mode="generateUse" select="$allElements[@substitutionGroup = $target]">
									<xsl:sort select="@name"/>
								</xsl:apply-templates>
							</itemizedlist>
						</section>
						<section>
							<title>Figure:</title>
							<xsl:call-template name="findImage">
								<xsl:with-param name="target" select="concat('e:',@name)"/>
							</xsl:call-template>
						</section>
						<section>
							<title>Schema Fragment:</title>
							<programlisting>
			<xsl:value-of select="fmt:format(.)"/>
			</programlisting>
						</section>
					</section>
				</xsl:for-each>
			</section>
		</xsl:if>
	</xsl:template>
	<!-- Generate complex type documentation -->
	<xsl:template name="doComplexTypes">
		<xsl:if test="count($complexTypes) != 0">
			<section>
				<title>Global Complex Types</title>
				<xsl:for-each select="$complexTypes">
					<xsl:sort select="@name"/>
					<xsl:if test="position() != 1">
						<beginpage/>
					</xsl:if>
					<section id="Complex.{@name}">
						<title>
							<xsl:value-of select="@name"/>
						</title>
						<section>
							<title>Description:</title>
							<para>
								<xsl:value-of select="xsd:annotation/xsd:documentation[@xml:lang=$lang]"/>
							</para>
						</section>
						<section>
							<title>Contents:</title>
							<xsl:call-template name="describeComplexType"/>
						</section>
						<section>
							<title>Used by:</title>
							<xsl:variable name="target" select="@name"/>
							<itemizedlist>
								<xsl:apply-templates mode="generateUse" select="$allElements[(@type = $target) or (.//*/@base=$target)]">
									<xsl:sort select="@name"/>
								</xsl:apply-templates>
								<!--
			<xsl:for-each select="$allElements">
				<xsl:sort select="@name"/>
				<xsl:variable name="globname" select="@name"/>
				<xsl:if test="(@type = $target) or (.//*[@base = $target])">
					<listitem>
					<link linkend="Element.{$globname}"><xsl:value-of select="$globname"/></link>
					</listitem>
				</xsl:if>
			-->
								<xsl:apply-templates mode="generateUse" select="$allElements[.//xsd:element/@type=$target]">
									<xsl:sort select="@name"/>
								</xsl:apply-templates>
								<!--
				<xsl:for-each select=".//xsd:element[@type=$target]">
					<listitem>
					<link linkend="Element.{$globname}"><xsl:value-of select="concat($globname,'/',@name)"/></link>
					</listitem>
				</xsl:for-each>
			</xsl:for-each>
			-->
								<xsl:apply-templates mode="generateUse" select="$allComplexTypes[.//*/@base = $target]">
									<xsl:sort select="@name"/>
								</xsl:apply-templates>
								<!--
			<xsl:for-each select="$allComplexTypes">
				<xsl:sort select="@name"/>
				<xsl:variable name="globname" select="@name"/>
				<xsl:if test=".//*[@base = $target]">
					<listitem>
					<link linkend="Complex.{$globname}"><xsl:value-of select="$globname"/></link>
					</listitem>
				</xsl:if>
			-->
								<xsl:apply-templates mode="generateUse" select="$allComplexTypes[.//xsd:element/@type = $target]">
									<xsl:sort select="@name"/>
								</xsl:apply-templates>
								<!-- 
				<xsl:for-each select=".//xsd:element[@type=$target]">
					<listitem>
					<link linkend="Complex.{$globname}"><xsl:value-of select="concat($globname,'/',@name)"/></link>
					</listitem>
				</xsl:for-each>
			</xsl:for-each>
			-->
							</itemizedlist>
						</section>
						<section>
							<title>Derived Types:</title>
							<xsl:variable name="target" select="@name"/>
							<itemizedlist>
								<xsl:apply-templates mode="generateUse" select="$allComplexTypes[.//*/@base = $target]">
									<xsl:sort select="@name"/>
								</xsl:apply-templates>
								<!--
			<xsl:for-each select="$allComplexTypes">
				<xsl:sort select="@name"/>
				<xsl:if test=".//xsd:extension/@base = $target | .//xsd:restriction/@base = $target">
					<listitem>
					<link linkend="Complex.{@name}"><xsl:value-of select="@name"/></link>
					</listitem>
				</xsl:if>
			</xsl:for-each>
			-->
							</itemizedlist>
						</section>
						<section>
							<title>Figure:</title>
							<xsl:call-template name="findImage">
								<xsl:with-param name="target" select="concat('t:',@name)"/>
							</xsl:call-template>
						</section>
						<section>
							<title>Schema Fragment:</title>
							<programlisting>
			<xsl:value-of select="fmt:format(.)"/>
			</programlisting>
						</section>
					</section>
				</xsl:for-each>
			</section>
		</xsl:if>
	</xsl:template>
	<!-- Generate groups documentation -->
	<xsl:template name="doGroups">
		<xsl:if test="count($groups) != 0">
			<section>
				<title>Groups</title>
				<xsl:for-each select="$groups">
					<xsl:sort select="@name"/>
					<xsl:if test="position() != 1">
						<beginpage/>
					</xsl:if>
					<section id="Group.{@name}">
						<title>
							<xsl:value-of select="@name"/>
						</title>
						<section>
							<title>Description:</title>
							<para>
								<xsl:value-of select="xsd:annotation/xsd:documentation[@xml:lang=$lang]"/>
							</para>
						</section>
						<section>
							<title>Contents:</title>
							<xsl:call-template name="describeGroupNoRef"/>
						</section>
						<section>
							<title>Used by:</title>
							<xsl:variable name="target" select="@name"/>
							<itemizedlist>
								<xsl:apply-templates mode="generateUse" select="$allComplexTypes[.//xsd:group/@ref = $target]">
									<xsl:sort select="@name"/>
								</xsl:apply-templates>
							</itemizedlist>
						</section>
						<section>
							<title>Figure:</title>
							<xsl:call-template name="findImage">
								<xsl:with-param name="target" select="concat('mg:',@name)"/>
							</xsl:call-template>
						</section>
						<section>
							<title>Schema Fragment:</title>
							<programlisting>
								<xsl:value-of select="fmt:format(.)"/>
							</programlisting>
						</section>
					</section>
				</xsl:for-each>
			</section>
		</xsl:if>
	</xsl:template>
	<!-- Generate simple type documentation -->
	<xsl:template name="doSimpleTypes">
		<xsl:if test="count($simpleTypes) != 0">
			<section>
				<title>Global Simple Types</title>
				<xsl:for-each select="$simpleTypes">
					<xsl:sort select="@name"/>
					<xsl:if test="position() != 1">
						<beginpage/>
					</xsl:if>
					<section id="Simple.{@name}">
						<title>
							<xsl:value-of select="@name"/>
						</title>
						<section>
							<title>Description:</title>
							<para>
								<xsl:value-of select="xsd:annotation/xsd:documentation[@xml:lang=$lang]"/>
							</para>
						</section>
						<section>
							<title>Contents:</title>
							<xsl:call-template name="describeSimpleType"/>
						</section>
						<section>
							<title>Used by:</title>
							<xsl:variable name="target" select="@name"/>
							<itemizedlist>
								<xsl:apply-templates mode="generateUse" select="$allElements[(@type = $target) or (.//*/@base=$target)]">
									<xsl:sort select="@name"/>
								</xsl:apply-templates>
								<!--
			<xsl:for-each select="$allElements">
				<xsl:sort select="@name"/>
				<xsl:if test=".//xsd:extension[@base = $target]">
					<listitem>
					<link linkend="Element.{@name}"><xsl:value-of select="@name"/></link>
					</listitem>
				</xsl:if>
			</xsl:for-each>
			-->
								<xsl:apply-templates mode="generateUse" select="$allComplexTypes[.//*/@base=$target]">
									<xsl:sort select="@name"/>
								</xsl:apply-templates>
								<!--
			<xsl:for-each select="$allComplexTypes">
				<xsl:sort select="@name"/>
				<xsl:if test=".//xsd:extension[@base = $target]">
					<listitem>
					<link linkend="Complex.{@name}"><xsl:value-of select="@name"/></link>
					</listitem>
				</xsl:if>
			</xsl:for-each>
			-->
							</itemizedlist>
						</section>
						<section>
							<title>Derived Types:</title>
							<xsl:variable name="target" select="@name"/>
							<itemizedlist>
								<xsl:apply-templates mode="generateUse" select="$allSimpleTypes[.//*/@base=$target]">
									<xsl:sort select="@name"/>
								</xsl:apply-templates>
								<!--
			<xsl:for-each select="$allSimpleTypes">
				<xsl:sort select="@name"/>
				<xsl:if test=".//xsd:extension/@base = $target | .//xsd:restriction/@base = $target">
					<listitem>
					<link linkend="Complex.{@name}"><xsl:value-of select="@name"/></link>
					</listitem>
				</xsl:if>
			</xsl:for-each>
			-->
							</itemizedlist>
						</section>
						<!--
			<section>
			<title>Figure:</title>
			<xsl:call-template name="findImage">
				<xsl:with-param name="target" select="concat('t:',@name)"/>
			</xsl:call-template>
			</section>
			-->
						<section>
							<title>Schema Fragment:</title>
							<programlisting>
			<xsl:value-of select="fmt:format(.)"/>
			</programlisting>
						</section>
					</section>
				</xsl:for-each>
			</section>
		</xsl:if>
	</xsl:template>
	<!-- Format the entire schema -->
	<xsl:template name="dumpSchema">
		<!--
	<div id="XMLSchema" style="page-break-before: always">
	<hr/>
	<h1>Full XML Schema</h1>
	<pre>
	-->
		<section>
			<title>Schema listing</title>
			<programlisting>
			<xsl:value-of select="fmt:format ($subschema/xsd:schema)"/>
		</programlisting>
		</section>
		<!--
	</pre>
	</div>
	-->
	</xsl:template>
	<!-- Generate a link to an element -->
	<xsl:template name="linkToElement">
		<xsl:param name="name"/>
		<xsl:variable name="dest" select="$allElements [@name = $name]/ancestor::file/@name"/>
		<xsl:choose>
			<xsl:when test="$dest">
				<link linkend="Element.{@name}">
					<xsl:value-of select="$name"/>
				</link>
			</xsl:when>
			<xsl:otherwise>
				<xsl:value-of select="$name"/>
			</xsl:otherwise>
		</xsl:choose>
	</xsl:template>
	<!-- Generate a link to a type -->
	<xsl:template name="linkToType">
		<xsl:param name="name"/>
		<xsl:choose>
			<xsl:when test="$allComplexTypes [@name = $name]">
				<xsl:call-template name="linkToComplexType">
					<xsl:with-param name="name" select="$name"/>
				</xsl:call-template>
			</xsl:when>
			<xsl:when test="$allSimpleTypes [@name = $name]">
				<xsl:call-template name="linkToSimpleType">
					<xsl:with-param name="name" select="$name"/>
				</xsl:call-template>
			</xsl:when>
			<xsl:otherwise>
				<xsl:value-of select="$name"/>
			</xsl:otherwise>
		</xsl:choose>
	</xsl:template>
	<!-- Generate a link to a simple type -->
	<xsl:template name="linkToSimpleType">
		<xsl:param name="name"/>
		<xsl:variable name="dest" select="$allSimpleTypes [@name = $name]/ancestor::file/@name"/>
		<xsl:choose>
			<xsl:when test="$dest">
				<link linkend="Simple.{$name}">
					<xsl:value-of select="$name"/>
				</link>
			</xsl:when>
			<xsl:otherwise>
				<xsl:value-of select="$name"/>
			</xsl:otherwise>
		</xsl:choose>
	</xsl:template>
	<!-- Generate a link to a complex type -->
	<xsl:template name="linkToComplexType">
		<xsl:param name="name"/>
		<xsl:variable name="dest" select="$allComplexTypes [@name = $name]/ancestor::file/@name"/>
		<xsl:choose>
			<xsl:when test="$dest">
				<link linkend="Complex.{$name}">
					<xsl:value-of select="$name"/>
				</link>
			</xsl:when>
			<xsl:otherwise>
				<xsl:value-of select="$name"/>
			</xsl:otherwise>
		</xsl:choose>
	</xsl:template>
	<!-- Describe an elements content model -->
	<xsl:template name="documentElement">
		<xsl:variable name="type" select="@type"/>
		<xsl:choose>
			<xsl:when test="$type">
				<xsl:variable name="isComplex" select="boolean($allComplexTypes [@name=$type])"/>
				<xsl:variable name="dest">
					<xsl:choose>
						<xsl:when test="$isComplex">
							<xsl:value-of select="$allComplexTypes[@name=$type]/ancestor::file/@name"/>
						</xsl:when>
						<xsl:otherwise>
							<xsl:value-of select="$allSimpleTypes [@name=$type]/ancestor::file/@name"/>
						</xsl:otherwise>
					</xsl:choose>
				</xsl:variable>
				<xsl:variable name="html">
					<xsl:if test="$schema != $dest">
						<xsl:value-of select="concat(substring-before($dest,'.xsd'),'.html')"/>
					</xsl:if>
				</xsl:variable>
				<para>Element <xsl:value-of select="@name"/> is defined by the <xsl:choose>
						<xsl:when test="$isComplex"> complex type <xsl:call-template name="linkToComplexType">
								<xsl:with-param name="name" select="@type"/>
							</xsl:call-template>
						</xsl:when>
						<xsl:otherwise> simple type <xsl:call-template name="linkToSimpleType">
								<xsl:with-param name="name" select="@type"/>
							</xsl:call-template>
						</xsl:otherwise>
					</xsl:choose>
				</para>
			</xsl:when>
			<xsl:otherwise>
				<xsl:for-each select="child::*">
					<xsl:if test="name() = 'xsd:complexType'">
						<xsl:call-template name="describeComplexType"/>
					</xsl:if>
				</xsl:for-each>
			</xsl:otherwise>
		</xsl:choose>
	</xsl:template>
	<!-- Describe a complex types content model -->
	<xsl:template name="describeComplexType">
		<xsl:for-each select="child::*">
			<xsl:choose>
				<xsl:when test="name() = 'xsd:simpleContent'">
					<xsl:call-template name="describeSimpleContent"/>
				</xsl:when>
				<xsl:when test="name() = 'xsd:complexContent'">
					<xsl:call-template name="describeComplexContent"/>
				</xsl:when>
				<xsl:when test="name() = 'xsd:sequence'">
					<xsl:call-template name="describeSequence"/>
				</xsl:when>
				<xsl:when test="name() = 'xsd:choice'">
					<xsl:call-template name="describeChoice"/>
				</xsl:when>
				<xsl:when test="name() = 'xsd:group'">
					<xsl:call-template name="describeGroup"/>
				</xsl:when>
			</xsl:choose>
		</xsl:for-each>
	</xsl:template>
	<!-- Describe a group content model -->
	<xsl:template name="describeGroupNoRef">
		<xsl:for-each select="child::*">
			<xsl:choose>
				<xsl:when test="name() = 'xsd:sequence'">
					<xsl:call-template name="describeSequence"/>
				</xsl:when>
				<xsl:when test="name() = 'xsd:choice'">
					<xsl:call-template name="describeChoice"/>
				</xsl:when>
				<xsl:when test="name() = 'xsd:group'">
					<xsl:call-template name="describeGroup"/>
				</xsl:when>
			</xsl:choose>
		</xsl:for-each>
	</xsl:template>
	<!-- Describe a simple types content model -->
	<xsl:template name="describeSimpleType">
		<xsl:for-each select="child::*">
			<xsl:choose>
				<xsl:when test="name() = 'xsd:restriction'">
					<xsl:call-template name="describeRestriction"/>
				</xsl:when>
			</xsl:choose>
		</xsl:for-each>
	</xsl:template>
	<!-- Describe a complex content model -->
	<xsl:template name="describeComplexContent">
		<xsl:for-each select="child::*">
			<xsl:choose>
				<xsl:when test="name() = 'xsd:extension'">
					<xsl:call-template name="describeExtension"/>
				</xsl:when>
				<xsl:when test="name() = 'xsd:restriction'">
					<xsl:call-template name="describeRestriction"/>
				</xsl:when>
			</xsl:choose>
		</xsl:for-each>
	</xsl:template>
	<!-- Describe a simple content model -->
	<xsl:template name="describeSimpleContent">
		<xsl:for-each select="child::*">
			<xsl:choose>
				<xsl:when test="name() = 'xsd:restriction'">
					<xsl:call-template name="describeRestriction"/>
				</xsl:when>
				<xsl:when test="name() = 'xsd:extension'">
					<xsl:call-template name="describeExtension"/>
				</xsl:when>
			</xsl:choose>
		</xsl:for-each>
	</xsl:template>
	<!-- Describe an extension -->
	<xsl:template name="describeExtension">
		<para>Inherited element(s): (This definition inherits the content defined by the type <xsl:call-template name="linkToType">
				<xsl:with-param name="name" select="@base"/>
			</xsl:call-template>)</para>
		<itemizedlist>
			<xsl:variable name="base" select="@base"/>
			<listitem>
				<xsl:value-of select="$allComplexTypes[@name=$base]/xsd:annotation/xsd:documentation[@xml:lang=$lang]"/>
			</listitem>
		</itemizedlist>
		<xsl:for-each select="child::*">
			<xsl:choose>
				<xsl:when test="name() = 'xsd:sequence'">
					<xsl:call-template name="describeSequence"/>
				</xsl:when>
				<xsl:when test="name() = 'xsd:choice'">
					<xsl:call-template name="describeChoice"/>
				</xsl:when>
			</xsl:choose>
		</xsl:for-each>
	</xsl:template>
	<!-- Describe a restriction -->
	<xsl:template name="describeRestriction">
		<para>Inherited element(s): (This definition restricts the content defined by the type <xsl:call-template name="linkToType">
				<xsl:with-param name="name" select="@base"/>
			</xsl:call-template>)</para>
		<xsl:for-each select="child::*">
			<xsl:choose>
				<xsl:when test="name() = 'xsd:sequence'">
					<xsl:call-template name="describeSequence"/>
				</xsl:when>
				<xsl:when test="name() = 'xsd:choice'">
					<xsl:call-template name="describeChoice"/>
				</xsl:when>
			</xsl:choose>
		</xsl:for-each>
		<xsl:if test="xsd:enumeration">
			<table border="1">
				<tc column-width="9cm"/>
				<tc column-width="4cm"/>
				<tc column-width="5cm"/>
				<tr>
					<td>Value</td>
					<td>Source</td>
					<td>Description</td>
				</tr>
				<xsl:call-template name="describeEnum"/>
			</table>
		</xsl:if>
	</xsl:template>
	<!-- Describe a sequence -->
	<xsl:template name="describeSequence">
		<xsl:for-each select="child::*">
			<xsl:choose>
				<xsl:when test="name() = 'xsd:choice'">
					<xsl:call-template name="describeChoice"/>
				</xsl:when>
				<xsl:when test="name() = 'xsd:element'">
					<xsl:call-template name="describeElement"/>
				</xsl:when>
				<!-- BAL, group support -->
				<xsl:when test="name() = 'xsd:group'">
					<xsl:call-template name="describeGroup"/>
				</xsl:when>
			</xsl:choose>
		</xsl:for-each>
	</xsl:template>
	<!-- Describe a group -->
	<xsl:template name="describeGroup">
		<xsl:variable name="groupname" select="@ref"/>
		<xsl:variable name="group" select="$allGroups[@name=$groupname]"/>
		<xsl:for-each select="$group/xsd:sequence/*">
			<xsl:choose>
				<xsl:when test="name() = 'xsd:choice'">
					<xsl:call-template name="describeChoice"/>
				</xsl:when>
				<xsl:when test="name() = 'xsd:element'">
					<xsl:call-template name="describeElement"/>
				</xsl:when>
			</xsl:choose>
		</xsl:for-each>
		<xsl:for-each select="$group/xsd:choice">
			<xsl:call-template name="describeChoice"/>
		</xsl:for-each>
	</xsl:template>
	<!-- Describe a choice -->
	<xsl:template name="describeChoice">
		<xsl:for-each select="./xsd:element">
			<xsl:choose>
				<xsl:when test="position()=1">
					<para>Either</para>
				</xsl:when>
				<xsl:otherwise>
					<para>Or</para>
				</xsl:otherwise>
			</xsl:choose>
			<xsl:call-template name="describeElement"/>
		</xsl:for-each>
	</xsl:template>
	<!-- Describe an enumeration list -->
	<xsl:template name="describeEnum">
		<xsl:for-each select="xsd:enumeration">
			<tr>
				<td>
					<xsl:value-of select="@value"/>
				</td>
				<xsl:variable name="doc" select="xsd:annotation/xsd:documentation[@xml:lang = $lang]"/>
				<td>
					<xsl:value-of select="$doc/@source"/>
				</td>
				<td>
					<p>
						<xsl:value-of select="$doc"/>
					</p>
				</td>
			</tr>
		</xsl:for-each>
	</xsl:template>
	<!-- Describe a element -->
	<xsl:template name="describeElement">
		<para>
			<xsl:choose>
				<xsl:when test="@ref">
					<b>
						<xsl:call-template name="linkToElement">
							<xsl:with-param name="name" select="@ref"/>
						</xsl:call-template>
					</b>
				</xsl:when>
				<xsl:otherwise>
					<b>
						<xsl:value-of select="@name"/>
					</b>
				</xsl:otherwise>
			</xsl:choose>
			<!-- Determine cardinality -->
			<xsl:variable name="min">
				<xsl:choose>
					<xsl:when test="@minOccurs='0'"> zero </xsl:when>
					<xsl:when test="@minOccurs='unbounded'"> more </xsl:when>
					<xsl:otherwise> one </xsl:otherwise>
				</xsl:choose>
			</xsl:variable>
			<xsl:variable name="max">
				<xsl:choose>
					<xsl:when test="@maxOccurs='0'"> zero </xsl:when>
					<xsl:when test="@maxOccurs='unbounded'"> more </xsl:when>
					<xsl:otherwise> one </xsl:otherwise>
				</xsl:choose>
			</xsl:variable>
			<xsl:choose>
				<xsl:when test="$min=$max"> (exactly one occurrence; </xsl:when>
				<xsl:otherwise>
					<xsl:choose>
						<xsl:when test="normalize-space($max) = 'one'"> (<xsl:value-of select="normalize-space($min)"/> or <xsl:value-of select="normalize-space($max)"/> occurrence; </xsl:when>
						<xsl:otherwise> (<xsl:value-of select="normalize-space($min)"/> or <xsl:value-of select="normalize-space($max)"/> occurrences; </xsl:otherwise>
					</xsl:choose>
				</xsl:otherwise>
			</xsl:choose>
			<!-- Determine type or content -->
			<xsl:choose>
				<xsl:when test="@ref">
					<xsl:variable name="ref" select="@ref"/>
					<xsl:for-each select="$allElements[@name=$ref]">
						<xsl:call-template name="describeElementType"/>
					</xsl:for-each>
				</xsl:when>
				<xsl:otherwise>
					<xsl:call-template name="describeElementType"/>
				</xsl:otherwise>
			</xsl:choose>
		</para>
	</xsl:template>
	<xsl:template name="describeElementType">
		<xsl:choose>
			<xsl:when test="@type"> of the type <xsl:call-template name="linkToType">
					<xsl:with-param name="name" select="@type"/>
				</xsl:call-template>) </xsl:when>
			<xsl:otherwise> with locally defined content) </xsl:otherwise>
		</xsl:choose>
		<xsl:if test="xsd:annotation/xsd:documentation[@xml:lang=$lang]">
			<itemizedlist>
				<listitem>
					<xsl:value-of select="xsd:annotation/xsd:documentation[@xml:lang=$lang]"/>
				</listitem>
			</itemizedlist>
		</xsl:if>
	</xsl:template>
	<xsl:template name="findImage">
		<xsl:param name="target"/>
		<xsl:for-each select="$imageMap//entry[@path=$target]">
			<xsl:variable name="image" select="concat($imagePath,@id,'.svg')"/>
			<xsl:variable name="width" select="@width"/>
			<xsl:variable name="height" select="@height"/>
			<graphic format="SVG" width="{$width}" depth="{$height}" fileref="{$image}"/>
		</xsl:for-each>
	</xsl:template>
	<xsl:template mode="generateUse" match="xsd:complexType">
		<xsl:apply-templates mode="generateLink" select=".">
			<xsl:with-param name="prefix" select="'Complex'"/>
			<xsl:with-param name="label" select="'Complex type'"/>
		</xsl:apply-templates>
	</xsl:template>
	<xsl:template mode="generateUse" match="xsd:simpleType">
		<xsl:apply-templates mode="generateLink" select=".">
			<xsl:with-param name="prefix" select="'Simple'"/>
			<xsl:with-param name="label" select="'Simple type'"/>
		</xsl:apply-templates>
	</xsl:template>
	<xsl:template mode="generateUse" match="xsd:element">
		<xsl:apply-templates mode="generateLink" select=".">
			<xsl:with-param name="prefix" select="'Element'"/>
			<xsl:with-param name="label" select="'Element'"/>
		</xsl:apply-templates>
	</xsl:template>
	<xsl:template mode="generateLink" match="node()">
		<xsl:param name="prefix" select="'Complex'"/>
		<xsl:param name="label" select="'Complex type'"/>
		<xsl:variable name="file" select="ancestor::file/@name"/>
		<listitem><xsl:value-of select="$label"/>: <link linkend="{$file}#{$prefix}.{@name}">
				<xsl:value-of select="@name"/>
			</link></listitem>
	</xsl:template>
</xsl:stylesheet>
