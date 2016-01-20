<?xml version="1.0" encoding="UTF-8"?>
<xsl:stylesheet xmlns:xsl="http://www.w3.org/1999/XSL/Transform" version="2.0" 
	xmlns="http://www.fpml.org/FpML-5/recordkeeping"
	xmlns:master="http://www.fpml.org/FpML-5/master"
	xmlns:record="http://www.fpml.org/FpML-5/recordkeeping"
	xpath-default-namespace="http://www.fpml.org/FpML-5/master"
	xmlns:common="http://exslt.org/common" 
	xmlns:xsd="http://www.w3.org/2001/XMLSchema"
	xmlns:xsi="http://www.w3.org/2001/XMLSchema-instance" 
	xmlns:saxon="http://saxon.sf.net/"
	exclude-result-prefixes="common xsd saxon xsi record master"
	>
	<xsl:strip-space elements="*"/>
	<xsl:output method="xml" version="1.0" encoding="UTF-8" indent="yes" standalone="yes"/>


	
	<xsl:variable name="ns" select="'http://www.fpml.org/FpML-5/recordkeeping'"/>

	<xsl:template match="@*" priority="-2">
		<xsl:copy-of select="."/>
	</xsl:template>	

	<xsl:template match="node() | @*" priority="-3">
		<xsl:copy>
			<xsl:apply-templates select="@*|node()"/>
		</xsl:copy>
	</xsl:template>	

	<xsl:template match="*" priority="-1">
		<xsl:element name="{local-name(.)}">
			<xsl:apply-templates select="@* | node()" />
		</xsl:element>
	</xsl:template>	

	<xsl:template match="master:amendment" priority="10">
		<xsl:apply-templates select="trade"/>
		<tradingEvent>
			<eventType>Amendment</eventType>
			<xsl:apply-templates select="master:agreementDate|master:executionDateTime|master:effectiveDate"/>
		</tradingEvent>
	</xsl:template>	

	<xsl:template match="master:termination" priority="10">
		<xsl:apply-templates select="master:originalTrade"/>
		<tradingEvent>
			<eventType>Termination</eventType>
			<xsl:apply-templates select="master:agreementDate|master:executionDateTime|master:effectiveDate"/>
		</tradingEvent>
	</xsl:template>	

	<xsl:template match="master:increase" priority="10">
		<xsl:apply-templates select="master:originalTrade"/>
		<tradingEvent>
			<eventType>Increase</eventType>
			<xsl:apply-templates select="master:agreementDate|master:executionDateTime|master:effectiveDate"/>
		</tradingEvent>
	</xsl:template>	

	<xsl:template match="master:novation" priority="10">
		<xsl:apply-templates select="master:originalTrade"/>
		<tradingEvent>
			<eventType>Novation</eventType>
			<xsl:apply-templates select="master:agreementDate|master:executionDateTime|master:effectiveDate"/>
		</tradingEvent>
	</xsl:template>	

	<xsl:template match="master:trade|master:oldTrade|master:newTrade|master:feeTrade|master:originalTrade|master:resultingTrade" priority="10">
		<xsl:variable name="reportingParty">
			<xsl:apply-templates mode="get-reporting-party" select="."/>
		</xsl:variable>
		<xsl:copy-of select="$reportingParty"/>

		<xsl:apply-templates mode="get-counter-party" select="."/>
		<xsl:apply-templates mode="get-clearing-service" select="."/>

		<xsl:apply-templates mode="get-related-parties" select=".">
			<xsl:with-param name="reportingParty" select="$reportingParty//@href"/>
		</xsl:apply-templates>

		<xsl:apply-templates mode="get-units-and-people" select=".">
			<xsl:with-param name="reportingParty" select="$reportingParty//@href"/>
		</xsl:apply-templates>
		<!-- copy the trade -->
		<trade>
			<xsl:apply-templates select="node()"/>
		</trade>
	</xsl:template>

	<xsl:template match="master:termination/master:originalTrade//master:notionalStepSchedule/master:initialValue" priority="10">
		<xsl:copy>
			<xsl:value-of select="//master:termination/master:outstandingNotionalAmount/master:amount"/>
		</xsl:copy>
	</xsl:template>

	<xsl:template match="master:increase/master:originalTrade//master:notionalStepSchedule/master:initialValue" priority="10">
		<xsl:copy>
			<xsl:value-of select="//master:increase/master:outstandingNotionalAmount/master:amount"/>
		</xsl:copy>
	</xsl:template>


	<xsl:template mode="get-reporting-party" match="*">
		<xsl:apply-templates mode="get-reporting-party" select="master:tradeHeader/master:partyTradeInformation"/>
	</xsl:template>

	<xsl:template mode="get-reporting-party" match="node()" priority="-1"/>

	<xsl:template mode="get-reporting-party" match="master:partyTradeInformation[master:reportingRegime/master:reportingRole = 'ReportingParty'][1]">
		<reportingPartyReference href="{master:partyReference/@href}"/>
	</xsl:template>


	<xsl:template mode="get-counter-party" match="*">
		<xsl:apply-templates mode="get-counter-party" select="master:tradeHeader/master:partyTradeInformation"/>
	</xsl:template>

	<xsl:template mode="get-counter-party" match="node()" priority="-1"/>

	<xsl:template mode="get-counter-party" match="master:partyTradeInformation">
		<xsl:apply-templates mode="get-counter-party" select="master:relatedParty"/>
	</xsl:template>

	<xsl:template mode="get-counter-party" match="master:partyTradeInformation/master:relatedParty[role= 'Counterparty'][1]">
		<counterPartyReference>
			<xsl:copy-of select="master:partyReference/@href"/>
		</counterPartyReference>
	</xsl:template>

	<xsl:template mode="get-clearing-service" match="*">
		<xsl:variable name="dco" select="master:tradeHeader/master:partyTradeInformation/master:relatedParty[master:role = 'ClearingOrganization'][1]/master:partyReference/@href"/>
		<xsl:if test="$dco">
			<clearingOrganizationPartyReference href="{$dco}"/>
		</xsl:if>
	</xsl:template>

	<xsl:template mode="get-related-parties" match="*">
		<xsl:param name="reportingParty"/>
		<!-- allocation agent (in reporting party's partyTradeInfo block) -->
		<xsl:variable name="allocAgent" select="master:tradeHeader/master:partyTradeInformation[master:partyReference/@href= $reportingParty]/master:relatedParty[master:role='AllocationAgent']/master:partyReference/@href"/>
		<xsl:if test="$allocAgent">
			<allocationAgentReference href="{$allocAgent}"/>
		</xsl:if>

		<!-- execution facility (first in any party trade info block) -->
		<xsl:variable name="executionFacility" select="(master:tradeHeader/master:partyTradeInformation/master:relatedParty[role='ExecutionFacility'])[1]/master:partyReference/@href"/>
		<xsl:if test="$executionFacility">
			<executionFacilityReference href="{$executionFacility}"/>
		</xsl:if>

		<!-- executing broker (first in any party trade info block) -->
		<xsl:variable name="executingBroker" select="(tradeHeader/partyTradeInformation/relatedParty[role='ExecutingBroker'])[1]/partyReference/@href"/>
		<xsl:if test="$executingBroker">
			<executingBrokerReference href="{$executingBroker}"/>
		</xsl:if>

		<!-- arranging broker (first in any party trade info block) -->
		<xsl:variable name="arrangingBroker" select="(master:tradeHeader/master:partyTradeInformation/master:relatedParty[master:role='ArrangingBroker'])[1]/master:partyReference/@href"/>
		<xsl:if test="$arrangingBroker">
			<arrangingBrokerReference href="{$arrangingBroker}"/>
		</xsl:if>


	</xsl:template>

	<xsl:template mode="get-units-and-people" match="*">
		<xsl:param name="reportingParty"/>
		<!-- units -->
		<xsl:variable name="branch" select="master:tradeHeader/master:partyTradeInformation[master:partyReference/@href= $reportingParty]/master:relatedBusinessUnit[master:role='RegisteredBranch']/master:businessUnitReference/@href"/>
		<xsl:if test="$branch">
			<branchReference href="{$branch}"/>
		</xsl:if>

		<xsl:variable name="desk" select="master:tradeHeader/master:partyTradeInformation[master:partyReference/@href= $reportingParty]/master:relatedBusinessUnit[master:role='TradingDesk']/master:businessUnitReference/@href"/>
		<xsl:if test="$desk">
			<deskReference href="{$desk}"/>
		</xsl:if>

		<!-- people -->
		<xsl:variable name="trader" select="master:tradeHeader/master:partyTradeInformation[master:partyReference/@href= $reportingParty]/master:relatedPerson[role='Trader']/master:personReference/@href"/>
		<xsl:if test="$trader">
			<traderReference href="{$trader}"/>
		</xsl:if>
		<xsl:variable name="broker" select="master:tradeHeader/master:partyTradeInformation[master:partyReference/@href= $reportingParty]/master:relatedPerson[master:role='SalesBroker']/master:personReference/@href"/>
		<xsl:if test="$broker">
			<salesBrokerReference href="{$broker}"/>
		</xsl:if>
	</xsl:template>

</xsl:stylesheet>
