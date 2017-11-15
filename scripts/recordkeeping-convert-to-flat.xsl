<?xml version="1.0" encoding="UTF-8"?>
<xsl:stylesheet xmlns:xsl="http://www.w3.org/1999/XSL/Transform" version="2.0" 
	xmlns="http://www.fpml.org/FpML-5/regreporting"
	xpath-default-namespace="http://www.fpml.org/FpML-5/regreporting"
	xmlns:common="http://exslt.org/common" 
	xmlns:xsd="http://www.w3.org/2001/XMLSchema"
	xmlns:xsi="http://www.w3.org/2001/XMLSchema-instance" 
	xmlns:saxon="http://saxon.sf.net/"
	exclude-result-prefixes="common xsd saxon"
	>
	<xsl:strip-space elements="*"/>
	<xsl:output method="xml" version="1.0" encoding="UTF-8" indent="yes" standalone="yes"/>



	<xsl:template match="nonpublicExecutionReport" >
		<!--
		<regulatorReport xmlns="http://www.fpml.org/FpML-5/regreporting" xmlns:xsi="http://www.w3.org/2001/XMLSchema-instance" fpmlVersion="5-10" xsi:schemaLocation="http://www.fpml.org/FpML-5/regreporting ../fpml-main-5-10.xsd http://www.w3.org/2000/09/xmldsig# ../xmldsig-core-schema.xsd">
		-->
		<regulatorReport>
			<xsl:copy-of select="@*"/>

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

	<xsl:template match="originatingEvent|reportingPartyReference|counterPartyReference|beneficiaryReference|clearingOrganizationPartyReference|arrangingBrokerReference|allocationAgentReference|deskReference|traderReference|clearingFirmPartyReference|submittingPartyReference|tradeSourceReference|branchReference|salesBrokerReference|tradeRepositoryReference|priorTradeRepositoryReference|executionVenueReference|executingBrokerReference|investmentDecisionMakerReference|tradingDecisionMakerReference" priority="10" />

	<xsl:template match="isCorrection|correlationId|sequenceNumber" priority="10" />

	<xsl:template match="asOfDate|asOfTime" priority="10" />

	<xsl:template match="onBehalfOf" />

	<xsl:template match="quote" />

	<xsl:template match="tradingEvent" />

	<xsl:template match="trade" >
		<xsl:apply-templates mode="transaction-identification" select="."/>
		<xsl:apply-templates mode="party-roles" select="."/>
		<xsl:apply-templates mode="reporting-regime" select="."/>
		<xsl:apply-templates mode="trade-lifecycle-information" select="."/>
		<xsl:apply-templates mode="documentation-and-credit-information" select="."/>
		<xsl:apply-templates mode="product-information" select="."/>
		<xsl:apply-templates mode="valuation-information" select="."/>
		<xsl:if test="contains(../header/sentBy, 'SDR')">
			<xsl:apply-templates mode="reporting-audit-trail" select="."/>
		</xsl:if>
	</xsl:template>	

	<xsl:template match="trade" mode="transaction-identification" >
		<transactionIdentification>
			<xsl:copy-of select="tradeHeader/tradeDate"/>
			<xsl:apply-templates mode="transaction-identification" select="tradeHeader/partyTradeIdentifier[issuer]"/>
		</transactionIdentification>
	</xsl:template>	

	<xsl:template match="trade" mode="party-roles" >
		<partyRoles>

			<xsl:apply-templates mode="copy-reference" select="//tradeSource">
				<xsl:with-param name="tag" select="'reportOriginationPartyReference'" />
			</xsl:apply-templates>
			<xsl:copy-of select="//submittingPartyReference"/>
			<xsl:copy-of select="//reportingPartyReference"/>
			<xsl:copy-of select="//counterPartyReference"/>
			<xsl:copy-of select="//beneficiaryReference"/>
			<xsl:copy-of select="//branchReference"/>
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
		</partyRoles>
	</xsl:template>	

	<xsl:template match="trade" mode="reporting-audit-trail" >
		<reportingAuditTrail>
			<xsl:copy-of select="//tradeRepositoryReference"/>
			<xsl:apply-templates mode="copy-field" select=".//publiclyReported[1]">
				<xsl:with-param name="tag" select="'publiclyReportedTime'" />
			</xsl:apply-templates>
			<xsl:apply-templates mode="copy-field" select=".//publicleportUpdated[1]">
				<xsl:with-param name="tag" select="'publicReportUpdatedTime'" />
			</xsl:apply-templates>
			<xsl:apply-templates mode="copy-field" select=".//nonpubliclyReported[1]">
				<xsl:with-param name="tag" select="'firstSubmittedTime'" />
			</xsl:apply-templates>
			<xsl:apply-templates mode="copy-field" select=".//nonpublicReportUpdated[1]">
				<xsl:with-param name="tag" select="'mostRecentlyUpdatedTime'" />
			</xsl:apply-templates>
			<xsl:copy-of select="//priorTradeRepositoryReference"/>
		</reportingAuditTrail>
	</xsl:template>	

	<xsl:template match="trade" mode="reporting-regime">
		<xsl:apply-templates mode="reporting-regime" select="tradeHeader/partyTradeInformation[1]/reportingRegime"/>
	</xsl:template>	

	<xsl:template match="reportingRegime" mode="reporting-regime">
		<xsl:copy>
			<xsl:copy-of select="@*"/>
			<xsl:copy-of select="name"/>
			<xsl:copy-of select=".//supervisoryBody"/>
			<xsl:copy-of select=".//reportingRole"/>
			<xsl:copy-of select=".//reportingPurpose"/>
			<xsl:apply-templates select="." mode="regime-clearing"/>
			<xsl:apply-templates select="." mode="regime-specific"/>
		</xsl:copy>
	</xsl:template>	

	<xsl:template mode="regime-clearing" match="reportingRegime">
		<clearing>
			<xsl:copy-of select="mandatorilyClearable"/>
			<xsl:copy-of select="exceedsClearingThreshold"/>
			<xsl:apply-templates mode="copy-field" select="..//endUserException">
				<xsl:with-param name="tag" select="'clearingException'" />
			</xsl:apply-templates>
			<xsl:apply-templates mode="copy-field" select="..//endUserExceptionReason">
				<xsl:with-param name="tag" select="'clearingExceptionReason'" />
			</xsl:apply-templates>
		</clearing>
	</xsl:template>	

	<xsl:template mode="regime-specific" match="reportingRegime[.//supervisoryBody='CFTC']">
		<xsl:apply-templates mode="cftc-specific" select="."/>
	</xsl:template>	

	<xsl:template mode="regime-specific" match="reportingRegime[name='EMIR']">
		<xsl:apply-templates mode="emir-specific" select="."/>
	</xsl:template>	

	<xsl:template mode="regime-specific" match="reportingRegime[name='MiFIR']">
		<xsl:apply-templates mode="mifir-specific" select="."/>
	</xsl:template>	

	<xsl:template mode="regime-specific" match="*" priority="-1"/>

	<xsl:template match="trade" mode="trade-lifecycle-information">
		<tradeLifecycleInformation>
			<xsl:apply-templates mode="event" select="."/>
			<xsl:apply-templates mode="pretrade" select="."/>
			<xsl:apply-templates mode="execution" select="."/>
			<xsl:apply-templates mode="clearing" select="."/>
			<xsl:apply-templates mode="allocation" select="."/>
		</tradeLifecycleInformation>
	</xsl:template>	

	<xsl:template match="trade" mode="documentation-and-credit-information">
		<documentationAndCreditInformation>
			<xsl:apply-templates mode="confirmation" select="."/>
			<xsl:apply-templates mode="collateral" select="."/>
			<xsl:apply-templates mode="documentation" select="."/>
		</documentationAndCreditInformation>
	</xsl:template>	

	<xsl:template match="trade" mode="pretrade">
		<xsl:if test="tradeHeader/originatingPackage or .//orderSubmitted">
			<pretrade>
				<xsl:copy-of select="tradeHeader/originatingPackage/packageIdentifier"/>
				<xsl:copy-of select="tradeHeader/originatingPackage/packageType"/>
				<xsl:copy-of select="tradeHeader/originatingPackage/sequenceNumber"/>
				<xsl:apply-templates mode="copy-field" select="tradeHeader/originatingPackage/orderIdentifier/orderId">
					<xsl:with-param name="tag" select="'orderIdentifier'" />
				</xsl:apply-templates>
				<xsl:apply-templates mode="copy-field" select=".//orderSubmitted[1]">
					<xsl:with-param name="tag" select="'orderSubmittedTime'" />
				</xsl:apply-templates>
			</pretrade>
		</xsl:if>
	</xsl:template>	


	<xsl:template match="trade" mode="execution">
		<execution>
			<xsl:copy-of select="tradeHeader/partyTradeInformation/executionDateTime[1]"/>
			<xsl:copy-of select="tradeHeader/partyTradeInformation/executionType"/>
			<xsl:copy-of select="tradeHeader/partyTradeInformation/executionVenueType"/>
			<xsl:copy-of select="//executionVenueReference"/>
			<xsl:copy-of select="//arrangingBrokerReference"/>
			<xsl:copy-of select="//executingBrokerReference"/>
			<xsl:copy-of select="//tradingDeskReference"/>
			<xsl:copy-of select="//salesBrokerReference"/>
			<xsl:copy-of select="//tradingDecisionMakerReference"/>
			<xsl:copy-of select="//investmentDecisionMakerReference"/>

			<!--
			<xsl:for-each select=".//relatedParty[role='ExecutionVenue']/partyReference">
				<executionVenueReference href="{@href}" />
			</xsl:for-each>

			<xsl:for-each select=".//relatedParty[role='ArrangingBroker']/partyReference">
				<arrangingBrokerReference href="{@href}" />
			</xsl:for-each>
			<xsl:for-each select=".//relatedParty[role='ExecutingBroker']/partyReference">
				<executingBrokerReference href="{@href}" />
			</xsl:for-each>

			<xsl:apply-templates mode="copy-reference" select=".//relatedBusinessUnit[role='TradingDesk']">
				<xsl:with-param name="tag" select="'tradingDeskReference'" />
			</xsl:apply-templates>
			<xsl:apply-templates mode="copy-reference" select=".//relatedBusinessUnit[role='Branch']">
				<xsl:with-param name="tag" select="'registeredBranchReference'" />
			</xsl:apply-templates>
			<xsl:apply-templates mode="copy-reference" select=".//relatedPerson[role='Trader']">
				<xsl:with-param name="tag" select="'traderReference'" />
			</xsl:apply-templates>
			<xsl:apply-templates mode="copy-reference" select=".//relatedPerson[role='Broker']">
				<xsl:with-param name="tag" select="'brokerReference'" />
			</xsl:apply-templates>
			<xsl:apply-templates mode="copy-reference" select=".//relatedPerson[role='TradingDecisionMaker']">
				<xsl:with-param name="tag" select="'tradingDecisionMakerReference'" />
			</xsl:apply-templates>
			<xsl:apply-templates mode="copy-reference" select=".//relatedParty[role='ArrangingBroker']">
				<xsl:with-param name="tag" select="'arrangingBroker'" />
			</xsl:apply-templates>
			<xsl:apply-templates mode="copy-reference" select=".//relatedParty[role='ExecutingBroker']">
				<xsl:with-param name="tag" select="'executingBroker'" />
			</xsl:apply-templates>
			-->
			<xsl:apply-templates mode="copy-field" select=".//category">
				<xsl:with-param name="tag" select="'tradingRole'" />
			</xsl:apply-templates>
			<xsl:copy-of select=".//isAccountingHedge[1]"/>
		</execution>
	</xsl:template>	

	<xsl:template match="trade" mode="execution-dereference">
		<execution>
			<xsl:copy-of select="tradeHeader/partyTradeInformation/executionDateTime[1]"/>
			<xsl:copy-of select="tradeHeader/partyTradeInformation/executionType"/>
			<xsl:copy-of select="tradeHeader/partyTradeInformation/executionVenueType"/>
			<xsl:for-each select=".//relatedParty[role='ExecutionVenue']/partyReference">
				<executionVenueReference href="{@href}" />
			</xsl:for-each>

			<xsl:for-each select=".//relatedParty[role='ArrangingBroker']/partyReference">
				<arrangingBrokerReference href="{@href}" />
			</xsl:for-each>
			<xsl:for-each select=".//relatedParty[role='ExecutingBroker']/partyReference">
				<executingBrokerReference href="{@href}" />
			</xsl:for-each>

			<xsl:apply-templates mode="dereference-field" select=".//relatedBusinessUnit[role='TradingDesk']">
				<xsl:with-param name="tag" select="'tradingDeskName'" />
			</xsl:apply-templates>
			<!--
			<xsl:apply-templates mode="dereference-field" select=".//relatedBusinessUnit[role='Branch']">
				<xsl:with-param name="tag" select="'registeredBranchName'" />
			</xsl:apply-templates>
			-->
			<xsl:apply-templates mode="dereference-field" select=".//relatedPerson[role='Trader']">
				<xsl:with-param name="tag" select="'traderId'" />
			</xsl:apply-templates>
			<xsl:apply-templates mode="dereference-field" select=".//relatedPerson[role='Broker']">
				<xsl:with-param name="tag" select="'brokerId'" />
			</xsl:apply-templates>
			<xsl:apply-templates mode="dereference-field" select=".//relatedPerson[role='TradingDecisionMaker']">
				<xsl:with-param name="tag" select="'tradingDecisionMakerId'" />
			</xsl:apply-templates>
			<!--
			<xsl:apply-templates mode="dereference-field" select=".//relatedParty[role='ArrangingBroker']">
				<xsl:with-param name="tag" select="'arrangingBroker'" />
			</xsl:apply-templates>
			<xsl:apply-templates mode="dereference-field" select=".//relatedParty[role='ExecutingBroker']">
				<xsl:with-param name="tag" select="'executingBroker'" />
			</xsl:apply-templates>
			-->
			<xsl:apply-templates mode="copy-field" select=".//category">
				<xsl:with-param name="tag" select="'tradingRole'" />
			</xsl:apply-templates>
			<xsl:copy-of select=".//isAccountingHedge[1]"/>
		</execution>
	</xsl:template>	

	<xsl:template match="trade" mode="clearing">
		<clearing>
			<xsl:copy-of select="tradeHeader/partyTradeInformation/intentToClear"/>
			<!--
			<xsl:for-each select=".//relatedParty[role='ClearingOrganization']/partyReference">
				<clearingOrganizationReference href="{@href}" />
			</xsl:for-each>
			-->

			<xsl:copy-of select="//clearingOrganizationReference"/>
			<xsl:copy-of select="//clearingFirmReference"/>
<!--
			<xsl:apply-templates mode="dereference-party" select="//clearingOrganizationPartyReference">
				<xsl:with-param name="tag" select="'clearingOrganizationId'" />
			</xsl:apply-templates>
			<xsl:apply-templates mode="dereference-party" select="//clearingFirmPartyReference">
				<xsl:with-param name="tag" select="'clearingFirmId'" />
			</xsl:apply-templates>
-->
			
			<xsl:copy-of select="tradeHeader/partyTradeInformation/clearingStatus"/>
			<xsl:copy-of select="tradeHeader/partyTradeInformation/timestamps/submittedForClearing"/>
			<xsl:copy-of select="tradeHeader/partyTradeInformation/timestamps/cleared"/>
			<!--
			<xsl:apply-templates mode="copy-structure" select="tradeHeader/partyTradeIdentifier/originatingTradeId">
				<xsl:with-param name="tag" select="'alphaTradeUSI'"/>
			</xsl:apply-templates>
			<xsl:apply-templates mode="copy-structure" select="tradeHeader/partyTradeIdentifier/resultingTradeId">
				<xsl:with-param name="tag" select="'resultingTradeTradeUSI'"/>
			</xsl:apply-templates>
-->
		</clearing>
	</xsl:template>	

	<xsl:template match="trade" mode="allocation">
		<allocation>
			<xsl:copy-of select="tradeHeader/partyTradeInformation/intentToAllocate"/>
			<xsl:copy-of select="tradeHeader/partyTradeInformation/allocationStatus"/>
			<xsl:for-each select=".//relatedParty[role='AllocationAgent']/partyReference">
				<allocationAgentReference href="{@href}" />
			</xsl:for-each>
			<xsl:copy-of select="tradeHeader/partyTradeInformation/timestamps/allocationsSubmitted"/>
			<xsl:copy-of select="tradeHeader/partyTradeInformation/timestamps/allocationsCompleted"/>
			<!--
			<xsl:apply-templates mode="copy-structure" select="tradeHeader/partyTradeIdentifier/blockTradeId">
				<xsl:with-param name="tag" select="'blockTradeUSI'"/>
			</xsl:apply-templates>
			<xsl:apply-templates mode="copy-structure" select="tradeHeader/partyTradeIdentifier/allocationTradeId">
				<xsl:with-param name="tag" select="'allocationdeTradeUSI'"/>
			</xsl:apply-templates>
-->
		</allocation>
	</xsl:template>	

	<xsl:template match="trade" mode="confirmation">
		<confirmation>
			<xsl:copy-of select="tradeHeader/partyTradeInformation/verificationMethod"/>
			<xsl:copy-of select="tradeHeader/partyTradeInformation/confirmationMethod"/>
			<xsl:copy-of select="tradeHeader/partyTradeInformation/timestamps/confirmed"/>
		</confirmation>
	</xsl:template>	

	<xsl:template match="trade" mode="collateral">
		<xsl:variable name="reportingParty" select="//reportingPartyReference/@href"/>
		<xsl:variable name="counterParty" select="//counterPartyReference/@href"/>
		<collateral>
			<xsl:copy-of select="tradeHeader/partyTradeInformation/collateralizationType"/>
			<xsl:copy-of select="tradeHeader/partyTradeInformation/collateralPortfolio"/>
			<xsl:variable name="rpim"  select="collateral/independentAmount[payerPartyReference/@href=$reportingParty]/paymentDetail/paymentAmount"/>
			<xsl:variable name="cpim"  select="collateral/independentAmount[payerPartyReference/@href=$counterParty]/paymentDetail/paymentAmount"/>

			<xsl:if test="$rpim">
				<postedByReportingParty>
					<xsl:apply-templates mode="copy-structure" select="$rpim">
						<xsl:with-param name="tag" select="'initialMargin'"/>
					</xsl:apply-templates>
				</postedByReportingParty>
			</xsl:if>
			<xsl:if test="$cpim">
				<postedByCounterParty>
					<xsl:apply-templates mode="copy-structure" select="$cpim">
						<xsl:with-param name="tag" select="'initialMargin'"/>
					</xsl:apply-templates>
				</postedByCounterParty>
			</xsl:if>
			<!--
			<xsl:apply-templates mode="copy-structure" select="collateral/independentAmount[payerPartyReference/@href=$reportingParty]/paymentDetail/paymentAmount">
				<xsl:with-param name="tag" select="'reportingPartyInitialMargin'"/>
			</xsl:apply-templates>
			<xsl:apply-templates mode="copy-structure" select="collateral/independentAmount[payerPartyReference/@href=$counterParty]/paymentDetail/paymentAmount">
				<xsl:with-param name="tag" select="'counterPartyInitialMargin'"/>
			</xsl:apply-templates>
			-->
		</collateral>
	</xsl:template>	

	<xsl:template match="trade" mode="documentation">
		<documentation>
			<xsl:copy-of select="governingLaw"/>
			<xsl:copy-of select="documentation/masterAgreement/masterAgreementType"/>
			<xsl:copy-of select="documentation/masterAgreement/masterAgreementVersion"/>
			<xsl:copy-of select="documentation/masterAgreement/masterAgreementDate"/>
			<xsl:copy-of select="documentation/masterConfirmation/masterConfirmationType"/>
			<xsl:copy-of select="documentation/masterConfirmation/masterConfirmationDate"/>
			<xsl:apply-templates mode="copy-field" select="documentation/creditSupportAgreement/type">
				<xsl:with-param name="tag" select="'creditSupportAgreementType'"/>
			</xsl:apply-templates>
			<xsl:apply-templates mode="copy-field" select="documentation/creditSupportAgreement/date">
				<xsl:with-param name="tag" select="'creditSupportAgreementDate'"/>
			</xsl:apply-templates>
			<xsl:apply-templates mode="copy-field" select="documentation/otherAgreement/type">
				<xsl:with-param name="tag" select="'otherAgreementType'"/>
			</xsl:apply-templates>
			<xsl:apply-templates mode="copy-field" select="documentation/otherAgreement/date">
				<xsl:with-param name="tag" select="'otherAgreementDate'"/>
			</xsl:apply-templates>
			<xsl:copy-of select="documentation/attachment"/>
		</documentation>
	</xsl:template>	

	<xsl:template match="trade" mode="event">
		<xsl:for-each select="../tradingEvent">
			<mostRecentEventDetails>
				<xsl:copy-of select="eventType"/>
				<xsl:copy-of select="executionDateTime"/>
				<xsl:copy-of select="effectiveDate"/>
				<xsl:copy-of select="changeInNotional"/>
				<xsl:copy-of select="payment[1]"/>
			</mostRecentEventDetails>
		</xsl:for-each>
		<xsl:choose>
			<xsl:when test="tradeHeader/partyTradeIdentifier/originatingTradeId">
				<priorTradeDetails>
					<xsl:apply-templates mode="copy-structure" select="tradeHeader/partyTradeIdentifier/originatingTradeId">
						<xsl:with-param name="tag" select="'priorTradeUSI'"/>
					</xsl:apply-templates>
				</priorTradeDetails>
			</xsl:when>
			<xsl:when test="tradeHeader/partyTradeIdentifier/blockTradeId">
				<priorTradeDetails>
					<xsl:apply-templates mode="copy-structure" select="tradeHeader/partyTradeIdentifier/blockTradeId">
						<xsl:with-param name="tag" select="'priorTradeUSI'"/>
					</xsl:apply-templates>
				</priorTradeDetails>
			</xsl:when>
		</xsl:choose>
	</xsl:template>	

	<xsl:template match="trade" mode="regulator-specific">
		<xsl:comment> Regulator Specific fields </xsl:comment>
		<xsl:variable name="pti" select="tradeHeader/partyTradeInformation[partyReference/@href = //reportingPartyReference/@href]"/>
		<xsl:apply-templates mode="cftc-specific" select= "$pti/reportingRegime[.//supervisoryBody='CFTC']"/>
		<xsl:apply-templates mode="mifir-specific" select="$pti/reportingRegime[name='MiFIR']"/>
		<xsl:apply-templates mode="emir-specific" select="$pti/reportingRegime[name='EMIR']"/>
	</xsl:template>	


	<xsl:template match="reportingRegime" mode="cftc-specific">
		<cftcDoddFrankInformation>
			<xsl:copy-of select="../largeSizeTrade"/>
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

	<xsl:template match="*" mode="emir-specific"/>

	<xsl:template match="reportingRegime" mode="emir-specific">
		<emirInformation>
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


	<xsl:template match="*" mode="mifir-specific"/>

	<xsl:template match="reportingRegime" mode="mifir-specific">
		<mifirInformation>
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
			<xsl:copy-of select="transmissionOfOrder"/>
			<xsl:copy-of select="../isSecuritiesFinancing"/>
			<xsl:copy-of select="../shortSale"/>
		</mifirInformation>
	</xsl:template>	

	<xsl:template match="reportingRegime" mode="product-information" priority="5"/>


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

	<!-- valuation information -->

	<xsl:template match="trade" mode="valuation-information" priority="10">
		<valuationInformation>
			<xsl:copy-of select="tradeHeader/partyTradeInformation/offMarketPrice"/>
			<xsl:variable name="context" select="tradeHeader/partyTradeInformation/pricingContext"/>
			<xsl:if test="$context">
				<offMarketPriceReason><xsl:value-of select="$context"/></offMarketPriceReason>
			</xsl:if>
			<xsl:variable name="addl" select="swap/additionalPayment/paymentAmount"/> <!-- enhance for other products -->
			<xsl:if test="$addl">
				<upfrontPayment>
					<xsl:copy-of select="$addl/*"/>
				</upfrontPayment>
			</xsl:if>
		</valuationInformation>
	</xsl:template>	
	<!-- utility templates -->

	<xsl:template mode="copy-field" match="*">
		<xsl:param name="tag"/>
		<xsl:element name="{$tag}">
			<xsl:copy-of select="@*"/>
			<xsl:copy-of select="text()"/>
		</xsl:element>
	</xsl:template>	

	<xsl:template mode="copy-reference" match="*">
		<xsl:param name="tag" select="local-name(.)"/>
		<xsl:variable name="href" select="*/@href"/>
		<xsl:element name="{$tag}">
			<xsl:attribute name="href" select="$href"/>
		</xsl:element>
	</xsl:template>	

	<xsl:template mode="dereference-field" match="relatedParty">
		<xsl:param name="tag" select="local-name(.)"/>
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
			<xsl:copy-of select="*[not(contains(local-name(.), 'TradeId'))]"/>
		</xsl:element>
	</xsl:template>	

	<xsl:template match="party|account" >
		<xsl:copy-of select="."/>
	</xsl:template>	

</xsl:stylesheet>
