<?xml version="1.0" encoding="UTF-8"?>
<xsl:stylesheet version="2.0" 
	xmlns:xsl="http://www.w3.org/1999/XSL/Transform" 
	xmlns:common="http://exslt.org/common" 
	xmlns:doc="http://www.fpml.org/coding-scheme/documentation"
	xmlns:saxon="http://icl.com/saxon"
	exclude-result-prefixes="common saxon">

<xsl:import href = "floating-rate-index-esma.xsl" />

	<xsl:param name="pwd"/>
	<xsl:param name="extended" select="'demo'" />
	<xsl:param name="filter.currency" />

	<xsl:output method="xml" version="1.0" encoding="UTF-8" indent="yes"/>

	<xsl:variable name="smallcase" select="'abcdefghijklmnopqrstuvwxyz1234567890_-'" />
	<xsl:variable name="uppercase" select="'ABCDEFGHIJKLMNOPQRSTUVWXYZ1234567890_-'" />

	<xsl:variable name="is.extended" select="$extended = 'full'" />

	<xsl:variable name="demo.extended.currencies.TF">
		<currency>CAD</currency>
	</xsl:variable>

	<xsl:variable name="major.currencies.TF">
		<currency>USD</currency>
		<currency>EUR</currency>
		<currency>GBP</currency>
		<currency>JPY</currency>
		<currency>CHF</currency>
		<currency>CAD</currency>
		<currency>AUD</currency>
		<currency>HKD</currency>
	</xsl:variable>

	<xsl:variable name="extended.currencies">
		<xsl:choose>
			<xsl:when test="$extended='demo'">
				<xsl:copy-of select="common:node-set($demo.extended.currencies.TF)"/>
			</xsl:when>
			<xsl:when test="$extended='majors'">
				<xsl:copy-of select="common:node-set($major.currencies.TF)"/>
			</xsl:when>
			<xsl:otherwise/>
		</xsl:choose>
	</xsl:variable>

	<xsl:variable name="filename.suffix">
		<xsl:choose>
			<xsl:when test="$extended='demo'"/>
			<xsl:when test="$extended='majors'">-majors</xsl:when>
			<xsl:otherwise>-full</xsl:otherwise>
		</xsl:choose>
	</xsl:variable>

	<!-- uri validation -->
	<xsl:template match="scheme[@name = 'entityIdScheme']" mode="validateUri" priority="10"/>
	<!-- skip this due to historical issues -->
	<xsl:template match="scheme[@name = 'entityNameScheme']" mode="validateUri" priority="10"/>
	<!-- skip this due to historical issues -->
	<xsl:template match="scheme[@name = 'exchangeIdScheme']" mode="validateUri" priority="10"/>
	<!-- skip this due to historical issues -->
	<xsl:template match="scheme[@name = 'instrumentIdScheme']" mode="validateUri" priority="10"/>
	<!-- skip this due to historical issues -->

<xsl:template match = "/" >
	<xsl:apply-templates select = "*" />
</xsl:template>

<xsl:template match = "codingSchemes" >
	<xsl:choose>
		<xsl:when test="$is.extended">
			<xsl:apply-templates select = "*[@inEnhanced='YES']"  mode="generate-file"/>
		</xsl:when>
		<xsl:otherwise>
			<xsl:apply-templates select = "*[@inBasic='YES']"  mode="generate-file"/>
		</xsl:otherwise>
	</xsl:choose>
</xsl:template>
	
	
	
<xsl:template match="*" priority="-2" mode="generate-file">
	<xsl:message>Generated no file for <xsl:value-of select="local-name(.)"/></xsl:message>
</xsl:template>


<xsl:template match="*[@fileName]" priority="1" mode="generate-file">
	<xsl:document href="{$pwd}\{@fileName}">
		<xsl:apply-templates select="." mode="generate-data"/>
	</xsl:document>
</xsl:template>


	<xsl:template match="floatingRateOptions"  priority="3" mode="generate-file"/>

	<xsl:template match="floatingRateOptions[index]" priority="10" mode="generate-file">
		<xsl:message>uri is <xsl:value-of select="@uri"/></xsl:message>
		<xsl:variable name="filename">
			<xsl:value-of select="substring-before(@fileName,'.')"/>
			<!-- <xsl:value-of select="$filename.suffix"/> -->
			<xsl:text>.</xsl:text>
			<xsl:value-of select="substring-after(@fileName,'.')"/>
		</xsl:variable>
		<xsl:message>file name is <xsl:value-of select="$filename"/></xsl:message>
		<xsl:document href="{$pwd}\{$filename}">
			<xsl:apply-templates select="." mode="generate-data"/>
		</xsl:document>
	</xsl:template>


	<xsl:template match="*" mode="generate-data">
		<gcl:CodeList xmlns:gcl="http://xml.genericode.org/2004/ns/CodeList/0.2/" xmlns:doc="http://www.fpml.org/coding-scheme/documentation" xmlns:xsi="http://www.w3.org/2001/XMLSchema-instance" xsi:schemaLocation="http://xml.genericode.org/2004/ns/CodeList/0.2/ CodeList.xsd">
			<xsl:apply-templates select="." mode="generate-description"/>
			<xsl:apply-templates select="." mode="generate-identification"/>
			<xsl:apply-templates select="." mode="generate-columnset"/>
			<xsl:apply-templates select="." mode="generate-rows"/>
		</gcl:CodeList>
	</xsl:template>

	<xsl:template match="*" mode="generate-description" >
		<Annotation>
			<Description>
				<xsl:apply-templates select="." mode="generate-definition"/>
				 <doc:publicationDate><xsl:value-of select="@publicationDate"/></doc:publicationDate>
				 <xsl:if test="@status = 'working draft'"><doc:status>working-draft</doc:status></xsl:if>
				 <xsl:call-template name="confidentiality"/>
			</Description>
		</Annotation>
	</xsl:template>

	<xsl:template name="confidentiality" >
		<xsl:choose>
			<xsl:when test="$is.extended">
				<doc:confidentiality>This document contains proprietary data provided under license.  This data may not be shared beyond the terms of the license under which it was provided.</doc:confidentiality>
			</xsl:when>
			<xsl:otherwise>
				<doc:confidentiality>This document contains only public information.</doc:confidentiality>
			</xsl:otherwise>
		</xsl:choose>
	</xsl:template>

	<xsl:template match="*" mode="generate-definition" prority="-1" />

	<xsl:template match="currencies" mode="generate-definition" >
		 <doc:definition>FpML currencies and currency metadata</doc:definition>
	</xsl:template>

	<xsl:template match="administrators" mode="generate-definition" >
		 <doc:definition>FpML Administrators and metadata</doc:definition>
	</xsl:template>

	<xsl:template match="benchmarks" mode="generate-definition" >
		 <doc:definition>FpML Benchmark rates</doc:definition>
	</xsl:template>

	<xsl:template match="businessCenters" mode="generate-definition" >
		 <doc:definition>FpML Business Centers.</doc:definition>
	</xsl:template>

	<xsl:template match="publicationCalendars" mode="generate-definition" >
		 <doc:definition>FpML Rate Publication Calendars.</doc:definition>
	</xsl:template>



	<xsl:template match="floatingRateOptions" mode="generate-description" >
		<Annotation>
			<Description>
				 <doc:definition>The FpML floating rate index codes contained in this document are based on the ISDA Floating Rate Options as published by ISDA in the 2021 ISDA Definitions, the 2006 ISDA Definitions, the Annex to the 2000 Definitions, Section 7.1. Rate Options, and other sources, including broker rates.  The codes correspond to their respective ISDA FRO only in the context of a transaction incorporating the corresponding contractual definitions.</doc:definition>
				 <doc:publicationDate><xsl:value-of select="@publicationDate"/></doc:publicationDate>
				 <xsl:if test="@status = 'working draft'"><doc:status>working-draft</doc:status></xsl:if>
				 <xsl:call-template name="confidentiality"/>
				 <doc:disclaimer>IMPORTANT: This document maps certain Floating Rate Option labels in the 2006 ISDA Definitions against Floating Rate Option labels in the 2021 ISDA Interest Rate Derivatives Definitions to the extent that they derive from the same underlying benchmark and is provided for information purposes on an 'as is' basis only.  It does not signify that one Floating Rate Option is a successor to another Floating Rate Option or that the definition of such Floating Rate Options are identical.  Among other differences, Floating Rate Options under the 2021 ISDA Interest Rate Derivatives Definitions may have updated fixing dates and fixing times, administrator names and fallback provisions in comparison to mapped Floating Rate Options under the 2006 ISDA Definitions. No representation is made as to its accuracy or completeness and the information it contains should not be relied on for any particular purpose. None of ISDA, FpML, their directors, staff or agents accept any responsibility for any inaccuracy or any loss incurred by any party as a result of any use to which it may be put. Consumers of this document should undertake their own due diligence on the subject matter it contains, in combination with such professional advisors as may be appropriate.</doc:disclaimer>
			</Description>
		</Annotation>
	</xsl:template>

	<xsl:template match="*" mode="generate-identification" >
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
	</xsl:template>

	<xsl:template match="*" mode="generate-columnset" >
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
			<xsl:apply-templates mode="generate-metadata-description" select="."/>
			<Key Id="PrimaryKey">
				<ShortName>key</ShortName>
				<ColumnRef Ref="Code"/>
			</Key>
		</ColumnSet>
	</xsl:template>

	<xsl:template match="floatingRateIndex" mode="generate-metadata-description" >
			<Column Id="Metadata" Use="optional">
				<ShortName>Metadata</ShortName>
				<Data Type="structured">
					<Annotation>
						<xsl:choose>
							<xsl:when test="count($extended.currencies/*) =0">
								<Description>
									<doc:description>Full metadata is supplied for 2021 ISDA FROs in all currencies. Partial metada is provided for non-2021 FROs.</doc:description>
									<doc:disclaimer>This metadata is only relevant if the floating rate index code is used as an ISDA-defined Floating Rate Option as part of a Transaction as defined under the ISDA Definitions.  For any other use of this floating rate index code (for instance as part of a loan transaction), the metadata is not applicable.</doc:disclaimer>
								</Description>
							</xsl:when>
							<xsl:otherwise>
								<Description>
									<doc:description>Partial metadata is supplied for all ISDA FROs.  Full metadata is provided for demonstration purposes for 2021 FROs in the currencies listed below.</doc:description>
									<doc:disclaimer>This metadata is only relevant if the floating rate index code is used as an ISDA-defined Floating Rate Option as part of a Transaction as defined under the ISDA Definitions.  For any other use of this floating rate index code (for instance as part of a loan transaction), the metadata is not applicable.</doc:disclaimer>
								</Description>
								<AppInfo>
									<doc:currencies>
										<xsl:copy-of select="$extended.currencies"/>
									</doc:currencies>
								</AppInfo>
							</xsl:otherwise>
						</xsl:choose>
					</Annotation>
				</Data>
			</Column>
	</xsl:template>

	<xsl:template match="*" mode="generate-metadata-description" priority="-1">
		<xsl:if test="$is.extended">
			<Column Id="Metadata" Use="optional">
				<ShortName>Metadata</ShortName>
				<Data Type="structured">
					<Annotation>
						<Description>
							<doc:description>Full metadata is supplied.</doc:description>
						</Description>
					</Annotation>
				</Data>
			</Column>
		</xsl:if>
	</xsl:template>

	<xsl:template match="*" mode="generate-rows" priority = "-1"/>

	<xsl:template match="*" mode="generate-rows" >
		<xsl:variable name="rows">
			<xsl:apply-templates select="*" mode="generate-row"/>
		</xsl:variable>
		<SimpleCodeList>
			<xsl:for-each select="$rows/Row">
				<xsl:sort select = "@sortval" data-type="text" order="ascending" />
				<xsl:copy>
					<xsl:copy-of select="*"/>
				</xsl:copy>
			</xsl:for-each>
		</SimpleCodeList>
	</xsl:template>

	<xsl:template match="floatingRateOptions" mode="generate-rows" >
		<xsl:variable name="rows">
			<xsl:choose>
				<xsl:when test="string-length($filter.currency) &gt; 0">
					<xsl:apply-templates select="index[currency=$filter.currency]" />
				</xsl:when>
				<xsl:otherwise>
					<xsl:apply-templates select="index" /> 
				</xsl:otherwise>
			</xsl:choose>
		</xsl:variable>
		<SimpleCodeList>
			<xsl:for-each select="$rows/Row">
				<xsl:sort select = "@sortval" data-type="text" order="ascending" />
				<xsl:copy>
					<xsl:copy-of select="*"/>
				</xsl:copy>
			</xsl:for-each>
		</SimpleCodeList>
	</xsl:template>

	<xsl:template match="field" mode="column-annotation" />

	<xsl:template match="field[@description]" mode="column-annotation" >
		<Annotation>
			<Description>
				<doc:description>
					<doc:paragraph><xsl:value-of select="@description"/></doc:paragraph>
				</doc:description>
			</Description>
		</Annotation>
	</xsl:template>


	<xsl:template match="index" priority ="-1" />

	<xsl:template match="codeDescription" mode="code-description" priority ="-1" >
		<Annotation>
			<Description>
				<doc:description>
					<doc:paragraph><xsl:value-of select="."/></doc:paragraph>
				</doc:description>
			</Description>
		</Annotation>
	</xsl:template>


	<xsl:template match="index[supportedDefinition]" >
		<Row sortval="{translate(name, $uppercase, $smallcase)}" >
			<xsl:apply-templates mode="code-description" select="codeDescription"/>
			<Value>
				<SimpleValue>
					<xsl:value-of select="name"/>
				</SimpleValue>
			</Value>
			<Value>
				<SimpleValue><xsl:apply-templates mode="source" select="."/></SimpleValue>
			</Value>
			<Value>
				<xsl:apply-templates mode="description" select="."/>
			</Value>
			<xsl:apply-templates mode="format-metadata" select="."/>
		</Row>
	</xsl:template>

	<xsl:template mode="source" match="index[name='CLP-TNA']">EMT-ISDA</xsl:template>
	<xsl:template mode="source" match="index">ISDA</xsl:template>

	<xsl:template mode="description" match="index[name='CLP-TNA']" priority="100">
		<SimpleValue>Refers to the Indice Camara Promedio ("ICP") rate for Chilean Pesos which, for a Reset Date, is determined and published by the Asociacion de Bancos e Instituciones Financieras de Chile A.G. ("ABIF") in accordance with the "Reglamento Indice de Camara Promedio" of the ABIF as published in the Diario Oficial de la Republica de Chile (the "ICP Rules") and which is reported on the ABIF website by not later than 10:00 a.m., Santiago time, on that Reset Date.</SimpleValue>
	</xsl:template>
	<xsl:template mode="description" match="index[supportedDefinition='2021' and supportedDefinition='2006']" priority="10">
		<SimpleValue>Per 2021 ISDA Interest Rate Derivatives Definitions Floating Rate Matrix and 2006 ISDA Definitions, Section 7.1 Rate Options, as amended and supplemented through the date on which parties enter into the relevant transaction.</SimpleValue>
	</xsl:template>
	<xsl:template mode="description" match="index[supportedDefinition='2006' or supportedDefinition='2000']">
		<SimpleValue>Per 2006 ISDA Definitions or Annex to the 2000 ISDA Definitions, Section 7.1 Rate Options, as amended and supplemented through the date on which parties enter into the relevant transaction.</SimpleValue>
	</xsl:template>
	<xsl:template mode="description" match="index[supportedDefinition='2021']">
		<SimpleValue>Per 2021 ISDA Interest Rate Derivatives Definitions Floating Rate Matrix, as amended through the date on which parties enter into the relevant transaction.</SimpleValue>
	</xsl:template>
	<xsl:template mode="description" match="index">
		<SimpleValue>Per 2021 ISDA Interest Rate Derivatives Definitions Floating Rate Matrix, 2006 ISDA Definitions, or Annex to the 2000 ISDA Definitions, Section 7.1 Rate Options, as amended and supplemented through the date on which parties enter into the relevant transaction.</SimpleValue>
	</xsl:template>

	<xsl:template match="index" mode="format-metadata" priority="10">
		<xsl:variable name="metadata">
			<xsl:apply-templates mode="format-reference" select="."/>
			<xsl:apply-templates mode="format-mapping" select="."/>
			<xsl:apply-templates mode="format-external" select="."/>
			<xsl:apply-templates mode="format-calc-params" select="."/>
		</xsl:variable>
		<Value>
			<ComplexValue>
				<xsl:copy-of select="$metadata/*[*]"/>
			</ComplexValue>
		</Value>
	</xsl:template>

	<xsl:template match="index" mode="format-reference" priority="10">
		<doc:definition>
			<xsl:for-each select="supportedDefinition[.='2006' or .='2021']">
				<doc:reference>
					<xsl:attribute name="title"><xsl:value-of select="text()"/> ISDA Definitions</xsl:attribute>
					<xsl:attribute name="source">ISDA Definitions</xsl:attribute>
					<xsl:attribute name="version"><xsl:value-of select="text()"/></xsl:attribute>
				</doc:reference>
			</xsl:for-each>
			<xsl:if test="inBrMatrix='true'">
				<doc:reference source="Broker Matrix" version="2021"/>
			</xsl:if>
			<xsl:apply-templates mode="extended-definitions" select="."/>
		</doc:definition>
	</xsl:template>

	<xsl:template match="index" mode="format-mapping" priority="10">
		<xsl:variable name="index" select="."/>

		<doc:mapping>
			<xsl:for-each select="$index[supportedDefinition='2021']/replaces">
				<doc:from version="2006" >
					<xsl:value-of select="text()"/>
				</doc:from>
			</xsl:for-each>
			<xsl:for-each select="$index[supportedDefinition='2006']/replacedBy">
				<doc:to version="2021" >
					<xsl:value-of select="text()"/>
				</doc:to>
			</xsl:for-each>
		</doc:mapping>
	</xsl:template>


	<xsl:template match="index" mode="format-external" priority="10">
		<xsl:variable name="index" select="."/>
		<xsl:variable name="ccy" select="currency"/>

		<xsl:if test="count($extended.currencies/*) = 0 or $extended.currencies/*[.=$ccy]">
			<doc:external>
				<xsl:apply-templates mode="gen-iso" select="."/>
			</doc:external>
		</xsl:if>
	</xsl:template>

	<xsl:template match="index" mode="format-calc-params" priority="10">
		<xsl:variable name="index" select="."/>

		<doc:calculationParameters>
			<xsl:if test="$index[froType='OIS']">
				<doc:calculationMethod>OIS</doc:calculationMethod>
			</xsl:if>
			<xsl:apply-templates mode="extended-calc-params" select="."/>
		</doc:calculationParameters>
	</xsl:template>

	<xsl:template match="index" mode="extended-definitions" priority="-1">
		<xsl:variable name="ccy" select="currency"/>
		<xsl:choose>
			<xsl:when test="count($extended.currencies/*) = 0 or $extended.currencies/*[.=$ccy]">
				<xsl:apply-templates mode="output-extended-definitions" select="."/>
			</xsl:when>
			<xsl:otherwise>
				<xsl:if test="method='OIS Compounding'">
					<doc:method>OIS Compounding</doc:method>
				</xsl:if>
			</xsl:otherwise>
		</xsl:choose>
	</xsl:template>

	<xsl:template match="index" mode="output-extended-definitions" priority="10">
		<xsl:apply-templates mode="copy-metadata-field" select="startDate"/>
		<xsl:apply-templates mode="copy-metadata-field" select="updateDate"/>
		<xsl:apply-templates mode="copy-metadata-field" select="lastUpdatedSupplement"/>
		<xsl:apply-templates mode="copy-metadata-field" select="endDate"/>
		<xsl:apply-templates mode="copy-metadata-field" select="administrator"/>
		<!--
		<xsl:apply-templates mode="copy-metadata-field" select="administratorWebsite"/>
		-->
		<xsl:apply-templates mode="copy-metadata-field" select="inLoan"/>
		<xsl:apply-templates mode="copy-metadata-field" select="designatedMaturity"/>
	</xsl:template>


	<xsl:template match="index" mode="extended-calc-params" priority="-1">
		<xsl:variable name="ccy" select="currency"/>
		<xsl:if test="count($extended.currencies/*) = 0 or $extended.currencies/*[.=$ccy]">
			<xsl:apply-templates mode="output-extended-calc-params" select="."/>
		</xsl:if>
	</xsl:template>

	<xsl:template match="index" mode="output-extended-calc-params" priority="10">
		<xsl:apply-templates mode="copy-metadata-field" select="category"/>
		<xsl:apply-templates mode="copy-metadata-field" select="style"/>
		<xsl:apply-templates mode="copy-metadata-field" select="method"/>
		<xsl:apply-templates mode="copy-metadata-field" select="daycount"/>
		<xsl:apply-templates mode="copy-metadata-field" select="publicationCalendar"/>
		<xsl:apply-templates mode="copy-metadata-field" select="fixingTimeDefinition"/>
		<xsl:if test="fixingTime | fixingTimeBusinessCenter | fixingTimeDefinition"> <doc:fixing>
				<xsl:apply-templates mode="copy-metadata-field" select="fixingTime">
					<xsl:with-param name="name" select="'time'"/>
				</xsl:apply-templates>
				<xsl:apply-templates mode="fixing-business-center" select="."/>
			</doc:fixing>
			<xsl:apply-templates mode="alternative-fixing" select="."/>
		</xsl:if>
		<xsl:apply-templates mode="copy-metadata-field" select="fixingOffsetDefinition"/>
		<xsl:if test="fixingOffsetPeriod | fixingOffsetPeriodMultiplier | fixingOffsetBusinessCenter | fixingOffsetDefinition">
			<doc:fixingOffset>
				<xsl:apply-templates mode="copy-metadata-field" select="fixingOffsetPeriodMultiplier">
					<xsl:with-param name="name" select="'periodMultiplier'"/>
				</xsl:apply-templates>
				<xsl:apply-templates mode="copy-metadata-field" select="fixingOffsetPeriod">
					<xsl:with-param name="name" select="'period'"/>
				</xsl:apply-templates>
				<xsl:apply-templates mode="fixing-offset-business-center" select="*"/>
			</doc:fixingOffset>
			<xsl:apply-templates mode="alternative-fixing-offset" select="."/>
		</xsl:if>
		<xsl:apply-templates mode="copy-metadata-field" select="applicableBusinessDay"/>
	</xsl:template>


	<xsl:template match="*" mode="fixing-business-center" >
		<xsl:apply-templates mode="copy-metadata-field" select="fixingTimeBusinessCenter">
			<xsl:with-param name="name" select="'businessCenter'"/>
		</xsl:apply-templates>
	</xsl:template>

	<xsl:template match="*" mode="alternative-fixing" priority="-1"/>

	<xsl:template match="*[contains(alternativeFixingReason, 'overnight') and contains(alternativeFixingReason, 'tomorrow/next')]" mode="alternative-fixing"  priority="10">
		<doc:fixing>
			<xsl:call-template name="overnight" />
			<xsl:apply-templates mode="alternative-fixing-time" select="."/>
			<xsl:apply-templates mode="fixing-business-center" select="."/>
		</doc:fixing>
		<doc:fixing>
			<xsl:call-template name="tomnext" />
			<xsl:apply-templates mode="alternative-fixing-time" select="."/>
			<xsl:apply-templates mode="fixing-business-center" select="."/>
		</doc:fixing>
	</xsl:template>

	<xsl:template match="*" mode="alternative-fixing-time" priority="-1">
		<doc:time>
			<xsl:value-of select="alternativeFixingTime"/>
		</doc:time>
	</xsl:template>

	<xsl:template match="*[contains(alternativeFixingReason, 'overnight')]" mode="alternative-fixing"  priority="8">
		<doc:fixing>
			<xsl:call-template name="overnight" />
			<xsl:apply-templates mode="alternative-fixing-time" select="."/>
			<xsl:apply-templates mode="fixing-business-center" select="."/>
		</doc:fixing>
	</xsl:template>

	<xsl:template name="overnight" >
		<doc:indexTenor>
			<doc:periodMultiplier>1</doc:periodMultiplier>
			<doc:period>D</doc:period>
		</doc:indexTenor>
	</xsl:template>

	<xsl:template name="tomnext" >
			<doc:indexTenor>
				<doc:periodMultiplier>2</doc:periodMultiplier>
				<doc:period>D</doc:period>
			</doc:indexTenor>
	</xsl:template>

	<xsl:template match="*[alternativeFixingTime]" mode="alternative-fixing"  priority="5">
		<doc:fixing>
			<xsl:apply-templates mode="alternative-fixing-reason" select="alternativeFixingReason"/>
			<xsl:apply-templates mode="alternative-fixing-time" select="."/>
			<xsl:apply-templates mode="fixing-business-center" select="."/>
		</doc:fixing>
	</xsl:template>


	<xsl:template match="*" mode="alternative-fixing-reason" priority="-1"/>

	<xsl:template match="*[contains(., 'day following')]" mode="alternative-fixing-reason" priority="5">
		<doc:reason>EarlyClose</doc:reason>
	</xsl:template>

	<xsl:template match="*[contains(., 'half day')]" mode="alternative-fixing-reason" priority="5">
		<doc:reason>EarlyClose</doc:reason>
	</xsl:template>


	<!-- fixing offset -->

	<xsl:template match="*" mode="alternative-fixing-offset" priority="-1"/>

	<xsl:template match="*[contains(alternativeFixingOffsetReason, 'overnight')]" mode="alternative-fixing-offset"  priority="8">
		<doc:fixingOffset >
			<xsl:call-template name="overnight" />
			<xsl:apply-templates mode="copy-metadata-field" select="alternativeFixingOffsetPeriodMultiplier">
				<xsl:with-param name="name" select="'periodMultiplier'"/>
			</xsl:apply-templates>
			<xsl:apply-templates mode="copy-metadata-field" select="alternativeFixingOffsetPeriod">
				<xsl:with-param name="name" select="'period'"/>
			</xsl:apply-templates>
			<xsl:apply-templates mode="fixing-offset-business-center" select="*"/>
			<xsl:choose>
				<xsl:when test="alternativeFixingOffsetBusinessCenter">
					<xsl:apply-templates mode="copy-metadata-field" select="alternativeFixingOffsetBusinessCenter">
						<xsl:with-param name="name" select="'businessCenter'"/>
					</xsl:apply-templates>
				</xsl:when>
				<xsl:otherwise>
					<xsl:apply-templates mode="fixing-offset-business-center" select="*"/>
				</xsl:otherwise>
			</xsl:choose>
		</doc:fixingOffset>
	</xsl:template>


	<xsl:template match="*" mode="fixing-offset-business-center" >
		<xsl:apply-templates mode="copy-metadata-field" select="fixingOffsetBusinessCenter">
			<xsl:with-param name="name" select="'businessCenter'"/>
		</xsl:apply-templates>
	</xsl:template>



	<xsl:template match="*" mode="copy-metadata-field" priority="10">
		<xsl:param name="name" select="local-name(.)"/>
		<xsl:element name="doc:{$name}">
			<xsl:value-of select="text()"/>
		</xsl:element>
	</xsl:template>

	<xsl:template match="fixingTime[contains(.,'Close of business')]" mode="copy-metadata-field" priority="20">
		<doc:timeType souce="ISDA">CloseOfBusiness</doc:timeType>
	</xsl:template>

	<xsl:template match="fixingTime[contains(.,'Underlying Benchmark')]" mode="copy-metadata-field" priority="20">
		<doc:timeType souce="ISDA">UnderlyingBenchmarkPublication</doc:timeType>
	</xsl:template>


	<xsl:template match="*" mode="generate-row" priority="-1">
		<Row>
			<xsl:apply-templates mode="code-description" select="codeDescription"/>
			<xsl:apply-templates select="." mode="generate-row-code"/>
			<xsl:apply-templates select="." mode="generate-row-source"/>
			<xsl:apply-templates select="." mode="generate-row-description"/>
			<xsl:apply-templates select="." mode="generate-row-metadata"/>
		</Row>
	</xsl:template>


	<xsl:template match="*" mode="generate-row-code" priority="-1">TBD</xsl:template>

	<xsl:template match="*" mode="generate-row-code" priority="10">
		<Value>
			<SimpleValue><xsl:apply-templates select="." mode="row-code"/></SimpleValue>
		</Value>
	</xsl:template>

	<xsl:template match="*" mode="row-code" priority="-1">TBD</xsl:template>

	<xsl:template match="index" mode="row-code" priority="10"><xsl:value-of select="name"/></xsl:template>
	<xsl:template match="currency" mode="row-code" priority="10"><xsl:value-of select="currencyCode"/></xsl:template>
	<xsl:template match="businessCenter" mode="row-code" priority="10"><xsl:value-of select="code"/></xsl:template>
	<xsl:template match="administrator" mode="row-code" priority="10"><xsl:value-of select="administrator"/></xsl:template>
	<xsl:template match="publicationCalendar" mode="row-code" priority="10"><xsl:value-of select="code"/></xsl:template>
	<xsl:template match="benchmark" mode="row-code" priority="10"><xsl:value-of select="name"/></xsl:template>

	<xsl:template match="*" mode="generate-simple-value" >
		<Value>
			<SimpleValue><xsl:value-of select="."/></SimpleValue>
		</Value>
	</xsl:template>

	<xsl:template match="*" mode="generate-row-source" >
		<Value>
			<SimpleValue>ISDA</SimpleValue>
		</Value>
	</xsl:template>

	<xsl:template match="*" mode="generate-row-description" >
		<Value>
			<SimpleValue><xsl:apply-templates select="." mode="generate-row-description-value"/></SimpleValue>
		</Value>
	</xsl:template>

	<xsl:template match="index" mode="generate-row-description" >
		<Value>
			<xsl:apply-templates select="." mode="description"/>
		</Value>
	</xsl:template>

	<xsl:template match="*" mode="generate-row-description-value" priority="-1" >Per 2021 ISDA Definitions.</xsl:template>

	<xsl:template match="*[definition]" mode="generate-row-description-value" priority="5" >
		<xsl:value-of select="definition"/>
	</xsl:template>

	<xsl:template match="administrator" mode="generate-row-description-value" priority="3" >2021 ISDA Interest Rate Derivatives Definitions Floating Rate Matrix, column Administrator.</xsl:template>

	<xsl:template match="benchmark" mode="generate-row-description-value" priority="10" >
		<xsl:value-of select="definition1"/>
	</xsl:template>

	<xsl:template match="*[description]" mode="generate-row-description-value" priority="2">
		<xsl:value-of select="description"/>
	</xsl:template>

	<xsl:template match="currency" mode="generate-row-description-value" priority="2">
		<xsl:value-of select="name"/>
	</xsl:template>


	<xsl:template match="*" mode="generate-row-metadata" priority="-1" >
		<xsl:if test="$is.extended">
			<xsl:apply-templates mode="output-row-metadata" select="."/>
		</xsl:if>
	</xsl:template>

	<xsl:template match="*" mode="output-row-metadata" priority="-1" />

	<xsl:template match="currency" mode="output-row-metadata" >
		<Value>
			<ComplexValue>
				<xsl:apply-templates mode="copy-metadata-field" select="name"/>
				<xsl:apply-templates mode="copy-metadata-field" select="synonym"/>
				<xsl:apply-templates mode="copy-metadata-field" select="definition"/>
				<xsl:apply-templates mode="copy-metadata-field" select="businessCenter"/>
				<xsl:apply-templates mode="copy-metadata-field" select="additionalProvisions"/>
			</ComplexValue>
		</Value>
	</xsl:template>

	<xsl:template match="administrator" mode="output-row-metadata" >
		<Value>
			<ComplexValue>
				<xsl:apply-templates mode="copy-metadata-field" select="administratorWebsite"/>
			</ComplexValue>
		</Value>
	</xsl:template>

	<xsl:template match="publicationCalendar" mode="output-row-metadata" >
		<Value>
			<ComplexValue>
				<xsl:apply-templates mode="copy-metadata-field" select="notes"/>
			</ComplexValue>
		</Value>
	</xsl:template>

	<xsl:template match="benchmark" mode="output-row-metadata" >
		<Value>
			<ComplexValue>
				<xsl:apply-templates mode="copy-metadata-field" select="definition"/>
				<xsl:apply-templates mode="copy-metadata-field" select="administratorWebsite"/>
			</ComplexValue>
		</Value>
	</xsl:template>

	<xsl:template match="businessCenter" mode="output-row-metadata" >
		<Value>
			<ComplexValue>
				<xsl:apply-templates mode="copy-metadata-field" select="notes"/>
				<xsl:apply-templates mode="copy-metadata-field" select="cityName"/>
				<xsl:apply-templates mode="copy-metadata-field" select="countryName"/>
			</ComplexValue>
		</Value>
	</xsl:template>



</xsl:stylesheet>
