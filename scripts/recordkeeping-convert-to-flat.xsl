<?xml version="1.0" encoding="UTF-8"?>
<xsl:stylesheet xmlns:xsl="http://www.w3.org/1999/XSL/Transform" version="2.0" 
	xmlns="http://www.fpml.org/FpML-5/regreporting"
	xpath-default-namespace="http://www.fpml.org/FpML-5/master"
	xmlns:common="http://exslt.org/common" 
	xmlns:field="http://www.fpml.org/field-definition" 
	xmlns:xsd="http://www.w3.org/2001/XMLSchema"
	xmlns:xsi="http://www.w3.org/2001/XMLSchema-instance" 
	xmlns:saxon="http://saxon.sf.net/"
	exclude-result-prefixes="common xsd saxon"
	>
	<xsl:strip-space elements="*"/>
	<xsl:output method="xml" version="1.0" encoding="UTF-8" indent="yes" standalone="yes"/>

	<xsl:param name="xpathdir" select="'../src/regreporting-view-examples'"/>
	<xsl:param name="fieldDefs-file" select="concat(translate($xpathdir,'\','/'), '/NonProductFields.xml')"/>

	<xsl:variable name="target.ns" select="'http://www.fpml.org/FpML-5/regreporting'"/>

	<xsl:variable name="fieldDefs" select="document($fieldDefs-file)/field:mappings"/>

	<xsl:variable name="docWithIdsTF">
		<xsl:apply-templates mode="add-id" select="."/>
	</xsl:variable>
	<xsl:variable name="docWithIds" select="common:node-set($docWithIdsTF)"/>
	<xsl:variable name="full.document" select="."/>


<!-- id processing templates (for copy structure) -->

	<xsl:template match="node() | @*" priority="-1" mode="add-id">
		<xsl:copy>
			<xsl:apply-templates select="@*|node()" mode="add-id"/>
		</xsl:copy>
	</xsl:template>	

	<xsl:template match="*" priority="2" mode="add-id">
		<xsl:copy>
			<xsl:copy-of select="@*"/>
			<xsl:attribute name="xxxid" select="generate-id(.)"/>
			<xsl:apply-templates select="node()" mode="add-id"/>
		</xsl:copy>
	</xsl:template>	

	<!--
	<xsl:template match="*[@xxxid]" priority="100" mode="strip-id">
		<xsl:comment>Found <xsl:value-of select="@xxxid"/></xsl:comment>
		<xsl:copy>
			<xsl:apply-templates select="@*" mode="strip-id"/>
			<xsl:apply-templates select="node()" mode="strip-id"/>
		</xsl:copy>
	</xsl:template>	
-->

	<xsl:template match="*" mode="strip-id-no-map">
		<xsl:element name="{local-name(.)}" namespace="http://www.fpml.org/FpML-5/master">
			<xsl:apply-templates select="@*|node()" mode="strip-id-no-map"/>
		</xsl:element>
	</xsl:template>	

	<xsl:template match="text()" priority="1" mode="strip-id-no-map">
		<xsl:copy-of select="."/>
	</xsl:template>	

	<xsl:template match="node() | @*" priority="-1" mode="strip-id-no-map">
		<xsl:copy>
			<xsl:apply-templates select="@*|node()" mode="strip-id-no-map"/>
		</xsl:copy>
	</xsl:template>	

	<xsl:template match="@xxxid" priority="100" mode="strip-id-no-map"/>




	<xsl:template match="*" mode="strip-id">
		<xsl:element name="{local-name(.)}" namespace="{$target.ns}">
			<xsl:apply-templates select="@*|node()" mode="strip-id"/>
		</xsl:element>
	</xsl:template>	

	<xsl:template match="text()|@*" priority="10" mode="strip-id">
		<xsl:copy-of select="."/>
	</xsl:template>	

	<xsl:template match="node()" priority="-1" mode="strip-id">
		<xsl:copy>
			<xsl:apply-templates select="@*|node()" mode="strip-id"/>
		</xsl:copy>
	</xsl:template>	

	<xsl:template match="@xxxid" priority="100" mode="strip-id"/>

	<xsl:template match="blockTradeId|originatingTradeId|linkId|allocationTradeId" mode="strip-id"/>

<!-- end of id processing -->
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


	<xsl:variable name="templateTF">
		<asOfDateTime field="As Of Date"/>
		<transactionIdentification>
			<tradeDate field="Trade Date"/>
			<uniqueTransactionIdentifier structure="Unique transaction ID (UTI)" nowrap="true"/>
			<uniqueSwapIdentifier structure="Unique swap identifier (USI)" nowrap="true"/>
			<internalTradeId copy="(.//partyTradeIdentifier[tradeId/@tradeIdScheme='http://www.dtcc.com/internal-reference-id'])[1]"/>
			<internalTradeId copy="(.//partyTradeIdentifier[tradeId/@tradeIdScheme='http://www.dtcc.com/internal-reference-id'])[2]"/>
			<linkId copy=".//linkId[1]"/>
			<linkId copy=".//linkId[2]"/>
			<linkId copy=".//linkId[3]"/>
		</transactionIdentification>
		<partyRoles>
			<reportingPartyReference reference="Reporting Party"/>
			<counterPartyReference reference="Counterparty"/>
			<reportOriginationPartyReference reference="Report Originator"/>
			<submittingPartyReference reference="Trade Source"/>
			<authorizedInstitutionPartyReference reference="Authorized Institution"/>
			<thirdPartyViewerPartyReference reference="Third Party Viewer"/>
			<beneficiaryReference reference="Beneficiary"/>
			<branchReference reference="Branch"/>
			<counterParty>
				<reportOriginationPartyReference reference="Report Originator - Party 2"/>
				<submittingPartyReference reference="Submitter - Party 2"/>
				<authorizedInstitutionPartyReference reference="Authorized Institution - Party 2"/>
				<thirdPartyViewerPartyReference reference="Third Party Viewer - Party 2"/>
				<beneficiaryReference reference="Beneficiary - Party 2"/>
				<branchReference reference="Branch - Party 2"/>
			</counterParty>
		</partyRoles>
		<reportingRegime copywrapper="//reportingRegime[reportingRole='ReportingParty' and .//supervisoryBody='CFTC']">
			<name xpath="name"/>
			<supervisoryBody xpath="supervisorRegistration/supervisoryBody"/>
			<reportingRole xpath="reportingRole"/>
			<reportingPurpose xpath="reportingPurpose[1]"/>
			<reportingPurpose xpath="reportingPurpose[2]"/>
			<clearing>
				<mandatorilyClearable xpath="mandatorilyClearable"/>
				<exceedsClearingThreshold xpath="exceedsClearingThreshold"/>
				<clearingException xpath="clearingException"/>
				<clearingExceptionCounterparty xpath="endExceptionCounterparty"/>
				<clearingExceptionReason xpath="../endUserExceptionReason"/>
				<counterParty>
					<exceedsClearingThreshold field="Clearing Threshold - Party 2"/>
				</counterParty>
			</clearing>
			<cftcDoddFrankInformation>
				<largeSizeTrade field="Large Notional Off Facility Trade Indicator"/>
				<reportingPartyOrganizationType field="Reporting Party Org Type"/>
				<counterPartyOrganizationType field="Counterparty Org Type"/>
				<counterPartyIsUSPerson field="Counterparty US Person"/>
			</cftcDoddFrankInformation>
		</reportingRegime>
		<reportingRegime copywrapper="//reportingRegime[reportingRole='ReportingParty' and .//name='EMIR']">
			<name xpath="name"/>
			<supervisoryBody xpath="supervisorRegistration/supervisoryBody"/>
			<reportingRole xpath="reportingRole"/>
			<reportingPurpose xpath="reportingPurpose[1]"/>
			<reportingPurpose xpath="reportingPurpose[2]"/>
			<clearing>
				<mandatorilyClearable xpath="mandatorilyClearable"/>
				<exceedsClearingThreshold xpath="exceedsClearingThreshold"/>
				<clearingException field="Clearing exemption for specified person"/>
				<clearingExceptionCounterparty xpath="clearingExceptionCounterparty"/>
				<clearingExceptionReason field="Clearing exception or exemption type"/>
				<counterParty>
					<exceedsClearingThreshold field="Clearing Threshold - Party 2"/>
				</counterParty>
			</clearing>
			<counterParty>
				<supervisoryBody field="Regulator - Party 2"/>
			</counterParty>
			<emirInformation>
				<reportingPartyIsFinancial field="Reporting Party ESMA financial"/>
				<reportingPartySector field="Reporting Party ESMA Sector"/>
				<counterPartyIsFinancial field="Counterparty ESMA financial"/>
				<counterPartyIsEEA field="Counterparty EEA"/>
				<intragroup field="ESMA intragroup"/>
				<actionType field="ESMA Action Type"/>
				<counterPartyActionType field="ESMA Action Type - Party 2"/>
				<level field="EMIR Level"/>
				<buyerSeller field="EMIR buyer/seller"/>
				<counterPartyBuyerSeller field="EMIR buyer/seller - Party 2"/>
			</emirInformation>
		</reportingRegime>
		<reportingRegime copywrapper="//reportingRegime[reportingRole='ReportingParty' and .//name='MiFIR']">
			<name xpath="name"/>
			<supervisoryBody xpath="supervisorRegistration/supervisoryBody"/>
			<reportingRole xpath="reportingRole"/>
			<reportingPurpose xpath="reportingPurpose[1]"/>
			<reportingPurpose xpath="reportingPurpose[2]"/>
			<clearing>
				<mandatorilyClearable xpath="mandatorilyClearable"/>
				<exceedsClearingThreshold xpath="exceedsClearingThreshold"/>
				<clearingException field="Clearing exemption for specified person"/>
				<clearingExceptionCounterparty xpath="clearingExceptionCounterparty"/>
				<clearingExceptionReason field="Clearing exception or exemption type"/>
				<counterParty>
					<exceedsClearingThreshold field="Clearing Threshold - Party 2"/>
				</counterParty>

			</clearing>
			<mifirInformation>
				<reportingPartyIsFinancial field="Reporting Party ESMA financial"/>
				<reportingPartySector field="Reporting Party ESMA Sector"/>
				<counterPartyIsFinancial field="Counterparty ESMA financial"/>
				<counterPartyIsEEA field="Counterparty EEA"/>
				<intragroup field="ESMA intragroup"/>
				<actionType field="ESMA Action Type"/>
				<counterPartyActionType field="ESMA Action Type - Party 2"/>
				<level field="EMIR Level"/>
				<transmissionOfOrder field="Transmission of Order Indicator"/>
				<isSecuritiesFinancing field="Is Securities Financing"/>
				<shortSale field="MiFIR Short Sale"/>
			</mifirInformation>
		</reportingRegime>
		<tradeLifecycleInformation>
			<tradingEvent>
				<eventType field="Event Type"/>
				<executionDateTime field="Event Execution Datetime"/>
				<effectiveDate field="Event Effective Date"/>
				<changeInNotional structure="Event Notional Change" nowrap="true"/>
				<changeInQuantity structure="Event Quantity Change"/>
				<payment structure="Event Payment" nowrap="true"/>
			</tradingEvent>
			<priorTradeDetails>
				<priorTradeUTI structure="Previous UTI" nowrap="true"/>
				<priorTradeUSI structure="Previous USI" nowrap="true"/>
				<compressedTrade field="Compressed Trade Indicator"/>
				<counterParty>
					<compressedTrade field="Compressed Trade Indicator - Party 2"/>
				</counterParty>
			</priorTradeDetails>
			<pretrade>
				<packageIdentifier field="Package ID"/>
				<packageType field="Package Type"/>
				<!-- sequence no -->
				<orderIdentifier field="Order ID"/>
				<orderType field="Order Type"/>
				<orderSize field="Order Size"/>
				<orderSubmittedTime field="Order Submitted Time"/>
				<orderSubmitterReference reference="Order Submitter"/>
			</pretrade>
			<execution>
				<executionType field="Execution Type"/>
				<executionVenueType field="Execution Venue Type"/>
				<executionVenueReference reference="Venue of execution"/>
				<executionDateTime field="Execution timestamp"/>
				<arrangingBrokerReference reference="Arranging Broker"/>
				<executingBrokerReference reference="Executing Broker"/>
				<tradingDeskReference reference="Trading Desk"/>
				<traderReference reference="Trader"/>
				<salesBrokerReference reference="Sales Broker"/>
				<tradingDecisionMakerReference reference="Trading Decision Maker"/>
				<investmentDecisionMakerReference reference="Investment Decision Maker"/>
				<tradingRole field="Trading Capacity"/>
				<isAccountingHedge field="Hedging indicator"/>
				<counterParty>
					<executionDateTime field="Execution timestamp - Party 2"/>
					<arrangingBrokerReference reference="Arranging Broker - Party 2"/>
					<executingBrokerReference reference="Executing Broker - Party 2"/>
					<tradingDeskReference reference="Trading Desk - Party 2"/>
					<traderReference reference="Trader - Party 2"/>
					<salesBrokerReference reference="Sales Broker - Party 2"/>
					<tradingDecisionMakerReference reference="Trading Decision Maker - Party 2"/>
					<investmentDecisionMakerReference reference="Investment Decision Maker - Party 2"/>
					<tradingRole field="Trading Capacity - Party 2"/>
					<isAccountingHedge field="Hedging indicator - Party 2"/>
				</counterParty>
			</execution>
			<clearing>
				<clearingOrganizationReference reference="Clearing Organization"/>
				<intentToClear field="Intent to clear indicator"/>
				<clearingFirmReference reference="Clearing Member Firm"/>
				<clearingStatus field="Clearing status"/>
				<submittedForClearing field="Submission for clearing timestamp"/>
				<cleared field="Clearing timestamp"/>
				<counterParty>
					<intentToClear field="Intent to clear indicator - Party 2"/>
					<clearingFirmReference reference="Clearing Member Firm - Party 2"/>
					<clearingStatus field="Clearing status - Party 2"/>
					<submittedForClearing field="Submission for clearing timestamp - Party 2"/>
					<cleared field="Clearing timestamp - Party 2"/>
				</counterParty>
			</clearing>
			<allocation>
				<intentToAllocate field="Intent to Allocate Indicator"/>
				<allocationStatus field="Allocation status"/>
				<allocationAgentReference reference="Allocation Agent"/>
				<allocationsSubmitted field="Allocations Submitted Timestamp"/>
				<allocationsCompleted field="Allocations Completed Timestamp"/>
				<counterParty>
					<intentToAllocate field="Intent to Allocate Indicator - Party 2"/>
					<allocationStatus field="Allocation status - Party 2"/>
					<allocationAgentReference reference="Allocation Agent - Party 2"/>
					<allocationsSubmitted field="Allocations Submitted Timestamp - Party 2"/>
					<allocationsCompleted field="Allocations Completed Timestamp - Party 2"/>
				</counterParty>
			</allocation>
		</tradeLifecycleInformation>
		<confirmation>
			<verificationMethod field="Verification Method"/>
			<confirmationMethod field="Confirmation Method"/>
			<confirmationPlatformPartyReference reference="Confirmation Platform"/>
			<confirmationPlatformTradeId field="Confirmation Platform Trade ID"/>
			<confirmationStatus field="Confirmation status"/>
			<submittedForConfirmation field="Confirmation Submitted Timestamp"/>
			<confirmed field="Confirmation Timestamp"/>
			<counterParty>
				<confirmationStatus field="Confirmation status - Party 2"/>
				<submittedForConfirmation field="Confirmation Submitted Timestamp - Party 2"/>
				<confirmed field="Confirmation Timestamp - Party 2"/>
			</counterParty>
		</confirmation>
		<collateral>
			<collateralizationLevel field="Level of collateralisation"/>
			<collateralizationType field="Indication of collateralization"/>
			<collateralPortfolio field="Collateral portfolio code"/>
			<counterParty>
				<collateralizationLevel field="Level of collateralisation - Party 2"/>
				<collateralizationType field="Indication of collateralization - Party 2"/>
				<collateralPortfolio field="Collateral portfolio code - Party 2"/>
			</counterParty>
			<postedByReportingParty>
				<initialMargin>
					<currency field="Initial margin currency"/>
					<amount	field="Initial margin amount"/>
				</initialMargin>
			</postedByReportingParty>
			<postedByCounterParty>
				<initialMargin>
					<currency field="Initial margin currency - Party 2"/>
					<amount	field="Initial margin amount - Party 2"/>
				</initialMargin>
			</postedByCounterParty>
		</collateral>
		<documentation>
			<governingLaw field="Governing law"/>
			<masterAgreementId field="Master agreement id"/>
			<masterAgreementType field="Master agreement type"/>
			<masterAgreementVersion field="Master agreement version"/>
			<masterAgreementDate field="Master agreement date"/>
			<masterConfirmationType field="Master Confirmation Type"/>
			<masterConfirmationDate field="Master Confirmation Date"/>
			<masterConfirmationAnnexDate field="Master Confirmation Annex Date"/>
			<masterConfirmationAnnexType field="Master Confirmation Annex Type"/>
			<creditSupportAgreementId field="CSA ID"/>
			<creditSupportAgreementType field="CSA Type"/>
			<creditSupportAgreementDate field="CSA Date"/>
			<otherAgreementId field="Other Agreement ID"/>
			<otherAgreementType field="Other Agreement Type"/>
			<otherAgreementVersion field="Other Agreement Version"/>
			<otherAgreementDate field="Other Agreement Date"/>
			<attachement structure="Attachment"/>
		</documentation>
		<productInformation>
			<product copy="trade/*[2]" mode="skipelement"/>
			<nonStandardTerms field="Nonstandard Terms Indicator"/>
		</productInformation>
		<valuationInformation>
			<offMarketPrice field="Off-Market Price Indicator"/>
			<offMarketPriceReason field="Off-Market Price Reason"/>
			<upfrontPayment structure="Upfront payment" nowrap="true"/>
			<price copy="quote[measureType = 'PriceNotation1']" wrap="false"/>
			<price copy="quote[measureType = 'PriceNotation2']" wrap="false"/>
			<price copy="quote[measureType = 'PriceNotation3']" wrap="false"/>
			<price copy="quote[measureType = 'PriceNotation4']" wrap="false"/>
			   <markToMarket>
				   <value xpath="//quote[measureType='CCPValuation']/value"/>
				   <currency xpath="//quote[measureType='CCPValuation']/currency"/>
				   <type>Market</type>
				   <source reference="Clearing Organization"/>
				   <datetime xpath="//quote[measureType='CCPValuation']/time"/>
			   </markToMarket>
			   <markToMarket>
				   <value xpath="//quote[measureType='NPV']/value"/>
				   <currency xpath="//quote[measureType='NPV']/currency"/>
				   <type>Market</type>
				   <source reference="Reporting Party"/>
				   <datetime xpath="//quote[measureType='NPV']/time"/>
			   </markToMarket>
			   <markToMarket>
				   <value xpath="//quote[measureType='NPVOther']/value"/>
				   <currency xpath="//quote[measureType='NPVOther']/currency"/>
				   <type>Market</type>
				   <source reference="Counterparty"/>
				   <datetime xpath="//quote[measureType='NPVOther']/time"/>
			   </markToMarket>

		</valuationInformation>
	</xsl:variable>

	<xsl:variable name="template" select="common:node-set($templateTF)"/>

	<xsl:template match="text()" mode="fill-template" >
		<xsl:copy-of select="."/>
	</xsl:template>

	<xsl:template match="trade"  >
		<xsl:variable name="defs" select="$fieldDefs"/>
		<xsl:comment>Defs has <xsl:value-of select="count($fieldDefs/*)"/></xsl:comment>
		<xsl:apply-templates mode="fill-template" select="$template/*">
			<xsl:with-param name="doc" select=".."/>
			<xsl:with-param name="defs" select="$defs"/>
		</xsl:apply-templates>
	</xsl:template>

	<xsl:template match="*" mode="fill-template" >
		<xsl:param name="defs" />
		<xsl:param name="doc"/>
		<xsl:param name="docWIds" select="$docWithIds"/>
		<xsl:variable name="content">
			<xsl:apply-templates mode="fill-template" select="node()">
				<xsl:with-param name="doc" select="$doc"/>
				<xsl:with-param name="defs" select="$defs"/>
				<xsl:with-param name="docWIds" select="$docWIds"/>
			</xsl:apply-templates>
		</xsl:variable>
		<xsl:if test="$content/* or $content/text()">
			<xsl:copy>
				<xsl:copy-of select="$content"/>
			</xsl:copy>
		</xsl:if>
	</xsl:template>

	<xsl:template match="*[@field]" mode="fill-template" >
		<xsl:param name="defs" />
		<xsl:variable name="doc" select="$full.document"/>
		<xsl:variable name="fieldname" select="@field"/>
		<xsl:variable name="elem" select="local-name(.)"/>
		<xsl:apply-templates mode="get-xpath-value" select="$doc">
			<xsl:with-param name="fieldname" select="$fieldname"/>
			<xsl:with-param name="defs" select="$defs"/>
			<xsl:with-param name="elem" select="$elem"/>
		</xsl:apply-templates>
	</xsl:template>

	<xsl:template match="*[@xpath]" mode="fill-template" >
		<xsl:param name="defs" />
		<xsl:param name="doc"/>
		<xsl:variable name="fieldname" select="@field"/>
		<xsl:variable name="elem" select="local-name(.)"/>
		<xsl:variable name="xpath" select="@xpath"/>
		<xsl:apply-templates mode="get-xpath-value" select="$doc">
			<xsl:with-param name="fieldname" select="$fieldname"/>
			<xsl:with-param name="defs" select="$defs"/>
			<xsl:with-param name="elem" select="$elem"/>
			<xsl:with-param name="xpath" select="$xpath"/>
		</xsl:apply-templates>
	</xsl:template>

	<xsl:template match="*" mode="get-xpath-value" >
		<xsl:param name="defs"/>
		<xsl:param name="fieldname"/>
		<xsl:param name="elem"/>
		<xsl:param name="xpath" select="$defs/field:field[@name=$fieldname]/@xpath"/>
		<!--
		<xsl:comment> Processing <xsl:value-of select="$fieldname"/> for <xsl:value-of select="$elem"/>, xpath = <xsl:value-of select="$xpath"/></xsl:comment>
		-->

		<xsl:if test="string-length($xpath) = 0">
			<xsl:message>!!!### Can't find <xsl:value-of select="$fieldname"/> definition</xsl:message>
		</xsl:if> 
		<xsl:if test="string-length($xpath) &gt; 1">
			<!--
			<xsl:variable name="xp2" select="replace($xpath, 'rec:nonpublicExecutionReport/', '')"/>
			<xsl:variable name="xp3" select="replace($xp2, 'rec:trade', 'rec:productInformation')"/>
			<xsl:variable name="val" select="saxon:evaluate($xp3)"/>
			-->
			<xsl:variable name="val">
				<xsl:apply-templates select="." mode="evaluate-xpath">
					<xsl:with-param name="xpath" select="$xpath"/>
				</xsl:apply-templates>
			</xsl:variable>

			<!--
			<xsl:comment>For <xsl:value-of select="$fieldname"/>, xpath is <xsl:value-of select="$xpath"/></xsl:comment>
			<xsl:comment>Current node is <xsl:value-of select="local-name(.)"/></xsl:comment>
			<xsl:comment>Child node is <xsl:value-of select="local-name(*[1])"/></xsl:comment>
			<xsl:comment>2nd Child node is <xsl:value-of select="local-name(*[2])"/></xsl:comment>
			<xsl:comment>supervisor Child node is <xsl:value-of select="local-name(*[2]/*[1])"/></xsl:comment>
			<xsl:comment>supervisor Child node text is <xsl:value-of select="*[2]/*[1]/text()"/></xsl:comment>
			<xsl:comment>value= <xsl:value-of select="$val"/></xsl:comment>
			<xsl:comment>element name= <xsl:value-of select="$elem"/></xsl:comment>
			-->
			<xsl:if test="string-length($val) &gt; 0">
				<xsl:element name="{$elem}"><xsl:value-of select="$val"/></xsl:element>
			</xsl:if>
		</xsl:if>
	</xsl:template>

	<xsl:template match="*" mode="evaluate-xpath" >
		<xsl:param name="xpath"/>
		<xsl:message>#### Evaluate xpath <xsl:value-of select="$xpath"/>####</xsl:message>
		<xsl:variable name="xp2" select="replace($xpath, 'rec:nonpublicExecutionReport/', '')"/>
		<xsl:variable name="xp21" select="replace($xp2, 'rec:trade/rec:tradeHeader', 'rec:transactionIdentification')"/> <!-- for trade date -->
		<xsl:variable name="xp3" select="replace($xp21, 'rec:trade/', 'rec:productInformation/')"/>
		<xsl:variable name="xp4">
			<xsl:call-template name="map-xpath-variables">
				<xsl:with-param name="xpath" select="$xp3"/>
			</xsl:call-template>
		</xsl:variable>
		<xsl:if test="contains($xpath, 'tradeHeader')">
			<xsl:message>********* got <xsl:value-of select="$xp3"/>, <xsl:value-of select="$xp4"/> ****** <xsl:value-of select="saxon:evaluate($xp4)"/> </xsl:message>
		</xsl:if>
		<xsl:comment>eval xpath <xsl:value-of select="$xp4"/></xsl:comment>
		<xsl:choose>
			<xsl:when test="contains($xp4, 'if(')">
				<xsl:message>**** evaluating <xsl:value-of select="$xp4"/> ****</xsl:message>
				<xsl:apply-templates mode="evaluate-if-xpath" select=".">
					<xsl:with-param name="xpath" select="$xp4"/>
				</xsl:apply-templates>
			</xsl:when>
			<xsl:otherwise>
				<xsl:value-of select="saxon:evaluate($xp4)"/>
			</xsl:otherwise>
		</xsl:choose>
	</xsl:template>

	<xsl:template match="*" mode="evaluate-if-xpath" >
		<xsl:param name="xpath"/>
		<xsl:variable name="strippif" select="substring-after($xpath, 'if(')"/>
		<xsl:variable name="strippiflen" select="string-length($strippif)"/>
		<xsl:variable name="args" select="substring($strippif,1, $strippiflen -1)"/>
		<!--
		<xsl:message> if args are <xsl:value-of select="$args"/></xsl:message>
		-->
		<xsl:variable name="chars" select="string-to-codepoints($args)"/>
		<!--
		<xsl:message> args has <xsl:value-of select="count($chars)"/> chars </xsl:message>
		-->
		<xsl:variable name="commaloc">
			<xsl:call-template name="find-comma-loc">
				<xsl:with-param name="firstchar" select="$chars[1]"/>
				<xsl:with-param name="nestlevel" select="0"/>
				<xsl:with-param name="chars"  select="$chars[position() &gt; 1]"/>
			</xsl:call-template>
		</xsl:variable>
		<xsl:variable name="test" select="substring($args, 1, string-length($args) - $commaloc - 1)"/>
		<xsl:message> !!!! test has <xsl:value-of select="$test"/> </xsl:message>
		<xsl:variable name="rest" select="substring($args, string-length($args) - $commaloc + 1)"/>
		<xsl:variable name="restchars" select="string-to-codepoints($rest)"/>
		<xsl:variable name="commaloc2">
			<xsl:call-template name="find-comma-loc">
				<xsl:with-param name="firstchar" select="$restchars[1]"/>
				<xsl:with-param name="nestlevel" select="0"/>
				<xsl:with-param name="chars"  select="$restchars[position() &gt; 1]"/>
			</xsl:call-template>
		</xsl:variable>
		<xsl:variable name="trueval" select="substring($rest, 1, string-length($rest) - $commaloc2 - 1)"/>
		<xsl:message> !!!! true val has <xsl:value-of select="$trueval"/> </xsl:message>
		<xsl:variable name="falseval" select="substring($rest, string-length($rest) - $commaloc2 + 1)"/>
		<xsl:message> !!!! false val has <xsl:value-of select="$falseval"/> </xsl:message>
		<xsl:variable name="testval" >
			<xsl:apply-templates select="." mode="evaluate-xpath">
				<xsl:with-param name="xpath" select="$test"/>
			</xsl:apply-templates>
		</xsl:variable>

		<xsl:message> !!!! test val has <xsl:value-of select="$testval"/> </xsl:message>
		<xsl:choose>
			<xsl:when test="string($testval) = 'true'">
				<xsl:message> ! got true </xsl:message>
				<xsl:apply-templates select="." mode="evaluate-xpath">
					<xsl:with-param name="xpath" select="$trueval"/>
				</xsl:apply-templates>
			</xsl:when>
			<xsl:otherwise>
				<xsl:message> ! got false </xsl:message>
				<xsl:apply-templates select="." mode="evaluate-xpath">
					<xsl:with-param name="xpath" select="$falseval"/>
				</xsl:apply-templates>
			</xsl:otherwise>
		</xsl:choose>
	</xsl:template>

	<xsl:template name="map-xpath-variables">
		<xsl:param name="xpath"/>
		<xsl:variable name="has" select="contains($xpath, '$')"/>
		<xsl:variable name="xp0" select="replace($xpath, 'rec:\$reportingPartyRef', '//rec:reportingPartyReference/@href')"/>
		<xsl:variable name="xp1" select="replace($xp0, '$reportingPartyRef', '//rec:reportingPartyReference/@href')"/>
		<xsl:variable name="xp2" select="replace($xp1, 'rec:\$counterPartyRef', '//rec:counterPartyReference/@href')"/>
		<xsl:variable name="xp3" select="replace($xp2, '$counterPartyRef', '//rec:counterPartyReference/@href')"/>
		<xsl:if test="$has">
			<xsl:message> !!! mapped xpath = <xsl:value-of select="$xp3"/> </xsl:message>
		</xsl:if>
		<xsl:value-of select="$xp3"/>
	</xsl:template>

	<xsl:template name="find-comma-loc" >
		<xsl:param name="nestlevel" select="0"/>
		<xsl:param name="firstchar" />
		<xsl:param name="chars" />

		<xsl:choose>
			<xsl:when test="$firstchar = string-to-codepoints('(')">
				<xsl:call-template name="find-comma-loc">
					<xsl:with-param name="firstchar" select="$chars[1]"/>
					<xsl:with-param name="nestlevel" select="$nestlevel + 1"/>
					<xsl:with-param name="chars"  select="$chars[position() &gt; 1]"/>
				</xsl:call-template>
			</xsl:when>
			<xsl:when test="$firstchar = string-to-codepoints(')')">
				<xsl:call-template name="find-comma-loc">
					<xsl:with-param name="firstchar" select="$chars[1]"/>
					<xsl:with-param name="nestlevel" select="$nestlevel - 1"/>
					<xsl:with-param name="chars"  select="$chars[position() &gt; 1]"/>
				</xsl:call-template>
			</xsl:when>
			<xsl:when test="$firstchar = string-to-codepoints(',') and $nestlevel = 0">
				<xsl:value-of select="count($chars)"/>
			</xsl:when>
			<xsl:otherwise>
				<xsl:call-template name="find-comma-loc">
					<xsl:with-param name="firstchar" select="$chars[1]"/>
					<xsl:with-param name="nestlevel" select="$nestlevel"/>
					<xsl:with-param name="chars"  select="$chars[position() &gt; 1]"/>
				</xsl:call-template>
			</xsl:otherwise>
		</xsl:choose>
	</xsl:template>

	<xsl:template match="*[@reference]" >
		<xsl:param name="defs" />
		<xsl:param name="doc"/>
		<xsl:param name="docWIds" select="$docWithIds"/>
		<xsl:variable name="content">
			<xsl:apply-templates mode="fill-template" select="*">
				<xsl:with-param name="doc" select="$doc"/>
				<xsl:with-param name="defs" select="$defs"/>
				<xsl:with-param name="docWIds" select="$docWIds"/>
			</xsl:apply-templates>
		</xsl:variable>
		<xsl:if test="$content/*">
			<xsl:copy>
				<xsl:copy-of select="$content"/>
			</xsl:copy>
		</xsl:if>
	</xsl:template>

	<xsl:template match="*[@reference]" mode="fill-template" >
		<xsl:param name="defs" />
		<xsl:param name="doc"/>
		<xsl:param name="docWIds" select="$docWithIds"/>
		<xsl:variable name="fieldname" select="@reference"/>
		<xsl:message>[[[[[[ Working on <xsl:value-of select="$fieldname"/> ]]]]</xsl:message>
		<xsl:variable name="elem" select="local-name(.)"/>

		<xsl:apply-templates mode="get-xpath-reference" select="$doc">
			<xsl:with-param name="fieldname" select="$fieldname"/>
			<xsl:with-param name="defs" select="$defs"/>
			<xsl:with-param name="elem" select="$elem"/>
		</xsl:apply-templates>
	</xsl:template>

	<xsl:template match="*" mode="get-xpath-reference" >
		<xsl:param name="defs"/>
		<xsl:param name="fieldname"/>
		<xsl:param name="elem"/>
		<xsl:variable name="xpath" select="$defs/field:field[@name=$fieldname]/@xpath"/>
		<xsl:message>[[[[[ Working on <xsl:value-of select="$fieldname"/>, xpath=<xsl:value-of select="$xpath"/> ]]]]]]</xsl:message>
		<!--
		<xsl:comment> Processing <xsl:value-of select="$fieldname"/> for <xsl:value-of select="$elem"/>, xpath = <xsl:value-of select="$xpath"/></xsl:comment>
		-->

		<xsl:if test="string-length($xpath) &gt; 1">
			<xsl:variable name="idval">
				<xsl:apply-templates select="." mode="evaluate-xpath">
					<xsl:with-param name="xpath" select="$xpath"/>
				</xsl:apply-templates>
			</xsl:variable>
			<xsl:message>[[[[[[[[  idval=<xsl:value-of select="$idval"/> ]]]]]]]]</xsl:message>
			<xsl:if test="string-length($idval) &gt; 0">
				<xsl:element name="{$elem}">
					<xsl:attribute name="href" select="$idval"/>
				</xsl:element>
			</xsl:if>
		</xsl:if>
	</xsl:template>

	<xsl:template match="*[@copy]" mode="fill-template" >
		<xsl:param name="defs" />
		<xsl:param name="doc"/>
		<xsl:param name="docWIds" select="$docWithIds"/>
		<xsl:variable name="mode" select="@mode"/>
		<xsl:variable name="wrap" select="@wrap"/>
		<xsl:variable name="fieldname" select="@copy"/>
		<xsl:message>Working on <xsl:value-of select="$fieldname"/>, mode = <xsl:value-of select="$mode"/>, wrap=<xsl:value-of select="$wrap"/></xsl:message>
		<!--
		<xsl:comment>copy <xsl:value-of select="$fieldname"/>, doc has <xsl:value-of select="$docWIds"/></xsl:comment>
		-->
		<xsl:variable name="elem" select="local-name(.)"/>
		<xsl:variable name="xpath" select="@copy"/>

		<xsl:apply-templates mode="get-xpath-copy-structure" select="$docWIds">
			<xsl:with-param name="fieldname" select="$fieldname"/>
			<xsl:with-param name="defs" select="$defs"/>
			<xsl:with-param name="elem" select="$elem"/>
			<xsl:with-param name="skipelement" select="$mode='skipelement'"/>
			<xsl:with-param name="xpath" select="$xpath"/>
			<xsl:with-param name="docWIds" select="$docWIds"/>
			<xsl:with-param name="wrap" select="$wrap"/>
		</xsl:apply-templates>
	</xsl:template>

	<xsl:template match="*[@copywrapper]" mode="fill-template" >
		<xsl:param name="defs" />
		<xsl:param name="doc"/>
		<xsl:param name="nowrap" select="false"/>
		<xsl:variable name="fieldname" select="@copywrapper"/>
		<xsl:variable name="elem" select="local-name(.)"/>
		<xsl:variable name="xpath" select="@copywrapper"/>
		<xsl:variable name="template" select="."/>
		<xsl:message>Working on <xsl:value-of select="$xpath"/></xsl:message>

		<xsl:apply-templates mode="get-xpath-copy-wrapper" select="$docWithIds">
			<xsl:with-param name="fieldname" select="$fieldname"/>
			<xsl:with-param name="defs" select="$defs"/>
			<xsl:with-param name="elem" select="$elem"/>
			<xsl:with-param name="wrap" select="not($nowrap)"/>
			<xsl:with-param name="xpath" select="$xpath"/>
			<xsl:with-param name="template" select="$template"/>
		</xsl:apply-templates>
	</xsl:template>


	<xsl:template match="*[@structure]" mode="fill-template" >
		<xsl:param name="defs" />
		<xsl:param name="doc"/>
		<xsl:param name="nowrap" select="@nowrap"/>
		<xsl:param name="docWIds" select="$docWithIds"/>
		<xsl:variable name="fieldname" select="@structure"/>
		<xsl:message>Working on <xsl:value-of select="$fieldname"/></xsl:message>
		<xsl:variable name="elem" select="local-name(.)"/>

		<xsl:apply-templates mode="get-xpath-copy-structure" select="$docWIds">
			<xsl:with-param name="fieldname" select="$fieldname"/>
			<xsl:with-param name="defs" select="$defs"/>
			<xsl:with-param name="elem" select="$elem"/>
			<xsl:with-param name="wrap" select="not($nowrap)"/>
			<xsl:with-param name="docWIds" select="$docWIds"/>
		</xsl:apply-templates>
	</xsl:template>


	<xsl:template match="*" mode="get-xpath-copy-structure" >
		<xsl:param name="defs"/>
		<xsl:param name="fieldname"/>
		<xsl:param name="elem"/>
		<xsl:param name="wrap"/>
		<xsl:param name="skipelement" select="false"/>
		<xsl:param name="docWIds" select="$docWithIds"/>
		<xsl:param name="xpath" select="$defs/field:field[@name=$fieldname]/@xpath"/>
		<xsl:message>%%%% Working on <xsl:value-of select="$fieldname"/>, xpath=<xsl:value-of select="$xpath"/>, wrap=<xsl:value-of select="$wrap"/> %%%%</xsl:message>
		<!--
		<xsl:comment> Processing <xsl:value-of select="$fieldname"/> for <xsl:value-of select="$elem"/>, xpath = <xsl:value-of select="$xpath"/></xsl:comment>
		-->

		<xsl:if test="string-length($xpath) &gt; 1">
			<xsl:variable name="idval">
				<xsl:apply-templates select="." mode="evaluate-xpath">
					<xsl:with-param name="xpath" select="concat($xpath,'/@xxxid')"/>
				</xsl:apply-templates>
			</xsl:variable>
			<!--
			<xsl:variable name="xp2" select="replace($xpath, 'rec:nonpublicExecutionReport/', '')"/>
			<xsl:variable name="xp3" select="replace($xp2, 'rec:trade', 'rec:productInformation')"/>
			<xsl:variable name="xp4" select="concat($xp3, '/@xxxid')"/>
			<xsl:message>xp4=<xsl:value-of select="$xp4"/></xsl:message>
			<xsl:variable name="idval" select="saxon:evaluate($xp4)"/>
			-->
			<xsl:message>%%%%%%% idval=<xsl:value-of select="$idval"/> %%%%%%%%%%%%</xsl:message>
			<!--
			<xsl:comment>For <xsl:value-of select="$fieldname"/>, xpath is <xsl:value-of select="$xpath"/>, tweaked = <xsl:value-of select="$xp4"/>, id val is <xsl:value-of select="$idval"/></xsl:comment>
			<xsl:comment>For <xsl:value-of select="$fieldname"/>, xpath is <xsl:value-of select="$xpath"/>, tweaked = <xsl:value-of select="$xp3"/></xsl:comment>
			<xsl:comment>Current node is <xsl:value-of select="local-name(.)"/></xsl:comment>
			<xsl:comment>Child node is <xsl:value-of select="local-name(*[1])"/></xsl:comment>
			<xsl:comment>value= <xsl:value-of select="$val"/></xsl:comment>
			<xsl:comment>element name= <xsl:value-of select="$elem"/></xsl:comment>
			-->
			<xsl:if test="string-length($idval) &gt; 0">
				<xsl:choose>
					<xsl:when test="$skipelement">
						<xsl:apply-templates mode="strip-id" select ="$docWIds//*[@xxxid = $idval]"/>
					</xsl:when>
					<xsl:when test="$wrap = true">
						<xsl:element name="{$elem}">
							<xsl:apply-templates mode="strip-id" select ="$docWIds//*[@xxxid = $idval]"/>
						</xsl:element>
					</xsl:when>
					<xsl:otherwise>
						<xsl:element name="{$elem}">
							<xsl:apply-templates mode="strip-id" select ="$docWIds//*[@xxxid = $idval]/@*"/>
							<xsl:apply-templates mode="strip-id" select ="$docWIds//*[@xxxid = $idval]/node()"/>
						</xsl:element>
					</xsl:otherwise>
				</xsl:choose>
			</xsl:if>
		</xsl:if>
	</xsl:template>


	<xsl:template match="*" mode="get-xpath-copy-wrapper" >
		<xsl:param name="defs"/>
		<xsl:param name="fieldname"/>
		<xsl:param name="elem"/>
		<xsl:param name="wrap"/>
		<xsl:param name="template"/>
		<xsl:param name="docWIds" select="$docWithIds"/>
		<xsl:param name="xpath" select="$defs/field:field[@name=$fieldname]/@xpath"/>
		<xsl:message>%%%% Working on <xsl:value-of select="$fieldname"/>, xpath=<xsl:value-of select="$xpath"/>, wrap=<xsl:value-of select="$wrap"/> %%%%</xsl:message>
		<!--
		<xsl:comment> Copy wrapper <xsl:value-of select="$fieldname"/> for <xsl:value-of select="$elem"/>, xpath = <xsl:value-of select="$xpath"/></xsl:comment>
		-->

		<xsl:if test="string-length($xpath) &gt; 1">
			<xsl:variable name="idval">
				<xsl:apply-templates select="." mode="evaluate-xpath">
					<xsl:with-param name="xpath" select="concat($xpath,'/@xxxid')"/>
				</xsl:apply-templates>
			</xsl:variable>
			<!--
			<xsl:variable name="xp2" select="replace($xpath, 'rec:nonpublicExecutionReport/', '')"/>
			<xsl:variable name="xp3" select="replace($xp2, 'rec:trade', 'rec:productInformation')"/>
			<xsl:variable name="xp4" select="concat($xp3, '/@xxxid')"/>
			<xsl:message>xp4=<xsl:value-of select="$xp4"/></xsl:message>
			<xsl:variable name="idval" select="saxon:evaluate($xp4)"/>
			-->
			<xsl:message>%%%%%%% idval=<xsl:value-of select="$idval"/> %%%%%%%%%%%%</xsl:message>
			<!--
			<xsl:comment>For <xsl:value-of select="$fieldname"/>, xpath is <xsl:value-of select="$xpath"/>, tweaked = <xsl:value-of select="$xp4"/>, id val is <xsl:value-of select="$idval"/></xsl:comment>
			<xsl:comment>For <xsl:value-of select="$fieldname"/>, xpath is <xsl:value-of select="$xpath"/>, tweaked = <xsl:value-of select="$xp3"/></xsl:comment>
			<xsl:comment>Current node is <xsl:value-of select="local-name(.)"/></xsl:comment>
			<xsl:comment>Child node is <xsl:value-of select="local-name(*[1])"/></xsl:comment>
			<xsl:comment>value= <xsl:value-of select="$idval"/></xsl:comment>
			<xsl:comment>element name= <xsl:value-of select="$elem"/></xsl:comment>
			-->
			<xsl:variable name="docbitId">
				<xsl:copy-of select ="$docWIds//*[@xxxid = $idval]"/>
			</xsl:variable>
			<xsl:variable name="docbit">
				<xsl:apply-templates mode="strip-id-no-map" select ="$docWIds//*[@xxxid = $idval]"/>
			</xsl:variable>
			<!--
			<xsl:comment>doc bit value = <xsl:value-of select="$docbitId"/></xsl:comment>
			<xsl:comment>docbit content= <xsl:value-of select="$docbit"/></xsl:comment>
			<xsl:comment>template first= <xsl:value-of select="local-name($template/*[1])"/></xsl:comment>
			-->

			<xsl:if test="string-length($idval) &gt; 0">
				<xsl:element name="{$elem}">
					<xsl:apply-templates mode="fill-template" select ="$template/*">
						<xsl:with-param name="doc" select="$docbit"/>
						<xsl:with-param name="defs" select="$defs"/>
						<xsl:with-param name="docWIds" select="$docbitId/*"/>
					</xsl:apply-templates>
				</xsl:element>
			</xsl:if>
		</xsl:if>
	</xsl:template>



	<xsl:template match="trade"  mode="old">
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
			<xsl:copy-of select="//reportingPartyReference"/>
			<xsl:copy-of select="//counterPartyReference"/>
			<xsl:apply-templates mode="copy-reference" select="//tradeSource">
				<xsl:with-param name="tag" select="'reportOriginationPartyReference'" />
			</xsl:apply-templates>
			<xsl:copy-of select="//submittingPartyReference"/>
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
			<xsl:copy-of select="tradeHeader/partyTradeInformation/executionType"/>
			<xsl:copy-of select="tradeHeader/partyTradeInformation/executionVenueType"/>
			<xsl:copy-of select="//executionVenueReference"/>
			<xsl:copy-of select="tradeHeader/partyTradeInformation/executionDateTime[1]"/>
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
			<xsl:copy-of select="//clearingOrganizationReference"/>

			<!--
			<xsl:for-each select=".//relatedParty[role='ClearingOrganization']/partyReference">
				<clearingOrganizationReference href="{@href}" />
			</xsl:for-each>
			-->
			<xsl:copy-of select="tradeHeader/partyTradeInformation/intentToClear"/>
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

	<xsl:template match="header" >
		<xsl:apply-templates mode="strip-id" select="."/>
	</xsl:template>	

	<xsl:template match="party|account" >
		<xsl:apply-templates mode="strip-id" select="."/>
	</xsl:template>	

</xsl:stylesheet>
