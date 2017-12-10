<?xml version="1.0" encoding="UTF-8"?>
<xsl:stylesheet xmlns:xsl="http://www.w3.org/1999/XSL/Transform" version="2.0" 
	xpath-default-namespace="http://www.fpml.org/FpML-5/regreporting"
	xmlns:common="http://exslt.org/common" 
	xmlns:xsd="http://www.w3.org/2001/XMLSchema"
	xmlns:xsi="http://www.w3.org/2001/XMLSchema-instance" 
	xmlns:saxon="http://saxon.sf.net/"
	exclude-result-prefixes="common xsd saxon"
	>

	<!--
-->

	<xsl:variable name="ConfirmationMethodXlate" xmlns="http://www.fpml.org/FpML-5/regreporting">
		<value src="Electronic" target="E"/>
		<value src="NonElectronic" target="Y"/>
		<value src="NotConfirmed" target="N"/>
	</xsl:variable>

	<xsl:variable name="CapacityXlate" xmlns="http://www.fpml.org/FpML-5/regreporting">
		<value src="Principal" target="P"/>
		<value src="Agent" target="A"/>
	</xsl:variable>

	<xsl:variable name="BooleanXlate" xmlns="http://www.fpml.org/FpML-5/regreporting">
		<value src="true" target="Y"/>
		<value src="false" target="N"/>
	</xsl:variable>

	<xsl:strip-space elements="*"/>
	<xsl:output method="xml" version="1.0" encoding="UTF-8" indent="yes" standalone="yes"/>


	<!-- templates to work on collections of messages -->

	<xsl:template match="reportCollection" >
		<Document 
			xsi:iso20022="urn:iso:std:iso:20022:tech:xsd:auth.016.001.01 ../auth.016.001.01.xsd"
			namespace="urn:iso:std:iso:20022:tech:xsd:auth.016.001.01">			
			<FinInstrmRptgTxRpt>

				<xsl:apply-templates mode="header" select="regulatorReport[1]"/>  <!-- use the first repoert for header info -->
				<xsl:apply-templates mode="IRD" select="."/>
			</FinInstrmRptgTxRpt>
		</Document>
	</xsl:template>	

	<xsl:template match="reportCollection" mode="FX"/>

	<xsl:template match="reportCollection[regulatorReport/productInformation/fxDetails]" mode="FX">
		<FX>
			<xsl:apply-templates select="regulatorReport[productInformation/fxDetails]" mode = "fx_trade_record"/>
		</FX>
	</xsl:template>	

	<xsl:template match="reportCollection" mode="IRD"/>
	<xsl:template match="reportCollection[regulatorReport/productInformation/interestRateDetails]" mode="IRD">
		<IRD>
			<xsl:apply-templates select="regulatorReport[productInformation/interestRateDetails]" mode = "ir_trade_record"/>
		</IRD>
	</xsl:template>	

	<!-- templates to work on single messages -->

	<xsl:template match="regulatorReport" >
		<Document xmlns="urn:iso:std:iso:20022:tech:xsd:auth.016.001.01" xmlns:xsi="http://www.w3.org/2001/XMLSchema-instance" xsi:schemaLocation="urn:iso:std:iso:20022:tech:xsd:auth.016.001.01  ../auth.016.001.01.xsd" >			
			<FinInstrmRptgTxRpt>

				<xsl:apply-templates mode="trade" select="."/>
			</FinInstrmRptgTxRpt>
		</Document>
	</xsl:template>	

	<xsl:template match="regulatorReport" mode="trade">
		<Tx xmlns="urn:iso:std:iso:20022:tech:xsd:auth.016.001.01">
			<New>
				<TxId><xsl:value-of select="concat(transactionIdentification/uniqueTransactionIdentifier/issuer,transactionIdentification/uniqueTransactionIdentifier/tradeId)"/></TxId>
				<ExctgPty><xsl:value-of select="party[@id = ../tradeLifecycleInformation/execution/executingBrokerReference/@href]/partyId"/></ExctgPty>
				<InvstmtPtyInd><xsl:value-of select="reportingRegime[supervisoryBody='ESMA']/mifirInformation/counterPartyIsFinancial"/></InvstmtPtyInd> <!-- ??? mapping -->
				<SubmitgPty><xsl:value-of select="party[@id = ../partyRoles/submittingPartyReference/@href]/partyId"/></SubmitgPty>
				<Buyr>
					<AcctOwnr>
						<Id>
							<LEI><xsl:value-of select="party[@id = ../reportingRegime/mifirInformation/buyerPartyReference/@href]/partyId"/></LEI>
						</Id>
					</AcctOwnr>
				</Buyr>
				<Sellr>
					<AcctOwnr>
						<Id>
							<LEI><xsl:value-of select="party[@id = ../reportingRegime/mifirInformation/sellerPartyReference/@href]/partyId"/></LEI>
						</Id>
					</AcctOwnr>
				</Sellr>

				<OrdrTrnsmssn>
					<TrnsmssnInd><xsl:value-of select=".//mifirInformation/transmissionOfOrder"/></TrnsmssnInd>
				</OrdrTrnsmssn>
				<Tx>
					<TradDt><xsl:value-of select="transactionIdentification/tradeDate"/>T00:00:00Z</TradDt>
					<TradgCpcty>DEAL</TradgCpcty>
					<Qty>
						<NmnlVal Ccy="{productInformation/(notional1Currency|settlementCurrency)[1]}"><xsl:value-of select="productInformation/notional1Amount"/></NmnlVal>
					</Qty>
					<Pric>
						<xsl:apply-templates mode="price" select="productInformation"/>
							<!--
							<Pctg><xsl:value-of select="productInformation/interestRateDetails/(fixedRate|fixedRate2)[1]"/></Pctg>
							-->
					</Pric>
					<!--
					<NetAmt>xx</NetAmt>
					-->
					<TradVn><xsl:value-of select="party[@id = ../tradeLifecycleInformation/execution/executionVenueReference/@href]/partyId[@partyIdScheme='http://www.fpml.org/coding-scheme/external/exchange-id-MIC-1-0']"/></TradVn>
					<CtryOfBrnch><xsl:value-of select="party/businessUnit[@id=../../partyRoles/branchReference/@href]/country"/></CtryOfBrnch>
					<xsl:if test="valuationInformation/upfronPayment">
						<UpFrntPmt>
							<Amt Ccy="{valuationInformation/upfrontPayment/currency}"><xsl:value-of select="valuationInformation/upfrontPayment/amount"/></Amt>
						</UpFrntPmt>
					</xsl:if>
					<TradPlcMtchgId>GAP</TradPlcMtchgId>
					<CmplxTradCmpntId>GAP</CmplxTradCmpntId>
				</Tx>
				<FinInstrm>
					<Id>XX9999999999</Id>  <!-- needs to be developed further -->
				</FinInstrm>
				<InvstmtDcsnPrsn>
					<Prsn>
						<CtryOfBrnch>
							<xsl:value-of select="party/person[@id=../../tradeLifecycleInformation/execution/investmentDecisionMakerReference/@href]/country"/>
						</CtryOfBrnch>
						<Othr>
							<Id><xsl:value-of select="party/person[@id=../../tradeLifecycleInformation/execution/investmentDecisionMakerReference/@href]/personId"/></Id>
						</Othr>
					</Prsn>
				</InvstmtDcsnPrsn>
				<ExctgPrsn>
					<Prsn>
						<CtryOfBrnch><xsl:value-of select="party/person[@id=../../tradeLifecycleInformation/execution/tradingDecisionMakerReference/@href]/country"/></CtryOfBrnch>
						<Othr>
							<Id><xsl:value-of select="party/person[@id=../../tradeLifecycleInformation/execution/tradingDecisionMakerReference/@href]/personId"/></Id>
						</Othr>
					</Prsn>
				</ExctgPrsn>
				<!-- TBD:
					AddtlAttrbts
					TecAttrbts
					SplmtryData
				-->
				<AddtlAttrbts>
					<SctiesFincgTxInd><xsl:value-of select="reportingRegime/mifirInformation/isSecuritiesFinancing"/></SctiesFincgTxInd>
				</AddtlAttrbts>
			</New>
		</Tx>
	</xsl:template>	

	<xsl:template match="productInformation" mode="price"/>

	<xsl:template match="productInformation[interestRateDetails]" mode="price">
		<Pric xmlns="urn:iso:std:iso:20022:tech:xsd:auth.016.001.01">
			<Pctg xmlns="urn:iso:std:iso:20022:tech:xsd:auth.016.001.01"><xsl:value-of select="interestRateDetails/(fixedRate|fixedRate2|floatingRateSpread)[1]"/></Pctg>
		</Pric>
	</xsl:template>	

	<xsl:template match="productInformation[creditDetails]" mode="price">
		<Pric xmlns="urn:iso:std:iso:20022:tech:xsd:auth.016.001.01">
			<Pctg><xsl:value-of select="creditDetails/fixedRate"/></Pctg>
		</Pric>
	</xsl:template>	

	<xsl:template match="productInformation[fxDetails]" mode="price">
		<Pric xmlns="urn:iso:std:iso:20022:tech:xsd:auth.016.001.01">
			<Pctg><xsl:value-of select="fxDetails/exchangeRate/rate"/></Pctg>
		</Pric>
	</xsl:template>	

	<xsl:template match="productInformation[optionDetails]" mode="price" priority="10">
		<Pric xmlns="urn:iso:std:iso:20022:tech:xsd:auth.016.001.01">
			<Pctg><xsl:value-of select="optionDetails/strikePrice"/></Pctg>
		</Pric>
	</xsl:template>	

	<xsl:template match="productInformation[equityDetails]" mode="price" >
		<Pric xmlns="urn:iso:std:iso:20022:tech:xsd:auth.016.001.01">
			<Pctg><xsl:value-of select="equityDetails/fixedPrice"/></Pctg>
		</Pric>
	</xsl:template>	

	<xsl:template match="productInformation[commodityDetails/fixedPrice]" mode="price" priority="2" >
		<Pric xmlns="urn:iso:std:iso:20022:tech:xsd:auth.016.001.01">
			<Pctg><xsl:value-of select="commodityDetails/fixedPrice"/></Pctg>
		</Pric>
	</xsl:template>	

	<xsl:template match="productInformation[commodityDetails]" mode="price" >
		<NoPric xmlns="urn:iso:std:iso:20022:tech:xsd:auth.016.001.01">
			<Pdg>NOAP</Pdg>
		</NoPric>
	</xsl:template>	


	<xsl:template match="regulatorReport" mode="header">
		<HEADER>
			<Reporting_Frequency>1-D_Daily</Reporting_Frequency>
			<ReportingValueDate><xsl:value-of select="asOfDate"/></ReportingValueDate>
			<NameOfReportingCounterparty><xsl:value-of select="transactionIdentification/reportingPartyName"/></NameOfReportingCounterparty>
			<IdentifierType><xsl:apply-templates mode="id-type" select="transactionIdentification/reportingPartyId/@partyIdScheme"/></IdentifierType>
			<IdentifierOfReportingCounterparty><xsl:value-of select="transactionIdentification/reportingPartyId"/></IdentifierOfReportingCounterparty>
			<ReporterMail><xsl:value-of select="transactionIdentification/reportingPartyEmail"/></ReporterMail>
			<DomicileOfReportingCounterparty>XXX need domicile of reporting party</DomicileOfReportingCounterparty>
		</HEADER>
	</xsl:template>	

	<xsl:template match="@partyIdScheme[.='http://www.fpml.org/coding-scheme/external/iso17442']" mode="id-type">L</xsl:template>
	<xsl:template match="@*" mode="id-type">?</xsl:template>


	<xsl:template match="regulatorReport" mode="FX">
		<FX>
			<xsl:apply-templates select="." mode = "fx_trade_record"/>
		</FX>
	</xsl:template>	



	<xsl:template match="regulatorReport" mode="IRD">
		<IRD>
			<xsl:apply-templates select="." mode = "ir_trade_record"/>
		</IRD>
	</xsl:template>	


	<!-- templates for processing trade records -->

	<xsl:template match="regulatorReport" mode="fx_trade_record"></xsl:template>	

	<xsl:template match="regulatorReport[productInformation/fxDetails]" mode="fx_trade_record">
		<RECORDS_01>
			<xsl:apply-templates mode="common_fields" select="."/>
			<xsl:variable name="prod" select="productInformation"/>
			<xsl:variable name="fx" select="productInformation/fxDetails"/>
			<SpotExchangeRate><xsl:value-of select="$fx/exchangeRate/spotRate"/></SpotExchangeRate>
			<ExchangeRate><xsl:value-of select="$fx/exchangeRate/rate"/></ExchangeRate>
			<Currency1><xsl:value-of select="$prod/notional1Currency"/></Currency1>
			<Currency2><xsl:value-of select="$prod/notional2Currency"/></Currency2>
			<NotionalAmount1><xsl:value-of select="$prod/notional1Amount"/></NotionalAmount1>
			<NotionalAmount2><xsl:value-of select="$prod/notional2Amount"/></NotionalAmount2>
			<ExchangeRateBasis><xsl:apply-templates mode="fx_basis" select="$fx/exchangeRate/quotedCurrencyPair"/></ExchangeRateBasis>
		</RECORDS_01>
	</xsl:template>	

	<xsl:template match="regulatorReport" mode="ir_trade_record"></xsl:template>	

	<xsl:template match="regulatorReport[productInformation/interestRateDetails]" mode="ir_trade_record">
			<RECORDS_02>
				<xsl:apply-templates mode="common_fields" select="."/>
				<FixedRateLeg1><xsl:value-of select="productInformation/interestRateDetails/fixedRate"/></FixedRateLeg1>
				<FixedRateLeg2><xsl:value-of select="productInformation/interestRateDetails/fixedRate2"/></FixedRateLeg2>
				<FloatingRateIndexNameAndRatePeriodLeg1><xsl:value-of select="concat(productInformation/underlyingAsset[1]/floatingRateIndex, productInformation/underlyingAsset[1]/indexTenor)"/></FloatingRateIndexNameAndRatePeriodLeg1>
				<FloatingRateIndexNameAndRatePeriodLeg2><xsl:value-of select="concat(productInformation/underlyingAsset[2]/floatingRateIndex, productInformation/underlyingAsset[2]/indexTenor)"/></FloatingRateIndexNameAndRatePeriodLeg2>
				<FloatingRateSpreadIinitial-Leg1><xsl:value-of select="productInformation/interestRateDetails/floatingRateSpread"/></FloatingRateSpreadIinitial-Leg1>  <!-- BAL:  sic - typo in BofI schema -->
				<FloatingRateSpreadIinitial-Leg2><xsl:value-of select="productInformation/interestRateDetails/floatingRateSpread2"/></FloatingRateSpreadIinitial-Leg2>  <!-- BAL:  sic - typo in BofI schema -->
				<FixedRateDayCountFraction><xsl:value-of select="productInformation/interestRateDetails/fixedDayCountFraction"/></FixedRateDayCountFraction>
				<FixedLegPaymentFrequencyInMonths><xsl:apply-templates mode="to-months" select="productInformation/interestRateDetails/fixedPaymentFrequency"/></FixedLegPaymentFrequencyInMonths>
				<FloatingRateResetFrequencyInMonths><xsl:apply-templates mode="to-months" select="productInformation/interestRateDetails/floatingResetFrequency"/></FloatingRateResetFrequencyInMonths>
				<FloatingRatePaymentFrequencyInMonths><xsl:apply-templates mode="to-months" select="productInformation/interestRateDetails/floatingPaymentFrequency"/></FloatingRatePaymentFrequencyInMonths>
				<NotionalAmountLeg1><xsl:value-of select="productInformation/notional1Amount"/></NotionalAmountLeg1>
				<NotionalAmountLeg2><xsl:value-of select="productInformation/notional2Amount"/></NotionalAmountLeg2>
				<NotionalCurrencyLeg1><xsl:value-of select="productInformation/notional1Currency"/></NotionalCurrencyLeg1>
				<NotionalCurrencyLeg2><xsl:value-of select="productInformation/notional2Currency"/></NotionalCurrencyLeg2>
				<PrincipalExchangeAmountLeg1><xsl:value-of select="productInformation/interestRateDetails/principalExchangeAmount1"/></PrincipalExchangeAmountLeg1>
				<PrincipalExchangeAmountLeg2><xsl:value-of select="productInformation/interestRateDetails/principalExchangeAmount2"/></PrincipalExchangeAmountLeg2>

			</RECORDS_02>
	</xsl:template>	

	<xsl:template match="regulatorReport" mode="common_fields">
		<ConfirmationMethod><xsl:apply-templates mode="xlate-confirmation" select="nonProductInformation/confirmation/confirmationMethod"/></ConfirmationMethod>
		<ConfirmationTimestamp><xsl:value-of select="nonProductInformation/confirmation/confirmed"/></ConfirmationTimestamp>
		<ExecutionTimestamp><xsl:value-of select="nonProductInformation/execution/executionDateTime"/></ExecutionTimestamp> <!-- xxx -->
		<EventType><xsl:apply-templates mode="eventType" select = "."/></EventType> 
		<EventTypeDetails><xsl:value-of select="nonProductInformation/eventType"/></EventTypeDetails> 
		<UTI-UniqueTransactionIdentifier><xsl:value-of select="concat(transactionIdentification/uniqueTransactionIdentifier/issuer, transactionIdentification/uniqueTransactionIdentifier/tradeId)"/></UTI-UniqueTransactionIdentifier>
		<RecordNumber>0</RecordNumber>  <!-- BAL - tbd -->
		<TradingCapacity><xsl:apply-templates mode="xlate-capacity" select="nonProductInformation/execution/tradingRole"/></TradingCapacity>
		<BeneficiaryIdType><xsl:apply-templates mode="id-type" select="transactionIdentification/beneficiaryId/@partyIdScheme"/></BeneficiaryIdType>
		<BeneficiaryId><xsl:value-of select="transactionIdentification/beneficiaryId"/></BeneficiaryId>
		<BeneficiaryName><xsl:value-of select="transactionIdentification/beneficiaryName"/></BeneficiaryName>
		<IdentifierOfCounterparty1Type><xsl:apply-templates mode="id-type" select="transactionIdentification/reportingPartyId/@partyIdScheme"/></IdentifierOfCounterparty1Type>
		<IdentifierOfCounterparty1><xsl:value-of select="transactionIdentification/reportingPartyId"/></IdentifierOfCounterparty1>
		<NameOfcounterparty1><xsl:value-of select="transactionIdentification/reportingPartyName"/></NameOfcounterparty1>
		<IdentifierOfCounterparty2Type><xsl:apply-templates mode="id-type" select="transactionIdentification/counterPartyId/@partyIdScheme"/></IdentifierOfCounterparty2Type>
		<IdentifierOfCounterparty2-NonReportingCounterparty><xsl:value-of select="transactionIdentification/counterPartyId"/></IdentifierOfCounterparty2-NonReportingCounterparty>
		<NonReportingCounterpartyName><xsl:value-of select="transactionIdentification/counterPartyName"/></NonReportingCounterpartyName>
		<SettlementCurrency><xsl:value-of select="productInformation/settlementCurrency"/></SettlementCurrency>
		<SettlementDate><xsl:value-of select="productInformation/settlementDate"/></SettlementDate>
		<UPI-UniqueProductIdentifier><xsl:value-of select="productInformation/productType"/></UPI-UniqueProductIdentifier>
		<ProductType><xsl:value-of select="productInformation/productType"/></ProductType>
		<BuySell>B</BuySell>  <!-- BAL - tbd -->
		<MaturtityEndDateTerminationDate><xsl:value-of select="productInformation/terminationDate"/></MaturtityEndDateTerminationDate> <!-- SIC, typo in BoI schema -->
		<EffectiveStartDate><xsl:value-of select="productInformation/effectiveDate"/></EffectiveStartDate>
		<DirectlyLinkedToCommercialActivityOrTreasuryFinancing><xsl:apply-templates mode="xlate-boolean" select="nonProductInformation/execution/isAccountingHedge"/></DirectlyLinkedToCommercialActivityOrTreasuryFinancing>
		<!--
		<UnderlyingAsset><xsl:apply-templates select="productInformation/underlyingAsset/*[1]" mode="underlying-asset"/></UnderlyingAsset>
		-->
		<UnderlyingAsset>I</UnderlyingAsset>
		<ClearingStatus><xsl:value-of select="nonProductInformation/clearing/clearingStatus"/></ClearingStatus>
		<ClearingIdentifierType><xsl:apply-templates mode="id-type" select="nonProductInformation/clearing/clearingFirm/@partyIdScheme"/></ClearingIdentifierType>
		<IdentifierOfClearingMemberFirm><xsl:value-of select="nonProductInformation/clearing/clearingFirm"/></IdentifierOfClearingMemberFirm>
		<ClearingTimestamp><xsl:value-of select="nonProductInformation/clearing/cleared"/></ClearingTimestamp>
		<OptionType><xsl:value-of select="productInformation/optionDetails/optionType"/></OptionType>
		<StrikePrice-CapFloorRate><xsl:value-of select="productInformation/optionDetails/strikePrice"/></StrikePrice-CapFloorRate>
		<OptionStyle><xsl:value-of select="productInformation/optionDetails/optionStyle"/></OptionStyle>
		<OptionPremium><xsl:value-of select="productInformation/optionDetails/premium/paymentAmount/amount"/></OptionPremium>
		<OptionPremiumCurrency><xsl:value-of select="productInformation/optionDetails/premium/paymentAmount/currency"/></OptionPremiumCurrency>
	</xsl:template>	

	<xsl:template match="*[contains(., 'M')]" mode="to-months">
		<xsl:variable name="num" select="substring-before(., 'M')"/>
		<xsl:value-of select="$num"/>
	</xsl:template>	


	<xsl:template match="*[contains(., 'Y')]" mode="to-months">
		<xsl:variable name="num" select="substring-before(., 'Y')"/>
		<xsl:value-of select="number($num) * 12"/>
	</xsl:template>	

	<xsl:template match="*" mode="underlying-asset">
		<xsl:value-of select="instrumentId"/>
	</xsl:template>	

	<xsl:template match="floatingRateIndex" mode="underlying-asset">
		<xsl:value-of select="text()"/>
	</xsl:template>	

	<xsl:template match="regulatorReport[isCorrection='true']" mode="eventType">M</xsl:template>  <!-- modify -->
	<xsl:template match="regulatorReport" mode="eventType">N</xsl:template> <!-- new -->

	<xsl:template mode="xlate-confirmation" match="*">
		<xsl:apply-templates mode="xlate" select=".">
			<xsl:with-param name="table" select="common:node-set($ConfirmationMethodXlate)"/>
		</xsl:apply-templates>
	</xsl:template>	

	<xsl:template mode="xlate-capacity" match="*">
		<xsl:apply-templates mode="xlate" select=".">
			<xsl:with-param name="table" select="common:node-set($CapacityXlate)"/>
		</xsl:apply-templates>
	</xsl:template>	

	<xsl:template mode="xlate-boolean" match="*">
		<xsl:apply-templates mode="xlate" select=".">
			<xsl:with-param name="table" select="common:node-set($BooleanXlate)"/>
		</xsl:apply-templates>
	</xsl:template>	

	<xsl:template mode="xlate" match="*">
		<xsl:param name="table"/>
		<xsl:variable name="source" select="text()"/>
		<!--
		<xsl:message><xsl:value-of select="$source"/></xsl:message>
		<xsl:message><xsl:value-of select="local-name($table/*[1])"/></xsl:message>
		<xsl:message><xsl:value-of select="local-name($table/value[1])"/></xsl:message>
		-->
		<xsl:variable name="lookup" select="$table/value[@src=$source]/@target"/>
		<!--
		<xsl:message><xsl:value-of select="$lookup"/></xsl:message>
		-->
		<xsl:value-of select="$lookup"/>
	</xsl:template>	

	<xsl:template mode="fx_basis" match="quotedCurrencyPair[quoteBasis='Currency2PerCurrency1']">
		<xsl:value-of select="currency2"/>/<xsl:value-of select="currency1"/>
	</xsl:template>	

	<xsl:template mode="fx_basis" match="quotedCurrencyPair[quoteBasis='Currency1PerCurrency2']">
		<xsl:value-of select="currency1"/>/<xsl:value-of select="currency2"/>
	</xsl:template>	

</xsl:stylesheet>
