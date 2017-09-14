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


	<xsl:variable name="reportingPartyRef" select="//reportingPartyReference/@href"/>
	<xsl:variable name="counterPartyRef" select="//counterPartyReference/@href"/>


	<xsl:template match="node() | @*" priority="-1">
		<xsl:copy>
			<xsl:apply-templates select="@*|node()"/>
		</xsl:copy>
	</xsl:template>	

	<!-- prepend newline on initial comment -->
	<xsl:template match="comment()[contains(.,'Copyright')]" >
		<xsl:text>
</xsl:text>
		<xsl:copy-of select ="."/>
	</xsl:template>	

	<!-- convert party references to party IDs and names -->
	<!--
	<xsl:template match="*[contains(local-name(.),'Reference')]" >
		<xsl:variable name="oldtag" select="local-name(.)"/>
		<xsl:variable name="role" select="substring-before($oldtag,'Reference')"/>
		<xsl:variable name="newtag" select="concat($role,'Id')"/>
		<xsl:variable name="href" select="@href"/>
		<xsl:variable name="targ" select="//party[@id=$href]"/>
		<xsl:element name="{$newtag}">
			<xsl:copy-of select="$targ/partyId[1]/@*"/>
			<xsl:value-of select="$targ/partyId[1]"/>
		</xsl:element>
		/* party names if relevant */
		<xsl:if test="$role = 'reportingParty' or $role = 'counterParty' or $role = 'beneficiary'">
			<xsl:variable name="nametag" select="concat($role, 'Name')"/>
			<xsl:element name="{$nametag}">
				<xsl:value-of select="$targ/partyName"/>
			</xsl:element>
		</xsl:if>
		<xsl:if test="$role = 'reportingParty'">
			<xsl:variable name="emailtag" select="concat($role, 'Email')"/>
			<xsl:element name="{$emailtag}">
				<xsl:value-of select="$targ/contactInfo/email[1]"/>
			</xsl:element>
		</xsl:if>
	</xsl:template>	

	<xsl:template match="branchReference"  priority="10">
		<xsl:variable name="href" select="@href"/>
		<xsl:variable name="targ" select="//businessUnit[@id=$href]"/>
		<branchId>
			<xsl:value-of select="$targ/name"/>
		</branchId>
	</xsl:template>	
	/* remove the party blocks */
	<xsl:template match="/regulatorReport/party" />
-->

	<!-- skip if already converted -->
	<xsl:template match="productInformation[primaryAssetClass]" priority="100">
		<xsl:copy-of select="."/>
	</xsl:template>	

	<!-- convert full product to flattened version -->
	<xsl:template match="productInformation" priority="10">
		<xsl:copy>
			<xsl:apply-templates mode="copy-product-classification" select="*[1]/*"/>
			<xsl:copy-of select="nonStandardTerms"/>
			<xsl:apply-templates mode="get-effective-date" select="*[1]"/>
			<xsl:apply-templates mode="get-termination-date" select="*[1]"/>
			<xsl:apply-templates mode="get-notionals" select="*[1]"/>
			<xsl:apply-templates mode="get-reporting-party-side" select="*[1]"/>
			<xsl:apply-templates mode="get-underlying-asset" select="*[1]"/>
			<xsl:copy-of select=".//settlementCurrency"/>
			<xsl:apply-templates mode="process-option-data" select="*[1]"/>
			<xsl:apply-templates mode="get-product-details" select="*[1]"/>
		</xsl:copy>
	</xsl:template>



	<!-- product classification -->
	<xsl:template mode="copy-product-classification" match="*" priority="-1" />

	<xsl:template mode="copy-product-classification" match="primaryAssetClass|secondaryAssetClass|productType|productId"  >
		<xsl:copy-of select="."/>
	</xsl:template>

	<!-- effective date -->
	<xsl:template mode="get-effective-date" match="*">
		<xsl:variable name="effDates">
			<xsl:for-each select=".//effectiveDate//unadjustedDate">
				<xsl:sort select="." order="ascending"/>
				<xsl:copy-of select="."/>
			</xsl:for-each>
		</xsl:variable>
		<effectiveDate>
			<xsl:choose>
				<xsl:when test="count($effDates/*) &gt; 0">					<!-- when there are effective dates specified -->
					<xsl:value-of select="$effDates/unadjustedDate[1]"/>			<!-- get the earliest -->
				</xsl:when>
				<xsl:otherwise>
					<xsl:value-of select="//tradeDate"/>	<!-- default with trade date -->
				</xsl:otherwise>
			</xsl:choose>
		</effectiveDate>
	</xsl:template>

	<xsl:template mode="get-effective-date" match="fra">
		<effectiveDate>
			<xsl:value-of select="adjustedEffectiveDate"/>
		</effectiveDate>
	</xsl:template>

	<!-- termination date -->
	<xsl:template mode="get-termination-date" match="*">
		<xsl:variable name="termDates">
			<xsl:for-each select=".//terminationDate//unadjustedDate|.//scheduledTerminationDate/unadjustedDate">
				<xsl:sort select="." order="descending"/>
				<xsl:copy-of select="."/>
			</xsl:for-each>
		</xsl:variable>
		<terminationDate>
			<xsl:choose>
				<xsl:when test="$termDates">					<!-- when there are termination dates specified -->
					<xsl:value-of select="$termDates/unadjustedDate[1]"/>			<!-- get the latest -->
				</xsl:when>
				<xsl:otherwise>
					<xsl:value-of select=".//expirationDate/unadjustedDate"/>	<!-- default with expiration date -->
				</xsl:otherwise>
			</xsl:choose>
		</terminationDate>
	</xsl:template>

	<xsl:template mode="get-termination-date" match="fra">
		<terminationDate>
			<xsl:value-of select="adjustedTerminationDate"/>
		</terminationDate>
	</xsl:template>

	<xsl:template mode="get-termination-date" match="fxSingleLeg|fxOption">
		<terminationDate>
			<xsl:value-of select="(.//valueDate)[1]"/>
		</terminationDate>
	</xsl:template>

	<xsl:template mode="get-termination-date" match="equityOptionTransactionSupplement|varianceSwap|varianceOptionTransactionSupplement">
		<terminationDate>
			<xsl:value-of select="(.//expirationDate//unadjustedDate)[1]"/>
		</terminationDate>
	</xsl:template>

	<!-- notional extraction -->

	<xsl:template mode="get-notionals" match="*">
		<xsl:variable name="notls">
			<xsl:apply-templates select="*" mode="get-notls"/>
		</xsl:variable>
		<xsl:variable name="notl1" select="$notls/*[1]"/>
		<xsl:variable name="notl2" select="$notls/*[2]"/>

		<xsl:if test="$notl1">
			<notional1Amount><xsl:value-of select="$notl1/(amount|initialValue)"/></notional1Amount>
			<notional1Currency><xsl:value-of select="$notl1/currency"/></notional1Currency>
		</xsl:if>
		<xsl:if test="$notl2">
			<notional2Amount><xsl:value-of select="$notl2/(amount|initialValue)"/></notional2Amount>
			<notional2Currency><xsl:value-of select="$notl2/currency"/></notional2Currency>
		</xsl:if>
	</xsl:template>

	<xsl:template mode="get-notls" match="*" priority="-1"/>

	<xsl:template mode="get-notls" match="swapStream">
		<xsl:copy-of select=".//notionalStepSchedule"/>
	</xsl:template>
		
	<xsl:template mode="get-notls" match="notional">
		<xsl:copy-of select="."/>
	</xsl:template>
		
	<!-- CDS -->
	<xsl:template mode="get-notls" match="protectionTerms">
		<xsl:copy-of select=".//calculationAmount"/>
	</xsl:template>
		
	<!-- FX products -->
	<xsl:template mode="get-notls" match="exchangedCurrency1|exchangedCurrency2">
		<xsl:copy-of select="paymentAmount"/>
	</xsl:template>
		
	<xsl:template mode="get-notls" match="putCurrencyAmount|callCurrencyAmount">
		<xsl:copy-of select="."/>
	</xsl:template>
		
	<!-- Equity products -->
	<xsl:template mode="get-notls" match="numberOfOptions">
		<notional>
			<amount>
				<xsl:value-of select=". * ../strike/strikePrice"/>  <!-- or should it be spot price? -->
			</amount>o	Provides a simple way for low-tech firms to submit reporting data using FpML, if TRs support it.
			<currency>
				<xsl:value-of select="../equityPremium/paymentAmount/currency"/>  <!-- or should it be spot price? -->
			</currency>
		</notional>
	</xsl:template>
		
	<xsl:template mode="get-notls" match="returnLeg">
		<xsl:copy-of select="notional/notionalAmount"/>
	</xsl:template>
		
	<xsl:template mode="get-notls" match="varianceLeg">
		<xsl:copy-of select=".//varianceAmount"/>
	</xsl:template>
		
	<!-- reporting party side -->
	<xsl:template mode="get-reporting-party-side" match="swap">
		<!--
		<xsl:variable name="reportingPartyPaysStream" select="swapStream[payerPartyReference/@href = $reportingPartyRef]"/>
		<reportingPartySide>
			<xsl:apply-templates mode="stream-type" select="$reportingPartyPaysStream"/>
		</reportingPartySide>
		-->
	</xsl:template>
		
	<xsl:template mode="get-reporting-party-side" match="*"/>

	<!-- underlying asset -->
	<xsl:template mode="get-underlying-asset" match="*"/>

	<xsl:template mode="get-underlying-asset" match="swap|fra">
		<underlyingAsset>
			<xsl:copy-of select=".//floatingRateIndex[1]"/>
			<xsl:variable name="tenor" select=".//indexTenor[1]"/>
			<xsl:if test="$tenor">
				<indexTenor><xsl:value-of select="$tenor"/></indexTenor>
			</xsl:if>
		</underlyingAsset>
	</xsl:template>

	<!-- Option info -->
	<xsl:template mode="process-option-data" match="*" priority="-1"/>

	<xsl:template mode="process-option-data" match="*[contains(local-name(.),'Option')]">
		<optionDetails>
			<xsl:copy-of select=".//underlyer"/>
			<xsl:apply-templates mode="premium" select=".//premium"/>
			<xsl:copy-of select=".//optionType"/>

			<exerciseStyle>
				<xsl:apply-templates mode="exerciseStyle" select="."/>
			</exerciseStyle>

			<expirationDate>
				<xsl:apply-templates mode="get-expiration-date" select="."/>
			</expirationDate>
			<xsl:apply-templates mode="commencement-date" select="."/>

			<xsl:apply-templates mode="strike" select="."/>
		</optionDetails>
	</xsl:template>

	<xsl:template mode="strike" match="*" priority="-1"/>

	<xsl:template mode="strike" match="*[.//strike]">
		<xsl:copy-of select=".//strike/rate"/>
		<xsl:copy-of select=".//strike/strikePrice"/>
	</xsl:template>


	<xsl:template mode="premium" match="premium">
		<xsl:copy>
			<xsl:copy-of select=".//paymentAmount"/>
			<paymentDate>
				<xsl:value-of select=".//paymentDate//unadjustedDate"/>
			</paymentDate>
		</xsl:copy>
	</xsl:template>

	<xsl:template mode="exerciseStyle" match="*">Undetermined</xsl:template>
	<xsl:template mode="exerciseStyle" match="*[.//*[contains(local-name(.), 'uropean')]]">European</xsl:template>
	<xsl:template mode="exerciseStyle" match="*[.//*[contains(local-name(.), 'merican')]]">American</xsl:template>
	<xsl:template mode="exerciseStyle" match="*[.//*[contains(local-name(.), 'ermuda')]]">Bermudan</xsl:template>

	<xsl:template mode="get-expiration-date" match="*" priority="-1">
		<xsl:value-of select=".//expirationDate//unadjustedDate"/>
	</xsl:template>
	
	<xsl:template mode="get-expiration-date" match="*[.//expiryDate]">
		<xsl:value-of select=".//expiryDate"/>
	</xsl:template>
	
	<xsl:template mode="commencement-date" match="*"/>
	<xsl:template mode="commencement-date" match="*[.//commencementDate]">
		<commencementDate>
			<xsl:value-of select=".//commencementDate//unadjustedDate"/>
		</commencementDate>
	</xsl:template>

	<!-- Stream info -->

	<xsl:template mode="process-streams" match="*[contains(local-name(.),'Option')]" priority="10"/>	<!-- skip options -->

	<xsl:template mode="process-streams" match="*">

		<reportingPartyPaysStream>
			<xsl:apply-templates mode="get-stream-info" select="*">
				<xsl:with-param name="payerPartyRef" select="$reportingPartyRef"/>
			</xsl:apply-templates>
		</reportingPartyPaysStream>
		<counterPartyPaysStream>
			<xsl:apply-templates mode="get-stream-info" select="*">
				<xsl:with-param name="payerPartyRef" select="$counterPartyRef"/>
			</xsl:apply-templates>
		</counterPartyPaysStream>
	</xsl:template>
	<xsl:template mode="get-stream-info" match="*" priority="-1"/>

	<xsl:template mode="get-stream-info" match="swapStream|fixedLeg|floatingLeg|returnLeg|interestLeg|exchangedCurrency1|exchangedCurrency2">
		<xsl:param name="payerPartyRef"/>
		<xsl:variable name="stream">
			<xsl:apply-templates mode="get-payer-stream" select=".">
				<xsl:with-param name="payerPartyRef" select="$payerPartyRef"/>
			</xsl:apply-templates>
		</xsl:variable>

		<xsl:if test="count($stream/*) &gt; 0">
			<streamType>
				<xsl:apply-templates mode="get-stream-type" select="$stream"/>
			</streamType>

			<!-- underlying asset -->
			<xsl:apply-templates mode="get-stream-underlyer" select="$stream"/>

			<!-- day count -->
			<xsl:variable name="dcf" select="$stream//dayCountFraction"/>
			<xsl:if test="$dcf">
				<dayCountFraction><xsl:value-of select="$dcf"/></dayCountFraction>
			</xsl:if>

			<xsl:copy-of select=".//paymentFrequency"/>
			<xsl:apply-templates select=".//interestLegPaymentDates" mode="payment-frequency"/>
			<xsl:copy-of select=".//calculationPeriodFrequency"/>
			<xsl:copy-of select=".//calculationPeriodSchedule"/>
			<xsl:copy-of select=".//resetFrequency"/>
		</xsl:if>
	</xsl:template>

	<xsl:template mode="get-stream-info" match="generalTerms">
		<xsl:param name="payerPartyRef"/>
		<xsl:variable name="buyer" select="buyerPartyReference/@href"/>
		<xsl:message> checking general terms, buyer=<xsl:value-of select="$buyer"/>, payer = <xsl:value-of select="$payerPartyRef"/> </xsl:message>

		<xsl:if test="$buyer = $payerPartyRef">
			<streamType>Float</streamType>

			<!-- underlying asset -->
			<underlyer>
				<xsl:copy-of select=".//referenceEntity"/>
				<xsl:copy-of select=".//referenceObligation"/>
				<xsl:copy-of select=".//indexReferenceEntity"/>
			</underlyer>
		</xsl:if>
	</xsl:template>

	<xsl:template mode="get-stream-info" match="feeLeg">
		<xsl:param name="payerPartyRef"/>
		<xsl:variable name="seller" select="../generalTerms/sellerPartyReference/@href"/>
		<xsl:message> checking fee leg, seller=<xsl:value-of select="$seller"/>, payer = <xsl:value-of select="$payerPartyRef"/> </xsl:message>

		<xsl:if test="$seller = $payerPartyRef">
			<streamType>Fixed</streamType>
			<xsl:copy-of select=".//fixedRate"/>

			<xsl:copy-of select=".//paymentFrequency"/>
		</xsl:if>
	</xsl:template>

	<xsl:template mode="payment-frequency" match="*" priority="-1">
		<paymentFrequency>
			<xsl:value-of select=".//periodMultiplier"/>
			<xsl:value-of select=".//period"/>
		</paymentFrequency>
	</xsl:template>


	<xsl:template mode="get-stream-type" match="*" priority="-1"/>

	<xsl:template mode="get-payer-stream" match="*" priority="-1"/>


	<xsl:template mode="get-payer-stream" match="*[.//payerPartyReference]">
		<xsl:param name="payerPartyRef"/>
		<!--
		<xsl:message> get payer stream for <xsl:value-of select="$payerPartyRef"/>, stream payer is <xsl:value-of select=".//payerPartyReference/@href"/></xsl:message>
		-->
		<xsl:if test=".//payerPartyReference/@href = $payerPartyRef">
			<xsl:copy-of select="."/>
		</xsl:if>
	</xsl:template>

	<xsl:template mode="get-payer-stream" match="feeLeg">
		<xsl:param name="payerPartyRef"/>
		<xsl:variable name="buyer" select="../generalTerms/byerPartyRefence/@href" />

		<xsl:if test="$payerPartyRef = $buyer">
			<xsl:copy-of select="."/>
		</xsl:if>
	</xsl:template>

	<xsl:template mode="get-payer-stream" match="protectionTerms">
		<xsl:param name="payerPartyRef"/>
		<xsl:variable name="seller" select="../generalTerms/sellerPartyRefence/@href" />

		<xsl:if test="$payerPartyRef = $seller">
			<xsl:copy-of select="."/>
		</xsl:if>
	</xsl:template>

	<!-- stream type (fixed or floating) -->
	<xsl:template mode="get-stream-type" match="*[.//fixedRate|..//fixedRateSchedule]">Fixed</xsl:template>
	<xsl:template mode="get-stream-type" match="fixedLeg">Fixed</xsl:template>
	<xsl:template mode="get-stream-type" match="interestLeg">Funding</xsl:template>

	<xsl:template mode="get-stream-type" match="*[.//floatingRateIndex]">Floating</xsl:template>
	<xsl:template mode="get-stream-type" match="floatingLeg">Floating</xsl:template>
	<xsl:template mode="get-stream-type" match="returnLeg">Return</xsl:template>
	<xsl:template mode="get-stream-type" match="exchangedCurrency1|exchangedCurrency2">Currency</xsl:template>

	<!-- stream underlyer -->

	<xsl:template mode="get-stream-underlyer" match="*" priority="-1"/>

	<xsl:template mode="get-stream-underlyer" match="*[.//fixedRate]" >
		<xsl:copy-of select=".//fixedRate"/>
	</xsl:template>

	<xsl:template mode="get-stream-underlyer" match="*[.//fixedRateSchedule]" >
		<fixedRate>
			<xsl:value-of select=".//fixedRateSchedule[1]//initialValue"/>
		</fixedRate>
	</xsl:template>

	<xsl:template mode="get-stream-underlyer" match="*[.//fixedPrice]" >
		<xsl:copy-of select=".//fixedPrice"/>
	</xsl:template>

	<xsl:template mode="get-stream-underlyer" match="*[.//floatingRateIndex]" >
		<xsl:copy-of select=".//floatingRateIndex|.//indexTenor"/>
	</xsl:template>

	<xsl:template mode="get-stream-underlyer" match="*[.//underlyer]" >
		<xsl:copy-of select=".//underlyer"/>
	</xsl:template>

	<xsl:template mode="get-stream-underlyer" match="exchangedCurrency1|exchangedCurrency2" >
		<underlyer>
			<xsl:copy-of select=".//currency"/>
		</underlyer>
	</xsl:template>

	<xsl:template mode="get-stream-underlyer" match="*[.//commodity]" >
		<underlyer>
			<xsl:copy-of select=".//commodity"/>
		</underlyer>
	</xsl:template>


	<!-- specialized stream processing logic -->
	<xsl:template mode="process-streams" match="fra">
		<xsl:variable name="fixed" select="$reportingPartyRef = sellerPartyReference/@href"/>

		<reportingPartyPaysStream>
			<xsl:apply-templates mode="get-fra-info" select=".">
				<xsl:with-param name="fixed" select="$fixed"/>
			</xsl:apply-templates>
		</reportingPartyPaysStream>
		<counterPartyPaysStream>
			<xsl:apply-templates mode="get-fra-info" select=".">
				<xsl:with-param name="fixed" select="not($fixed)"/>
			</xsl:apply-templates>
		</counterPartyPaysStream>
	</xsl:template>

	<xsl:template mode="get-fra-info" match="fra">
		<xsl:param name="fixed"/>
		<xsl:choose>
			<xsl:when test="$fixed">
				<streamType>Fixed</streamType>
				<xsl:copy-of select="fixedRate"/>
			</xsl:when>
			<xsl:otherwise>
				<streamType>Floating</streamType>
				<xsl:copy-of select="floatingRateIndex|indexTenor"/>
			</xsl:otherwise>
		</xsl:choose>
		<xsl:copy-of select="dayCountFraction"/>
	</xsl:template>


	<xsl:template mode="process-streams" match="varianceSwap">
		<xsl:variable name="payer" select="$reportingPartyRef = payerPartyReference/@href"/>

		<reportingPartyPaysStream>
			<xsl:apply-templates mode="get-vs-info" select="varianceLeg">
				<xsl:with-param name="payer" select="$payer"/>
			</xsl:apply-templates>
		</reportingPartyPaysStream>
		<counterPartyPaysStream>
			<xsl:apply-templates mode="get-vs-info" select="varianceLeg">
				<xsl:with-param name="payer" select="not($payer)"/>
			</xsl:apply-templates>
		</counterPartyPaysStream>
	</xsl:template>

	<xsl:template mode="get-vs-info" match="varianceLeg">
		<xsl:param name="payer"/>
		<xsl:choose>
			<xsl:when test="$payer">
				<streamType>Floating</streamType>
				<xsl:copy-of select=".//underlyer"/>
			</xsl:when>
			<xsl:otherwise>
				<streamType>Fixed</streamType>
				<fixedRate>
					<xsl:value-of select=".//varianceStrikePrice"/>
				</fixedRate>
			</xsl:otherwise>
		</xsl:choose>
		<xsl:copy-of select="dayCountFraction"/>
	</xsl:template>

	<!-- product details -->
	<xsl:template mode="get-product-details" match="*">
		<xsl:apply-templates mode="asset-class-specific" select="."/>
	</xsl:template>


	<xsl:template match="*" mode="asset-class-specific" priority="-1" />

	<!-- rates specific -->

	<xsl:template match="swap" mode="asset-class-specific" >
		<interestRateDetails>
			<xsl:variable name="reportingPartyPaysStream" select="swapStream[payerPartyReference/@href = $reportingPartyRef]"/>
			<reportingPartyPaysType>
				<xsl:apply-templates mode="stream-type" select="$reportingPartyPaysStream"/>
			</reportingPartyPaysType>
			<xsl:variable name="counterPartyRef" select="//counterPartyReference/@href"/>
			<xsl:variable name="counterPartyPaysStream" select="swapStream[payerPartyReference/@href = $counterPartyRef]"/>
			<counterPartyPaysType>
				<xsl:apply-templates mode="stream-type" select="$counterPartyPaysStream"/>
			</counterPartyPaysType>

			<xsl:variable name="floatingStream" select="swapStream[.//floatingRateCalculation][1]"/>
			<xsl:variable name="floatingStream2" select="swapStream[.//floatingRateCalculation][2]"/>
			<xsl:if test="$floatingStream">
				<floatingPaymentFrequency>
					<xsl:value-of select="$floatingStream//paymentFrequency"/>
				</floatingPaymentFrequency>
				<floatingCalculationFrequency>
					<xsl:variable name="freq">
						<xsl:value-of select="$floatingStream//calculationPeriodFrequency/(periodMultiplier|period)"/>
					</xsl:variable>
					<xsl:value-of select="translate($freq, ' ', '')"/>
				</floatingCalculationFrequency>
				<floatingResetFrequency>
					<xsl:value-of select="$floatingStream//resetFrequency"/>
				</floatingResetFrequency>
				<floatingDayCountFraction>
					<xsl:value-of select="$floatingStream//dayCountFraction"/>
				</floatingDayCountFraction>
				<xsl:if test="floatingStream//spreadSchedule/initialValue">
					<floatingRateSpread>
							<xsl:value-of select="$floatingStream//spreadSchedule/initialValue"/>
					</floatingRateSpread>
				</xsl:if>

				<xsl:if test="floatingStream2">
					<floatingRateSpread>
						<xsl:value-of select="$floatingStream2//spreadSchedule/initialValue"/>
					</floatingRateSpread>
				</xsl:if>
			</xsl:if>

			<xsl:variable name="fixedStream" select="swapStream[.//fixedRateSchedule][1]"/>
			<xsl:variable name="fixedStream2" select="swapStream[.//fixedRateSchedule][2]"/>
			<xsl:if test="$fixedStream">
				<fixedRate>
					<xsl:value-of select="$fixedStream//fixedRateSchedule[1]/initialValue"/>
				</fixedRate>
				<xsl:if test="$fixedStream2">
					<fixedRate2>
						<xsl:value-of select="$fixedStream2//fixedRateSchedule[1]/initialValue"/>
					</fixedRate2>
				</xsl:if>
				<fixedPaymentFrequency>
					<xsl:value-of select="$fixedStream//paymentFrequency"/>
				</fixedPaymentFrequency>
				<fixedCalculationFrequency>
					<xsl:variable name="freq">
						<xsl:value-of select="$floatingStream//calculationPeriodFrequency/(periodMultiplier|period)"/>
					</xsl:variable>
					<xsl:value-of select="translate($freq, ' ', '')"/>
				</fixedCalculationFrequency>
				<fixedDayCountFraction>
					<xsl:value-of select="$fixedStream//dayCountFraction"/>
				</fixedDayCountFraction>
			</xsl:if>
			<xsl:variable name="prinex1" select="swapStream[1]/principalExchanges/finalExchange or swapStream[1]/principalExchanges/initialExchange"/>
			<xsl:variable name="prinex2" select="swapStream[2]/principalExchanges/finalExchange or swapStream[2]/principalExchanges/initialExchange"/>
			<xsl:if test="$prinex1">
				<principalExchangeAmount1>
					<xsl:value-of select="swapStream[1]/calculationPeriodAmount/calculation/notionalSchedule/notionalStepSchedule/initialValue"/>
				</principalExchangeAmount1>
				<principalExchangeCurrency1>
					<xsl:value-of select="swapStream[1]/calculationPeriodAmount/calculation/notionalSchedule/notionalStepSchedule/currency"/>
				</principalExchangeCurrency1>
			</xsl:if>
			<xsl:if test="$prinex2">
				<principalExchangeAmount2>
					<xsl:value-of select="swapStream[2]/calculationPeriodAmount/calculation/notionalSchedule/notionalStepSchedule/initialValue"/>
				</principalExchangeAmount2>
				<principalExchangeCurrency2>
					<xsl:value-of select="swapStream[2]/calculationPeriodAmount/calculation/notionalSchedule/notionalStepSchedule/currency"/>
				</principalExchangeCurrency2>
			</xsl:if>

		</interestRateDetails>
	</xsl:template>

	<xsl:template match="fra" mode="asset-class-specific" >
		<interestRateDetails>
			<xsl:choose>
				<xsl:when test="$reportingPartyRef = buyerPartyReference/@href">
					<reportingPartyPaysType>Fixed</reportingPartyPaysType>
					<counterPartyPaysType>Floating</counterPartyPaysType>
				</xsl:when>
				<xsl:otherwise>
					<reportingPartyPaysType>Floating</reportingPartyPaysType>
					<counterPartyPaysType>Fixed</counterPartyPaysType>
				</xsl:otherwise>
			</xsl:choose>
			<floatingPaymentFrequency>1T</floatingPaymentFrequency>
			<floatingCalculationFrequency>1T</floatingCalculationFrequency>
			<floatingResetFrequency>1T</floatingResetFrequency>
			<floatingDayCountFraction><xsl:value-of select="dayCountFraction"/></floatingDayCountFraction>
			<xsl:copy-of select="fixedRate"/>
			<fixedPaymentFrequency>1T</fixedPaymentFrequency>
			<fixedCalculationFrequency>1T</fixedCalculationFrequency>
			<fixedDayCountFraction><xsl:value-of select="dayCountFraction"/></fixedDayCountFraction>

		</interestRateDetails>
	</xsl:template>

	<xsl:template match="creditDefaultSwap" mode="asset-class-specific" >
		<creditDetails>
			<xsl:apply-templates mode="copy-reference" select="generalTerms/buyerPartyReference">
				<xsl:with-param name="tag" select="'protectionBuyerReference'" />
			</xsl:apply-templates>
			<xsl:apply-templates mode="copy-reference" select="generalTerms/sellerPartyReference">
				<xsl:with-param name="tag" select="'protectionSellerReference'" />
			</xsl:apply-templates>
			<!--
			<xsl:apply-templates mode="dereference-party" select="generalTerms/buyerPartyReference">
				<xsl:with-param name="tag" select="'protectionBuyer'" />
			</xsl:apply-templates>
			<xsl:apply-templates mode="dereference-party" select="generalTerms/sellerPartyReference">
				<xsl:with-param name="tag" select="'protectionSeller'" />
			</xsl:apply-templates>
			-->
			<xsl:copy-of select="feeLeg/periodicPayment/fixedAmountCalculation/fixedRate"/>
			<xsl:apply-templates select="feeLeg/periodicPayment/paymentFrequency" mode="payment-frequency"/>
		</creditDetails>
	</xsl:template>

	<xsl:template mode="copy-reference" match="*">
		<xsl:param name="tag" select="local-name(.)"/>
		<xsl:variable name="href" select="@href"/>
		<xsl:element name="{$tag}">
			<xsl:attribute name="href" select="$href"/>
		</xsl:element>
	</xsl:template>	

	<xsl:template mode="dereference-party" match="*">
		<xsl:param name="tag"/>
		<xsl:variable name="href" select="@href"/>
		<xsl:variable name="targ" select="//party[@id=$href]"/>
		<xsl:element name="{concat($tag, 'Id')}">
			<xsl:copy-of select="$targ/partyId/@*"/>
			<xsl:value-of select="$targ/partyId"/>
		</xsl:element>
		<xsl:element name="{concat($tag, 'Name')}">
			<xsl:value-of select="$targ/partyName"/>
		</xsl:element>
	</xsl:template>	


	<xsl:template match="*[.//fixedRateSchedule]" mode="stream-type" >Fixed</xsl:template>
	<xsl:template match="*[.//floatingRateCalculation]" mode="stream-type" >Floating</xsl:template>
	<xsl:template match="*[.//inflationRateCalculation]" mode="stream-type" >Floating</xsl:template>
	<xsl:template match="*[.//knownAmountSchedule]" mode="stream-type" >Fixed</xsl:template>
	<xsl:template match="*" mode="stream-type" >Unknown</xsl:template>



	<xsl:template match="fxSingleLeg" mode="asset-class-specific" >
		<fxDetails>
			<xsl:copy-of select="valueDate"/>
			<xsl:copy-of select="exchangeRate"/>
		</fxDetails>
	</xsl:template>

	<xsl:template match="fxOption" mode="asset-class-specific" >
		<fxDetails>
			<xsl:copy-of select=".//valueDate"/>
			<exchangeRate>
				<quotedCurrencyPair>
					<currency1><xsl:value-of select="putCurrencyAmount/currency"/></currency1>
					<currency2><xsl:value-of select="callCurrencyAmount/currency"/></currency2>
					<quoteBasis>Currency2PerCurrency1</quoteBasis>
				</quotedCurrencyPair>
				<xsl:copy-of select="strike/rate"/>
			</exchangeRate>
		</fxDetails>
	</xsl:template>


	<xsl:template match="commoditySwap" mode="asset-class-specific" >
		<commodityDetails>
			<xsl:copy-of select=".//commodity"/>
			<xsl:if test="not(.//commodity)">
				<xsl:apply-templates mode="get-commodity" select="."/>
			</xsl:if>

			<xsl:copy-of select=".//deliveryPoint"/>
			<xsl:apply-templates mode="copy-field" select=".//pipeline/pipelineName">
				<xsl:with-param name="tag" select="'deliveryPoint'"/>
				<xsl:with-param name="scheme" select="'deliveryPointScheme'"/>
			</xsl:apply-templates>
			<xsl:apply-templates mode="copy-field" select=".//pipeline/withdrawalPoint">
				<xsl:with-param name="tag" select="'interconnectionPoint'"/>
				<xsl:with-param name="scheme" select="'interconnectionPointScheme'"/>
			</xsl:apply-templates>

			<xsl:apply-templates select=".//deliveryType" mode="delivery-type"/>

			<xsl:apply-templates mode="copy-field" select=".//startTime/time/hourMinuteType">
				<xsl:with-param name="tag" select="'startTime'"/>
			</xsl:apply-templates>
			<xsl:apply-templates mode="copy-field" select=".//endTime/time/hourMinuteType">
				<xsl:with-param name="tag" select="'endTime'"/>
			</xsl:apply-templates>
			<xsl:apply-templates mode="copy-structure" select="(.//notionalQuantity|.//deliveryQuantity/physicalQuantity)[1]">
				<xsl:with-param name="tag" select="'quantity'"/>
				<xsl:with-param name="skiprefs" select="1"/>
			</xsl:apply-templates>
			<!--
			<xsl:copy-of select="(.//totalNotionalQuantity)[1]"/>
			-->
			<xsl:copy-of select=".//type"/>
			<xsl:copy-of select=".//grade"/>
		</commodityDetails>
	</xsl:template>	

	<xsl:template match="*" mode="delivery-type" priority="-1" />

	<xsl:template match="deliveryType[firm]" mode="delivery-type" >
		<deliveryType>Firm</deliveryType>
	</xsl:template>	

	<xsl:template match="deliveryType[interruptible]" mode="delivery-type" >
		<deliveryType>Interruptible</deliveryType>
	</xsl:template>	

	<xsl:template match="*" mode="get-commodity" priority="-1" />

	<xsl:template match="*[.//gas]" mode="get-commodity">
		<commodity>
			<instrumentId instrumentIdScheme="http://www.fpml.org/commodity-type">
				<xsl:value-of select=".//gas/type"/>
			</instrumentId>
		</commodity>
	</xsl:template>	

	<xsl:template match="*[.//electricity]" mode="get-commodity">
		<commodity>
			<instrumentId instrumentIdScheme="http://www.fpml.org/commodity-type">
				<xsl:value-of select=".//electricity/type"/>
			</instrumentId>
		</commodity>
	</xsl:template>	

	<xsl:template match="*[.//oil]" mode="get-commodity">
		<commodity>
			<instrumentId instrumentIdScheme="http://www.fpml.org/commodity-type">
				<xsl:value-of select=".//oil/type"/>
			</instrumentId>
		</commodity>
	</xsl:template>	


	<xsl:template mode="copy-structure" match="*">
		<xsl:param name="tag"/>
		<xsl:param name="skiprefs" select="0"/>
		<xsl:element name="{$tag}">
			<xsl:copy-of select="@*"/>
			<xsl:choose>
				<xsl:when test="$skiprefs">
					<xsl:copy-of select="*[not(@href)]"/>
				</xsl:when>
				<xsl:otherwise>
					<xsl:copy-of select="*"/>
				</xsl:otherwise>
			</xsl:choose>
		</xsl:element>
	</xsl:template>	

	<xsl:template mode="copy-field" match="*">
		<xsl:param name="tag"/>
		<xsl:param name="scheme" select="''"/>
		<xsl:element name="{$tag}">
			<xsl:choose>
				<xsl:when test="$scheme = ''">
					<xsl:copy-of select="@*"/>
				</xsl:when>
				<xsl:otherwise>
					<xsl:copy-of select="@*[not(contains(local-name(.), 'Scheme'))]"/>
					<xsl:attribute name="{$scheme}">
						<xsl:value-of select="@*[contains(local-name(.), 'Scheme')]"/>
					</xsl:attribute>
				</xsl:otherwise>
			</xsl:choose>
			<xsl:copy-of select="text()"/>
		</xsl:element>
	</xsl:template>	

</xsl:stylesheet>
