<?xml version="1.0" encoding="UTF-8"?>
<xsl:stylesheet xmlns:xsl="http://www.w3.org/1999/XSL/Transform" version="2.0" 
	xmlns="http://www.fpml.org/FpML-5/transparency"
	xmlns:common="http://exslt.org/common" 
	xmlns:xsd="http://www.w3.org/2001/XMLSchema"
	xmlns:xsi="http://www.w3.org/2001/XMLSchema-instance" 
	xmlns:saxon="http://saxon.sf.net/"
	exclude-result-prefixes="common xsd"
	>
	<xsl:strip-space elements="*"/>
	<xsl:output method="xml" version="1.0" encoding="UTF-8" indent="yes" standalone="yes"/>


	<xsl:param name="sender.msg.id.scheme" select="'http://abc.com/message-id'"/>
	<xsl:param name="msg.id" select="'123'"/>
	<xsl:param name="sender.corr.id.scheme" select="'http://abc.com/correlation-id'"/>
	<xsl:param name="correlation.id" select="'456'"/>
	<xsl:param name="sender" select="'abc'"/>
	<xsl:param name="recipient" select="'sdr'"/>
	<xsl:param name="time" select="'2011-01-01T00:00:00'"/>
	<xsl:param name="exec.timestamp" select="'2011-01-01T09:12:34'"/>

	<!--<xsl:param name="uri">http://www.fpml.org/FpML-5/confirmation</xsl:param>-->
	
	<xsl:variable name="ns" select="'http://www.fpml.org/FpML-5/transparency'"/>

	<xsl:template match="node() | @*" priority="-1">
		<xsl:copy>
			<xsl:apply-templates select="@*|node()"/>
		</xsl:copy>
	</xsl:template>	

	<xsl:template match="*[*:trade]">
		<xsl:apply-templates select="." mode="gen-transparency-message"/>
	</xsl:template>	

	<xsl:template match="*" mode="gen-transparency-message">
		<publicExecutionReport fpmlVersion="5-3" xsi:schemaLocation="http://www.fpml.org/FpML-5/transparency ../../fpml-main-5-3.xsd" >
			<xsl:apply-templates mode="conv-header" select="."/>
			<isCorrection>false</isCorrection>
			<correlationId correlationIdScheme="{$sender.corr.id.scheme}">
				<xsl:value-of select="$correlation.id"/>
			</correlationId>
			<sequenceNumber>1</sequenceNumber>
			<xsl:apply-templates mode="conv-trade" select="*:trade"/>
		</publicExecutionReport>
	</xsl:template>	

	<!-- message header -->
	<xsl:template match="*[*:header]" mode="conv-header">
		<xsl:apply-templates mode="migrate-namespace" select="*[*:header]"/>
	</xsl:template>	

	<xsl:template match="*" mode="conv-header" priority="-1">
		<header>
			<messageId messageIdScheme="{$sender.msg.id.scheme}">
				<xsl:value-of select="$msg.id"/>
			</messageId>
			<sentBy>
				<xsl:value-of select="$sender"/>
			</sentBy>
			<sendTo>
				<xsl:value-of select="$recipient"/>
			</sendTo>
			<creationTimestamp>
				<xsl:value-of select="$time"/>
			</creationTimestamp>
		</header>
	</xsl:template>	

	<xsl:template match="node()" mode="migrate-namespace" priority="-1">
		<xsl:copy-of select="."/>
	</xsl:template>	

	<xsl:template match="*" mode="migrate-namespace">
		<xsl:variable name="tag" select="local-name(.)"/>
		<xsl:element name="{$tag}" namespace="{$ns}">
			<xsl:copy-of select="@*"/>
			<xsl:apply-templates mode="migrate-namespace" />
		</xsl:element>
	</xsl:template>	

	<!-- trade -->
	<xsl:template match="*" mode="conv-trade">
		<xsl:variable name="trade" select="."/>
		<xsl:variable name="header" select="$trade/*[1]"/>
		<xsl:variable name="product" select="$trade/*[2]"/>

		<originatingEvent>NewTrade</originatingEvent>
		<trade>
			<tradeHeader>
				<xsl:apply-templates mode="conv-info" select="$header/*:partyTradeIdentifier"/>
				<xsl:call-template name="generate-trade-info"/>
				<xsl:apply-templates mode="migrate-namespace" select="$header/*:tradeDate"/>
			</tradeHeader>
			<xsl:apply-templates mode="convert-product" select="$product"/>
		</trade>
	</xsl:template>	

	<xsl:template name="generate-trade-info">
		<tradeInformation>
			<executionDateTime>
				<xsl:value-of select="$exec.timestamp"/>
			</executionDateTime>
			<cleared>false</cleared>
			<nonStandardTerms>true</nonStandardTerms>
			<offMarketPrice>true</offMarketPrice>
			<largeSizeTrade>false</largeSizeTrade>
			<executionType>Electronic</executionType>
			<executionVenueType>SEF</executionVenueType>
		</tradeInformation>
	</xsl:template>	

	<xsl:variable name="skipped.tags.tf">
		<skip>partyReference</skip>
		<skip>payerPartyReference</skip>
		<skip>receiverPartyReference</skip>
		<skip>buyerPartyReference</skip>
		<skip>sellerPartyReference</skip>
		<skip>dateAdjustments</skip>
		<skip>relevantUnderlyingDate</skip>
		<skip fail="true">relativeEffectiveDate</skip>
		<skip fail="true">relativeTerminationDate</skip>
		<skip>earliestExerciseTime</skip>
		<skip>earlyTerminationProvision</skip>
		<skip>latestExerciseTime</skip>
		<skip>latestExerciseTimeDetermination</skip>
		<skip>expirationTime</skip>
		<skip>exerciseProcedure</skip>
		<skip>multipleExercise</skip>
		<skip>partialExercise</skip>
		<skip>expirationTime</skip>
		<skip>exerciseNotice</skip>
		<skip>followUpConfirmation</skip>
		<skip>exerciseFee</skip>
		<skip>exerciseFeeSchedule</skip>
		<skip fail="true">fxLinkedNotionalSchedule</skip>
		<skip>settlementDate</skip>
		<skip>premiumType</skip>
		<skip>dayType</skip>
		<skip>paymentDate</skip>
		<skip>adjustablePaymentDate</skip>
		<skip>adjustedPaymentDate</skip>
		<skip>settlementType</skip>
		<skip>calculationPeriodDatesAdjustments</skip>
		<skip>calculationPeriodFrequency</skip>
		<skip>rollConvention</skip>
		<skip>calculationPeriodDatesReference</skip>
		<skip>payRelativeTo</skip>
		<skip>paymentDatesAdjustments</skip>
		<skip>calculationPeriodDatesReference</skip>
		<skip>resetRelativeTo</skip>
		<skip>fixingDates</skip>
		<skip>fixingDateOffset</skip>
		<skip>calculationPeriodNumberOfDays</skip>
		<skip>resetDatesAdjustments</skip>
		<skip>stepValue</skip>
		<skip>step</skip>
		<skip>mainPublication</skip>
		<skip>interpolationMethod</skip>
		<skip>initialIndexLevel</skip>
		<skip>fallbackBondApplicable</skip>
		<skip>cashflows</skip>
		<skip>paymentDaysOffset</skip>
		<skip>finalRateRounding</skip>
		<skip>calculationAgent</skip>
		<skip>guarantor</skip>
		<skip>guarantorReference</skip>
		<skip>primaryObligor</skip>
		<skip>primaryObligorReference</skip>
		<skip>securedList</skip>
		<skip>additionalTerms</skip>
		<skip>referencePrice</skip>
		<skip>marketFixedRate</skip>
		<skip product="creditDefaultSwap">paymentFrequency</skip>
		<skip>firstPaymentDate</skip>
		<skip>firstRegularPeriodStartDate</skip>
		<skip>lastRegularPeriodEndDate</skip>
		<skip>firstPeriodStartDate</skip>
		<skip>stub</skip>
		<skip>stubCalculationPeriodAmount</skip>
		<skip>stubCalculationPeriod</skip>
		<skip>indexSeries</skip>
		<skip>indexAnnexVersion</skip>
		<skip>indexAnnexDate</skip>
		<skip>indexAnnexSource</skip>
		<skip>excludedReferenceEntity</skip>
		<skip>settledEntityMatrix</skip>
		<skip>lastRegularPaymentDate</skip>
		<skip>allGuarantees</skip>
		<skip>paymentDelay</skip>
		<skip>compoundingMethod</skip>
		<skip>rateTreatment</skip>
		<skip>linkId</skip>
		<skip product="creditDefaultSwap">dayCountFraction</skip>
		<skip product="creditDefaultSwapOption">dayCountFraction</skip>
		<skip>bankruptcy</skip>
		<skip>failureToPay</skip>
		<skip>failureToPayPrincipal</skip>
		<skip>failureToPayInterest</skip>
		<skip>obligationDefault</skip>
		<skip>obligationAcceleration</skip>
		<skip>repudiationMoratorium</skip>
		<skip>distressedRatingsDowngrade</skip>
		<skip>maturityExtension</skip>
		<skip>writedown</skip>
		<skip>impliedWritedown</skip>
		<skip>defaultRequirement</skip>
		<skip>creditEventNotice</skip>
		<skip>restructuringType</skip>
		<skip>multipleHolderObligation</skip>
		<skip>multipleCreditEventNotices</skip>

		<skip>obligations</skip>
		<skip>floatingAmountEvents</skip>
		<skip>physicalSettlementTerms</skip>
		<skip>cashSettlement</skip>
		<skip>cashSettlementTerms</skip>
		<skip>floatingRateMultiplierSchedule</skip>
		<skip>valuationDatesReference</skip>
		<skip product="dividendSwapTransactionSupplement">valuationDate</skip>
		<skip>settlementProvision</skip>
		<skip>initialRate</skip>
		<skip>swaptionAdjustedDates</skip>
		<skip>feature</skip>
		<skip product="returnSwap" fail="true">fxFeature</skip>
		<skip product="returnSwap" fail="true">principalExchangeFeatures</skip>
		<skip product="returnSwap">businessCentersReference</skip>
		<skip product="returnSwap" fail="true">periodicDates</skip>
		<skip product="equitySwapTransactionSupplement" fail="true">fxFeature</skip>
		<skip product="equitySwapTransactionSupplement" fail="true">principalExchangeFeatures</skip>
		<skip product="equitySwapTransactionSupplement">businessCentersReference</skip>
		<skip product="equityOptionTransactionSupplement" fail="true">fxFeature</skip>
		<skip product="equityOptionTransactionSupplement" fail="true">principalExchangeFeatures</skip>
		<skip product="equityOptionTransactionSupplement">businessCentersReference</skip>
		<skip>fxFeature</skip>
		<skip>strategyFeature</skip>
		<skip>dividendCondition</skip>
		<skip>dividendConditions</skip>
		<skip>dividendAdjustment</skip>
		<skip>methodOfAdjustment</skip>
		<skip>extraordinaryEvents</skip>
		<skip>automaticExercise</skip>
		<skip>makeWholeProvisions</skip>
		<skip>prePayment</skip>
		<skip>equityValuation</skip>
		<skip>settlementCurrency</skip>
		<skip product="equityForward">settlementCurrency</skip>
		<skip>settlementPriceSource</skip>
		<skip product="equityOptionTransactionSupplement">settlementType</skip>
		<skip product="equityOptionTransactionSupplement">exchangeTradedContractNearest</skip>
		<skip product="varianceSwap">settlementType</skip>
		<skip>multipleExchangeIndexAnnexFallback</skip>
		<skip>componentSecurityIndexAnnexFallback</skip>
		<skip>localJurisdiction</skip>
		<skip>relevantJurisdiction</skip>
		<skip>exchangeLookAlike</skip>
		<skip>settlementMethodElectionDate</skip>
		<skip>settlementMethodElectingPartyReference</skip>
		<skip>settlementPriceDefaultElection</skip>
		<skip>optionsExchangeDividends</skip>
		<skip>additionalDividends</skip>
		<skip>allDividends</skip>
		<skip>initialFixingDate</skip>
		<skip>strikePercentage</skip>
		<skip>strikeDeterminationDate</skip>
		<skip>indexAdjustmentEvents</skip>
		<skip>formula</skip>
		<skip>encodedDescription</skip>
		<skip>asian</skip>
		<skip>barrier</skip>
		<skip>knock</skip>
		<skip>passThrough</skip>
		<skip>representations</skip>
		<skip>averagingDates</skip>
		<skip>breakFundingRecovery</skip>
		<skip>breakFeeElection</skip>
		<skip>breakFeeRate</skip>
		<skip>quantityFrequency</skip>
		<skip product="commoditySwap">calculationPeriodsScheduleReference</skip>
		<skip product="commodityOption">calculationPeriodsScheduleReference</skip>
		<skip>calculationPeriodsSchedule</skip>
		<skip>lag</skip>
		<skip>businessCalendar</skip>
		<skip>settlementPeriodsReference</skip>
		<skip product="commoditySwap">calculationDates</skip>
		<skip product="commoditySwap">calculationPeriods</skip>
		<skip product="commoditySwap">calculationPeriodsSchedule</skip>
		<skip product="commoditySwap">calculationPeriodsReference</skip>
		<skip product="commoditySwap">calculationPeriodsScheduleReference</skip>
		<skip product="commoditySwap">calculationDatesReference</skip>
		<skip product="commoditySwap">paymentDates</skip>
		<skip product="commoditySwap">masterAgreementPaymentDates</skip>
		<skip product="commoditySwap">relativePaymentDates</skip>
		<skip>flatRate</skip>
		<skip>flatRateAmount</skip>
		<skip>averagingMethod</skip>
		<skip>conversionFactor</skip>
		<skip>rounding</skip>
		<skip>spreadSchedule</skip>
		<skip>fx</skip>
		<skip>totalPrice</skip>
		<skip>commonPricing</skip>
		<skip>marketDisruption</skip>
		<skip>settlementDisruption</skip>
		<skip>writtenConfirmation</skip>
		<skip product="commodityOption" fail="true">effectiveDate</skip>
		<skip>businessDayConvention</skip>
		<skip>businessCenters</skip>
		<skip product="varianceSwap">relativeDate</skip>
		<skip>determinationMethod</skip>
		<skip product="commoditySwap">calorificValue</skip>
		<skip product="commoditySwap">quality</skip>
		<skip product="commoditySwap">deliveryConditions</skip>
		<skip product="commodityOption">deliveryConditions</skip>
		<skip product="commoditySwap">physicalQuantity</skip>
		<skip product="commoditySwap">physicalQuantitySchedule</skip>
		<skip product="commoditySwap">source</skip>
		<skip product="commoditySwap">btuQualityAdjustment</skip>
		<skip product="commoditySwap">quantityVariationAdjustment</skip>
		<skip product="commoditySwap">transportationEquipment</skip>
		<skip product="commoditySwap">risk</skip>
		<skip product="commodityForward">quantityReference</skip>
		<skip product="commodityForward">paymentDates</skip>
		<skip>masterAgreementPaymentDates</skip>
		<skip product="commodityOption" fail="true">electricityPhysicalLeg</skip>
		<skip product="commodityOption" fail="true">oilPhysicalLeg</skip>
		<skip product="commodityOption" fail="true">coalPhysicalLeg</skip>
		<skip fail="true">versionedTradeId</skip>
		<skip product="equitySwapTransactionSupplement" fail="true">relativeDateSequence</skip>
		<skip product="equitySwapTransactionSupplement" fail="true">relativeDates</skip>
		<skip product="varianceSwapTransactionSupplement" fail="true">relativeDate</skip>
		<skip>settlementInformation</skip>
		<skip>features</skip>
		<skip>nonDeliverableSettlement</skip>
		<skip>expiryTime</skip>
		<skip>cutName</skip>
	</xsl:variable>
	<xsl:variable name="skipped.tags" select="common:node-set($skipped.tags.tf)"/>

	<xsl:variable name="product.info.tf">
		<product tag="swap" assetClass="InterestRates" productType="InterestRateSwap"/>
		<product tag="fra" assetClass="InterestRates" productType="FRA"/>
		<product tag="bondOption" assetClass="InterestRates" productType="BondOption"/>
		<product tag="equityOptionTransactionSupplement" assetClass="Equities" productType="EquityOption"/>
		<product tag="equityForward" assetClass="Equities" productType="EquityForward"/>
		<product tag="commoditySwap" assetClass="Commodities" productType="CommoditySwap"/>
		<product tag="commodityOption" assetClass="Commodities" productType="CommodityOption"/>
		<product tag="commodityForward" assetClass="Commodities" productType="CommodityForward"/>
		<product tag="creditDefaultSwapOption" assetClass="Commodities" productType="CreditDefaultOption"/>
		<product tag="varianceSwap" map="varianceSwapTransactionSupplement" assetClass="Equities" productType="VarianceSwap"/>
		<product tag="varianceOptionTransactionSupplement" assetClass="Equities" productType="VarianceOption"/>
		<product tag="varianceOption" map="varianceOptionTransactionSupplement" assetClass="Equities" productType="VarianceOption"/>
		<product tag="returnSwap" assetClass="Equities" productType="EquitySwap"/>
		<product tag="equitySwapTransactionSupplement" assetClass="Equities" productType="EquitySwap"/>
		<product tag="equitySwap" map="equitySwapTransactionSupplement" assetClass="Equities" productType="EquitySwap"/>
		<product tag="dividendSwapTransactionSupplement" assetClass="Equities" productType="DividendSwap"/>
		<product tag="fxSingleLeg" assetClass="ForeignExchange" productType="FX Forward"/>
		<product tag="fxSwap" assetClass="ForeignExchange" productType="FX Swap"/>
		<product tag="fxOption" assetClass="ForeignExchange" productType="FX Option"/>
	</xsl:variable>

	<xsl:variable name="product.info" select="common:node-set($product.info.tf)"/>

	<xsl:template match="node()" mode="conv-info" priority="-1">
		<xsl:copy-of select="."/>
	</xsl:template>	


	<xsl:template match="*:swaption" mode="ir.swaption.type">
		<xsl:variable name="option.buyer" select="*:buyerPartyReference/@href"/>
		<xsl:variable name="swap.fixed.leg" select="*:swap/*:swapStream[.//*:fixedRateSchedule]"/>
		<xsl:variable name="swap.buyer" select="$swap.fixed.leg/*:payerReference/@href"/>
		<xsl:element name="optionType" namespace="{$ns}">
			<xsl:choose>
				<xsl:when test="$option.buyer = $swap.buyer">Call</xsl:when>
				<xsl:otherwise>Put</xsl:otherwise>
			</xsl:choose>
		</xsl:element>
	</xsl:template>	

	<xsl:template match="*" mode="conv-info">
		<xsl:param name="product" />
		<xsl:apply-templates select="." mode="generate-and-convert">
			<xsl:with-param name="product" select="$product"/>
		</xsl:apply-templates>
	</xsl:template>	

	<xsl:template match="*" mode="generate-and-convert">
		<xsl:param name="product" />
		<xsl:variable name="tag" select="local-name(.)"/>
		<xsl:variable name="skip" select="$skipped.tags//*[.= $tag and (not(@product) or @product=$product)]"/>
		<xsl:if test="$skip/@fail = 'true'">
			<xsl:message terminate="yes">Contains customizations (<xsl:value-of select="$tag"/>), skipped</xsl:message>
		</xsl:if>
		<!--
		<xsl:message>first skipped is  <xsl:value-of select="$skipped.tags//*[1]"/></xsl:message>
		-->
		<xsl:if test="not($skip)">
			<xsl:element name="{$tag}" namespace="{$ns}">
				<xsl:copy-of select="@*"/>
				<xsl:apply-templates mode="additional" select="."/>
				<xsl:apply-templates mode="conv-info" >
					<xsl:with-param name="product" select="$product"/>
				</xsl:apply-templates>
			</xsl:element>
		</xsl:if>
	</xsl:template>	

	<xsl:template match="*:swaption/*:premium" mode="conv-info">
		<xsl:param name="product" />
		<xsl:apply-templates select="." mode="generate-and-convert">
			<xsl:with-param name="product" select="$product"/>
		</xsl:apply-templates>
		<xsl:apply-templates mode="ir.swaption.type" select=".."/>
	</xsl:template>	

	<xsl:template match="*:quantity[local-name(..) != 'totalPhysicalQuantity' and local-name(../../..) != 'oilPhysicalLeg']" mode="conv-info"/>

	<xsl:template match="*:fixedAmountCalculation/*:calculationAmount" mode="conv-info"/>

	<xsl:template match="*:pricingDates/*:pricingDates" mode="conv-info"/>
	<xsl:template match="*:commodityOption/*:pricingDates" mode="conv-info"/>

	<xsl:template match="*:commodityOption/*:commoditySwap/*:effectiveDate" mode="conv-info">
		<xsl:param name="product" />
		<xsl:element name="effectiveDate" namespace="{$ns}">
			<xsl:copy-of select="@*"/>
			<xsl:apply-templates mode="additional" select="."/>
			<xsl:apply-templates mode="conv-info" >
				<xsl:with-param name="product" select="$product"/>
			</xsl:apply-templates>
		</xsl:element>
	</xsl:template>	

	<!-- oil overrides -->
	<xsl:template match="*:oilPhysicalLeg/*:deliveryPeriods" mode="conv-info"/>

	<!-- power overrides -->
	<xsl:template match="*:electricityPhysicalLeg/*:deliveryPeriods" mode="conv-info"/>
	<xsl:template match="*:settlementPeriods[local-name(..) != 'electricityPhysicalLeg']" mode="conv-info"/>
	<xsl:template match="*:deliveryQuantity[not(*)]" mode="conv-info"/>

	<xsl:template match="*:electricityPhysicalLeg/*:deliveryConditions" mode="conv-info">
		<xsl:param name="product" />
		<xsl:element name="deliveryConditions" namespace="{$ns}">
			<xsl:copy-of select="@*"/>
			<xsl:apply-templates mode="additional" select="."/>
			<xsl:apply-templates mode="conv-info" >
				<xsl:with-param name="product" select="$product"/>
			</xsl:apply-templates>
		</xsl:element>
	</xsl:template>	

	<xsl:template match="*:electricityPhysicalLeg/*:deliveryQuantity[not(*:totalQuantity)]/*:physicalQuantity" mode="conv-info">
		<xsl:param name="product" />
		<xsl:element name="totalPhysicalQuantity" namespace="{$ns}">
			<xsl:copy-of select="@*"/>
			<xsl:element name="quantityUnit" namespace="{$ns}"><xsl:value-of select="*:quantityUnit"/></xsl:element>
			<xsl:element name="quantity" namespace="{$ns}">60000.0</xsl:element>
		</xsl:element>
	</xsl:template>	

	<xsl:template match="*:firm|*:nonFirm|*:systemFirm|*:unitFirm" mode="conv-info">
		<xsl:variable name="tag" select="local-name(.)"/>
		<xsl:element name="{$tag}" namespace="{$ns}"/>
	</xsl:template>	

	<!-- for period = 1T swaps, copy period qty to total qty if total qty is missing -->

	<xsl:template match="*:oilPhysicalLeg[*:deliveryPeriods/*:periodsSchedule/*:period='T']/*:deliveryQuantity[not(*:totalQuantity)]/*:physicalQuantity" mode="conv-info">
		<xsl:param name="product" />
		<xsl:element name="totalPhysicalQuantity" namespace="{$ns}">
			<xsl:copy-of select="@*"/>
			<xsl:apply-templates mode="additional" select="."/>
			<xsl:apply-templates mode="conv-info" >
				<xsl:with-param name="product" select="$product"/>
			</xsl:apply-templates>
		</xsl:element>
	</xsl:template>	

	<!-- coal overrides -->
	<xsl:template match="*:coalPhysicalLeg/*:deliveryPeriods" mode="conv-info"/>


	<xsl:template match="*:coalPhysicalLeg/*:deliveryConditions|*:coalPhysicalLeg/*:deliveryQuantity" mode="conv-info">
		<xsl:param name="product" />
		<xsl:variable name="tag" select="local-name(.)"/>
		<xsl:element name="{$tag}" namespace="{$ns}">
			<xsl:copy-of select="@*"/>
			<xsl:apply-templates mode="additional" select="."/>
			<xsl:apply-templates mode="conv-info" >
				<xsl:with-param name="product" select="$product"/>
			</xsl:apply-templates>
		</xsl:element>
	</xsl:template>	

	<xsl:template match="*:coalPhysicalLeg[*:deliveryPeriods/*:periodsSchedule/*:period='T']/*:deliveryQuantity[not(*:totalQuantity)]/*:physicalQuantity" mode="conv-info">
		<xsl:param name="product" />
		<xsl:element name="totalPhysicalQuantity" namespace="{$ns}">
			<xsl:element name="quantityUnit" namespace="{$ns}"><xsl:value-of select="*:quantityUnit"/></xsl:element>
			<xsl:element name="quantity" namespace="{$ns}"><xsl:value-of select="*:quantity"/></xsl:element>
		</xsl:element>
	</xsl:template>	

	<!-- bullion overrides -->

	<xsl:template match="*:bullionPhysicalLeg[not(*:totalQuantity)]/*:physicalQuantity" mode="conv-info">
		<xsl:param name="product" />
		<xsl:element name="totalPhysicalQuantity" namespace="{$ns}">
			<xsl:copy-of select="@*"/>
			<xsl:element name="quantityUnit" namespace="{$ns}"><xsl:value-of select="*:quantityUnit"/></xsl:element>
			<xsl:element name="quantity" namespace="{$ns}"><xsl:value-of select="*:quantity"/></xsl:element>
		</xsl:element>
	</xsl:template>	

	<!-- generic logic -->

	<xsl:template match="*" mode="convert-product" priority="-1">
		<xsl:apply-templates mode="validate" select="."/>
		<xsl:apply-templates mode="validate2" select="."/>
		<xsl:variable name="tag" select="local-name(.)"/>
		<xsl:variable name="prod" select="$product.info//*[@tag=$tag]"/>
		<xsl:choose>
			<xsl:when test="$prod">
				<xsl:variable name="p"> 
					<xsl:choose>
						<xsl:when test="$prod/@map">
							<xsl:value-of select="$prod/@map"/>
						</xsl:when>
						<xsl:otherwise>
							<xsl:value-of select="$tag"/>
						</xsl:otherwise>
					</xsl:choose>
				</xsl:variable>
				<xsl:element name="{$p}" namespace="{$ns}">
					<primaryAssetClass>
						<xsl:value-of select="$prod/@assetClass"/>
					</primaryAssetClass>
					<productType>
						<xsl:value-of select="$prod/@productType"/>
					</productType>
					<xsl:apply-templates mode="conv-info" >
						<xsl:with-param name="product" select="$p"/>
					</xsl:apply-templates>
				</xsl:element>
			</xsl:when>
			<xsl:otherwise>
				<xsl:element name="{$tag}" namespace="{$ns}">
					<primaryAssetClass>
						<xsl:apply-templates mode="asset-class" select="."/>
					</primaryAssetClass>
					<productType>
						<xsl:apply-templates mode="product-type" select="."/>
					</productType>
					<xsl:apply-templates mode="conv-info" >
						<xsl:with-param name="product" select="$tag"/>
					</xsl:apply-templates>
				</xsl:element>
			</xsl:otherwise>
		</xsl:choose>
	</xsl:template>	



	<xsl:template match="*" mode="additional" priority="-1"/>

	<xsl:template match="*:commodityOption/*:commoditySwap/*:gasPhysicalLeg/*:deliveryQuantity/*:physicalQuantity" mode="conv-info"/>

	<xsl:template match="*:commodityOption/*:commoditySwap/*:gasPhysicalLeg/*:deliveryPeriods" mode="additional" >
	       	<xsl:if test="not(*:supplyStartTime)">
			<xsl:element name="supplyStartTime" namespace="{$ns}">
				<xsl:element name="hourMinuteTime" namespace="{$ns}">00:00:00</xsl:element>
				<xsl:element name="location" namespace="{$ns}">Europe/Amsterdam</xsl:element>
			</xsl:element>
		</xsl:if>
	       	<xsl:if test="not(*:supplyEndTime)">
			<xsl:element name="supplyEndTime" namespace="{$ns}">
				<xsl:element name="hourMinuteTime" namespace="{$ns}">23:00:00</xsl:element>
				<xsl:element name="location" namespace="{$ns}">Europe/Amsterdam</xsl:element>
			</xsl:element>
		</xsl:if>
	</xsl:template>

	<xsl:template match="*:commodityOption/*:commoditySwap[not(*:productType) or not(*:primaryAssetClass)]" mode="additional" >
		<xsl:if test="not(*:primaryAssetClass)">
			<xsl:element name="primaryAssetClass" namespace="{$ns}">Commodities</xsl:element>
		</xsl:if>
	       	<xsl:if test="not(*:productType)">
			<xsl:element name="productType" namespace="{$ns}">CommoditySwap</xsl:element>
		</xsl:if>
	</xsl:template>

	<xsl:template match="*:bondOption/*:optionType" mode="conv-info" >
		<xsl:apply-templates select="." mode="generate-and-convert">
			<xsl:with-param name="product" select="'bondOption'"/>
		</xsl:apply-templates>
		<xsl:if test="not(../*:premium)">
			<premium>
				<paymentAmount>
					<currency>
						<xsl:value-of select="*:entitlementCurrency"/>
					</currency>
					<amount>0</amount>
				</paymentAmount>
			</premium>
		</xsl:if>
	</xsl:template>

	<xsl:template match="*" mode="product-type" priority="-1">
		<xsl:message terminate="yes"><xsl:value-of select="local-name(.)"/> not supported, stopping</xsl:message>
	</xsl:template>	

	<xsl:template match="*" mode="asset-class" priority="-1">
		<xsl:message terminate="yes"><xsl:value-of select="local-name(.)"/> not supported, stopping</xsl:message>
	</xsl:template>	


	<xsl:template match="*:creditDefaultSwap" mode="asset-class">Credit</xsl:template>	
	<xsl:template match="*:capFloor" mode="asset-class">InterestRates</xsl:template>

	<xsl:template match="*:creditDefaultSwap" mode="product-type" priority="0">CreditDefaultSwap</xsl:template>	
	<xsl:template match="*:creditDefaultSwap[.//*:indexReferenceInformation/*:tranche]" mode="product-type" priority="10">CreditDefaultIndexTranche</xsl:template>	
	<xsl:template match="*:creditDefaultSwap[.//*:indexReferenceInformation]" mode="product-type" priority="9">CreditDefaultIndex</xsl:template>	
	<xsl:template match="*:creditDefaultSwap[.//*:basketReferenceInformation]" mode="product-type" priority="9">
		<xsl:message terminate="yes">CDS on baskets not supported, stopping</xsl:message>
	</xsl:template>	
	<xsl:template match="*:capFloor[.//*:capRateSchedule and .//*:floorRateSchedule]" mode="product-type" priority="10">Collar</xsl:template>
	<xsl:template match="*:capFloor[.//*:capRateSchedule]" mode="product-type">Cap</xsl:template>
	<xsl:template match="*:capFloor[.//*:floorRateSchedule]" mode="product-type">Floor</xsl:template>

	<xsl:template match="*:swaption" mode="convert-product" priority="10">
		<swaption>
			<primaryAssetClass>InterestRates</primaryAssetClass>
			<productType>InterestRateSwaption</productType>
			<xsl:if test="not(*:premium)">
				<premium>
					<paymentAmount>
						<currency>
							<xsl:value-of select="*:notionalAmount/*:currency"/>
						</currency>
						<amount>0</amount>
					</paymentAmount>
				</premium>
				<xsl:apply-templates mode="ir.swaption.type" select="."/>
			</xsl:if>
			<xsl:apply-templates mode="conv-info" >
				<xsl:with-param name="product" select="'swaption'"/>
			</xsl:apply-templates>
		</swaption>
	</xsl:template>	

	<xsl:variable name="validation.rules.tf">
		<rule product="creditDefaultSwap">*:generalTerms/*:effectiveDate/*:unadjustedDate</rule>
	</xsl:variable>
	<xsl:variable name="validation.rules" select="common:node-set($validation.rules.tf)/*"/>

	<xsl:template match="*" mode="validate" >
		<xsl:param name="product" select="local-name(.)"/>
		<xsl:variable name="this" select="."/>
		<xsl:variable name="rules" select="$validation.rules[@product=$product]"/>
		<xsl:for-each select="$rules">
			<xsl:variable name="rule" select="concat('./',.)"/>
			<xsl:for-each select="$this">
				<xsl:variable name="result" select="saxon:evaluate($rule)"/>
				<xsl:if test="not(boolean($result))">
					<xsl:message terminate="yes">For rule = <xsl:value-of select="$rule"/>, result is <xsl:value-of select="$result"/></xsl:message>
				</xsl:if>
			</xsl:for-each>
		</xsl:for-each>
	</xsl:template>	

	<xsl:template match="*" mode="validate2" />

	<xsl:template match="*:commoditySwap[*:gasPhysicalLeg]" mode="validate2" >
		<xsl:if test="not(.//*:supplyStartTime)">
			<xsl:message terminate="yes">Physical Gas Swap Missing supply start time, skipped</xsl:message>
		</xsl:if>
	</xsl:template>	

	<xsl:template match="*:commoditySwap[*:electricityPhysicalLeg]" mode="validate2" >
		<xsl:if test="not(.//*:deliveryConditions/*:deliveryType)">
			<xsl:message terminate="yes">Physical Electricity Swap Missing delivery type, skipped</xsl:message>
		</xsl:if>
	</xsl:template>	

	<xsl:template match="*:productType|*:assetClass" mode="conv-info" priority="5"/>

	<xsl:template match="*:dividendValuationDates/*:adjustableDates|*:interestLegPaymentDates/*:adjustableDates" mode="conv-info" priority="5">
		<xsl:message terminate="yes">Contains unsupported features, skipped</xsl:message>
	</xsl:template>


	<xsl:template match="comment()"/>

</xsl:stylesheet>
