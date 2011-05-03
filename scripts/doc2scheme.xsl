<?xml version="1.0" encoding="UTF-8"?>
<xsl:stylesheet version="1.1" xmlns:xsl="http://www.w3.org/1999/XSL/Transform" xmlns:doc="http://www.fpml.org/coding-scheme/documentation">
	<xsl:param name="pwd"/>
	<xsl:output method="xml" version="1.0" encoding="UTF-8" indent="yes"/>
	<xsl:template match="schemeDefinitions">
		<xsl:variable name="catalog.version" select="version/@catalogVersion"/>
		<xsl:document href="{$pwd}\set-of-schemes-{$catalog.version}.xml">
			<gcl:CodeListSet xmlns:gcl="http://xml.genericode.org/2004/ns/CodeList/0.2/" xmlns:doc="http://www.fpml.org/coding-scheme/documentation" xmlns:xsi="http://www.w3.org/2001/XMLSchema-instance" xsi:schemaLocation="http://xml.genericode.org/2004/ns/CodeList/0.2/ CodeList.xsd">
				<Annotation>
					<Description>
						<doc:definition>
						
							<xsl:text>Definition of references to the set of FpML coding schemes.</xsl:text>
						</doc:definition>
					</Description>
				</Annotation>
				<Identification>
					<ShortName>
						<xsl:text>FpML Set of Coding Schemes</xsl:text>
					</ShortName>
					<Version>
						<xsl:text>1.0</xsl:text>
					</Version>
					<CanonicalUri>
						<xsl:text>http://www.fpml.org/coding-scheme/set-of-schemes</xsl:text>
					</CanonicalUri>
					<CanonicalVersionUri>
						<xsl:text>http://www.fpml.org/coding-scheme/set-of-schemes-1-0</xsl:text>
					</CanonicalVersionUri>
					<!-- in order to publish the files and the url resolves-->
					<LocationUri>
						<xsl:text>http://www.fpml.org/coding-scheme/set-of-schemes-1-0.xml</xsl:text>
					</LocationUri>
				</Identification>
				<xsl:apply-templates select="scheme" mode="bigFile"/>
				<xsl:apply-templates select="scheme"/>
				<xsl:apply-templates select="scheme" mode="validateUri"/>
			</gcl:CodeListSet>
		</xsl:document>
	</xsl:template>

	<!-- uri validation -->
	<xsl:template match="scheme[@name='entityIdScheme']" mode="validateUri" priority="10"/> <!-- skip this due to historical issues -->
	<xsl:template match="scheme[@name='entityNameScheme']" mode="validateUri" priority="10"/> <!-- skip this due to historical issues -->
	<xsl:template match="scheme[@name='exchangeIdScheme']" mode="validateUri" priority="10"/> <!-- skip this due to historical issues -->
	<xsl:template match="scheme[@name='instrumentIdScheme']" mode="validateUri" priority="10"/> <!-- skip this due to historical issues -->

	<xsl:template match="scheme[@external='yes']" mode="validateUri">
		<xsl:variable name="uri" select="substring-after(@uri, 'http://www.fpml.org/ext/')"/>
		<xsl:variable name="canUri" select="substring-after(@canUri, 'http://www.fpml.org/coding-scheme/external/')"/>
		<xsl:variable name="futureUri" select="substring-after(@futureuri, 'http://www.fpml.org/coding-scheme/external/')"/>
		<xsl:if test="not(starts-with($uri , $canUri))">
			<xsl:message>!!!!!!!!!!!!!!!!!!!</xsl:message>
			<xsl:message>Invalid uri/canonical URI combination for <xsl:value-of select="@name"/></xsl:message>
			<xsl:message>URI is  <xsl:value-of select="@uri"/></xsl:message>
			<xsl:message>Canonical URI is  <xsl:value-of select="@canUri"/></xsl:message>
			<xsl:message>!!!!!!!!!!!!!!!!!!!</xsl:message>
		</xsl:if>
		<xsl:if test="not(starts-with($futureUri,$canUri))">
			<xsl:message>!!!!!!!!!!!!!!!!!!!</xsl:message>
			<xsl:message>Invalid canoncial uri/future URI combination for <xsl:value-of select="@name"/></xsl:message>
			<xsl:message>Canonical URI is  <xsl:value-of select="@canUri"/></xsl:message>
			<xsl:message>Future URI is  <xsl:value-of select="@futureuri"/></xsl:message>
			<xsl:message>!!!!!!!!!!!!!!!!!!!</xsl:message>
		</xsl:if>
	</xsl:template>
	<xsl:template match="scheme" mode="validateUri">
		<xsl:if test="not(starts-with(@uri,@canUri))">
			<xsl:message>!!!!!!!!!!!!!!!!!!!</xsl:message>
			<xsl:message>Invalid uri/canonical URI combination for <xsl:value-of select="@name"/></xsl:message>
			<xsl:message>URI is  <xsl:value-of select="@uri"/></xsl:message>
			<xsl:message>Canonical URI is  <xsl:value-of select="@canUri"/></xsl:message>
			<xsl:message>!!!!!!!!!!!!!!!!!!!</xsl:message>
		</xsl:if>
	</xsl:template>

	<!-- file generation -->
	<xsl:template match="scheme" mode="bigFile">
		<xsl:choose>
			<xsl:when test="schemeValues">
				<CodeListRef>
					<Annotation>
						<Description>
							<xsl:apply-templates select="schemeDefinition"/>
							<xsl:apply-templates select="schemeDescription"/>
						</Description>
					</Annotation>
					<CanonicalUri>
						<xsl:value-of select="@canUri"/>
					</CanonicalUri>
					<CanonicalVersionUri>
						<xsl:value-of select="@uri"/>
					</CanonicalVersionUri>
					<!-- in order to publish the files and the url resolves-->
					<LocationUri>
						<xsl:value-of select="@url"/>
					</LocationUri>
					<xsl:apply-templates select="scheme" mode="bigFile"/>
				</CodeListRef>
			</xsl:when>
			<xsl:otherwise>
				<!--
				
				-->
			</xsl:otherwise>
		</xsl:choose>
	</xsl:template>
	<xsl:template match="scheme">
		<xsl:choose>
			<xsl:when test="schemeValues">
				<xsl:document href="{$pwd}\{@fileName}">
					<gcl:CodeList xmlns:gcl="http://xml.genericode.org/2004/ns/CodeList/0.2/" xmlns:doc="http://www.fpml.org/coding-scheme/documentation" xmlns:xsi="http://www.w3.org/2001/XMLSchema-instance" xsi:schemaLocation="http://xml.genericode.org/2004/ns/CodeList/0.2/ CodeList.xsd">
						<Annotation>
							<Description>
								<xsl:apply-templates select="schemeDefinition"/>
								<xsl:apply-templates select="schemeDescription"/>
							</Description>
						</Annotation>
						<Identification>
							<ShortName>
								<xsl:value-of select="@name"/>
							</ShortName>
							<!-- Values Have Been Added 1-2-2005-->
							<Version>
								<xsl:value-of select="@version"/>
							</Version>
							<CanonicalUri>
								<xsl:value-of select="@canUri"/>
							</CanonicalUri>
							<!-- End New Values Added-->
							<CanonicalVersionUri>
								<xsl:value-of select="@uri"/>
							</CanonicalVersionUri>
							<!-- in order to publish the files and the url resolves-->
							<LocationUri>
								<xsl:value-of select="@url"/>
							</LocationUri>
						</Identification>
						<ColumnSet>
							<Column Id="Code" Use="required">
								<ShortName>Code</ShortName>
								<Data Type="token">
									<Parameter ShortName="maxLength">63</Parameter>
								</Data>
							</Column>
							<Column Id="Source" Use="optional">
								<ShortName>Source</ShortName>
								<Data Type="string"/>
							</Column>
							<Column Id="Description" Use="optional">
								<ShortName>Description</ShortName>
								<Data Type="string"/>
							</Column>
							<Key Id="PrimaryKey">
								<ShortName>key</ShortName>
								<ColumnRef Ref="Code"/>
							</Key>
						</ColumnSet>
						<xsl:apply-templates select="schemeValues"/>
					</gcl:CodeList>
				</xsl:document>
			</xsl:when>
			<xsl:otherwise>
				<!--
					<gcl:CodeListSet xmlns:gcl="http://xml.genericode.org/2004/ns/CodeList/0.2/" xmlns:doc="http://www.fpml.org/example/scheme/documentation" xmlns:xsi="http://www.w3.org/2001/XMLSchema-instance" xsi:schemaLocation="http://xml.genericode.org/2004/ns/CodeList/0.2/ CodeList.xsd">
						<Annotation>
							<Description>
								<xsl:apply-templates select="schemeDefinition"/>
								<xsl:apply-templates select="schemeDescription"/>
							</Description>
						</Annotation>
						<Identification>
							<ShortName>
								<xsl:value-of select="@name"/>
							</ShortName>
				-->
				<!--the two following attributes don't exist yet in the schemeDefinitions.xml file-->
				<!--			
							<Version>
								<xsl:value-of select="@version"/>
							</Version>
							<CanonicalUri>
								<xsl:value-of select="@canUri"/>
							</CanonicalUri>
							<CanonicalVersionUri>
								<xsl:value-of select="@uri"/>
							</CanonicalVersionUri>
							<LocationUri>
								<xsl:value-of select="@url"/>
							</LocationUri>
						</Identification>
						<xsl:apply-templates select="alternateURI"/>
					</gcl:CodeListSet>
					-->
			</xsl:otherwise>
		</xsl:choose>
	</xsl:template>
	<xsl:template match="schemeDefinition">
		<doc:definition>
			<xsl:value-of select="."/>
		</doc:definition>
	</xsl:template>
	<xsl:template match="schemeDescription">
		<doc:description>
			<xsl:for-each select="paragraph">
				<doc:paragraph>
					<xsl:value-of select="."/>
				</doc:paragraph>
			</xsl:for-each>
		</doc:description>
	</xsl:template>
	<xsl:template match="schemeValues">
		<SimpleCodeList>
			<xsl:apply-templates select="schemeValue"/>
		</SimpleCodeList>
	</xsl:template>
	<xsl:template match="schemeValue">
		<Row>
			<Value>
				<SimpleValue>
					<xsl:value-of select="@name"/>
				</SimpleValue>
			</Value>
			<Value>
				<SimpleValue>
					<xsl:value-of select="@schemeValueSource"/>
				</SimpleValue>
			</Value>
			<Value>
				<SimpleValue>
					<xsl:value-of select="paragraph"/>
				</SimpleValue>
			</Value>
		</Row>
	</xsl:template>
	<xsl:template match="alternateURI">
		<CodeListRef>
			<Annotation>
				<Description>
					<xsl:apply-templates select="schemeDescription"/>
				</Description>
			</Annotation>
			<CanonicalVersionUri>
				<xsl:value-of select="@uri"/>
			</CanonicalVersionUri>
			<!--URL's added 1-2-2005-->
			<LocationUri>
				<xsl:value-of select="@url"/>
			</LocationUri>
		</CodeListRef>
	</xsl:template>
</xsl:stylesheet>
