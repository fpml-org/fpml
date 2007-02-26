<?xml version="1.0" encoding="UTF-8"?>

<!--Script to add the version information to the schema and to example files -->
<xsl:stylesheet version="2.0" 
	xmlns:xsl="http://www.w3.org/1999/XSL/Transform" 
	xmlns:common="http://exslt.org/common" 
	xmlns:xsi="http://www.w3.org/2001/XMLSchema-instance" 
	xmlns:xsd="http://www.w3.org/2001/XMLSchema" 
	xmlns:view="http://www.fpml.org/views" 
	exclude-result-prefixes="common xsd xsi view"
	>


<xsl:import href="add-version.xsl"/>

        <xsl:template match="/">
		<xsl:comment>View is <xsl:value-of select="$view"/></xsl:comment>
		<xsl:comment>Version is <xsl:value-of select="$version"/></xsl:comment>
		<xsl:comment>NS is <xsl:value-of select="$ns"/></xsl:comment>
		<xsl:apply-templates mode="go" />
        </xsl:template>

	<xsl:template match="node()" mode="go">
		<xsl:apply-templates mode="go" />
        </xsl:template>

	<xsl:template match="*:FpML" mode="go">
		<xsl:call-template name="intro.comment"/>
		<!--
		<xsl:variable name="ns-node">
			<xsl:element name="ns-element" namespace="{$ns}"/>
		</xsl:variable>
		-->
		<xsl:element name="FpML" namespace="{$ns}">
			<!--
			<xsl:copy-of select="common:node-set($ns-node)/*/namespace::*[local-name()='']"/>
			-->
			<xsl:attribute name="version"><xsl:value-of select="$version"/></xsl:attribute>
			<!-- need to do xsi:schemaLocation -->
			<xsl:apply-templates mode="message.type" select="."/>
			<xsl:apply-templates mode="schema-loc" select="."/>
			<xsl:if test="not(*:header) and $view != 'reporting'">
				<xsl:call-template name="msg.header"/>
			</xsl:if>
			<xsl:apply-templates mode="apply-view"/>
		</xsl:element>
        </xsl:template>

	<xsl:template name="msg.header">
		<xsl:element name="header" namespace="{$ns}">
			<xsl:element name="messageId" namespace="{$ns}">
				<xsl:attribute name="messageIdScheme">http://www.fpml.org/msg-id</xsl:attribute>
				<xsl:text>123</xsl:text>
			</xsl:element>
			<xsl:element name="sentBy" namespace="{$ns}">DEF</xsl:element>
			<xsl:element name="sendTo" namespace="{$ns}">ABC</xsl:element>
			<xsl:element name="creationTimestamp" namespace="{$ns}">2007-04-02T15:38:00-00:00</xsl:element>
		</xsl:element>
        </xsl:template>
	<xsl:template match="*:FpML" mode="schema-loc">
		<xsl:attribute name="xsi:schemaLocation">
			<xsl:value-of select="$ns"/>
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

	<xsl:template match="*:FpML" mode="message.type">
		<xsl:variable name="msg.type" select="@xsi:type"/>
		<xsl:variable name="cen" select="boolean(*:creditEventNotice)"/>
		<xsl:attribute name="xsi:type">
			<xsl:choose>
				<xsl:when test="($msg.type = 'CreditEventNotification' or $cen) and $view != 'reporting'">
					<xsl:message terminate="yes">Skipped CEN in view=<xsl:value-of select="$view"/></xsl:message>
				</xsl:when>
				<xsl:when test="$view='confirmation' and not(contains($msg.type,'Confirm'))">
					<xsl:value-of select="'RequestTradeConfirmation'"/>
				</xsl:when>
				<xsl:when test="$view='confirmation'">
					<xsl:value-of select="$msg.type"/>
				</xsl:when>
				<xsl:when test="$view='pretrade'">
					<xsl:value-of select="'RequestQuote'"/>
				</xsl:when>
				<xsl:when test="$view='reporting' and contains($msg.type, 'Confirm')">
					<xsl:text>TradeCreated</xsl:text>
				</xsl:when>
				<xsl:otherwise>
					<xsl:value-of select="$msg.type"/>
				</xsl:otherwise>
			</xsl:choose>
		</xsl:attribute>
        </xsl:template>

	<!-- support routines -->

	<xsl:template match="node()" mode="apply-view">
		<!--
		<xsl:comment>apply-view</xsl:comment>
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
		<xsl:comment>Do apply, loc name=<xsl:value-of select="local-name(.)"/></xsl:comment>
		-->
		<xsl:element name="{local-name(.)}" namespace="{$ns}">
			<xsl:copy-of select="@*"/>
			<xsl:apply-templates mode="apply-view"/>
		</xsl:element>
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
				<xsl:element name="{local-name(.)}" namespace="{$ns}">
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
		<xsl:if test="$view='confirmation' or $myid=$fid">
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
		<xsl:apply-templates mode="apply-view" select="."/>
        </xsl:template>

	<xsl:template match="*:adjustableDate" mode="adj.date">
		<xsl:element name="{local-name(.)}" namespace="{$ns}">
			<xsl:copy-of select="@*"/>
			<xsl:apply-templates mode="adj.date"/>
		</xsl:element>
        </xsl:template>

	<xsl:template match="*" mode="adj.date">
		<!--
		<xsl:comment>adj.date on <xsl:value-of select="local-name(.)"/></xsl:comment>
		-->
		<xsl:element name="{local-name(.)}" namespace="{$ns}">
			<xsl:copy-of select="@*"/>
			<xsl:choose>
				<xsl:when test="$view='pretrade'">
					<!-- strip out the adjustments -->
					<xsl:apply-templates mode="apply-view" select="*:unadjustedDate"/>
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

	<xsl:template match="*:amount" mode="apply-view">
		<xsl:apply-templates mode="skip-in-pretrade" select="."/>
        </xsl:template>

	<xsl:template match="*:party" mode="apply-view">
		<xsl:apply-templates mode="skip-in-pretrade" select="."/>
        </xsl:template>

	<xsl:template match="*:effectiveDate" mode="apply-view">
		<xsl:apply-templates mode="keep-in-confirmation" select="."/>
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

	<xsl:template match="*:latestExerciseTime|*:latestExerciseTimeType" mode="apply-view">
		<xsl:apply-templates mode="keep-in-confirmation" select="."/>
        </xsl:template>

	<xsl:template match="*:equityExpirationTimeType" mode="apply-view">
		<xsl:apply-templates mode="keep-in-confirmation" select="."/>
        </xsl:template>

	<xsl:template match="*:equityValuation" mode="apply-view">
		<xsl:apply-templates mode="keep-in-confirmation" select="."/>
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

	<xsl:template match="*:numberOfOptions|*:optionEntitlement" mode="apply-view">
		<xsl:apply-templates mode="skip-in-pretrade" select="."/>
        </xsl:template>

	<!-- CD definitions -->

	<xsl:template match="*:feeLeg|*:protectionTerms" mode="apply-view">
		<xsl:apply-templates mode="skip-in-pretrade" select="."/>
        </xsl:template>

	<xsl:template match="*:creditEventNotice" mode="apply-view">
		<xsl:apply-templates mode="keep-in-confirmation" select="."/>
        </xsl:template>

	<xsl:template match="*:physicalSettlementPeriod|*:deliverableObligations|*:escrow" mode="apply-view">
		<xsl:apply-templates mode="keep-in-confirmation" select="."/>
        </xsl:template>

	<!-- IRD definitions -->
	<xsl:template match="*:paymentDates|*:resetDates|*:dayCountFraction" mode="apply-view">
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


	<!-- swaptions -->
	<xsl:template match="*:earliestExerciseTime|*:expirationTime|*:exerciseProcedure|*:cashSettlementValuationTime|*:cashSettlementPaymentDate|*:parYieldCurveUnadjustedMethod" mode="apply-view">
		<xsl:apply-templates mode="keep-in-confirmation" select="."/>
        </xsl:template>

	<xsl:template match="*:premium/*:paymentDate" mode="apply-view">
		<xsl:apply-templates mode="skip-in-pretrade" select="."/>
        </xsl:template>

	<xsl:template match="*:cashSettlement|*:premium" mode="apply-view">
		<xsl:apply-templates mode="skip-in-pretrade" select="."/>
        </xsl:template>

	<xsl:template match="*:relevantUnderlyingDate|*:exerciseNotice|*:followUpConfirmation" mode="apply-view">
		<xsl:apply-templates mode="keep-in-confirmation" select="."/>
        </xsl:template>

	<!-- cash flow matching -->

	<xsl:template match="*:tradeDetails" mode="apply-view">
		<xsl:apply-templates mode="copy" select="."/>
	</xsl:template>

	<!-- skip all processing, just copy in the right namespace -->
	<xsl:template match="*" mode="copy">
		<xsl:element name="{local-name(.)}" namespace="{$ns}">
			<xsl:copy-of select="@*"/>
			<xsl:apply-templates mode="copy"/>
		</xsl:element>
	</xsl:template>

	<xsl:template match="node()" mode="copy" priority="-1">
		<xsl:copy-of select="."/>
	</xsl:template>



</xsl:stylesheet>
