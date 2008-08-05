<?xml version="1.0" encoding="UTF-8"?>

<!--Script to add the version information to the schema and to example files -->
<xsl:stylesheet version="2.0" 
	xmlns:xsl="http://www.w3.org/1999/XSL/Transform" 
	xmlns:common="http://exslt.org/common" 
	xmlns:xsi="http://www.w3.org/2001/XMLSchema-instance" 
	xmlns:xsd="http://www.w3.org/2001/XMLSchema" 
	xmlns:view="http://www.fpml.org/views" 
	xmlns:abc="http://www.abc.com/master" 
	exclude-result-prefixes="common xsd xsi view"
	>


	<!--
<xsl:import href="add-version.xsl"/>
	-->
<xsl:import href="generate-extension-view.xsl"/>

        <xsl:template match="/">
		<xsl:comment>View is <xsl:value-of select="$view"/></xsl:comment>
		<xsl:comment>Version is <xsl:value-of select="$version"/></xsl:comment>
		<xsl:comment>NS is <xsl:value-of select="$FpML.ns"/></xsl:comment>
		<xsl:apply-templates mode="go" />
        </xsl:template>

	<xsl:template match="node()" mode="go">
		<xsl:apply-templates mode="go" />
        </xsl:template>

	<xsl:template match="*:FpML|*:dataDocument" mode="go">
		<xsl:call-template name="intro.comment"/>
		<!--
		<xsl:variable name="ns-node">
			<xsl:element name="ns-element" namespace="{$FpML.ns}"/>
		</xsl:variable>
		-->
		<xsl:variable name="rootName">
			<xsl:apply-templates mode="root.elem.name" select="."/>
		</xsl:variable>
		<xsl:element name="{$rootName}" namespace="{$FpML.ns}">
			<!--
			<xsl:copy-of select="common:node-set($ns-node)/*/namespace::*[local-name()='']"/>
			-->
			<xsl:attribute name="fpmlVersion"><xsl:value-of select="$version"/></xsl:attribute>
			<xsl:apply-templates mode="schema-loc" select="."/>
			<xsl:if test="not($rootName='dataDocument') and not(*:header) and $view != 'reporting'">
				<xsl:call-template name="msg.header"/>
			</xsl:if>
			<xsl:apply-templates mode="apply-view"/>
		</xsl:element>
        </xsl:template>

	<xsl:template name="msg.header">
		<xsl:element name="header" namespace="{$FpML.ns}">
			<xsl:element name="messageId" namespace="{$FpML.ns}">
				<xsl:attribute name="messageIdScheme">http://www.fpml.org/msg-id</xsl:attribute>
				<xsl:text>123</xsl:text>
			</xsl:element>
			<xsl:element name="inReplyTo" namespace="{$FpML.ns}">120</xsl:element>
			<xsl:element name="sentBy" namespace="{$FpML.ns}">DEF</xsl:element>
			<xsl:element name="sendTo" namespace="{$FpML.ns}">ABC</xsl:element>
			<xsl:element name="creationTimestamp" namespace="{$FpML.ns}">2007-04-02T15:38:00-00:00</xsl:element>
		</xsl:element>
        </xsl:template>
	<xsl:template match="abc:*" mode="apply-view" priority="5">
		<xsl:element name="abc:{local-name(.)}" namespace="{$ABC.ns}">
			<xsl:copy-of select="@*"/>
			<xsl:apply-templates mode="apply-view"/>
		</xsl:element>
        </xsl:template>
	<xsl:template match="*[contains(@xsi:schemaLocation, 'abc.com')]" mode="schema-loc">
		<xsl:attribute name="xsi:schemaLocation">
			<xsl:value-of select="$ABC.ns"/>
			<xsl:text> </xsl:text>
			<xsl:value-of select="$prefix"/>
			<xsl:text>../example-extension-</xsl:text>
			<xsl:value-of select="$version"/>
			<xsl:text>.xsd </xsl:text>
			<xsl:value-of select="$FpML.ns"/>
			<xsl:text> </xsl:text>
			<xsl:value-of select="$prefix"/>
			<xsl:text>../fpml-main-</xsl:text>
			<xsl:value-of select="$version"/>
			<xsl:text>.xsd</xsl:text>
		</xsl:attribute>
        </xsl:template>
	<xsl:template match="*:FpML" mode="schema-loc">
		<xsl:attribute name="xsi:schemaLocation">
			<xsl:value-of select="$FpML.ns"/>
			<xsl:text> </xsl:text>
			<xsl:value-of select="$prefix"/>
			<xsl:text>../fpml-main-</xsl:text>
			<xsl:value-of select="$version"/>
			<xsl:text>.xsd</xsl:text>
		</xsl:attribute>
        </xsl:template>

	<xsl:template name="intro.comment">
		<xsl:choose>
			<xsl:when test="$view='pretrade'">
				<xsl:comment>Omit notional amounts, prices, adjustments, and other information not required for an RFQ</xsl:comment>
			</xsl:when>
			<xsl:when test="$view='reporting'">
				<xsl:comment>Omit some adjustments, details of procedures, and other information not required for a report</xsl:comment>
			</xsl:when>
			<xsl:otherwise>
				<xsl:comment>Include all information required for a confirmation.</xsl:comment>
			</xsl:otherwise>
		</xsl:choose>
        </xsl:template>

	<xsl:template match="*" mode="root.elem.name" priority="-1">
		<xsl:value-of select="local-name(.)"/>
        </xsl:template>

	<xsl:template match="*:FpML" mode="root.elem.name">
		<xsl:variable name="msg.type" select="@xsi:type"/>
		<xsl:variable name="root.name">
			<xsl:call-template name="gen.root.name">
				<xsl:with-param name="message.type" select="$msg.type"/>
			</xsl:call-template>
		</xsl:variable>
		<xsl:variable name="cen" select="boolean(*:creditEventNotice)"/>
		<xsl:choose>
			<xsl:when test="($msg.type = 'CreditEventNotification' or $cen) and $view != 'reporting'">
				<xsl:message terminate="yes">Skipped CEN in view=<xsl:value-of select="$view"/></xsl:message>
			</xsl:when>
			<xsl:when test="$msg.type='DataDocument' and count(*:trade) &gt; 1">
				<xsl:if test="$view!='reporting'">
					<xsl:message terminate="yes">Skipped portfolio in view=<xsl:value-of select="$view"/></xsl:message>
				</xsl:if>
				<xsl:text>dataDocument</xsl:text>
			</xsl:when>
			<xsl:when test="$view='confirmation' and not(contains($msg.type,'Confirm') or $msg.type='MessageRejected')">
				<xsl:value-of select="'requestTradeConfirmation'"/>
			</xsl:when>
			<xsl:when test="$view!='confirmation' and $msg.type='CreditEventNotification'">
				<xsl:message terminate="yes">Skipped CEN in view=<xsl:value-of select="$view"/></xsl:message>
			</xsl:when>
			<xsl:when test="$msg.type='MessageRejected'">
				<xsl:value-of select="'messageRejected'"/>
			</xsl:when>
			<xsl:when test="$view='pretrade'">
				<xsl:value-of select="'requestQuote'"/>
			</xsl:when>
			<xsl:when test="$msg.type='TradeCreated'">
				<xsl:value-of select="'tradeExecution'"/>
			</xsl:when>
			<xsl:when test="$view='confirmation'">
				<xsl:value-of select="$root.name"/>
			</xsl:when>
			<xsl:when test="$view='reporting' and contains($msg.type, 'Contract')">
				<xsl:value-of select="$root.name"/>
			</xsl:when>
			<xsl:when test="$view='reporting' and contains($msg.type, 'Increase')">
				<xsl:text>tradeIncreaseRequest</xsl:text>
			</xsl:when>
			<xsl:when test="$view='reporting' and contains($msg.type, 'TerminationResponse')">
				<xsl:text>tradeTerminationResponse</xsl:text>
			</xsl:when>
			<xsl:when test="$view='reporting' and contains($msg.type, 'Termination')">
				<xsl:text>tradeTerminationRequest</xsl:text>
			</xsl:when>
			<xsl:when test="$view='reporting' and contains($msg.type, 'Novation')">
				<xsl:text>novationConsentRequest</xsl:text>
			</xsl:when>
			<xsl:when test="$view='reporting' and contains($msg.type, 'Amendment')">
				<xsl:text>tradeAmendmentRequest</xsl:text>
			</xsl:when>
			<xsl:when test="$view='reporting' and contains($msg.type, 'Amendment')">
				<xsl:text>tradeAmendmentRequest</xsl:text>
			</xsl:when>
			<xsl:when test="$view='reporting' and contains($msg.type, 'TradeCancelled')">
				<xsl:text>tradeExecutionCancelled</xsl:text>
			</xsl:when>
			<xsl:when test="$view='reporting' and contains($msg.type, 'Confirm')">
				<xsl:text>tradeExecution</xsl:text>
			</xsl:when>
			<xsl:otherwise>
				<xsl:value-of select="$root.name"/>
			</xsl:otherwise>
		</xsl:choose>
        </xsl:template>

	<!-- generate the root element name by turning the initial character of the type name to lower case and retaining the rest -->
	<xsl:template name="gen.root.name">
		<xsl:param name="message.type"/>
		<xsl:variable name="first" select="substring($message.type, 1, 1)"/>
		<xsl:variable name="rest" select="substring($message.type, 2)"/>
		<xsl:value-of select="concat(lower-case($first), $rest)"/>
        </xsl:template>


	<!-- support routines -->

	<xsl:template match="node()" mode="apply-view">
		<!--
		<xsl:message>apply-view on <xsl:value-of select="local-name(.)"/></xsl:message>
		-->
		<xsl:apply-templates mode="do-apply" select="."/>
        </xsl:template>

	<xsl:template match="*[@href and contains(local-name(), 'Party')]" mode="do-apply" priority="-1">
		<xsl:apply-templates mode="skip-in-pretrade" select="."/>
        </xsl:template>

	<xsl:template match="node()" mode="do-apply" priority="-5">
		<xsl:copy-of select="."/>
        </xsl:template>

	<xsl:template match="*" mode="do-apply">
		<!--
		<xsl:message>Do apply, loc name=<xsl:value-of select="local-name(.)"/></xsl:message>
		-->
		<xsl:element name="{local-name(.)}" namespace="{$FpML.ns}">
			<xsl:copy-of select="@*"/>
			<xsl:apply-templates mode="apply-view" />
		</xsl:element>
		<!--
		<xsl:message>End do apply, loc name=<xsl:value-of select="local-name(.)"/></xsl:message>
		-->
        </xsl:template>

	<xsl:template match="node()" mode="keep-in-view">
		<xsl:param name="pretrade" select="false()"/>
		<xsl:param name="confirmation" select="false()"/>
		<xsl:param name="reporting" select="false()"/>
		<!--
		<xsl:comment>Keep in view - view:<xsl:value-of select="$view"/>; reporting: <xsl:value-of select="boolean($reporting)"/>, loc name=<xsl:value-of select="local-name(.)"/></xsl:comment>
		-->
		<xsl:choose>
			<xsl:when test="$view='pretrade' and boolean($pretrade)">
				<xsl:apply-templates mode="do-apply" select="."/>
			</xsl:when>
			<xsl:when test="$view='confirmation' and boolean($confirmation)">
				<xsl:apply-templates mode="do-apply" select="."/>
			</xsl:when>
			<xsl:when test="$view='reporting' and boolean($reporting)">
				<xsl:apply-templates mode="do-apply" select="."/>
			</xsl:when>
			<xsl:otherwise>
				<!--
				<xsl:apply-templates mode="do-apply" select="."/>
				-->
			</xsl:otherwise>
		</xsl:choose>
        </xsl:template>

	<xsl:template match="node()" mode="keep-in-pretrade">
		<xsl:apply-templates mode="keep-in-view" select=".">
			<xsl:with-param name="pretrade" select="true()"/>
		</xsl:apply-templates>
        </xsl:template>

	<xsl:template match="node()" mode="keep-in-reporting">
		<xsl:apply-templates mode="keep-in-view" select=".">
			<xsl:with-param name="reporting" select="true()"/>
		</xsl:apply-templates>
        </xsl:template>

	<xsl:template match="node()" mode="keep-in-confirmation">
		<xsl:apply-templates mode="keep-in-view" select=".">
			<xsl:with-param name="confirmation" select="true()"/>
		</xsl:apply-templates>
        </xsl:template>

	<xsl:template match="node()" mode="keep-in-pretrade-and-reporting">
		<xsl:apply-templates mode="keep-in-view" select=".">
			<xsl:with-param name="pretrade" select="true()"/>
			<xsl:with-param name="reporting" select="true()"/>
		</xsl:apply-templates>
        </xsl:template>

	<xsl:template match="node()" mode="skip-in-pretrade">
		<!--
		<xsl:comment>Skip in pretrade, loc name=<xsl:value-of select="local-name(.)"/></xsl:comment>
		-->
		<xsl:apply-templates mode="keep-in-view" select=".">
			<xsl:with-param name="reporting" select="true()"/>
			<xsl:with-param name="confirmation" select="true()"/>
		</xsl:apply-templates>
        </xsl:template>

	<!-- cross-product support -->

	<xsl:template match="*:trade" mode="apply-view">
		<xsl:choose>
			<xsl:when test="$view='pretrade'">
				<!-- strip out the trade level, just return the product -->
				<xsl:apply-templates mode="apply-view" select="*[2]"/>
			</xsl:when>
			<xsl:otherwise>
				<xsl:apply-templates mode="do-apply" select="."/>
			</xsl:otherwise>
		</xsl:choose>
        </xsl:template>

	<xsl:template match="*:tradeId" mode="apply-view">
		<xsl:choose>
			<xsl:when test="$view='reporting'">
				<!-- strip out the scheme attribute -->
				<xsl:element name="{local-name(.)}" namespace="{$FpML.ns}">
					<xsl:copy-of select="@*"/>
					<xsl:copy-of select="text()"/>
				</xsl:element>
			</xsl:when>
			<xsl:otherwise>
				<xsl:apply-templates mode="do-apply" select="."/>
			</xsl:otherwise>
		</xsl:choose>
        </xsl:template>

	<!-- shared -->


	<!-- show termination date only in the first stream -->
	<xsl:template match="*:terminationDate" mode="apply-view">
		<xsl:variable name="swap" select="ancestor::*:swap"/>
		<xsl:variable name="streams" select="$swap/*:swapStream"/>
		<xsl:variable name="first" select="$streams[1]"/>
		<xsl:variable name="fid" select="generate-id($first)"/>
		<xsl:variable name="myid" select="generate-id(../..)"/>
		<!-- if in confo view or in the right stream, gen the term date -->
		<xsl:if test="$view='confirmation' or $myid=$fid or @id">
			<!--
			<xsl:comment>do adj on termination </xsl:comment>
			-->
			<xsl:apply-templates mode="adj.date" select="." />
		</xsl:if>
        </xsl:template>

	<xsl:template match="*:businessCentersReference|*:partyReference" mode="apply-view">
		<xsl:if test="$view = 'confirmation'">
			<xsl:apply-templates mode="do-apply" select="."/>
		</xsl:if>
        </xsl:template>

	<xsl:template match="*:relativeDate" mode="adj.date">
		<!--
		<xsl:comment>relative date</xsl:comment>
		-->
		<xsl:element name="{local-name(.)}" namespace="{$FpML.ns}">
			<xsl:copy-of select="@*"/>
			<xsl:apply-templates mode="apply-view" select="*"/>
		</xsl:element>
        </xsl:template>

	<xsl:template match="*:adjustableDate" mode="adj.date">
		<xsl:element name="{local-name(.)}" namespace="{$FpML.ns}">
			<xsl:copy-of select="@*"/>
			<xsl:apply-templates mode="adj.date"/>
		</xsl:element>
        </xsl:template>

	<xsl:template match="*" mode="adj.date">
		<!--
		<xsl:comment>adj.date on <xsl:value-of select="local-name(.)"/></xsl:comment>
		-->
		<xsl:element name="{local-name(.)}" namespace="{$FpML.ns}">
			<xsl:copy-of select="@*"/>
			<xsl:choose>
				<xsl:when test="$view='pretrade'">
					<!-- strip out the adjustments -->
					<xsl:apply-templates mode="apply-view" select="*[not(local-name(.)='dateAdjustments')]"/>
				</xsl:when>
				<xsl:when test="$view='confirmation'">
					<!-- strip out the adjusted date -->
					<xsl:apply-templates mode="apply-view" select="*:relativeDate|*:adjustableDate|*:unadjustedDate|*:dateAdjustments"/>
				</xsl:when>
				<xsl:otherwise>
					<xsl:apply-templates mode="apply-view" select="node()"/>
				</xsl:otherwise>
			</xsl:choose>
		</xsl:element>
        </xsl:template>

	<xsl:template match="text()" mode="adj.date">
		<xsl:value-of select="."/>
        </xsl:template>

	<xsl:template match="*:dateAdjustments|*:calculationPeriodDatesAdjustments" mode="apply-view">
		<xsl:apply-templates mode="skip-in-pretrade" select="."/>
        </xsl:template>

	<xsl:template match="*:receiverPartyReference" mode="apply-view">
		<xsl:apply-templates mode="keep-in-confirmation" select="."/>
        </xsl:template>

	<xsl:template match="*:payerPartyReference" mode="apply-view">
		<xsl:apply-templates mode="skip-in-pretrade" select="."/>
        </xsl:template>

	<xsl:template match="*:amount[not(local-name(..)='netPrice')]" mode="apply-view">
		<xsl:apply-templates mode="skip-in-pretrade" select="."/>
        </xsl:template>

	<xsl:template match="*:party|*:businessCenters|*:businessDayConvntion|*:dateRelativeTo" mode="apply-view">
		<xsl:apply-templates mode="skip-in-pretrade" select="."/>
        </xsl:template>

	<xsl:template match="*:effectiveDate[not(local-name(..)='termination' or local-name(..)='increase')]" mode="apply-view">
		<xsl:apply-templates mode="keep-in-confirmation" select="."/>
		<xsl:if test="$view = 'reporting' and @id">
			<xsl:apply-templates mode="adj.date" select="." />
		</xsl:if>
        </xsl:template>

	<xsl:template match="*:documentation|*:calculationAgent|*:calculationAgentBusinessCenter" mode="apply-view">
		<xsl:apply-templates mode="keep-in-confirmation" select="."/>
        </xsl:template>

	<xsl:template match="*:sellerPartyReference" mode="apply-view">
		<xsl:apply-templates mode="keep-in-confirmation" select="."/>
        </xsl:template>

	<xsl:template match="*:buyerPartyReference" mode="apply-view">
		<xsl:apply-templates mode="skip-in-pretrade" select="."/>
        </xsl:template>

	<xsl:template match="*:relativeDate" mode="apply-view">
		<xsl:apply-templates mode="adj.date" select="."/>
        </xsl:template>

	<!-- equities -->
	<xsl:template match="*:accruedInterest|*:priceExpression|*:openUnits[not(local-name(..)='constituentWeight')]|*:dividendPayout|*:prePayment|*:settlementDate|*:earlyTermination" mode="apply-view">
		<!--
		<xsl:message>Equities: <xsl:value-of select="local-name(.)"/></xsl:message>
		-->
		<xsl:apply-templates mode="skip-in-pretrade" select="."/>
        </xsl:template>

	<xsl:template match="*:interestLegCalculationPeriodDates|*:interestAmount|*:spreadSchedule|*:dividendConditions|*:commission|*:valuationPriceInterim|*:valuationPriceFinal|*:valuationRules|*:additionalPayment|*:stubCalculationPeriod" mode="apply-view">
		<xsl:apply-templates mode="skip-in-pretrade" select="."/>
        </xsl:template>


	<xsl:template match="*:latestExerciseTime|*:latestExerciseTimeType|*:principalExchangeFeatures|*:notionalAdjustments|*:underlyerSpread" mode="apply-view">
		<xsl:apply-templates mode="keep-in-confirmation" select="."/>
        </xsl:template>

	<xsl:template match="*:equityExpirationTimeType" mode="apply-view">
		<xsl:apply-templates mode="keep-in-confirmation" select="."/>
        </xsl:template>

	<xsl:template match="*:equityValuation" mode="apply-view">
		<xsl:apply-templates mode="skip-in-pretrade" select="."/>
        </xsl:template>

	<xsl:template match="*:settlementPriceSource|*:settlementType|*:settlementMethodElectionDate|*:settlementMethodElectingPartyReference" mode="apply-view">
		<xsl:apply-templates mode="keep-in-confirmation" select="."/>
        </xsl:template>

	<xsl:template match="*:methodOfAdjustment" mode="apply-view">
		<xsl:apply-templates mode="keep-in-confirmation" select="."/>
        </xsl:template>

	<xsl:template match="*:extraordinaryEvents" mode="apply-view">
		<xsl:apply-templates mode="keep-in-confirmation" select="."/>
        </xsl:template>

	<xsl:template match="*:numberOfOptions|*:optionEntitlement|*:couponPayment|*:dividendPayment" mode="apply-view">
		<xsl:apply-templates mode="skip-in-pretrade" select="."/>
        </xsl:template>

	<!-- CD definitions -->

	<xsl:template match="*:feeLeg|*:protectionTerms|*:protectionTermsReference|*:settlementTermsReference|*:feature" mode="apply-view">
		<xsl:apply-templates mode="skip-in-pretrade" select="."/>
        </xsl:template>

	<xsl:template match="*:creditEventNotice[local-name(..)='creditEvents']" mode="apply-view">
		<xsl:apply-templates mode="keep-in-confirmation" select="."/>
        </xsl:template>

	<xsl:template match="*:strike" mode="apply-view">
		<xsl:apply-templates mode="skip-in-pretrade" select="."/>
        </xsl:template>

	<xsl:template match="*:strikeReference|*:notionalReference" mode="apply-view">
		<xsl:apply-templates mode="skip-in-pretrade" select="."/>
        </xsl:template>

	<xsl:template match="*:physicalSettlementPeriod|*:deliverableObligations|*:escrow" mode="apply-view">
		<xsl:apply-templates mode="keep-in-confirmation" select="."/>
        </xsl:template>

	<!-- IRD definitions -->
	<xsl:template match="*:paymentDates|*:resetDates" mode="apply-view">
		<xsl:apply-templates mode="skip-in-pretrade" select="."/>
        </xsl:template>

	<xsl:template match="*:payRelativeTo" mode="apply-view">
		<xsl:apply-templates mode="keep-in-confirmation" select="."/>
        </xsl:template>

	<xsl:template match="*:calculationPeriodDatesReference|*:resetRelativeTo|*:fixingDates" mode="apply-view">
		<xsl:apply-templates mode="keep-in-confirmation" select="."/>
        </xsl:template>

	<xsl:template match="*:calculationPeriodFrequency[../..//*:floatingRateCalculation and not(../..//*:compoundingMethod)]" mode="apply-view">
		<xsl:apply-templates mode="skip-in-pretrade" select="."/>
        </xsl:template>


	<xsl:template match="*:rollConvention" mode="apply-view">
		<xsl:apply-templates mode="keep-in-confirmation" select="."/>
        </xsl:template>

	<xsl:template match="*:notionalStepSchedule/*:initialValue" mode="apply-view">
		<xsl:apply-templates mode="skip-in-pretrade" select="."/>
        </xsl:template>

	<xsl:template match="*:fixedRateSchedule/*:initialValue[not(ancestor::*:swaption)]" mode="apply-view">
		<xsl:apply-templates mode="skip-in-pretrade" select="."/>
        </xsl:template>

	<xsl:template match="*:cashflows" mode="apply-view">
		<xsl:if test="$view='pretrade'">
			<xsl:message terminate="yes">Stopping cashflows</xsl:message>
		</xsl:if>
        </xsl:template>

	<xsl:template match="*:calculationPeriod" mode="apply-view">
		<xsl:apply-templates mode="skip-in-pretrade" select="."/>
        </xsl:template>

	<xsl:template match="*:varyingNotionalFixingDates|*:varyingNotionalInterimExchangeDates" mode="apply-view">
		<xsl:apply-templates mode="skip-in-pretrade" select="."/>
        </xsl:template>


	<!-- swaptions -->
	<xsl:template match="*:earliestExerciseTime|*:expirationTime|*:exerciseProcedure|*:cashSettlementValuationTime|*:parYieldCurveUnadjustedMethod" mode="apply-view">
		<xsl:apply-templates mode="keep-in-confirmation" select="."/>
        </xsl:template>

	<xsl:template match="*:premium/*:paymentDate" mode="apply-view">
		<xsl:apply-templates mode="skip-in-pretrade" select="."/>
        </xsl:template>

	<xsl:template match="*:cashSettlementPaymentDate[not(*:adjustableDates/*:unadjustedDate)]|*:cashSettlement|*:premium" mode="apply-view">
		<xsl:apply-templates mode="skip-in-pretrade" select="."/>
        </xsl:template>

	<xsl:template match="*:relevantUnderlyingDate|*:exerciseNotice|*:followUpConfirmation" mode="apply-view">
		<xsl:apply-templates mode="keep-in-confirmation" select="."/>
        </xsl:template>


	<!-- commodities -->

	<xsl:template match="*:fixedLeg|*:notional|*:fixedPrice|*:paymentFrequency" mode="apply-view">
		<xsl:apply-templates mode="skip-in-pretrade" select="."/>
        </xsl:template>


	<!-- matching *:return causes an Xpath syntax error, so we hack it -->
	<xsl:template match="*[local-name(.)='return']" mode="apply-view">
		<xsl:apply-templates mode="skip-in-pretrade" select="."/>
        </xsl:template>

	<xsl:template match="*:marketDisruption|*:rounding" mode="apply-view">
		<xsl:apply-templates mode="keep-in-confirmation" select="."/>
        </xsl:template>

	<!-- FX, term deposits -->
	<xsl:template match="*:initialReceiverReference" mode="apply-view">
		<xsl:apply-templates mode="keep-in-confirmation" select="."/>
        </xsl:template>

	<xsl:template match="*:initialPayerReference|*:fixedRate|*:payment[not(local-name(..)='bulletPayment')]" mode="apply-view">
		<xsl:apply-templates mode="skip-in-pretrade" select="."/>
        </xsl:template>


	<!-- cash flow matching -->

	<xsl:template match="*:tradeDetails" mode="apply-view">
		<xsl:apply-templates mode="copy" select="."/>
	</xsl:template>

	<!-- skip all processing, just copy in the right namespace -->
	<xsl:template match="*" mode="copy">
		<xsl:element name="{local-name(.)}" namespace="{$FpML.ns}">
			<xsl:copy-of select="@*"/>
			<xsl:apply-templates mode="copy"/>
		</xsl:element>
	</xsl:template>

	<xsl:template match="node()" mode="copy" priority="-1">
		<xsl:copy-of select="."/>
	</xsl:template>


	<!-- version 4.0 -> 5.0 migration-->
	<xsl:template match="*:contractDate" mode="apply-view">
		<xsl:element name="tradeDate" namespace="{$FpML.ns}">
			<xsl:copy-of select="@*"/>
			<xsl:copy-of select="text()"/>
		</xsl:element>
        </xsl:template>

	<xsl:template match="*:cashFlowType" mode="apply-view">
		<xsl:element name="cashflowType" namespace="{$FpML.ns}">
			<xsl:copy-of select="@*"/>
			<xsl:copy-of select="text()"/>
		</xsl:element>
        </xsl:template>


</xsl:stylesheet>
