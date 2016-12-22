<?xml version="1.0" encoding="UTF-8"?>
<xsl:stylesheet xmlns:xsl="http://www.w3.org/1999/XSL/Transform" version="2.0" 
	xmlns="http://www.fpml.org/FpML-5/recordkeeping"
	xpath-default-namespace="http://www.fpml.org/FpML-5/recordkeeping"
	xmlns:common="http://exslt.org/common" 
	xmlns:xsd="http://www.w3.org/2001/XMLSchema"
	xmlns:xsi="http://www.w3.org/2001/XMLSchema-instance" 
	xmlns:saxon="http://saxon.sf.net/"
	exclude-result-prefixes="common xsd saxon"
	>
	<xsl:strip-space elements="*"/>
	<xsl:output method="xml" version="1.0" encoding="UTF-8" indent="yes" standalone="yes"/>



	<xsl:template match="nonpublicExecutionReport" >
		<regulatorReport xmlns="http://www.fpml.org/FpML-5/recordkeeping" xmlns:xsi="http://www.w3.org/2001/XMLSchema-instance" fpmlVersion="5-10" xsi:schemaLocation="http://www.fpml.org/FpML-5/recordkeeping ../fpml-main-5-10.xsd http://www.w3.org/2000/09/xmldsig# ../xmldsig-core-schema.xsd">

			<xsl:apply-templates/>
		</regulatorReport>
	</xsl:template>	

	<xsl:template match="comment()">
		<xsl:copy-of select="."/>
	</xsl:template>	

	<xsl:template match="node() | @*" priority="-1">
		<xsl:copy>
			<xsl:apply-templates select="@*|node()"/>
		</xsl:copy>
	</xsl:template>	


	<xsl:template match="originatingEvent|reportingPartyReference|counterPartyReference|clearingOrganizationPartyReference|arrangingBrokerReference|allocationAgentReference|deskReference|traderReference" priority="10" />

	<xsl:template match="onBehalfOf" />

	<xsl:template match="quote" />

	<xsl:template match="tradingEvent" />

	<xsl:template match="trade" >
		<xsl:apply-templates mode="transaction-identification" select="."/>
		<xsl:apply-templates mode="reporting-regime" select="."/>
		<xsl:apply-templates mode="non-product-information" select="."/>
		<xsl:apply-templates mode="product-information" select="."/>
	</xsl:template>	

	<xsl:template match="trade" mode="transaction-identification" >
		<transactionIdentification>
			<xsl:copy-of select="tradeHeader/tradeDate"/>
			<xsl:apply-templates mode="transaction-identification" select="tradeHeader/partyTradeIdentifier[issuer]"/>

			<xsl:copy-of select="//reportingPartyReference"/>
			<xsl:copy-of select="//counterPartyReference"/>
			<!--
			<xsl:apply-templates mode="dereference-party" select="//reportingPartyReference">
				<xsl:with-param name="tag" select="'reportingPartyId'" />
				<xsl:with-param name="xmlid" select="'1'" />
			</xsl:apply-templates>
			<xsl:apply-templates mode="dereference-party" select="//counterPartyReference">
				<xsl:with-param name="tag" select="'counterPartyId'" />
				<xsl:with-param name="xmlid" select="'1'" />
			</xsl:apply-templates>
			-->
		</transactionIdentification>
	</xsl:template>	

	<xsl:template match="trade" mode="reporting-regime">
		<xsl:apply-templates mode="reporting-regime" select="tradeHeader/partyTradeInformation[1]/reportingRegime"/>
	</xsl:template>	

	<xsl:template match="reportingRegime" mode="reporting-regime">
		<xsl:copy>
			<xsl:copy-of select="@*"/>
			<xsl:copy-of select=".//supervisoryBody"/>
			<xsl:copy-of select=".//reportingRole"/>
			<xsl:copy-of select=".//reportingPurpose"/>
			<xsl:apply-templates select="." mode="regime-specific"/>
		</xsl:copy>
	</xsl:template>	

	<xsl:template mode="regime-specific" match="reportingRegime[.//supervisoryBody='CFTC']">
		<xsl:apply-templates mode="cftc-specific" select="."/>
	</xsl:template>	

	<xsl:template mode="regime-specific" match="reportingRegime[.//supervisoryBody='ESMA']">
		<xsl:apply-templates mode="esma-specific" select="."/>
	</xsl:template>	

	<xsl:template mode="regime-specific" match="*" priority="-1"/>


	<xsl:template match="trade" mode="non-product-information">
		<nonProductInformation>
			<xsl:apply-templates mode="copy-field" select="../originatingEvent">
				<xsl:with-param name="tag" select="'eventType'" />
			</xsl:apply-templates>
			<xsl:apply-templates mode="execution" select="."/>
			<xsl:apply-templates mode="clearing" select="."/>
			<xsl:apply-templates mode="allocation" select="."/>
			<xsl:apply-templates mode="confirmation" select="."/>
			<xsl:apply-templates mode="collateral" select="."/>
			<xsl:apply-templates mode="documentation" select="."/>
		</nonProductInformation>
	</xsl:template>	

	<xsl:template match="trade" mode="execution">
		<execution>
			<xsl:copy-of select="tradeHeader/executionDateTime"/>
			<xsl:apply-templates mode="dereference-field" select=".//relatedBusinessUnit[role='TradingDesk']">
				<xsl:with-param name="tag" select="'tradingDeskName'" />
			</xsl:apply-templates>
			<xsl:apply-templates mode="dereference-field" select=".//relatedBusinessUnit[role='Branch']">
				<xsl:with-param name="tag" select="'registeredBranchName'" />
			</xsl:apply-templates>
			<xsl:apply-templates mode="dereference-field" select=".//relatedPerson[role='Trader']">
				<xsl:with-param name="tag" select="'traderId'" />
			</xsl:apply-templates>
			<xsl:apply-templates mode="dereference-field" select=".//relatedPerson[role='Broker']">
				<xsl:with-param name="tag" select="'brokerId'" />
			</xsl:apply-templates>
			<xsl:for-each select=".//relatedParty[role='ArrangingBroker']/partyReference">
				<arrangingBrokerReference href="{@href}" />
			</xsl:for-each>
			<xsl:for-each select=".//relatedParty[role='ExecutingBroker']/partyReference">
				<executingBrokerReference href="{@href}" />
			</xsl:for-each>
			<!--
			<xsl:apply-templates mode="dereference-field" select=".//relatedParty[role='ArrangingBroker']">
				<xsl:with-param name="tag" select="'arrangingBroker'" />
			</xsl:apply-templates>
			<xsl:apply-templates mode="dereference-field" select=".//relatedParty[role='ExecutingBroker']">
				<xsl:with-param name="tag" select="'executingBroker'" />
			</xsl:apply-templates>
			-->
			<xsl:copy-of select="tradeHeader/partyTradeInformation/executionType"/>
			<xsl:copy-of select="tradeHeader/partyTradeInformation/executionVenueType"/>
			<xsl:for-each select=".//relatedParty[role='ExecutionVenue']/partyReference">
				<executionVenueReference href="{@href}" />
			</xsl:for-each>
			<xsl:apply-templates mode="copy-field" select=".//category">
				<xsl:with-param name="tag" select="'tradingRole'" />
			</xsl:apply-templates>
		</execution>
	</xsl:template>	

	<xsl:template match="trade" mode="clearing">
		<clearing>
			<xsl:copy-of select="tradeHeader/partyTradeInformation/intentToClear"/>
			<xsl:for-each select=".//relatedParty[role='ClearingOrganization']/partyReference">
				<clearingOrganizationReference href="{@href}" />
			</xsl:for-each>
			<xsl:copy-of select="tradeHeader/partyTradeInformation/clearingStatus"/>
			<xsl:copy-of select="tradeHeader/partyTradeInformation/timestamps/submittedForClearing"/>
			<xsl:copy-of select="tradeHeader/partyTradeInformation/timestamps/cleared"/>
		</clearing>
	</xsl:template>	

	<xsl:template match="trade" mode="allocation">
		<allocation>
			<xsl:copy-of select="tradeHeader/partyTradeInformation/intentToAllocate"/>
			<xsl:for-each select=".//relatedParty[role='AllocationAgent']/partyReference">
				<allocationAgentReference href="{@href}" />
			</xsl:for-each>
		</allocation>
	</xsl:template>	

	<xsl:template match="trade" mode="confirmation">
		<confirmation>
			<xsl:copy-of select="tradeHeader/partyTradeInformation/confirmationMethod"/>
			<xsl:copy-of select="tradeHeader/partyTradeInformation/timestamps/confirmed"/>
		</confirmation>
	</xsl:template>	

	<xsl:template match="trade" mode="collateral">
		<collateral>
			<xsl:copy-of select="tradeHeader/partyTradeInformation/collateralizationType"/>
			<xsl:copy-of select="tradeHeader/partyTradeInformation/collateralPortfolio"/>
		</collateral>
	</xsl:template>	

	<xsl:template match="trade" mode="documentation">
		<documentation>
			<xsl:copy-of select="documentation/masterAgreement/masterAgreementType"/>
			<xsl:copy-of select="documentation/masterAgreement/masterAgreementVersion"/>
			<xsl:copy-of select="documentation/masterAgreement/masterAgreementDate"/>
			<xsl:copy-of select="documentation/masterConfiramation/masterConfirmationType"/>
			<xsl:copy-of select="documentation/masterConfiramation/masterConfirmationDate"/>
		</documentation>
	</xsl:template>	

	<xsl:template match="trade" mode="regulator-specific">
		<xsl:comment> Regulator Specific fields </xsl:comment>
		<xsl:variable name="pti" select="tradeHeader/partyTradeInformation[partyReference/@href = //reportingPartyReference/@href]"/>
		<xsl:apply-templates mode="cftc-specific" select="$pti/reportingRegime[.//supervisoryBody='CFTC']"/>
		<xsl:apply-templates mode="esma-specific" select="$pti/reportingRegime[.//supervisoryBody='ESMA']"/>
	</xsl:template>	


	<xsl:template match="reportingRegime" mode="cftc-specific">
		<cftcDoddFrankInformation>
			<xsl:copy-of select="../largeSizeTrade"/>
			<xsl:copy-of select="mandatorilyClearable"/>
			<xsl:variable name="rpt.party" select="//party[@id = //reportingPartyReference/@href]"/>
			<reportingPartyOrganizationType>
				<xsl:value-of select="$rpt.party/organizationType"/>
			</reportingPartyOrganizationType>
			<xsl:variable name="counter.party" select="//party[@id = //counterPartyReference/@href]"/>
			<counterPartyOrganizationType>
				<xsl:value-of select="$counter.party/organizationType"/>
			</counterPartyOrganizationType>
			<counterPartyIsUSPerson>
				<xsl:value-of select="$counter.party/country = 'US'"/>
			</counterPartyIsUSPerson>
		</cftcDoddFrankInformation>
	</xsl:template>	

	<xsl:template match="reportingRegime" mode="esma-specific">
		<emirInformation>
			<xsl:copy-of select="mandatorilyClearable"/>
			<xsl:copy-of select="exceedsClearingThreshold"/>
			<reportingPartyIsFinancial>
				<xsl:value-of select="//partyEntityClassification[partyReference/@href = //reportingPartyReference/@href]/entityClassification = 'Financial'"/>
			</reportingPartyIsFinancial>
			<xsl:variable name="rpt.party" select="//party[@id = //reportingPartyReference/@href]"/>
			<reportingPartySector>
				<xsl:copy-of select="$rpt.party/classification/@*"/>
				<xsl:copy-of select="$rpt.party/classification/*"/>
			</reportingPartySector>
			<counterPartyIsFinancial>
				<xsl:value-of select="//partyEntityClassification[partyReference/@href = //counterPartyReference/@href]/entityClassification = 'Financial'"/>
			</counterPartyIsFinancial>

			<xsl:variable name="counter.party" select="//party[@id = //counterParty/@href]"/>
			<counterPartyIsEEA>
				<xsl:value-of select="$counter.party/region = 'EEA'"/>
			</counterPartyIsEEA>
			<intragroup>
				<xsl:value-of select="tradePartyRelationshipType = 'Intragroup'"/>
			</intragroup>
		</emirInformation>
	</xsl:template>	



	<xsl:template match="trade" mode="product-information" priority="5">
		<productInformation>
			<xsl:copy-of select="*[2]"/>
			<xsl:copy-of select="tradeHeader/partyTradeInformation/nonStandardTerms"/>
		</productInformation>
	</xsl:template>	


	<xsl:template match="trade[reportingProduct]" mode="product-information" priority="10">
		<productInformation>
			<xsl:apply-templates mode="product-classification" select="*[2]"/>
			<xsl:copy-of select="tradeHeader/partyTradeInformation/nonStandardTerms"/>
			<xsl:apply-templates mode="key-product-fields" select="*[2]"/>
			<xsl:copy-of select="optionData"/>
			<xsl:apply-templates mode="asset-class-specific" select="."/>
		</productInformation>
	</xsl:template>	

	<xsl:template match="*" mode="asset-class-specific" priority="-1" >
		<xsl:copy-of select="interestRateDetails|creditDetails|fxDetails|equityDetails|commodityDetails"/>
	</xsl:template>	


	<xsl:template match="*" mode="product-classification" >
		<xsl:copy-of select="primaryAssetClass|productType|productId"/>
	</xsl:template>	

	<xsl:template match="*" mode="key-product-fields" >
		<xsl:copy-of select="effectiveDate|terminationDate"/>
		<xsl:copy-of select="notional1Amount|notional1Currency"/>
		<xsl:copy-of select="notional2Amount|notional2Currency"/>
	</xsl:template>	


	<xsl:template match="partyTradeIdentifier" mode="transaction-identification" priority="-1" />

	<xsl:template match="partyTradeIdentifier[contains(issuer, 'cftc')]" mode="transaction-identification" >
		<xsl:apply-templates mode="copy-structure" select=".">
			<xsl:with-param name="tag" select="uniqueSwapIdentifier"/>
		</xsl:apply-templates>
	</xsl:template>	

	<xsl:template match="partyTradeIdentifier[not(contains(issuer, 'cftc'))]" mode="transaction-identification" >
		<xsl:apply-templates mode="copy-structure" select=".">
			<xsl:with-param name="tag" select="'uniqueTransactionIdentifier'"/>
		</xsl:apply-templates>
	</xsl:template>	

	<!-- utility templates -->

	<xsl:template mode="copy-field" match="*">
		<xsl:param name="tag"/>
		<xsl:element name="{$tag}">
			<xsl:copy-of select="@*"/>
			<xsl:copy-of select="text()"/>
		</xsl:element>
	</xsl:template>	

	<xsl:template mode="dereference-field" match="relatedParty">
		<xsl:param name="tag"/>
		<xsl:variable name="href" select="partyReference/@href"/>
		<xsl:variable name="targ" select="//party[@id=$href]"/>
		<xsl:element name="{$tag}">
			<xsl:copy-of select="$targ/partyId/@*"/>
			<xsl:value-of select="$targ/partyId"/>
		</xsl:element>
	</xsl:template>	

	<xsl:template mode="dereference-field" match="relatedBusinessUnit">
		<xsl:param name="tag"/>
		<xsl:variable name="href" select="businessUnitReference/@href"/>
		<xsl:variable name="targ" select="//party/businessUnit[@id=$href][1]"/>
		<xsl:element name="{$tag}">
			<xsl:copy-of select="$targ/name/@*"/>
			<xsl:value-of select="$targ/name"/>
		</xsl:element>
	</xsl:template>	

	<xsl:template mode="dereference-field" match="relatedPerson">
		<xsl:param name="tag"/>
		<xsl:variable name="href" select="personReference/@href"/>
		<xsl:variable name="targ" select="//party/person[@id=$href]"/>
		<xsl:element name="{$tag}">
			<xsl:copy-of select="$targ/personId/@*"/>
			<xsl:value-of select="$targ/personId"/>
		</xsl:element>
	</xsl:template>	

	<xsl:template mode="dereference-party" match="*">
		<xsl:param name="tag"/>
		<xsl:param name="xmlid" select="0"/>
		<xsl:variable name="href" select="@href"/>
		<xsl:variable name="targ" select="//party[@id=$href]"/>
		<xsl:element name="{$tag}">
			<xsl:copy-of select="$targ/partyId/@*"/>
			<xsl:if test="$xmlid">
				<xsl:attribute name="id"><xsl:value-of select="$href"/></xsl:attribute>
			</xsl:if>
			<xsl:value-of select="$targ/partyId"/>
		</xsl:element>
	</xsl:template>	


	<xsl:template mode="copy-structure" match="*">
		<xsl:param name="tag"/>
		<xsl:element name="{$tag}">
			<xsl:copy-of select="@*"/>
			<xsl:copy-of select="*"/>
		</xsl:element>
	</xsl:template>	

	<xsl:template match="party|account" >
		<xsl:copy-of select="."/>
	</xsl:template>	

</xsl:stylesheet>
