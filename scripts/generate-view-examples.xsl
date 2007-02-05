<?xml version="1.0" encoding="UTF-8"?>

<!--Script to add the version information to the schema and to example files -->
<xsl:stylesheet version="1.0" 
	xmlns:xsl="http://www.w3.org/1999/XSL/Transform" 
	xmlns:common="http://exslt.org/common" 
	xmlns:xsi="http://www.w3.org/2001/XMLSchema-instance" 
	xmlns:xsd="http://www.w3.org/2001/XMLSchema" 
	xmlns:view="http://www.fpml.org/views" 
	xmlns="http://www.fpml.org/2007/FpML-4-3"
	xmlns:fpml="http://www.fpml.org/2007/FpML-4-3"
	exclude-result-prefixes="common xsd xsi view fpml"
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

	<xsl:template match="fpml:FpML" mode="go">
		<xsl:comment>Apply view. NS is <xsl:value-of select="$ns"/></xsl:comment>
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
			<xsl:apply-templates mode="apply-view"/>
		</xsl:element>
        </xsl:template>

	<xsl:template match="fpml:FpML" mode="message.type">
		<xsl:variable name="msg.type" select="@xsi:type"/>
		<xsl:attribute name="xsi:type">
			<xsl:choose>
				<xsl:when test="$view='confirmation' and $msg.type='DataDocument'">
					<xsl:value-of select="'RequestTradeConfirmation'"/>
				</xsl:when>
				<xsl:when test="$view='confirmation'">
					<xsl:value-of select="$msg.type"/>
				</xsl:when>
				<xsl:when test="$view='pretrade'">
					<xsl:value-of select="'RequestQuote'"/>
				</xsl:when>
				<xsl:otherwise>TradeCreated</xsl:otherwise>
			</xsl:choose>
		</xsl:attribute>
        </xsl:template>

	<!-- support routines -->

	<xsl:template match="node()" mode="apply-view">
		<xsl:apply-templates mode="do-apply" select="."/>
        </xsl:template>

	<xsl:template match="node()" mode="do-apply" priority="-1">
		<xsl:copy-of select="."/>
        </xsl:template>

	<xsl:template match="*" mode="do-apply">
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
		<xsl:comment>Keep in view - view:<xsl:value-of select="$view"/>; pretrade: <xsl:value-of select="boolean($pretrade)"/></xsl:comment>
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
		<xsl:apply-templates mode="keep-in-view" select=".">
			<xsl:with-param name="reporting" select="true()"/>
			<xsl:with-param name="confirmation" select="true()"/>
		</xsl:apply-templates>
        </xsl:template>

	<!-- cross-product support -->

	<xsl:template match="fpml:trade" mode="apply-view">
		<xsl:choose>
			<xsl:when test="$view='pretrade'">
				<!-- strip out the trade level, just return the product -->
				<xsl:apply-templates mode="apply-view" select="*[2]"/>
			</xsl:when>
			<xsl:otherwise>
				<xsl:apply-templates mode="do-apply"/>
			</xsl:otherwise>
		</xsl:choose>
        </xsl:template>

	<xsl:template match="fpml:tradeId" mode="apply-view">
		<xsl:choose>
			<xsl:when test="$view='reporting'">
				<!-- strip out the scheme attribute -->
				<xsl:element name="{local-name(.)}" namespace="{$ns}">
					<xsl:copy-of select="text()"/>
				</xsl:element>
			</xsl:when>
			<xsl:otherwise>
				<xsl:apply-templates mode="do-apply"/>
			</xsl:otherwise>
		</xsl:choose>
        </xsl:template>

	<!-- shared -->

	<xsl:template match="fpml:effectiveDate|fpml:terminationDate" mode="apply-view">
		<xsl:apply-templates mode="adj.date" select="."/>
        </xsl:template>

	<xsl:template match="*" mode="adj.date">
		<xsl:element name="{local-name(.)}" namespace="{$ns}">
			<xsl:choose>
				<xsl:when test="$view='pretrade'">
					<!-- strip out the adjustments -->
					<xsl:apply-templates mode="apply-view" select="unadjustedDate"/>
				</xsl:when>
				<xsl:when test="$view='confirmation'">
					<!-- strip out the adjusted date -->
					<xsl:apply-templates mode="apply-view" select="unadjustedDate|dateAdjustments"/>
				</xsl:when>
				<xsl:otherwise>
					<xsl:apply-templates mode="apply-view" select="node()"/>
				</xsl:otherwise>
			</xsl:choose>
		</xsl:element>
        </xsl:template>

	<xsl:template match="fpml:dateAdjustments|fpml:calculationPeriodDatesAdjustments" mode="apply-view">
		<xsl:apply-templates mode="skip-in-pretrade" select="."/>
        </xsl:template>

	<xsl:template match="fpml:receiverPartyReference" mode="apply-view">
		<xsl:apply-templates mode="keep-in-confirmation" select="."/>
        </xsl:template>

	<xsl:template match="fpml:amount" mode="apply-view">
		<xsl:apply-templates mode="skip-in-pretrade" select="."/>
        </xsl:template>

	<xsl:template match="fpml:party" mode="apply-view">
		<xsl:apply-templates mode="skip-in-pretrade" select="."/>
        </xsl:template>

	<!-- CD definitions -->
	<xsl:template match="fpml:generalTerms/fpml:effectiveDate" mode="apply-view">
		<xsl:apply-templates mode="skip-in-pretrade" select="."/>
        </xsl:template>

	<xsl:template match="fpml:sellerPartyReference|fpml:buyerPartyReference" mode="apply-view">
		<xsl:apply-templates mode="skip-in-pretrade" select="."/>
        </xsl:template>

	<xsl:template match="fpml:feeLeg|fpml:protectionTerms" mode="apply-view">
		<xsl:apply-templates mode="skip-in-pretrade" select="."/>
        </xsl:template>

	<!-- IRD definitions -->
	<xsl:template match="fpml:paymentDates|fpml:resetDates|fpml:dayCountFraction" mode="apply-view">
		<xsl:apply-templates mode="skip-in-pretrade"/>
        </xsl:template>

	<xsl:template match="fpml:rollConvention" mode="apply-view">
		<xsl:apply-templates mode="keep-in-confirmation" select="."/>
        </xsl:template>

	<xsl:template match="fpml:notionalStepSchedule" mode="apply-view">
		<xsl:element name="{local-name(.)}" namespace="{$ns}">
			<xsl:apply-templates select="fpml:initialValue|fpml:step" mode="skip-in-pretrade"/>
			<xsl:apply-templates mode="apply-view" select="currency"/>
		</xsl:element>
        </xsl:template>

</xsl:stylesheet>
