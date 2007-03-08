<%response.buffer=true%>
<html>
<head>
<TITLE>FpML FX Component Definitions</TITLE>
<% 
if Request.Cookies("FpML").HasKeys then
%>
<!-- Cookies are present -->
<%		
else 
%>

<%
	response.redirect "../../../registration.asp"
end if
%>


<STYLE TYPE="text/css">

	H1 {	color:blue;
		font-family: sans-serif;
	}
	H2 {	color:blue;
		font-family: sans-serif;
	}
	H3 {	color:blue;
		font-family: sans-serif;
	}
	</STYLE>
</HEAD>
<BODY>
<H1 ALIGN="LEFT">FpML FX Component Definitions<br>Working Draft 30 January 2002</H1>
<H2 ALIGN="LEFT">Version:
			3.0<br>
</H2>
<H4 ALIGN="LEFT">This version:
			<i>http://www.fpml.org/spec/2002/wd-fpml-fx-componentDefinitions-3-0-2002-01-30</i>
</H4>
<H4 ALIGN="LEFT">Latest version:
			<A HREF="http://www.fpml.org/spec/fpml-3-0"><i>http://www.fpml.org/spec/fpml-3-0</i></A>
</H4>
<H4 ALIGN="LEFT">Previous version:
			<i>N/A</i>
</H4>
<br>
<br>
<br>
<br>
		<P>Copyright 1999 - 2002.  All rights reserved.</P>
		<P>Financial Products Markup Language is subject to the FpML Public License.</P>
	<P>
			A copy of this license is available at <A href="http://www.fpml.org/documents/license">http://www.fpml.org/documents/license</A>
</P>
<br>
<br>
<br>
<br>
<B>DTD:</B>wd-fpml-dtd-fx-3-0-2002-01-30.dtd<H2>Entity Definitions</H2>
<H3>
<A NAME="FpML_Address"></A><FONT FACE="Courier New,Courier">FpML_Address</FONT>
</H3>
<FONT FACE="Arial,Times Roman" SIZE="-1">
<BR>
<B><I>Description:</I></B>
<BR>
<BR>
<P>An entity that represents a physical postal address</P>
</FONT><FONT FACE="Arial,Times Roman" SIZE="-1">
<P>
<BR>
<B><I>Figure:</I></B>
</P>
<P>
<BR>
<IMG SRC="images\FpML_Address.gif"></P>
</FONT><FONT FACE="Arial,Times Roman" SIZE="-1">
<P>
<BR>
<B><I>Contents:</I></B>
</P>
</FONT><FONT FACE="Courier New,Courier" SIZE="-1">
			<BR>
<B>streetAddress</B>
  (zero or more occurrences; contains the sub-element(s) defined by exactly one occurrence of the entity <A HREF="fx-componentDefinitions.asp#FpML_StreetAddress">FpML_StreetAddress</A>)
  <UL>
<UL>
<BR>
</UL>
<LI>
<P>The set of street and building number information that identifies a postal address within a city.</P>
</LI>
</UL>
			<BR>
<B>city</B>
  (zero or one occurrence; of type <i>string</i>)
  <UL>
<UL>
<BR>
</UL>
<LI>
<P>The city component of a postal address.</P>
</LI>
</UL>
			<BR>
<B>state</B>
  (zero or one occurrence; of type <i>string</i>)
  <UL>
<UL>
<BR>
</UL>
<LI>
<P>A country subdivision used in postal addresses in some countries. For example, US states, Canadian provinces, Swiss cantons.</P>
</LI>
</UL>
			<BR>
<B>country</B>
  (zero or one occurrence; of type <i>string</i>, an enumerated domain value defined by <i<i><A href="schemeDefinitions.asp#countryScheme">countryScheme</A></i>)
   <UL>
<UL>
<BR>
</UL>
<LI>
<P>The ISO 3166 standard code for the country within which the postal address is located.</P>
</LI>
</UL>
			<BR>
<B>postalCode</B>
  (zero or one occurrence; of type <i>string</i>)
  <UL>
<UL>
<BR>
</UL>
<LI>
<P>The code, required for computerised mail sorting systems, that is allocated to a physical address by a national postal authority.</P>
</LI>
</UL>
		</FONT><FONT FACE="Arial,Times Roman" SIZE="-1">
<P>
<BR>
<B><I>Used by:</I></B>
</P>
</FONT><FONT FACE="Courier New,Courier" SIZE="-1">
<P>
<BR>
<A href="dataDictionary.asp#routingAddress">routingAddress</A>
</P>
</FONT><FONT FACE="Arial,Times Roman" SIZE="-1">
<P>
<BR>
<B><I>DTD Fragment:</I></B>
</P>
</FONT><FONT FACE="Courier New,Courier" SIZE="-1">
<P>
<BR>&lt;!ENTITY % FpML_Address "streetAddress* , city? , state? , country? , postalCode?"&gt;</P>
<BR>
</FONT>
<HR ALIGN="CENTER">
<H3>
<A NAME="FpML_CurrencyFlow"></A><FONT FACE="Courier New,Courier">FpML_CurrencyFlow</FONT>
</H3>
<FONT FACE="Arial,Times Roman" SIZE="-1">
<BR>
<B><I>Description:</I></B>
<BR>
<BR>
<P>An entity that is based upon the FpML_Payment entity, this allows for settlement instructions to be included as well.  This entity, which represents the payment of an amount of currency from one party to another, is one of the key ingredients used for representing a standard foreign exchange transaction.</P>
</FONT><FONT FACE="Arial,Times Roman" SIZE="-1">
<P>
<BR>
<B><I>Figure:</I></B>
</P>
<P>
<BR>
<IMG SRC="images\FpML_CurrencyFlow.gif"></P>
</FONT><FONT FACE="Arial,Times Roman" SIZE="-1">
<P>
<BR>
<B><I>Contents:</I></B>
</P>
</FONT><FONT FACE="Courier New,Courier" SIZE="-1">
			<BR>
<B>inherited element(s)</B> (this entity inherits the element(s) defined by
  exactly one occurrence of the entity <A HREF="#FpML_Payment">FpML_Payment</A>)
  <UL>
<UL>
<BR>
</UL>
<LI>
<P>An entity for defining a payment between two parties.</P>
</LI>
</UL>
			<BR>
<B>settlementInformation</B>
  (zero or one occurrence; contains the sub-element(s) defined by exactly one occurrence of the entity <A HREF="fx-componentDefinitions.asp#FpML_SettlementInformation">FpML_SettlementInformation</A>)
  <UL>
<UL>
<BR>
</UL>
<LI>
<P>The information required to settle a currency payment that results from a trade.</P>
</LI>
</UL>
		</FONT><FONT FACE="Arial,Times Roman" SIZE="-1">
<P>
<BR>
<B><I>Used by:</I></B>
</P>
</FONT><FONT FACE="Courier New,Courier" SIZE="-1">
<P>
<BR>
<A href="dataDictionary.asp#exchangedCurrency1">exchangedCurrency1</A>
<BR>
<A href="dataDictionary.asp#exchangedCurrency2">exchangedCurrency2</A>
</P>
</FONT><FONT FACE="Arial,Times Roman" SIZE="-1">
<P>
<BR>
<B><I>DTD Fragment:</I></B>
</P>
</FONT><FONT FACE="Courier New,Courier" SIZE="-1">
<P>
<BR>&lt;!ENTITY % FpML_CurrencyFlow "%FpML_Payment; , settlementInformation?"&gt;</P>
<BR>
</FONT>
<HR ALIGN="CENTER">
<H3>
<A NAME="FpML_ExpiryDateTime"></A><FONT FACE="Courier New,Courier">FpML_ExpiryDateTime</FONT>
</H3>
<FONT FACE="Arial,Times Roman" SIZE="-1">
<BR>
<B><I>Description:</I></B>
<BR>
<BR>
<P>An entity that describes the date and time in a location of the option expiry.  In the case of American options this is the latest possible expiry date and time.</P>
</FONT><FONT FACE="Arial,Times Roman" SIZE="-1">
<P>
<BR>
<B><I>Figure:</I></B>
</P>
<P>
<BR>
<IMG SRC="images\FpML_ExpiryDateTime.gif"></P>
</FONT><FONT FACE="Arial,Times Roman" SIZE="-1">
<P>
<BR>
<B><I>Contents:</I></B>
</P>
</FONT><FONT FACE="Courier New,Courier" SIZE="-1">
			<BR>
<B>expiryDate</B>
  (exactly one occurrence; of type <i>date</i>)
  <UL>
<UL>
<BR>
</UL>
<LI>
<P>Represents a standard expiry date as defined for an FX OTC option.</P>
</LI>
</UL>
			<BR>
<B>inherited element(s)</B> (this entity inherits the element(s) defined by
  exactly one occurrence of the entity <A HREF="#FpML_BusinessCenterTime">FpML_BusinessCenterTime</A>)
  <UL>
<UL>
<BR>
</UL>
<LI>
<P>An entity for defining a time with respect to a business center location. For example, 11:00 am London time.</P>
</LI>
</UL>
			<BR>
<B>cutName</B>
  (zero or one occurrence; of type <i>string</i>, an enumerated domain value defined by <i<i><A href="schemeDefinitions.asp#cutNameScheme">cutNameScheme</A></i>)
   <UL>
<UL>
<BR>
</UL>
<LI>
<P>Allows for an expiryDateTime cut to be described by name.</P>
</LI>
</UL>
		</FONT><FONT FACE="Arial,Times Roman" SIZE="-1">
<P>
<BR>
<B><I>Used by:</I></B>
</P>
</FONT><FONT FACE="Courier New,Courier" SIZE="-1">
<P>
<BR>
<A href="dataDictionary.asp#expiryDateTime">expiryDateTime</A>
</P>
</FONT><FONT FACE="Arial,Times Roman" SIZE="-1">
<P>
<BR>
<B><I>DTD Fragment:</I></B>
</P>
</FONT><FONT FACE="Courier New,Courier" SIZE="-1">
<P>
<BR>&lt;!ENTITY % FpML_ExpiryDateTime "expiryDate , %FpML_BusinessCenterTime; , cutName?"&gt;</P>
<BR>
</FONT>
<HR ALIGN="CENTER">
<H3>
<A NAME="FpML_FXAmericanTrigger"></A><FONT FACE="Courier New,Courier">FpML_FXAmericanTrigger</FONT>
</H3>
<FONT FACE="Arial,Times Roman" SIZE="-1">
<BR>
<B><I>Description:</I></B>
<BR>
<BR>
<P>An entity that defines a particular type of payout in an FX OTC exotic option.  An American trigger occurs if the trigger criteria are met at any time from the initiation to the maturity of the option.</P>
</FONT><FONT FACE="Arial,Times Roman" SIZE="-1">
<P>
<BR>
<B><I>Figure:</I></B>
</P>
<P>
<BR>
<IMG SRC="images\FpML_FXAmericanTrigger.gif"></P>
</FONT><FONT FACE="Arial,Times Roman" SIZE="-1">
<P>
<BR>
<B><I>Contents:</I></B>
</P>
</FONT><FONT FACE="Courier New,Courier" SIZE="-1">
			<BR>
<B>touchCondition</B>
  (exactly one occurrence; of type <i>string</i>, an enumerated domain value defined by <i<i><A href="schemeDefinitions.asp#touchConditionScheme">touchConditionScheme</A></i>)
   <UL>
<UL>
<BR>
</UL>
<LI>
<P>The binary condition that applies to an American-style trigger. There can only be two domain values for this element: "touch" or "no touch".</P>
</LI>
</UL>
			<BR>
<B>quotedCurrencyPair</B>
  (exactly one occurrence; contains the sub-element(s) defined by exactly one occurrence of the entity <A HREF="fx-componentDefinitions.asp#FpML_QuotedCurrencyPair">FpML_QuotedCurrencyPair</A>)
  <UL>
<UL>
<BR>
</UL>
<LI>
<P>Defines the two currencies for an FX trade and the quotation relationship between the two currencies.</P>
</LI>
</UL>
			<BR>
<B>triggerRate</B>
  (exactly one occurrence; of type <i>string</i>)
  <UL>
<UL>
<BR>
</UL>
<LI>
<P>The market rate is observed relative to the trigger rate, and if it is found to be on the predefined side of (above or below) the trigger rate, a trigger event is deemed to have occurred.</P>
</LI>
</UL>
			<BR>
<B>informationSource</B>
  (one or more occurrences; contains the sub-element(s) defined by exactly one occurrence of the entity <A HREF="shared-componentDefinitions.asp#FpML_InformationSource">FpML_InformationSource</A>)
  <UL>
<UL>
<BR>
</UL>
<LI>
<P>The information source where a published or displayed market rate will be obtained, e.g. Telerate Page 3750.</P>
</LI>
</UL>
			<BR>
<B>observationStartDate</B>
  (zero or one occurrence; of type <i>date</i>)
  <UL>
<UL>
<BR>
</UL>
<LI>
<P>The start of the period over which observations are made to determine whether a trigger event has occurred.</P>
</LI>
</UL>
			<BR>
<B>observationEndDate</B>
  (zero or one occurrence; of type <i>date</i>)
  <UL>
<UL>
<BR>
</UL>
<LI>
<P>The end of the period over which observations are made to determine whether a trigger event has occurred.</P>
</LI>
</UL>
		</FONT><FONT FACE="Arial,Times Roman" SIZE="-1">
<P>
<BR>
<B><I>Used by:</I></B>
</P>
</FONT><FONT FACE="Courier New,Courier" SIZE="-1">
<P>
<BR>
<A href="dataDictionary.asp#fxAmericanTrigger">fxAmericanTrigger</A>
</P>
</FONT><FONT FACE="Arial,Times Roman" SIZE="-1">
<P>
<BR>
<B><I>DTD Fragment:</I></B>
</P>
</FONT><FONT FACE="Courier New,Courier" SIZE="-1">
<P>
<BR>&lt;!ENTITY % FpML_FXAmericanTrigger "touchCondition , quotedCurrencyPair , triggerRate , informationSource+ , observationStartDate? , observationEndDate?"&gt;</P>
<BR>
</FONT>
<HR ALIGN="CENTER">
<H3>
<A NAME="FpML_FXAverageRateObservationDate"></A><FONT FACE="Courier New,Courier">FpML_FXAverageRateObservationDate</FONT>
</H3>
<FONT FACE="Arial,Times Roman" SIZE="-1">
<BR>
<B><I>Description:</I></B>
<BR>
<BR>
<P>An entity that, for average rate options, is used to describe each specific observation date, as opposed to a parametric frequency of rate observations.</P>
</FONT><FONT FACE="Arial,Times Roman" SIZE="-1">
<P>
<BR>
<B><I>Figure:</I></B>
</P>
<P>
<BR>
<IMG SRC="images\FpML_FXAverageRateObservationDate.gif"></P>
</FONT><FONT FACE="Arial,Times Roman" SIZE="-1">
<P>
<BR>
<B><I>Contents:</I></B>
</P>
</FONT><FONT FACE="Courier New,Courier" SIZE="-1">
			<BR>
<B>observationDate</B>
  (exactly one occurrence; of type <i>date</i>)
  <UL>
<UL>
<BR>
</UL>
<LI>
<P>A specific date for which an observation against a particular rate will be made and will be used for subsequent computations.</P>
</LI>
</UL>
			<BR>
<B>averageRateWeightingFactor</B>
  (exactly one occurrence; of type <i>string</i>)
  <UL>
<UL>
<BR>
</UL>
<LI>
<P>An optional factor that can be used for weighting certain observation dates.  Typically, firms will weight each date with a factor of 1 if there are standard, unweighted adjustments.</P>
</LI>
</UL>
		</FONT><FONT FACE="Arial,Times Roman" SIZE="-1">
<P>
<BR>
<B><I>Used by:</I></B>
</P>
</FONT><FONT FACE="Courier New,Courier" SIZE="-1">
<P>
<BR>
<A href="dataDictionary.asp#averageRateObservationDate">averageRateObservationDate</A>
</P>
</FONT><FONT FACE="Arial,Times Roman" SIZE="-1">
<P>
<BR>
<B><I>DTD Fragment:</I></B>
</P>
</FONT><FONT FACE="Courier New,Courier" SIZE="-1">
<P>
<BR>&lt;!ENTITY % FpML_FXAverageRateObservationDate "observationDate , averageRateWeightingFactor"&gt;</P>
<BR>
</FONT>
<HR ALIGN="CENTER">
<H3>
<A NAME="FpML_FXAverageRateObservationSchedule"></A><FONT FACE="Courier New,Courier">FpML_FXAverageRateObservationSchedule</FONT>
</H3>
<FONT FACE="Arial,Times Roman" SIZE="-1">
<BR>
<B><I>Description:</I></B>
<BR>
<BR>
<P>An entity that describes average rate options rate observations.  This is used to describe a parametric frequency of rate observations against a particular rate.  Typical frequencies might include daily, every Friday, etc.</P>
</FONT><FONT FACE="Arial,Times Roman" SIZE="-1">
<P>
<BR>
<B><I>Figure:</I></B>
</P>
<P>
<BR>
<IMG SRC="images\FpML_FXAverageRateObservationSchedule.gif"></P>
</FONT><FONT FACE="Arial,Times Roman" SIZE="-1">
<P>
<BR>
<B><I>Contents:</I></B>
</P>
</FONT><FONT FACE="Courier New,Courier" SIZE="-1">
			<BR>
<B>observationStartDate</B>
  (exactly one occurrence; of type <i>date</i>)
  <UL>
<UL>
<BR>
</UL>
<LI>
<P>The start of the period over which observations are made to determine whether a trigger event has occurred.</P>
</LI>
</UL>
			<BR>
<B>observationEndDate</B>
  (exactly one occurrence; of type <i>date</i>)
  <UL>
<UL>
<BR>
</UL>
<LI>
<P>The end of the period over which observations are made to determine whether a trigger event has occurred.</P>
</LI>
</UL>
			<BR>
<B>calculationPeriodFrequency</B>
  (exactly one occurrence; contains the sub-element(s) defined by exactly one occurrence of the entity <A HREF="shared-componentDefinitions.asp#FpML_CalculationPeriodFrequency">FpML_CalculationPeriodFrequency</A>)
  <UL>
<UL>
<BR>
</UL>
<LI>
<P>The frequency at which calculation period end dates occur within the regular part of the calculation period schedule and their roll date convention.</P>
</LI>
</UL>
		</FONT><FONT FACE="Arial,Times Roman" SIZE="-1">
<P>
<BR>
<B><I>Used by:</I></B>
</P>
</FONT><FONT FACE="Courier New,Courier" SIZE="-1">
<P>
<BR>
<A href="dataDictionary.asp#averageRateObservationSchedule">averageRateObservationSchedule</A>
</P>
</FONT><FONT FACE="Arial,Times Roman" SIZE="-1">
<P>
<BR>
<B><I>DTD Fragment:</I></B>
</P>
</FONT><FONT FACE="Courier New,Courier" SIZE="-1">
<P>
<BR>&lt;!ENTITY % FpML_FXAverageRateObservationSchedule "observationStartDate , observationEndDate , calculationPeriodFrequency"&gt;</P>
<BR>
</FONT>
<HR ALIGN="CENTER">
<H3>
<A NAME="FpML_FXAverageRateOption"></A><FONT FACE="Courier New,Courier">FpML_FXAverageRateOption</FONT>
</H3>
<FONT FACE="Arial,Times Roman" SIZE="-1">
<BR>
<B><I>Description:</I></B>
<BR>
<BR>
<P>An entity that is used for an option whose payout is based on the average of the price of the underlying over a specific period of time.  The payout is the difference between the predetermined, fixed strike price and the average of spot rates observed and is used for hedging against prevailing spot rates over a given time period.</P>
</FONT><FONT FACE="Arial,Times Roman" SIZE="-1">
<P>
<BR>
<B><I>Figure:</I></B>
</P>
<P>
<BR>
<IMG SRC="images\FpML_FXAverageRateOption.gif"></P>
</FONT><FONT FACE="Arial,Times Roman" SIZE="-1">
<P>
<BR>
<B><I>Contents:</I></B>
</P>
</FONT><FONT FACE="Courier New,Courier" SIZE="-1">
			<BR>
<B>inherited element(s)</B> (this entity inherits the element(s) defined by
  exactly one occurrence of the entity <A HREF="#FpML_Product">FpML_Product</A>)
  <UL>
<UL>
<BR>
</UL>
<LI>
<P>The base entity which all FpML products extend.</P>
</LI>
</UL>
			<BR>
<B>buyerPartyReference</B>
  (exactly one occurrence; an <i>empty</i> element containing an <i>href</i> attribute)
  <UL>
<UL>
<BR>
</UL>
<LI>
<P>A pointer style reference to a party identifier defined elsewhere in the document. The party referenced is the buyer of the instrument.</P>
</LI>
</UL>
			<BR>
<B>sellerPartyReference</B>
  (exactly one occurrence; an <i>empty</i> element containing an <i>href</i> attribute)
  <UL>
<UL>
<BR>
</UL>
<LI>
<P>A pointer style reference to a party identifier defined elsewhere in the document. The party referenced is the seller of the instrument.</P>
</LI>
</UL>
			<BR>
<B>expiryDateTime</B>
  (exactly one occurrence; contains the sub-element(s) defined by exactly one occurrence of the entity <A HREF="fx-componentDefinitions.asp#FpML_ExpiryDateTime">FpML_ExpiryDateTime</A>)
  <UL>
<UL>
<BR>
</UL>
<LI>
<P>The date and time in a location of the option expiry. In the case of american options this is the latest possible expiry date and time.</P>
</LI>
</UL>
			<BR>
<B>exerciseStyle</B>
  (exactly one occurrence; of type <i>string</i>, an enumerated domain value defined by <i<i><A href="schemeDefinitions.asp#exerciseStyleScheme">exerciseStyleScheme</A></i>)
   <UL>
<UL>
<BR>
</UL>
<LI>
<P>The manner in which the option can be exercised.</P>
</LI>
</UL>
			<BR>
<B>fxOptionPremium</B>
  (zero or more occurrences; contains the sub-element(s) defined by exactly one occurrence of the entity <A HREF="fx-componentDefinitions.asp#FpML_FXOptionPremium">FpML_FXOptionPremium</A>)
  <UL>
<UL>
<BR>
</UL>
<LI>
<P>Premium amount or premium installment amount for an option.</P>
</LI>
</UL>
			<BR>
<B>valueDate</B>
  (exactly one occurrence; of type <i>date</i>)
  <UL>
<UL>
<BR>
</UL>
<LI>
<P>The date on which both currencies traded will settle.</P>
</LI>
</UL>
			<BR>
<B>putCurrencyAmount</B>
  (exactly one occurrence; contains the sub-element(s) defined by exactly one occurrence of the entity <A HREF="shared-componentDefinitions.asp#FpML_Money">FpML_Money</A>)
  <UL>
<UL>
<BR>
</UL>
<LI>
<P>The currency amount that the option gives the right to sell.</P>
</LI>
</UL>
			<BR>
<B>callCurrencyAmount</B>
  (exactly one occurrence; contains the sub-element(s) defined by exactly one occurrence of the entity <A HREF="shared-componentDefinitions.asp#FpML_Money">FpML_Money</A>)
  <UL>
<UL>
<BR>
</UL>
<LI>
<P>The currency amount that the option gives the right to buy.</P>
</LI>
</UL>
			<BR>
<B>fxStrikePrice</B>
  (exactly one occurrence; contains the sub-element(s) defined by exactly one occurrence of the entity <A HREF="fx-componentDefinitions.asp#FpML_FXStrikePrice">FpML_FXStrikePrice</A>)
  <UL>
<UL>
<BR>
</UL>
<LI>
<P>TBA</P>
</LI>
</UL>
			<BR>
<B>spotRate</B>
  (zero or one occurrence; of type <i>string</i>)
  <UL>
<UL>
<BR>
</UL>
<LI>
<P>An optional element used for FX forwards and certain types of FX OTC options.  For deals consumated in the FX Forwards Market, this represents the current market rate for a particular currency pair.  For barrier and digital/binary options, it can be useful to include the spot rate at the time the option was executed to make it easier to know whether the option needs to move "up" or "down" to be triggered.</P>
</LI>
</UL>
			<BR>
<B>payoutCurrency</B>
  (exactly one occurrence; of type <i>string</i>, an enumerated domain value defined by <i<i><A href="schemeDefinitions.asp#currencyScheme">currencyScheme</A></i>)
   <UL>
<UL>
<BR>
</UL>
<LI>
<P>The ISO code of the currency in which a payout (if any) is to be made when a trigger is hit on a digital or barrier option.</P>
</LI>
</UL>
			<BR>
<B>averageRateQuoteBasis</B>
  (exactly one occurrence; of type <i>string</i>, an enumerated domain value defined by <i<i><A href="schemeDefinitions.asp#strikeQuoteBasisScheme">strikeQuoteBasisScheme</A></i>)
   <UL>
<UL>
<BR>
</UL>
<LI>
<P>The method by which the average rate that is being observed is quoted.</P>
</LI>
</UL>
			<BR>
<B>precision</B>
  (zero or one occurrence; of type <i>nonNegativeInteger</i>)
  <UL>
<UL>
<BR>
</UL>
<LI>
<P>Specifies the rounding precision in terms of a number of decimal places. Note how a percentage rate rounding of 5 decimal places is expressed as a rounding precision of 7 in the FpML document since the percentage is expressed as a decimal, e.g. 9.876543% (or 0.09876543) being rounded to the nearest 5 decimal places is 9.87654% (or 0.0987654).</P>
</LI>
</UL>
			<BR>
<B>payoutFormula</B>
  (zero or one occurrence; of type <i>string</i>)
  <UL>
<UL>
<BR>
</UL>
<LI>
<P>The description of the mathematical computation for how the payout is computed.</P>
</LI>
</UL>
			<BR>
<B>primaryRateSource</B>
  (exactly one occurrence; contains the sub-element(s) defined by exactly one occurrence of the entity <A HREF="shared-componentDefinitions.asp#FpML_InformationSource">FpML_InformationSource</A>)
  <UL>
<UL>
<BR>
</UL>
<LI>
<P>The primary source for where the rate observation will occur.  Will typically be either a page or a reference bank published rate.</P>
</LI>
</UL>
			<BR>
<B>secondaryRateSource</B>
  (zero or one occurrence; contains the sub-element(s) defined by exactly one occurrence of the entity <A HREF="shared-componentDefinitions.asp#FpML_InformationSource">FpML_InformationSource</A>)
  <UL>
<UL>
<BR>
</UL>
<LI>
<P>An alternative, or secondary, source for where the rate observation will occur.  Will typically be either a page or a reference bank published rate.</P>
</LI>
</UL>
			<BR>
<B>fixingTime</B>
  (exactly one occurrence; contains the sub-element(s) defined by exactly one occurrence of the entity <A HREF="shared-componentDefinitions.asp#FpML_BusinessCenterTime">FpML_BusinessCenterTime</A>)
  <UL>
<UL>
<BR>
</UL>
<LI>
<P>The time at which the spot currency exchange rate will be observed.  It is specified as a time in a specific business center, e.g. 11:00 am London time.</P>
</LI>
</UL>
			<BR>Either<UL>
<BR>
<B>averageRateObservationSchedule</B>
  (exactly one occurrence; contains the sub-element(s) defined by exactly one occurrence of the entity <A HREF="fx-componentDefinitions.asp#FpML_FXAverageRateObservationSchedule">FpML_FXAverageRateObservationSchedule</A>)
  <UL>
<UL>
<BR>
</UL>
<LI>
<P>Parametric schedule of rate observations.</P>
</LI>
</UL>
</UL>
<BR>Or<UL>
<BR>
<B>averageRateObservationDate</B>
  (one or more occurrences; contains the sub-element(s) defined by exactly one occurrence of the entity <A HREF="fx-componentDefinitions.asp#FpML_FXAverageRateObservationDate">FpML_FXAverageRateObservationDate</A>)
  <UL>
<UL>
<BR>
</UL>
<LI>
<P>One of more specific rate observation dates.</P>
</LI>
</UL>
</UL>
			<BR>
<B>observedRates</B>
  (zero or more occurrences; contains the sub-element(s) defined by exactly one occurrence of the entity <A HREF="fx-componentDefinitions.asp#FpML_ObservedRates">FpML_ObservedRates</A>)
  <UL>
<UL>
<BR>
</UL>
<LI>
<P>Describes prior rate observations within average rate options.  Periodically, an average rate option agreement will be struck whereby some rates have already been observed in the past but will become part of computation of the average rate of the option.  This structure provides for these previously observed rates to be included in the description of the trade.</P>
</LI>
</UL>
		</FONT><FONT FACE="Arial,Times Roman" SIZE="-1">
<P>
<BR>
<B><I>Used by:</I></B>
</P>
</FONT><FONT FACE="Courier New,Courier" SIZE="-1">
<P>
<BR>
<A href="dataDictionary.asp#fxAverageRateOption">fxAverageRateOption</A>
</P>
</FONT><FONT FACE="Arial,Times Roman" SIZE="-1">
<P>
<BR>
<B><I>DTD Fragment:</I></B>
</P>
</FONT><FONT FACE="Courier New,Courier" SIZE="-1">
<P>
<BR>&lt;!ENTITY % FpML_FXAverageRateOption "%FpML_Product; , buyerPartyReference , sellerPartyReference , expiryDateTime , exerciseStyle , fxOptionPremium* , valueDate , putCurrencyAmount , callCurrencyAmount , fxStrikePrice , spotRate? , payoutCurrency , averageRateQuoteBasis , precision? , payoutFormula? , primaryRateSource , secondaryRateSource? , fixingTime , (averageRateObservationSchedule | averageRateObservationDate+) , observedRates*"&gt;</P>
<BR>
</FONT>
<HR ALIGN="CENTER">
<H3>
<A NAME="FpML_FXBarrier"></A><FONT FACE="Courier New,Courier">FpML_FXBarrier</FONT>
</H3>
<FONT FACE="Arial,Times Roman" SIZE="-1">
<BR>
<B><I>Description:</I></B>
<BR>
<BR>
<P>An entity that is used within the FX barrier option definition to define one or more barrier levels that determine whether the option will be knocked-in or knocked-out.</P>
</FONT><FONT FACE="Arial,Times Roman" SIZE="-1">
<P>
<BR>
<B><I>Figure:</I></B>
</P>
<P>
<BR>
<IMG SRC="images\FpML_FXBarrier.gif"></P>
</FONT><FONT FACE="Arial,Times Roman" SIZE="-1">
<P>
<BR>
<B><I>Contents:</I></B>
</P>
</FONT><FONT FACE="Courier New,Courier" SIZE="-1">
			<BR>
<B>fxBarrierType</B>
  (zero or one occurrence; of type <i>string</i>, an enumerated domain value defined by <i<i><A href="schemeDefinitions.asp#fxBarrierTypeScheme">fxBarrierTypeScheme</A></i>)
   <UL>
<UL>
<BR>
</UL>
<LI>
<P>This specifies whether the option becomes effective ("knock-in") or is annulled ("knock-out") when the respective trigger event occurs.</P>
</LI>
</UL>
			<BR>
<B>quotedCurrencyPair</B>
  (exactly one occurrence; contains the sub-element(s) defined by exactly one occurrence of the entity <A HREF="fx-componentDefinitions.asp#FpML_QuotedCurrencyPair">FpML_QuotedCurrencyPair</A>)
  <UL>
<UL>
<BR>
</UL>
<LI>
<P>Defines the two currencies for an FX trade and the quotation relationship between the two currencies.</P>
</LI>
</UL>
			<BR>
<B>triggerRate</B>
  (exactly one occurrence; of type <i>string</i>)
  <UL>
<UL>
<BR>
</UL>
<LI>
<P>The market rate is observed relative to the trigger rate, and if it is found to be on the predefined side of (above or below) the trigger rate, a trigger event is deemed to have occurred.</P>
</LI>
</UL>
			<BR>
<B>informationSource</B>
  (one or more occurrences; contains the sub-element(s) defined by exactly one occurrence of the entity <A HREF="shared-componentDefinitions.asp#FpML_InformationSource">FpML_InformationSource</A>)
  <UL>
<UL>
<BR>
</UL>
<LI>
<P>The information source where a published or displayed market rate will be obtained, e.g. Telerate Page 3750.</P>
</LI>
</UL>
			<BR>
<B>observationStartDate</B>
  (zero or one occurrence; of type <i>date</i>)
  <UL>
<UL>
<BR>
</UL>
<LI>
<P>The start of the period over which observations are made to determine whether a trigger event has occurred.</P>
</LI>
</UL>
			<BR>
<B>observationEndDate</B>
  (zero or one occurrence; of type <i>date</i>)
  <UL>
<UL>
<BR>
</UL>
<LI>
<P>The end of the period over which observations are made to determine whether a trigger event has occurred.</P>
</LI>
</UL>
		</FONT><FONT FACE="Arial,Times Roman" SIZE="-1">
<P>
<BR>
<B><I>Used by:</I></B>
</P>
</FONT><FONT FACE="Courier New,Courier" SIZE="-1">
<P>
<BR>
<A href="dataDictionary.asp#fxBarrier">fxBarrier</A>
</P>
</FONT><FONT FACE="Arial,Times Roman" SIZE="-1">
<P>
<BR>
<B><I>DTD Fragment:</I></B>
</P>
</FONT><FONT FACE="Courier New,Courier" SIZE="-1">
<P>
<BR>&lt;!ENTITY % FpML_FXBarrier "fxBarrierType? , quotedCurrencyPair , triggerRate , informationSource+ , observationStartDate? , observationEndDate?"&gt;</P>
<BR>
</FONT>
<HR ALIGN="CENTER">
<H3>
<A NAME="FpML_FXBarrierOption"></A><FONT FACE="Courier New,Courier">FpML_FXBarrierOption</FONT>
</H3>
<FONT FACE="Arial,Times Roman" SIZE="-1">
<BR>
<B><I>Description:</I></B>
<BR>
<BR>
<P>An entity that describes an option with a put/call component, but also one or more associated barrier rates. If the market rate moves to reach a barrier rate a trigger event occurs. The trigger event may for example be necessary to enable the option, or may annul the option contract. [Since the barriers reduce the probability of exercise, the premium for an option with barriers is likely to be cheaper than one without].</P>
</FONT><FONT FACE="Arial,Times Roman" SIZE="-1">
<P>
<BR>
<B><I>Figure:</I></B>
</P>
<P>
<BR>
<IMG SRC="images\FpML_FXBarrierOption.gif"></P>
</FONT><FONT FACE="Arial,Times Roman" SIZE="-1">
<P>
<BR>
<B><I>Contents:</I></B>
</P>
</FONT><FONT FACE="Courier New,Courier" SIZE="-1">
			<BR>
<B>inherited element(s)</B> (this entity inherits the element(s) defined by
  exactly one occurrence of the entity <A HREF="#FpML_FXOptionLeg">FpML_FXOptionLeg</A>)
  <UL>
<UL>
<BR>
</UL>
<LI>
<P>An entity that is used for describing a standard FX OTC option (European or American) which may be a complete trade in its own right or part of a trade strategy.</P>
</LI>
</UL>
			<BR>
<B>spotRate</B>
  (zero or one occurrence; of type <i>string</i>)
  <UL>
<UL>
<BR>
</UL>
<LI>
<P>An optional element used for FX forwards and certain types of FX OTC options.  For deals consumated in the FX Forwards Market, this represents the current market rate for a particular currency pair.  For barrier and digital/binary options, it can be useful to include the spot rate at the time the option was executed to make it easier to know whether the option needs to move "up" or "down" to be triggered.</P>
</LI>
</UL>
			<BR>
<B>fxBarrier</B>
  (one or more occurrences; contains the sub-element(s) defined by exactly one occurrence of the entity <A HREF="fx-componentDefinitions.asp#FpML_FXBarrier">FpML_FXBarrier</A>)
  <UL>
<UL>
<BR>
</UL>
<LI>
<P>Information about a barrier rate in a Barrier Option - specifying the exact criteria for a trigger event to occur.</P>
</LI>
</UL>
			<BR>
<B>triggerPayout</B>
  (zero or one occurrence; contains the sub-element(s) defined by exactly one occurrence of the entity <A HREF="fx-componentDefinitions.asp#FpML_FXOptionPayout">FpML_FXOptionPayout</A>)
  <UL>
<UL>
<BR>
</UL>
<LI>
<P>The amount of currency which becomes payable if and when a trigger event occurs.</P>
</LI>
</UL>
		</FONT><FONT FACE="Arial,Times Roman" SIZE="-1">
<P>
<BR>
<B><I>Used by:</I></B>
</P>
</FONT><FONT FACE="Courier New,Courier" SIZE="-1">
<P>
<BR>
<A href="dataDictionary.asp#fxBarrierOption">fxBarrierOption</A>
</P>
</FONT><FONT FACE="Arial,Times Roman" SIZE="-1">
<P>
<BR>
<B><I>DTD Fragment:</I></B>
</P>
</FONT><FONT FACE="Courier New,Courier" SIZE="-1">
<P>
<BR>&lt;!ENTITY % FpML_FXBarrierOption "%FpML_FXOptionLeg; , spotRate? , fxBarrier+ , triggerPayout?"&gt;</P>
<BR>
</FONT>
<HR ALIGN="CENTER">
<H3>
<A NAME="FpML_FXCashSettlement"></A><FONT FACE="Courier New,Courier">FpML_FXCashSettlement</FONT>
</H3>
<FONT FACE="Arial,Times Roman" SIZE="-1">
<BR>
<B><I>Description:</I></B>
<BR>
<BR>
<P>An entity that is used for describing cash settlement of an option / non deliverable forward.  It includes the currency to settle into together with the fixings required to calculate the currency amount.</P>
</FONT><FONT FACE="Arial,Times Roman" SIZE="-1">
<P>
<BR>
<B><I>Figure:</I></B>
</P>
<P>
<BR>
<IMG SRC="images\FpML_FXCashSettlement.gif"></P>
</FONT><FONT FACE="Arial,Times Roman" SIZE="-1">
<P>
<BR>
<B><I>Contents:</I></B>
</P>
</FONT><FONT FACE="Courier New,Courier" SIZE="-1">
			<BR>
<B>settlementCurrency</B>
  (exactly one occurrence; of type <i>string</i>, an enumerated domain value defined by <i<i><A href="schemeDefinitions.asp#currencyScheme">currencyScheme</A></i>)
   <UL>
<UL>
<BR>
</UL>
<LI>
<P>The currency in which a cash settlement for non-deliverable forward and non-deliverable options.</P>
</LI>
</UL>
			<BR>
<B>fixing</B>
  (one or more occurrences; contains the sub-element(s) defined by exactly one occurrence of the entity <A HREF="fx-componentDefinitions.asp#FpML_FXFixing">FpML_FXFixing</A>)
  <UL>
<UL>
<BR>
</UL>
<LI>
<P>Specifies the source for and timing of a fixing of an exchange rate.  This is used in the agreement of non-deliverable forward trades as well as various types of FX OTC options that require observations against a particular rate.</P>
</LI>
</UL>
		</FONT><FONT FACE="Arial,Times Roman" SIZE="-1">
<P>
<BR>
<B><I>Used by:</I></B>
</P>
</FONT><FONT FACE="Courier New,Courier" SIZE="-1">
<P>
<BR>
<A href="dataDictionary.asp#cashSettlementTerms">cashSettlementTerms</A>
<BR>
<A href="dataDictionary.asp#nonDeliverableForward">nonDeliverableForward</A>
</P>
</FONT><FONT FACE="Arial,Times Roman" SIZE="-1">
<P>
<BR>
<B><I>DTD Fragment:</I></B>
</P>
</FONT><FONT FACE="Courier New,Courier" SIZE="-1">
<P>
<BR>&lt;!ENTITY % FpML_FXCashSettlement "settlementCurrency , fixing+"&gt;</P>
<BR>
</FONT>
<HR ALIGN="CENTER">
<H3>
<A NAME="FpML_FXDigitalOption"></A><FONT FACE="Courier New,Courier">FpML_FXDigitalOption</FONT>
</H3>
<FONT FACE="Arial,Times Roman" SIZE="-1">
<BR>
<B><I>Description:</I></B>
<BR>
<BR>
<P>An entity that describes an option without a put/call component (and so no associated exercise), but with one or more trigger rates) Examples are "one-touch", "no-touch", and "double-no-touch" options. For a specified period the market rate is observed relative to the trigger rates, and on a trigger event a fixed payout may become due to the buyer of the option, or alternatively the option contract may be annulled.</P>
</FONT><FONT FACE="Arial,Times Roman" SIZE="-1">
<P>
<BR>
<B><I>Figure:</I></B>
</P>
<P>
<BR>
<IMG SRC="images\FpML_FXDigitalOption.gif"></P>
</FONT><FONT FACE="Arial,Times Roman" SIZE="-1">
<P>
<BR>
<B><I>Contents:</I></B>
</P>
</FONT><FONT FACE="Courier New,Courier" SIZE="-1">
			<BR>
<B>inherited element(s)</B> (this entity inherits the element(s) defined by
  exactly one occurrence of the entity <A HREF="#FpML_Product">FpML_Product</A>)
  <UL>
<UL>
<BR>
</UL>
<LI>
<P>The base entity which all FpML products extend.</P>
</LI>
</UL>
			<BR>
<B>buyerPartyReference</B>
  (exactly one occurrence; an <i>empty</i> element containing an <i>href</i> attribute)
  <UL>
<UL>
<BR>
</UL>
<LI>
<P>A pointer style reference to a party identifier defined elsewhere in the document. The party referenced is the buyer of the instrument.</P>
</LI>
</UL>
			<BR>
<B>sellerPartyReference</B>
  (exactly one occurrence; an <i>empty</i> element containing an <i>href</i> attribute)
  <UL>
<UL>
<BR>
</UL>
<LI>
<P>A pointer style reference to a party identifier defined elsewhere in the document. The party referenced is the seller of the instrument.</P>
</LI>
</UL>
			<BR>
<B>expiryDateTime</B>
  (exactly one occurrence; contains the sub-element(s) defined by exactly one occurrence of the entity <A HREF="fx-componentDefinitions.asp#FpML_ExpiryDateTime">FpML_ExpiryDateTime</A>)
  <UL>
<UL>
<BR>
</UL>
<LI>
<P>The date and time in a location of the option expiry. In the case of american options this is the latest possible expiry date and time.</P>
</LI>
</UL>
			<BR>
<B>fxOptionPremium</B>
  (zero or more occurrences; contains the sub-element(s) defined by exactly one occurrence of the entity <A HREF="fx-componentDefinitions.asp#FpML_FXOptionPremium">FpML_FXOptionPremium</A>)
  <UL>
<UL>
<BR>
</UL>
<LI>
<P>Premium amount or premium installment amount for an option.</P>
</LI>
</UL>
			<BR>
<B>valueDate</B>
  (exactly one occurrence; of type <i>date</i>)
  <UL>
<UL>
<BR>
</UL>
<LI>
<P>The date on which both currencies traded will settle.</P>
</LI>
</UL>
			<BR>
<B>quotedCurrencyPair</B>
  (exactly one occurrence; contains the sub-element(s) defined by exactly one occurrence of the entity <A HREF="fx-componentDefinitions.asp#FpML_QuotedCurrencyPair">FpML_QuotedCurrencyPair</A>)
  <UL>
<UL>
<BR>
</UL>
<LI>
<P>Defines the two currencies for an FX trade and the quotation relationship between the two currencies.</P>
</LI>
</UL>
			<BR>
<B>spotRate</B>
  (zero or one occurrence; of type <i>string</i>)
  <UL>
<UL>
<BR>
</UL>
<LI>
<P>An optional element used for FX forwards and certain types of FX OTC options.  For deals consumated in the FX Forwards Market, this represents the current market rate for a particular currency pair.  For barrier and digital/binary options, it can be useful to include the spot rate at the time the option was executed to make it easier to know whether the option needs to move "up" or "down" to be triggered.</P>
</LI>
</UL>
			<BR>Either<UL>
<BR>
<B>fxEuropeanTrigger</B>
  (one or more occurrences; contains the sub-element(s) defined by exactly one occurrence of the entity <A HREF="fx-componentDefinitions.asp#FpML_FXEuropeanTrigger">FpML_FXEuropeanTrigger</A>)
  <UL>
<UL>
<BR>
</UL>
<LI>
<P>A European trigger occurs if the trigger criteria are met, but these are valid (and an observation is made) only at the maturity of the option.</P>
</LI>
</UL>
</UL>
<BR>Or<UL>
<BR>
<B>fxAmericanTrigger</B>
  (one or more occurrences; contains the sub-element(s) defined by exactly one occurrence of the entity <A HREF="fx-componentDefinitions.asp#FpML_FXAmericanTrigger">FpML_FXAmericanTrigger</A>)
  <UL>
<UL>
<BR>
</UL>
<LI>
<P>An American trigger occurs if the trigger criteria are met at any time from the initiation to the maturity of the option.</P>
</LI>
</UL>
</UL>
			<BR>
<B>triggerPayout</B>
  (exactly one occurrence; contains the sub-element(s) defined by exactly one occurrence of the entity <A HREF="fx-componentDefinitions.asp#FpML_FXOptionPayout">FpML_FXOptionPayout</A>)
  <UL>
<UL>
<BR>
</UL>
<LI>
<P>The amount of currency which becomes payable if and when a trigger event occurs.</P>
</LI>
</UL>
		</FONT><FONT FACE="Arial,Times Roman" SIZE="-1">
<P>
<BR>
<B><I>Used by:</I></B>
</P>
</FONT><FONT FACE="Courier New,Courier" SIZE="-1">
<P>
<BR>
<A href="dataDictionary.asp#fxDigitalOption">fxDigitalOption</A>
</P>
</FONT><FONT FACE="Arial,Times Roman" SIZE="-1">
<P>
<BR>
<B><I>DTD Fragment:</I></B>
</P>
</FONT><FONT FACE="Courier New,Courier" SIZE="-1">
<P>
<BR>&lt;!ENTITY % FpML_FXDigitalOption "%FpML_Product; , buyerPartyReference , sellerPartyReference , expiryDateTime , fxOptionPremium* , valueDate , quotedCurrencyPair , spotRate? , (fxEuropeanTrigger+ | fxAmericanTrigger+) , triggerPayout"&gt;</P>
<BR>
</FONT>
<HR ALIGN="CENTER">
<H3>
<A NAME="FpML_FXEuropeanTrigger"></A><FONT FACE="Courier New,Courier">FpML_FXEuropeanTrigger</FONT>
</H3>
<FONT FACE="Arial,Times Roman" SIZE="-1">
<BR>
<B><I>Description:</I></B>
<BR>
<BR>
<P>An entity that defines a particular type of payout in an FX OTC exotic option.  A European trigger occurs if the trigger criteria are met, but these are valid (and an observation is made) only at the maturity of the option.</P>
</FONT><FONT FACE="Arial,Times Roman" SIZE="-1">
<P>
<BR>
<B><I>Figure:</I></B>
</P>
<P>
<BR>
<IMG SRC="images\FpML_FXEuropeanTrigger.gif"></P>
</FONT><FONT FACE="Arial,Times Roman" SIZE="-1">
<P>
<BR>
<B><I>Contents:</I></B>
</P>
</FONT><FONT FACE="Courier New,Courier" SIZE="-1">
			<BR>
<B>triggerCondition</B>
  (exactly one occurrence; of type <i>string</i>, an enumerated domain value defined by <i<i><A href="schemeDefinitions.asp#triggerConditionScheme">triggerConditionScheme</A></i>)
   <UL>
<UL>
<BR>
</UL>
<LI>
<P>The binary condition that applies to a European-style trigger, determining where the spot rate must be relative to the triggerRate for the option to be exercisable. There can only be two domain values for this element: "aboveTrigger" or "belowTrigger".</P>
</LI>
</UL>
			<BR>
<B>quotedCurrencyPair</B>
  (exactly one occurrence; contains the sub-element(s) defined by exactly one occurrence of the entity <A HREF="fx-componentDefinitions.asp#FpML_QuotedCurrencyPair">FpML_QuotedCurrencyPair</A>)
  <UL>
<UL>
<BR>
</UL>
<LI>
<P>Defines the two currencies for an FX trade and the quotation relationship between the two currencies.</P>
</LI>
</UL>
			<BR>
<B>triggerRate</B>
  (exactly one occurrence; of type <i>string</i>)
  <UL>
<UL>
<BR>
</UL>
<LI>
<P>The market rate is observed relative to the trigger rate, and if it is found to be on the predefined side of (above or below) the trigger rate, a trigger event is deemed to have occurred.</P>
</LI>
</UL>
			<BR>
<B>informationSource</B>
  (one or more occurrences; contains the sub-element(s) defined by exactly one occurrence of the entity <A HREF="shared-componentDefinitions.asp#FpML_InformationSource">FpML_InformationSource</A>)
  <UL>
<UL>
<BR>
</UL>
<LI>
<P>The information source where a published or displayed market rate will be obtained, e.g. Telerate Page 3750.</P>
</LI>
</UL>
		</FONT><FONT FACE="Arial,Times Roman" SIZE="-1">
<P>
<BR>
<B><I>Used by:</I></B>
</P>
</FONT><FONT FACE="Courier New,Courier" SIZE="-1">
<P>
<BR>
<A href="dataDictionary.asp#fxEuropeanTrigger">fxEuropeanTrigger</A>
</P>
</FONT><FONT FACE="Arial,Times Roman" SIZE="-1">
<P>
<BR>
<B><I>DTD Fragment:</I></B>
</P>
</FONT><FONT FACE="Courier New,Courier" SIZE="-1">
<P>
<BR>&lt;!ENTITY % FpML_FXEuropeanTrigger "triggerCondition , quotedCurrencyPair , triggerRate , informationSource+"&gt;</P>
<BR>
</FONT>
<HR ALIGN="CENTER">
<H3>
<A NAME="FpML_FXFixing"></A><FONT FACE="Courier New,Courier">FpML_FXFixing</FONT>
</H3>
<FONT FACE="Arial,Times Roman" SIZE="-1">
<BR>
<B><I>Description:</I></B>
<BR>
<BR>
<P>An entity that specifies the source for and timing of a fixing of an exchange rate.  This is used in the agreement of non-deliverable forward trades as well as various types of FX OTC options that require observations against a particular rate.</P>
</FONT><FONT FACE="Arial,Times Roman" SIZE="-1">
<P>
<BR>
<B><I>Figure:</I></B>
</P>
<P>
<BR>
<IMG SRC="images\FpML_FXFixing.gif"></P>
</FONT><FONT FACE="Arial,Times Roman" SIZE="-1">
<P>
<BR>
<B><I>Contents:</I></B>
</P>
</FONT><FONT FACE="Courier New,Courier" SIZE="-1">
			<BR>
<B>quotedCurrencyPair</B>
  (exactly one occurrence; contains the sub-element(s) defined by exactly one occurrence of the entity <A HREF="fx-componentDefinitions.asp#FpML_QuotedCurrencyPair">FpML_QuotedCurrencyPair</A>)
  <UL>
<UL>
<BR>
</UL>
<LI>
<P>Defines the two currencies for an FX trade and the quotation relationship between the two currencies.</P>
</LI>
</UL>
			<BR>
<B>primaryRateSource</B>
  (exactly one occurrence; contains the sub-element(s) defined by exactly one occurrence of the entity <A HREF="shared-componentDefinitions.asp#FpML_InformationSource">FpML_InformationSource</A>)
  <UL>
<UL>
<BR>
</UL>
<LI>
<P>The primary source for where the rate observation will occur.  Will typically be either a page or a reference bank published rate.</P>
</LI>
</UL>
			<BR>
<B>secondaryRateSource</B>
  (zero or one occurrence; contains the sub-element(s) defined by exactly one occurrence of the entity <A HREF="shared-componentDefinitions.asp#FpML_InformationSource">FpML_InformationSource</A>)
  <UL>
<UL>
<BR>
</UL>
<LI>
<P>An alternative, or secondary, source for where the rate observation will occur.  Will typically be either a page or a reference bank published rate.</P>
</LI>
</UL>
			<BR>
<B>fixingDate</B>
  (exactly one occurrence; of type <i>date</i>)
  <UL>
<UL>
<BR>
</UL>
<LI>
<P>Describes the specific date when a non-deliverable forward or non-deliverable option will "fix" against a particular rate, which will be used to compute the ultimate cash settlement.</P>
</LI>
</UL>
			<BR>
<B>fixingTime</B>
  (exactly one occurrence; contains the sub-element(s) defined by exactly one occurrence of the entity <A HREF="shared-componentDefinitions.asp#FpML_BusinessCenterTime">FpML_BusinessCenterTime</A>)
  <UL>
<UL>
<BR>
</UL>
<LI>
<P>The time at which the spot currency exchange rate will be observed.  It is specified as a time in a specific business center, e.g. 11:00 am London time.</P>
</LI>
</UL>
		</FONT><FONT FACE="Arial,Times Roman" SIZE="-1">
<P>
<BR>
<B><I>Used by:</I></B>
</P>
</FONT><FONT FACE="Courier New,Courier" SIZE="-1">
<P>
<BR>
<A href="dataDictionary.asp#fixing">fixing</A>
</P>
</FONT><FONT FACE="Arial,Times Roman" SIZE="-1">
<P>
<BR>
<B><I>DTD Fragment:</I></B>
</P>
</FONT><FONT FACE="Courier New,Courier" SIZE="-1">
<P>
<BR>&lt;!ENTITY % FpML_FXFixing "quotedCurrencyPair , primaryRateSource , secondaryRateSource? , fixingDate , fixingTime"&gt;</P>
<BR>
</FONT>
<HR ALIGN="CENTER">
<H3>
<A NAME="FpML_FXLeg"></A><FONT FACE="Courier New,Courier">FpML_FXLeg</FONT>
</H3>
<FONT FACE="Arial,Times Roman" SIZE="-1">
<BR>
<B><I>Description:</I></B>
<BR>
<BR>
<P>An entity that represents a single exchange of one currency for another.  This is used for representing FX spot, forward, and swap transactions.</P>
</FONT><FONT FACE="Arial,Times Roman" SIZE="-1">
<P>
<BR>
<B><I>Figure:</I></B>
</P>
<P>
<BR>
<IMG SRC="images\FpML_FXLeg.gif"></P>
</FONT><FONT FACE="Arial,Times Roman" SIZE="-1">
<P>
<BR>
<B><I>Contents:</I></B>
</P>
</FONT><FONT FACE="Courier New,Courier" SIZE="-1">
			<BR>
<B>inherited element(s)</B> (this entity inherits the element(s) defined by
  exactly one occurrence of the entity <A HREF="#FpML_Product">FpML_Product</A>)
  <UL>
<UL>
<BR>
</UL>
<LI>
<P>The base entity which all FpML products extend.</P>
</LI>
</UL>
			<BR>
<B>exchangedCurrency1</B>
  (exactly one occurrence; contains the sub-element(s) defined by exactly one occurrence of the entity <A HREF="fx-componentDefinitions.asp#FpML_CurrencyFlow">FpML_CurrencyFlow</A>)
  <UL>
<UL>
<BR>
</UL>
<LI>
<P>This is the first of the two currency flows that define a single leg of a standard foreign exchange transaction.</P>
</LI>
</UL>
			<BR>
<B>exchangedCurrency2</B>
  (exactly one occurrence; contains the sub-element(s) defined by exactly one occurrence of the entity <A HREF="fx-componentDefinitions.asp#FpML_CurrencyFlow">FpML_CurrencyFlow</A>)
  <UL>
<UL>
<BR>
</UL>
<LI>
<P>This is the second of the two currency flows that define a single leg of a standard foreign exchange transaction.</P>
</LI>
</UL>
			<BR>Either<UL>
<BR>
<B>valueDate</B>
  (exactly one occurrence; of type <i>date</i>)
  <UL>
<UL>
<BR>
</UL>
<LI>
<P>The date on which both currencies traded will settle.</P>
</LI>
</UL>
</UL>
<BR>Or<UL>
<BR>
<B>currency1ValueDate</B>
  (exactly one occurrence; of type <i>date</i>)
  <UL>
<UL>
<BR>
</UL>
<LI>
<P>The date on which the currency1 amount will be settled.  To be used in a split value date scenario.</P>
</LI>
</UL>
</UL>
<BR>Or<UL>
<BR>
<B>currency2ValueDate</B>
  (exactly one occurrence; of type <i>date</i>)
  <UL>
<UL>
<BR>
</UL>
<LI>
<P>The date on which the currency2 amount will be settled.  To be used in a split value date scenario.</P>
</LI>
</UL>
</UL>
			<BR>
<B>exchangeRate</B>
  (exactly one occurrence; contains the sub-element(s) defined by exactly one occurrence of the entity <A HREF="fx-componentDefinitions.asp#FpML_FXRate">FpML_FXRate</A>)
  <UL>
<UL>
<BR>
</UL>
<LI>
<P>The rate of exchange between the two currencies.</P>
</LI>
</UL>
			<BR>
<B>nonDeliverableForward</B>
  (zero or one occurrence; contains the sub-element(s) defined by exactly one occurrence of the entity <A HREF="fx-componentDefinitions.asp#FpML_FXCashSettlement">FpML_FXCashSettlement</A>)
  <UL>
<UL>
<BR>
</UL>
<LI>
<P>Used to describe a particular type of FX forward transaction that is settled in a single currency.</P>
</LI>
</UL>
			<BR>
<B>confirmationSenderPartyReference</B>
  (zero or one occurrence; an <i>empty</i> element containing an <i>href</i> attribute)
  <UL>
<UL>
<BR>
</UL>
<LI>
<P>The party that is sending the current document as a confirmation of the trade.</P>
</LI>
</UL>
		</FONT><FONT FACE="Arial,Times Roman" SIZE="-1">
<P>
<BR>
<B><I>Used by:</I></B>
</P>
</FONT><FONT FACE="Courier New,Courier" SIZE="-1">
<P>
<BR>
<A href="dataDictionary.asp#fxSingleLeg">fxSingleLeg</A>
</P>
</FONT><FONT FACE="Arial,Times Roman" SIZE="-1">
<P>
<BR>
<B><I>DTD Fragment:</I></B>
</P>
</FONT><FONT FACE="Courier New,Courier" SIZE="-1">
<P>
<BR>&lt;!ENTITY % FpML_FXLeg "%FpML_Product; , exchangedCurrency1 , exchangedCurrency2 , (valueDate | (currency1ValueDate , currency2ValueDate)) , exchangeRate , nonDeliverableForward? , confirmationSenderPartyReference?"&gt;</P>
<BR>
</FONT>
<HR ALIGN="CENTER">
<H3>
<A NAME="FpML_FXOptionLeg"></A><FONT FACE="Courier New,Courier">FpML_FXOptionLeg</FONT>
</H3>
<FONT FACE="Arial,Times Roman" SIZE="-1">
<BR>
<B><I>Description:</I></B>
<BR>
<BR>
<P>An entity that is used for describing a standard FX OTC option (European or American) which may be a complete trade in its own right or part of a trade strategy.</P>
</FONT><FONT FACE="Arial,Times Roman" SIZE="-1">
<P>
<BR>
<B><I>Figure:</I></B>
</P>
<P>
<BR>
<IMG SRC="images\FpML_FXOptionLeg.gif"></P>
</FONT><FONT FACE="Arial,Times Roman" SIZE="-1">
<P>
<BR>
<B><I>Contents:</I></B>
</P>
</FONT><FONT FACE="Courier New,Courier" SIZE="-1">
			<BR>
<B>inherited element(s)</B> (this entity inherits the element(s) defined by
  exactly one occurrence of the entity <A HREF="#FpML_Product">FpML_Product</A>)
  <UL>
<UL>
<BR>
</UL>
<LI>
<P>The base entity which all FpML products extend.</P>
</LI>
</UL>
			<BR>
<B>buyerPartyReference</B>
  (exactly one occurrence; an <i>empty</i> element containing an <i>href</i> attribute)
  <UL>
<UL>
<BR>
</UL>
<LI>
<P>A pointer style reference to a party identifier defined elsewhere in the document. The party referenced is the buyer of the instrument.</P>
</LI>
</UL>
			<BR>
<B>sellerPartyReference</B>
  (exactly one occurrence; an <i>empty</i> element containing an <i>href</i> attribute)
  <UL>
<UL>
<BR>
</UL>
<LI>
<P>A pointer style reference to a party identifier defined elsewhere in the document. The party referenced is the seller of the instrument.</P>
</LI>
</UL>
			<BR>
<B>expiryDateTime</B>
  (exactly one occurrence; contains the sub-element(s) defined by exactly one occurrence of the entity <A HREF="fx-componentDefinitions.asp#FpML_ExpiryDateTime">FpML_ExpiryDateTime</A>)
  <UL>
<UL>
<BR>
</UL>
<LI>
<P>The date and time in a location of the option expiry. In the case of american options this is the latest possible expiry date and time.</P>
</LI>
</UL>
			<BR>
<B>exerciseStyle</B>
  (exactly one occurrence; of type <i>string</i>, an enumerated domain value defined by <i<i><A href="schemeDefinitions.asp#exerciseStyleScheme">exerciseStyleScheme</A></i>)
   <UL>
<UL>
<BR>
</UL>
<LI>
<P>The manner in which the option can be exercised.</P>
</LI>
</UL>
			<BR>
<B>fxOptionPremium</B>
  (zero or more occurrences; contains the sub-element(s) defined by exactly one occurrence of the entity <A HREF="fx-componentDefinitions.asp#FpML_FXOptionPremium">FpML_FXOptionPremium</A>)
  <UL>
<UL>
<BR>
</UL>
<LI>
<P>Premium amount or premium installment amount for an option.</P>
</LI>
</UL>
			<BR>
<B>valueDate</B>
  (exactly one occurrence; of type <i>date</i>)
  <UL>
<UL>
<BR>
</UL>
<LI>
<P>The date on which both currencies traded will settle.</P>
</LI>
</UL>
			<BR>
<B>cashSettlementTerms</B>
  (zero or one occurrence; contains the sub-element(s) defined by exactly one occurrence of the entity <A HREF="fx-componentDefinitions.asp#FpML_FXCashSettlement">FpML_FXCashSettlement</A>)
  <UL>
<UL>
<BR>
</UL>
<LI>
<P>This optional element is only used if an option has been specified at execution time to be settled into a single cash payment.  This would be used for a non-deliverable option.</P>
</LI>
</UL>
			<BR>
<B>putCurrencyAmount</B>
  (exactly one occurrence; contains the sub-element(s) defined by exactly one occurrence of the entity <A HREF="shared-componentDefinitions.asp#FpML_Money">FpML_Money</A>)
  <UL>
<UL>
<BR>
</UL>
<LI>
<P>The currency amount that the option gives the right to sell.</P>
</LI>
</UL>
			<BR>
<B>callCurrencyAmount</B>
  (exactly one occurrence; contains the sub-element(s) defined by exactly one occurrence of the entity <A HREF="shared-componentDefinitions.asp#FpML_Money">FpML_Money</A>)
  <UL>
<UL>
<BR>
</UL>
<LI>
<P>The currency amount that the option gives the right to buy.</P>
</LI>
</UL>
			<BR>
<B>fxStrikePrice</B>
  (exactly one occurrence; contains the sub-element(s) defined by exactly one occurrence of the entity <A HREF="fx-componentDefinitions.asp#FpML_FXStrikePrice">FpML_FXStrikePrice</A>)
  <UL>
<UL>
<BR>
</UL>
<LI>
<P>TBA</P>
</LI>
</UL>
			<BR>
<B>quotedAs</B>
  (zero or one occurrence; contains the sub-element(s) defined by exactly one occurrence of the entity <A HREF="fx-componentDefinitions.asp#FpML_QuotedAs">FpML_QuotedAs</A>)
  <UL>
<UL>
<BR>
</UL>
<LI>
<P>Describes how the option was quoted.</P>
</LI>
</UL>
		</FONT><FONT FACE="Arial,Times Roman" SIZE="-1">
<P>
<BR>
<B><I>Used by:</I></B>
</P>
</FONT><FONT FACE="Courier New,Courier" SIZE="-1">
<P>
<BR>
<A href="fx-componentDefinitions.asp#FpML_FXBarrierOption">FpML_FXBarrierOption</A>
<BR>
<A href="dataDictionary.asp#fxSimpleOption">fxSimpleOption</A>
</P>
</FONT><FONT FACE="Arial,Times Roman" SIZE="-1">
<P>
<BR>
<B><I>DTD Fragment:</I></B>
</P>
</FONT><FONT FACE="Courier New,Courier" SIZE="-1">
<P>
<BR>&lt;!ENTITY % FpML_FXOptionLeg "%FpML_Product; , buyerPartyReference , sellerPartyReference , expiryDateTime , exerciseStyle , fxOptionPremium* , valueDate , cashSettlementTerms? , putCurrencyAmount , callCurrencyAmount , fxStrikePrice , quotedAs?"&gt;</P>
<BR>
</FONT>
<HR ALIGN="CENTER">
<H3>
<A NAME="FpML_FXOptionPayout"></A><FONT FACE="Courier New,Courier">FpML_FXOptionPayout</FONT>
</H3>
<FONT FACE="Arial,Times Roman" SIZE="-1">
<BR>
<B><I>Description:</I></B>
<BR>
<BR>
<P>An entity that contains full details of a predefined fixed payout which may occur (or not) in a Barrier Option or Digital Option when a trigger event occurs (or not).</P>
</FONT><FONT FACE="Arial,Times Roman" SIZE="-1">
<P>
<BR>
<B><I>Figure:</I></B>
</P>
<P>
<BR>
<IMG SRC="images\FpML_FXOptionPayout.gif"></P>
</FONT><FONT FACE="Arial,Times Roman" SIZE="-1">
<P>
<BR>
<B><I>Contents:</I></B>
</P>
</FONT><FONT FACE="Courier New,Courier" SIZE="-1">
			<BR>
<B>inherited element(s)</B> (this entity inherits the element(s) defined by
  exactly one occurrence of the entity <A HREF="#FpML_Money">FpML_Money</A>)
  <UL>
<UL>
<BR>
</UL>
<LI>
<P>An entity for defining a currency amount.</P>
</LI>
</UL>
			<BR>
<B>payoutStyle</B>
  (exactly one occurrence; of type <i>string</i>, an enumerated domain value defined by <i<i><A href="schemeDefinitions.asp#payoutScheme">payoutScheme</A></i>)
   <UL>
<UL>
<BR>
</UL>
<LI>
<P>The trigger event and payout may be asynchonous. A payout may become due on the trigger event, or the payout may (by agreeement at initiation) be deferred (for example) to the maturity date.</P>
</LI>
</UL>
			<BR>
<B>settlementInformation</B>
  (zero or one occurrence; contains the sub-element(s) defined by exactly one occurrence of the entity <A HREF="fx-componentDefinitions.asp#FpML_SettlementInformation">FpML_SettlementInformation</A>)
  <UL>
<UL>
<BR>
</UL>
<LI>
<P>The information required to settle a currency payment that results from a trade.</P>
</LI>
</UL>
		</FONT><FONT FACE="Arial,Times Roman" SIZE="-1">
<P>
<BR>
<B><I>Used by:</I></B>
</P>
</FONT><FONT FACE="Courier New,Courier" SIZE="-1">
<P>
<BR>
<A href="dataDictionary.asp#triggerPayout">triggerPayout</A>
</P>
</FONT><FONT FACE="Arial,Times Roman" SIZE="-1">
<P>
<BR>
<B><I>DTD Fragment:</I></B>
</P>
</FONT><FONT FACE="Courier New,Courier" SIZE="-1">
<P>
<BR>&lt;!ENTITY % FpML_FXOptionPayout "%FpML_Money; , payoutStyle , settlementInformation?"&gt;</P>
<BR>
</FONT>
<HR ALIGN="CENTER">
<H3>
<A NAME="FpML_FXOptionPremium"></A><FONT FACE="Courier New,Courier">FpML_FXOptionPremium</FONT>
</H3>
<FONT FACE="Arial,Times Roman" SIZE="-1">
<BR>
<B><I>Description:</I></B>
<BR>
<BR>
<P>An entity that specifies the premium exchanged for a single option trade or option strategy.</P>
</FONT><FONT FACE="Arial,Times Roman" SIZE="-1">
<P>
<BR>
<B><I>Figure:</I></B>
</P>
<P>
<BR>
<IMG SRC="images\FpML_FXOptionPremium.gif"></P>
</FONT><FONT FACE="Arial,Times Roman" SIZE="-1">
<P>
<BR>
<B><I>Contents:</I></B>
</P>
</FONT><FONT FACE="Courier New,Courier" SIZE="-1">
			<BR>
<B>payerPartyReference</B>
  (exactly one occurrence; an <i>empty</i> element containing an <i>href</i> attribute)
  <UL>
<UL>
<BR>
</UL>
<LI>
<P>A pointer style reference to a party identifier defined elsewhere in the document.</P>
</LI>
</UL>
			<BR>
<B>receiverPartyReference</B>
  (exactly one occurrence; an <i>empty</i> element containing an <i>href</i> attribute)
  <UL>
<UL>
<BR>
</UL>
<LI>
<P>A pointer style reference to a party identifier defined elsewhere in the document.</P>
</LI>
</UL>
			<BR>
<B>premiumAmount</B>
  (exactly one occurrence; contains the sub-element(s) defined by exactly one occurrence of the entity <A HREF="shared-componentDefinitions.asp#FpML_Money">FpML_Money</A>)
  <UL>
<UL>
<BR>
</UL>
<LI>
<P>The specific currency and amount of the option premium.</P>
</LI>
</UL>
			<BR>
<B>premiumSettlementDate</B>
  (exactly one occurrence; of type <i>date</i>)
  <UL>
<UL>
<BR>
</UL>
<LI>
<P>The agreed-upon date when the option premium will be settled.</P>
</LI>
</UL>
			<BR>
<B>settlementInformation</B>
  (zero or one occurrence; contains the sub-element(s) defined by exactly one occurrence of the entity <A HREF="fx-componentDefinitions.asp#FpML_SettlementInformation">FpML_SettlementInformation</A>)
  <UL>
<UL>
<BR>
</UL>
<LI>
<P>The information required to settle a currency payment that results from a trade.</P>
</LI>
</UL>
			<BR>
<B>premiumQuote</B>
  (zero or one occurrence; contains the sub-element(s) defined by exactly one occurrence of the entity <A HREF="fx-componentDefinitions.asp#FpML_PremiumQuote">FpML_PremiumQuote</A>)
  <UL>
<UL>
<BR>
</UL>
<LI>
<P>This is the option premium as quoted. It is expected to be consistent with the premiumAmount and is for information only.</P>
</LI>
</UL>
			<BR>
<B>informationOnly</B>
  (exactly one occurrence; of type <i>boolean</i>)
  <UL>
<UL>
<BR>
</UL>
<LI>
<P>Flag to indicate that the premium details are for information only. This will be used where premiums are included both within individual option legs and also at the strategy level.</P>
</LI>
</UL>
		</FONT><FONT FACE="Arial,Times Roman" SIZE="-1">
<P>
<BR>
<B><I>Used by:</I></B>
</P>
</FONT><FONT FACE="Courier New,Courier" SIZE="-1">
<P>
<BR>
<A href="dataDictionary.asp#fxOptionPremium">fxOptionPremium</A>
</P>
</FONT><FONT FACE="Arial,Times Roman" SIZE="-1">
<P>
<BR>
<B><I>DTD Fragment:</I></B>
</P>
</FONT><FONT FACE="Courier New,Courier" SIZE="-1">
<P>
<BR>&lt;!ENTITY % FpML_FXOptionPremium "payerPartyReference , receiverPartyReference , premiumAmount , premiumSettlementDate , settlementInformation? , premiumQuote? , informationOnly"&gt;</P>
<BR>
</FONT>
<HR ALIGN="CENTER">
<H3>
<A NAME="FpML_FXRate"></A><FONT FACE="Courier New,Courier">FpML_FXRate</FONT>
</H3>
<FONT FACE="Arial,Times Roman" SIZE="-1">
<BR>
<B><I>Description:</I></B>
<BR>
<BR>
<P>An entity that is used for describing the exchange rate for a particular transaction.</P>
</FONT><FONT FACE="Arial,Times Roman" SIZE="-1">
<P>
<BR>
<B><I>Figure:</I></B>
</P>
<P>
<BR>
<IMG SRC="images\FpML_FXRate.gif"></P>
</FONT><FONT FACE="Arial,Times Roman" SIZE="-1">
<P>
<BR>
<B><I>Contents:</I></B>
</P>
</FONT><FONT FACE="Courier New,Courier" SIZE="-1">
			<BR>
<B>quotedCurrencyPair</B>
  (exactly one occurrence; contains the sub-element(s) defined by exactly one occurrence of the entity <A HREF="fx-componentDefinitions.asp#FpML_QuotedCurrencyPair">FpML_QuotedCurrencyPair</A>)
  <UL>
<UL>
<BR>
</UL>
<LI>
<P>Defines the two currencies for an FX trade and the quotation relationship between the two currencies.</P>
</LI>
</UL>
			<BR>
<B>rate</B>
  (exactly one occurrence; of type <i>decimal</i>)
  <UL>
<UL>
<BR>
</UL>
<LI>
<P>The rate of exchange between the two currencies of the leg of a deal.  Must be specified with a quote basis.</P>
</LI>
</UL>
			<BR>
<B>spotRate</B>
  (zero or one occurrence; of type <i>string</i>)
  <UL>
<UL>
<BR>
</UL>
<LI>
<P>An optional element used for FX forwards and certain types of FX OTC options.  For deals consumated in the FX Forwards Market, this represents the current market rate for a particular currency pair.  For barrier and digital/binary options, it can be useful to include the spot rate at the time the option was executed to make it easier to know whether the option needs to move "up" or "down" to be triggered.</P>
</LI>
</UL>
			<BR>
<B>forwardPoints</B>
  (zero or one occurrence; of type <i>string</i>)
  <UL>
<UL>
<BR>
</UL>
<LI>
<P>An optional element used for deals consumated in the FX Forwards market. Forward points represent the interest rate differential between the two currencies traded and are quoted as a preminum or a discount.  Forward points are added to, or subtracted from, the spot rate to create the rate of the forward trade.</P>
</LI>
</UL>
			<BR>
<B>sideRates</B>
  (zero or one occurrence; contains the sub-element(s) defined by exactly one occurrence of the entity <A HREF="fx-componentDefinitions.asp#FpML_SideRates">FpML_SideRates</A>)
  <UL>
<UL>
<BR>
</UL>
<LI>
<P>An optional element that allow for definition of rates against base currency for non-base currency FX contracts.</P>
</LI>
</UL>
		</FONT><FONT FACE="Arial,Times Roman" SIZE="-1">
<P>
<BR>
<B><I>Used by:</I></B>
</P>
</FONT><FONT FACE="Courier New,Courier" SIZE="-1">
<P>
<BR>
<A href="dataDictionary.asp#exchangeRate">exchangeRate</A>
</P>
</FONT><FONT FACE="Arial,Times Roman" SIZE="-1">
<P>
<BR>
<B><I>DTD Fragment:</I></B>
</P>
</FONT><FONT FACE="Courier New,Courier" SIZE="-1">
<P>
<BR>&lt;!ENTITY % FpML_FXRate "quotedCurrencyPair , rate , spotRate? , forwardPoints? , sideRates?"&gt;</P>
<BR>
</FONT>
<HR ALIGN="CENTER">
<H3>
<A NAME="FpML_FXStrikePrice"></A><FONT FACE="Courier New,Courier">FpML_FXStrikePrice</FONT>
</H3>
<FONT FACE="Arial,Times Roman" SIZE="-1">
<BR>
<B><I>Description:</I></B>
<BR>
<BR>
<P>An entity that describes the rate of exchange at which the option has been struck.</P>
</FONT><FONT FACE="Arial,Times Roman" SIZE="-1">
<P>
<BR>
<B><I>Figure:</I></B>
</P>
<P>
<BR>
<IMG SRC="images\FpML_FXStrikePrice.gif"></P>
</FONT><FONT FACE="Arial,Times Roman" SIZE="-1">
<P>
<BR>
<B><I>Contents:</I></B>
</P>
</FONT><FONT FACE="Courier New,Courier" SIZE="-1">
			<BR>
<B>rate</B>
  (exactly one occurrence; of type <i>decimal</i>)
  <UL>
<UL>
<BR>
</UL>
<LI>
<P>The rate of exchange between the two currencies of the leg of a deal.  Must be specified with a quote basis.</P>
</LI>
</UL>
			<BR>
<B>strikeQuoteBasis</B>
  (exactly one occurrence; of type <i>string</i>, an enumerated domain value defined by <i<i><A href="schemeDefinitions.asp#strikeQuoteBasisScheme">strikeQuoteBasisScheme</A></i>)
   <UL>
<UL>
<BR>
</UL>
<LI>
<P>The method by which the strike rate is quoted.</P>
</LI>
</UL>
		</FONT><FONT FACE="Arial,Times Roman" SIZE="-1">
<P>
<BR>
<B><I>Used by:</I></B>
</P>
</FONT><FONT FACE="Courier New,Courier" SIZE="-1">
<P>
<BR>
<A href="dataDictionary.asp#fxStrikePrice">fxStrikePrice</A>
</P>
</FONT><FONT FACE="Arial,Times Roman" SIZE="-1">
<P>
<BR>
<B><I>DTD Fragment:</I></B>
</P>
</FONT><FONT FACE="Courier New,Courier" SIZE="-1">
<P>
<BR>&lt;!ENTITY % FpML_FXStrikePrice "rate , strikeQuoteBasis"&gt;</P>
<BR>
</FONT>
<HR ALIGN="CENTER">
<H3>
<A NAME="FpML_FXSwap"></A><FONT FACE="Courier New,Courier">FpML_FXSwap</FONT>
</H3>
<FONT FACE="Arial,Times Roman" SIZE="-1">
<BR>
<B><I>Description:</I></B>
<BR>
<BR>
<P>An entity that describes an FX swap.  This is similar to FpML_FXLeg, but contains multiple legs for a particular trade.  </P>
</FONT><FONT FACE="Arial,Times Roman" SIZE="-1">
<P>
<BR>
<B><I>Figure:</I></B>
</P>
<P>
<BR>
<IMG SRC="images\FpML_FXSwap.gif"></P>
</FONT><FONT FACE="Arial,Times Roman" SIZE="-1">
<P>
<BR>
<B><I>Contents:</I></B>
</P>
</FONT><FONT FACE="Courier New,Courier" SIZE="-1">
			<BR>
<B>inherited element(s)</B> (this entity inherits the element(s) defined by
  exactly one occurrence of the entity <A HREF="#FpML_Product">FpML_Product</A>)
  <UL>
<UL>
<BR>
</UL>
<LI>
<P>The base entity which all FpML products extend.</P>
</LI>
</UL>
			<BR>
<B>fxSingleLeg</B>
  (one or more occurrences; contains the sub-element(s) defined by exactly one occurrence of the entity <A HREF="fx-componentDefinitions.asp#FpML_FXLeg">FpML_FXLeg</A>)
  <UL>
<UL>
<BR>
</UL>
<LI>
<P>A single-legged FX transaction definition (e.g., spot or forward).</P>
</LI>
</UL>
		</FONT><FONT FACE="Arial,Times Roman" SIZE="-1">
<P>
<BR>
<B><I>Used by:</I></B>
</P>
</FONT><FONT FACE="Courier New,Courier" SIZE="-1">
<P>
<BR>
<A href="dataDictionary.asp#fxSwap">fxSwap</A>
</P>
</FONT><FONT FACE="Arial,Times Roman" SIZE="-1">
<P>
<BR>
<B><I>DTD Fragment:</I></B>
</P>
</FONT><FONT FACE="Courier New,Courier" SIZE="-1">
<P>
<BR>&lt;!ENTITY % FpML_FXSwap "%FpML_Product; , fxSingleLeg+"&gt;</P>
<BR>
</FONT>
<HR ALIGN="CENTER">
<H3>
<A NAME="FpML_IntermediaryInformation"></A><FONT FACE="Courier New,Courier">FpML_IntermediaryInformation</FONT>
</H3>
<FONT FACE="Arial,Times Roman" SIZE="-1">
<BR>
<B><I>Description:</I></B>
<BR>
<BR>
<P>An entity that describes the information to identify an intermediary through which payment will be made by the correspondent bank to the ultimate beneficiary of the funds.</P>
</FONT><FONT FACE="Arial,Times Roman" SIZE="-1">
<P>
<BR>
<B><I>Figure:</I></B>
</P>
<P>
<BR>
<IMG SRC="images\FpML_IntermediaryInformation.gif"></P>
</FONT><FONT FACE="Arial,Times Roman" SIZE="-1">
<P>
<BR>
<B><I>Contents:</I></B>
</P>
</FONT><FONT FACE="Courier New,Courier" SIZE="-1">
			<BR>
<B>intermediarySequenceNumber</B>
  (exactly one occurrence; of type <i>integer</i>)
  <UL>
<UL>
<BR>
</UL>
<LI>
<P>A sequence number that gives the position of the current intermediary in the chain of payment intermediaries. The assumed domain value set is an ascending sequence of integers starting from 1.</P>
</LI>
</UL>
			<BR>
<B>inherited element(s)</B> (this entity inherits the element(s) defined by
  exactly one occurrence of the entity <A HREF="#FpML_Routing">FpML_Routing</A>)
  <UL>
<UL>
<BR>
</UL>
<LI>
<P>An entity that provides three alternative ways of identifying a party involved in the routing of a payment. The identification may use payment system identifiers only; actual name, address and other reference information; or a combination of both.</P>
</LI>
</UL>
		</FONT><FONT FACE="Arial,Times Roman" SIZE="-1">
<P>
<BR>
<B><I>Used by:</I></B>
</P>
</FONT><FONT FACE="Courier New,Courier" SIZE="-1">
<P>
<BR>
<A href="dataDictionary.asp#intermediaryInformation">intermediaryInformation</A>
</P>
</FONT><FONT FACE="Arial,Times Roman" SIZE="-1">
<P>
<BR>
<B><I>DTD Fragment:</I></B>
</P>
</FONT><FONT FACE="Courier New,Courier" SIZE="-1">
<P>
<BR>&lt;!ENTITY % FpML_IntermediaryInformation "intermediarySequenceNumber , %FpML_Routing;"&gt;</P>
<BR>
</FONT>
<HR ALIGN="CENTER">
<H3>
<A NAME="FpML_ObservedRates"></A><FONT FACE="Courier New,Courier">FpML_ObservedRates</FONT>
</H3>
<FONT FACE="Arial,Times Roman" SIZE="-1">
<BR>
<B><I>Description:</I></B>
<BR>
<BR>
<P>An entity that describes prior rate observations within average rate options.  Periodically, an average rate option agreement will be struck whereby some rates have already been observed in the past but will become part of computation of the average rate of the option.  This structure provides for these previously observed rates to be included in the description of the trade.</P>
</FONT><FONT FACE="Arial,Times Roman" SIZE="-1">
<P>
<BR>
<B><I>Figure:</I></B>
</P>
<P>
<BR>
<IMG SRC="images\FpML_ObservedRates.gif"></P>
</FONT><FONT FACE="Arial,Times Roman" SIZE="-1">
<P>
<BR>
<B><I>Contents:</I></B>
</P>
</FONT><FONT FACE="Courier New,Courier" SIZE="-1">
			<BR>
<B>observationDate</B>
  (exactly one occurrence; of type <i>date</i>)
  <UL>
<UL>
<BR>
</UL>
<LI>
<P>A specific date for which an observation against a particular rate will be made and will be used for subsequent computations.</P>
</LI>
</UL>
			<BR>
<B>observedRate</B>
  (exactly one occurrence; of type <i>decimal</i>)
  <UL>
<UL>
<BR>
</UL>
<LI>
<P>The actual observed rate before any required rate treatment is applied, e.g. before converting a rate quoted on a discount basis to an equivalent yield. An observed rate of 5% would be represented as 0.05.</P>
</LI>
</UL>
		</FONT><FONT FACE="Arial,Times Roman" SIZE="-1">
<P>
<BR>
<B><I>Used by:</I></B>
</P>
</FONT><FONT FACE="Courier New,Courier" SIZE="-1">
<P>
<BR>
<A href="dataDictionary.asp#observedRates">observedRates</A>
</P>
</FONT><FONT FACE="Arial,Times Roman" SIZE="-1">
<P>
<BR>
<B><I>DTD Fragment:</I></B>
</P>
</FONT><FONT FACE="Courier New,Courier" SIZE="-1">
<P>
<BR>&lt;!ENTITY % FpML_ObservedRates "observationDate , observedRate"&gt;</P>
<BR>
</FONT>
<HR ALIGN="CENTER">
<H3>
<A NAME="FpML_PaymentRouting"></A><FONT FACE="Courier New,Courier">FpML_PaymentRouting</FONT>
</H3>
<FONT FACE="Arial,Times Roman" SIZE="-1">
<BR>
<B><I>Description:</I></B>
<BR>
<BR>
<P>An entity that provides a structure for representing all the parties involved in routing a payment to an ultimate beneficiary. This can include the correspondent bank, any intermediary banks, and the beneficiary and beneficiary's bank.</P>
</FONT><FONT FACE="Arial,Times Roman" SIZE="-1">
<P>
<BR>
<B><I>Figure:</I></B>
</P>
<P>
<BR>
<IMG SRC="images\FpML_PaymentRouting.gif"></P>
</FONT><FONT FACE="Arial,Times Roman" SIZE="-1">
<P>
<BR>
<B><I>Contents:</I></B>
</P>
</FONT><FONT FACE="Courier New,Courier" SIZE="-1">
			<BR>
<B>correspondentInformation</B>
  (zero or one occurrence; contains the sub-element(s) defined by exactly one occurrence of the entity <A HREF="fx-componentDefinitions.asp#FpML_Routing">FpML_Routing</A>)
  <UL>
<UL>
<BR>
</UL>
<LI>
<P>The information required to identify the correspondent bank that will make delivery of the funds on the paying bank's behalf in the country where the payment is to be made</P>
</LI>
</UL>
			<BR>
<B>intermediaryInformation</B>
  (zero or more occurrences; contains the sub-element(s) defined by exactly one occurrence of the entity <A HREF="fx-componentDefinitions.asp#FpML_IntermediaryInformation">FpML_IntermediaryInformation</A>)
  <UL>
<UL>
<BR>
</UL>
<LI>
<P>Information to identify an intermediary through which payment will be made by the correspondent bank to the ultimate beneficiary of the funds.</P>
</LI>
</UL>
			<BR>
<B>beneficiaryInformation</B>
  (zero or one occurrence;
		</FONT><FONT FACE="Arial,Times Roman" SIZE="-1">
<P>
<BR>
<B><I>Used by:</I></B>
</P>
</FONT><FONT FACE="Courier New,Courier" SIZE="-1">
<P>
</P>
</FONT><FONT FACE="Arial,Times Roman" SIZE="-1">
<P>
<BR>
<B><I>DTD Fragment:</I></B>
</P>
</FONT><FONT FACE="Courier New,Courier" SIZE="-1">
<P>
<BR>&lt;!ENTITY % FpML_PaymentRouting "correspondentInformation? , intermediaryInformation* , beneficiaryInformation?"&gt;</P>
<BR>
</FONT>
<HR ALIGN="CENTER">
<H3>
<A NAME="FpML_PremiumQuote"></A><FONT FACE="Courier New,Courier">FpML_PremiumQuote</FONT>
</H3>
<FONT FACE="Arial,Times Roman" SIZE="-1">
<BR>
<B><I>Description:</I></B>
<BR>
<BR>
<P>An entity that describes the option premium as quoted.</P>
</FONT><FONT FACE="Arial,Times Roman" SIZE="-1">
<P>
<BR>
<B><I>Figure:</I></B>
</P>
<P>
<BR>
<IMG SRC="images\FpML_PremiumQuote.gif"></P>
</FONT><FONT FACE="Arial,Times Roman" SIZE="-1">
<P>
<BR>
<B><I>Contents:</I></B>
</P>
</FONT><FONT FACE="Courier New,Courier" SIZE="-1">
			<BR>
<B>premiumValue</B>
  (exactly one occurrence; of type <i>decimal</i>)
  <UL>
<UL>
<BR>
</UL>
<LI>
<P>The value of the premium quote. In general this will be either a percentage or an explicit amount.</P>
</LI>
</UL>
			<BR>
<B>premiumQuoteBasis</B>
  (exactly one occurrence; of type <i>string</i>, an enumerated domain value defined by <i<i><A href="schemeDefinitions.asp#premiumQuoteBasisScheme">premiumQuoteBasisScheme</A></i>)
   <UL>
<UL>
<BR>
</UL>
<LI>
<P>The method by which the option premium was quoted.</P>
</LI>
</UL>
		</FONT><FONT FACE="Arial,Times Roman" SIZE="-1">
<P>
<BR>
<B><I>Used by:</I></B>
</P>
</FONT><FONT FACE="Courier New,Courier" SIZE="-1">
<P>
<BR>
<A href="dataDictionary.asp#premiumQuote">premiumQuote</A>
</P>
</FONT><FONT FACE="Arial,Times Roman" SIZE="-1">
<P>
<BR>
<B><I>DTD Fragment:</I></B>
</P>
</FONT><FONT FACE="Courier New,Courier" SIZE="-1">
<P>
<BR>&lt;!ENTITY % FpML_PremiumQuote "premiumValue , premiumQuoteBasis"&gt;</P>
<BR>
</FONT>
<HR ALIGN="CENTER">
<H3>
<A NAME="FpML_QuotedAs"></A><FONT FACE="Courier New,Courier">FpML_QuotedAs</FONT>
</H3>
<FONT FACE="Arial,Times Roman" SIZE="-1">
<BR>
<B><I>Description:</I></B>
<BR>
<BR>
<P>An entity that describes how the option was quoted.</P>
</FONT><FONT FACE="Arial,Times Roman" SIZE="-1">
<P>
<BR>
<B><I>Figure:</I></B>
</P>
<P>
<BR>
<IMG SRC="images\FpML_QuotedAs.gif"></P>
</FONT><FONT FACE="Arial,Times Roman" SIZE="-1">
<P>
<BR>
<B><I>Contents:</I></B>
</P>
</FONT><FONT FACE="Courier New,Courier" SIZE="-1">
			<BR>
<B>optionOnCurrency</B>
  (exactly one occurrence; of type <i>string</i>, an enumerated domain value defined by <i<i><A href="schemeDefinitions.asp#currencyScheme">currencyScheme</A></i>)
   <UL>
<UL>
<BR>
</UL>
<LI>
<P>Either the callCurrencyAmount or the putCurrencyAmount defined elsewhere in the document. The currency reference denotes the option currency as the option was quoted (as opposed to the face currency).</P>
</LI>
</UL>
			<BR>
<B>faceOnCurrency</B>
  (exactly one occurrence; of type <i>string</i>, an enumerated domain value defined by <i<i><A href="schemeDefinitions.asp#currencyScheme">currencyScheme</A></i>)
   <UL>
<UL>
<BR>
</UL>
<LI>
<P>Either the callCurrencyAmount or the putCurrencyAmount defined elsewhere in the document.The currency reference denotes the face currency as the option was quoted (as opposed to the option currency).</P>
</LI>
</UL>
			<BR>
<B>quotedTenor</B>
  (zero or one occurrence; contains the sub-element(s) defined by exactly one occurrence of the entity <A HREF="shared-componentDefinitions.asp#FpML_Interval">FpML_Interval</A>)
  <UL>
<UL>
<BR>
</UL>
<LI>
<P>Code denoting the tenor of the option leg.</P>
</LI>
</UL>
		</FONT><FONT FACE="Arial,Times Roman" SIZE="-1">
<P>
<BR>
<B><I>Used by:</I></B>
</P>
</FONT><FONT FACE="Courier New,Courier" SIZE="-1">
<P>
<BR>
<A href="dataDictionary.asp#quotedAs">quotedAs</A>
</P>
</FONT><FONT FACE="Arial,Times Roman" SIZE="-1">
<P>
<BR>
<B><I>DTD Fragment:</I></B>
</P>
</FONT><FONT FACE="Courier New,Courier" SIZE="-1">
<P>
<BR>&lt;!ENTITY % FpML_QuotedAs "optionOnCurrency , faceOnCurrency , quotedTenor?"&gt;</P>
<BR>
</FONT>
<HR ALIGN="CENTER">
<H3>
<A NAME="FpML_QuotedCurrencyPair"></A><FONT FACE="Courier New,Courier">FpML_QuotedCurrencyPair</FONT>
</H3>
<FONT FACE="Arial,Times Roman" SIZE="-1">
<BR>
<B><I>Description:</I></B>
<BR>
<BR>
<P>An entity that describes the composition of a rate that has been quoted or is to be quoted.  This includes the two currencies and the quotation relationship between the two currencies and is used as a building block throughout the FX specification.</P>
</FONT><FONT FACE="Arial,Times Roman" SIZE="-1">
<P>
<BR>
<B><I>Figure:</I></B>
</P>
<P>
<BR>
<IMG SRC="images\FpML_QuotedCurrencyPair.gif"></P>
</FONT><FONT FACE="Arial,Times Roman" SIZE="-1">
<P>
<BR>
<B><I>Contents:</I></B>
</P>
</FONT><FONT FACE="Courier New,Courier" SIZE="-1">
			<BR>
<B>currency1</B>
  (exactly one occurrence; of type <i>string</i>, an enumerated domain value defined by <i<i><A href="schemeDefinitions.asp#currencyScheme">currencyScheme</A></i>)
   <UL>
<UL>
<BR>
</UL>
<LI>
<P>The first currency specified when a pair of currencies is to be evaluated.</P>
</LI>
</UL>
			<BR>
<B>currency2</B>
  (exactly one occurrence; of type <i>string</i>, an enumerated domain value defined by <i<i><A href="schemeDefinitions.asp#currencyScheme">currencyScheme</A></i>)
   <UL>
<UL>
<BR>
</UL>
<LI>
<P>The second currency specified when a pair of currencies is to be evaluated.</P>
</LI>
</UL>
			<BR>
<B>quoteBasis</B>
  (exactly one occurrence; of type <i>string</i>, an enumerated domain value defined by <i<i><A href="schemeDefinitions.asp#quoteBasisScheme">quoteBasisScheme</A></i>)
   <UL>
<UL>
<BR>
</UL>
<LI>
<P>The method by which the exchange rate is quoted.</P>
</LI>
</UL>
		</FONT><FONT FACE="Arial,Times Roman" SIZE="-1">
<P>
<BR>
<B><I>Used by:</I></B>
</P>
</FONT><FONT FACE="Courier New,Courier" SIZE="-1">
<P>
<BR>
<A href="dataDictionary.asp#quotedCurrencyPair">quotedCurrencyPair</A>
</P>
</FONT><FONT FACE="Arial,Times Roman" SIZE="-1">
<P>
<BR>
<B><I>DTD Fragment:</I></B>
</P>
</FONT><FONT FACE="Courier New,Courier" SIZE="-1">
<P>
<BR>&lt;!ENTITY % FpML_QuotedCurrencyPair "currency1 , currency2 , quoteBasis"&gt;</P>
<BR>
</FONT>
<HR ALIGN="CENTER">
<H3>
<A NAME="FpML_Routing"></A><FONT FACE="Courier New,Courier">FpML_Routing</FONT>
</H3>
<FONT FACE="Arial,Times Roman" SIZE="-1">
<BR>
<B><I>Description:</I></B>
<BR>
<BR>
<P>An entity that provides three alternative ways of identifying a party involved in the routing of a payment. The identification may use payment system identifiers only; actual name, address and other reference information; or a combination of both.</P>
</FONT><FONT FACE="Arial,Times Roman" SIZE="-1">
<P>
<BR>
<B><I>Figure:</I></B>
</P>
<P>
<BR>
<IMG SRC="images\FpML_Routing.gif"></P>
</FONT><FONT FACE="Arial,Times Roman" SIZE="-1">
<P>
<BR>
<B><I>Contents:</I></B>
</P>
</FONT><FONT FACE="Courier New,Courier" SIZE="-1">
			<BR>Either<UL>
<BR>
<B>routingIds</B>
  (exactly one occurrence; contains the sub-element(s) defined by exactly one occurrence of the entity <A HREF="fx-componentDefinitions.asp#FpML_RoutingIds">FpML_RoutingIds</A>)
  <UL>
<UL>
<BR>
</UL>
<LI>
<P>A set of unique identifiers for a party, eachone identifying the party within a payment system. The assumption is that each party will not have more than one identifier within the same payment system.</P>
</LI>
</UL>
</UL>
<BR>Or<UL>
<BR>
<B>routingExplicitDetails</B>
  (exactly one occurrence; contains the sub-element(s) defined by exactly one occurrence of the entity <A HREF="fx-componentDefinitions.asp#FpML_RoutingExplicitDetails">FpML_RoutingExplicitDetails</A>)
  <UL>
<UL>
<BR>
</UL>
<LI>
<P>A set of details that is used to identify a party involved in the routing of a payment when the party does not have a code that identifies it within one of the recognized payment systems.</P>
</LI>
</UL>
</UL>
<BR>Or<UL>
<BR>
<B>routingIdsAndExplicitDetails</B>
  (exactly one occurrence; contains the sub-element(s) defined by exactly one occurrence of the entity <A HREF="fx-componentDefinitions.asp#FpML_RoutingIdsAndExplicitDetails">FpML_RoutingIdsAndExplicitDetails</A>)
  <UL>
<UL>
<BR>
</UL>
<LI>
<P>A combination of coded payment system identifiers and details for physical addressing for a party involved in the routing of a payment.</P>
</LI>
</UL>
</UL>
		</FONT><FONT FACE="Arial,Times Roman" SIZE="-1">
<P>
<BR>
<B><I>Used by:</I></B>
</P>
</FONT><FONT FACE="Courier New,Courier" SIZE="-1">
<P>
<BR>
<A href="fx-componentDefinitions.asp#FpML_IntermediaryInformation">FpML_IntermediaryInformation</A>
<BR>
<A href="dataDictionary.asp#beneficiary">beneficiary</A>
<BR>
<A href="dataDictionary.asp#beneficiaryBank">beneficiaryBank</A>
<BR>
<A href="dataDictionary.asp#correspondentInformation">correspondentInformation</A>
</P>
</FONT><FONT FACE="Arial,Times Roman" SIZE="-1">
<P>
<BR>
<B><I>DTD Fragment:</I></B>
</P>
</FONT><FONT FACE="Courier New,Courier" SIZE="-1">
<P>
<BR>&lt;!ENTITY % FpML_Routing "(routingIds | routingExplicitDetails | routingIdsAndExplicitDetails)"&gt;</P>
<BR>
</FONT>
<HR ALIGN="CENTER">
<H3>
<A NAME="FpML_RoutingExplicitDetails"></A><FONT FACE="Courier New,Courier">FpML_RoutingExplicitDetails</FONT>
</H3>
<FONT FACE="Arial,Times Roman" SIZE="-1">
<BR>
<B><I>Description:</I></B>
<BR>
<BR>
<P>An entity that models name, address and supplementary textual information for the purposes of identifying a party involved in the routing of a payment.</P>
</FONT><FONT FACE="Arial,Times Roman" SIZE="-1">
<P>
<BR>
<B><I>Figure:</I></B>
</P>
<P>
<BR>
<IMG SRC="images\FpML_RoutingExplicitDetails.gif"></P>
</FONT><FONT FACE="Arial,Times Roman" SIZE="-1">
<P>
<BR>
<B><I>Contents:</I></B>
</P>
</FONT><FONT FACE="Courier New,Courier" SIZE="-1">
			<BR>
<B>routingName</B>
  (exactly one occurrence; of type <i>string</i>)
  <UL>
<UL>
<BR>
</UL>
<LI>
<P>A real name that is used to identify a party involved in the routing of a payment.</P>
</LI>
</UL>
			<BR>
<B>routingAddress</B>
  (zero or one occurrence; contains the sub-element(s) defined by exactly one occurrence of the entity <A HREF="fx-componentDefinitions.asp#FpML_Address">FpML_Address</A>)
  <UL>
<UL>
<BR>
</UL>
<LI>
<P>A physical postal address via which a payment can be routed.</P>
</LI>
</UL>
			<BR>
<B>routingAccountNumber</B>
  (zero or one occurrence; of type <i>string</i>)
  <UL>
<UL>
<BR>
</UL>
<LI>
<P>An account number via which a payment can be routed.</P>
</LI>
</UL>
			<BR>
<B>routingReferenceText</B>
  (zero or more occurrences; of type <i>string</i>)
  <UL>
<UL>
<BR>
</UL>
<LI>
<P>A piece of free-format text used to assist the identification of a party involved in the routing of a payment.</P>
</LI>
</UL>
		</FONT><FONT FACE="Arial,Times Roman" SIZE="-1">
<P>
<BR>
<B><I>Used by:</I></B>
</P>
</FONT><FONT FACE="Courier New,Courier" SIZE="-1">
<P>
<BR>
<A href="fx-componentDefinitions.asp#FpML_RoutingIdsAndExplicitDetails">FpML_RoutingIdsAndExplicitDetails</A>
<BR>
<A href="dataDictionary.asp#routingExplicitDetails">routingExplicitDetails</A>
</P>
</FONT><FONT FACE="Arial,Times Roman" SIZE="-1">
<P>
<BR>
<B><I>DTD Fragment:</I></B>
</P>
</FONT><FONT FACE="Courier New,Courier" SIZE="-1">
<P>
<BR>&lt;!ENTITY % FpML_RoutingExplicitDetails "routingName , routingAddress? , routingAccountNumber? , routingReferenceText*"&gt;</P>
<BR>
</FONT>
<HR ALIGN="CENTER">
<H3>
<A NAME="FpML_RoutingIds"></A><FONT FACE="Courier New,Courier">FpML_RoutingIds</FONT>
</H3>
<FONT FACE="Arial,Times Roman" SIZE="-1">
<BR>
<B><I>Description:</I></B>
<BR>
<BR>
<P>An entity that provides for identifying a party involved in the routing of a payment by means of one or more standard identification codes. For example, both a SWIFT BIC code and a national bank identifier may be required.</P>
</FONT><FONT FACE="Arial,Times Roman" SIZE="-1">
<P>
<BR>
<B><I>Figure:</I></B>
</P>
<P>
<BR>
<IMG SRC="images\FpML_RoutingIds.gif"></P>
</FONT><FONT FACE="Arial,Times Roman" SIZE="-1">
<P>
<BR>
<B><I>Contents:</I></B>
</P>
</FONT><FONT FACE="Courier New,Courier" SIZE="-1">
			<BR>
<B>routingId</B>
  (one or more occurrences; of type <i>string</i>, an enumerated domain value defined by <i<i><A href="schemeDefinitions.asp#routingIdScheme">routingIdScheme</A></i>)
   <UL>
<UL>
<BR>
</UL>
<LI>
<P>A unique identifier for party that is a participant in a recognized payment system.</P>
</LI>
</UL>
		</FONT><FONT FACE="Arial,Times Roman" SIZE="-1">
<P>
<BR>
<B><I>Used by:</I></B>
</P>
</FONT><FONT FACE="Courier New,Courier" SIZE="-1">
<P>
<BR>
<A href="dataDictionary.asp#routingIds">routingIds</A>
</P>
</FONT><FONT FACE="Arial,Times Roman" SIZE="-1">
<P>
<BR>
<B><I>DTD Fragment:</I></B>
</P>
</FONT><FONT FACE="Courier New,Courier" SIZE="-1">
<P>
<BR>&lt;!ENTITY % FpML_RoutingIds "routingId+"&gt;</P>
<BR>
</FONT>
<HR ALIGN="CENTER">
<H3>
<A NAME="FpML_RoutingIdsAndExplicitDetails"></A><FONT FACE="Courier New,Courier">FpML_RoutingIdsAndExplicitDetails</FONT>
</H3>
<FONT FACE="Arial,Times Roman" SIZE="-1">
<BR>
<B><I>Description:</I></B>
<BR>
<BR>
<P>An entity that provides a combination of payment system identification codes with physical postal address details, for the purposes of identifying a party involved in the routing of a payment.</P>
</FONT><FONT FACE="Arial,Times Roman" SIZE="-1">
<P>
<BR>
<B><I>Figure:</I></B>
</P>
<P>
<BR>
<IMG SRC="images\FpML_RoutingIdsAndExplicitDetails.gif"></P>
</FONT><FONT FACE="Arial,Times Roman" SIZE="-1">
<P>
<BR>
<B><I>Contents:</I></B>
</P>
</FONT><FONT FACE="Courier New,Courier" SIZE="-1">
			<BR>
<B>routingIds</B>
  (one or more occurrences; contains the sub-element(s) defined by exactly one occurrence of the entity <A HREF="fx-componentDefinitions.asp#FpML_RoutingIds">FpML_RoutingIds</A>)
  <UL>
<UL>
<BR>
</UL>
<LI>
<P>A set of unique identifiers for a party, eachone identifying the party within a payment system. The assumption is that each party will not have more than one identifier within the same payment system.</P>
</LI>
</UL>
			<BR>
<B>inherited element(s)</B> (this entity inherits the element(s) defined by
  exactly one occurrence of the entity <A HREF="#FpML_RoutingExplicitDetails">FpML_RoutingExplicitDetails</A>)
  <UL>
<UL>
<BR>
</UL>
<LI>
<P>An entity that models name, address and supplementary textual information for the purposes of identifying a party involved in the routing of a payment.</P>
</LI>
</UL>
		</FONT><FONT FACE="Arial,Times Roman" SIZE="-1">
<P>
<BR>
<B><I>Used by:</I></B>
</P>
</FONT><FONT FACE="Courier New,Courier" SIZE="-1">
<P>
<BR>
<A href="dataDictionary.asp#routingIdsAndExplicitDetails">routingIdsAndExplicitDetails</A>
</P>
</FONT><FONT FACE="Arial,Times Roman" SIZE="-1">
<P>
<BR>
<B><I>DTD Fragment:</I></B>
</P>
</FONT><FONT FACE="Courier New,Courier" SIZE="-1">
<P>
<BR>&lt;!ENTITY % FpML_RoutingIdsAndExplicitDetails "routingIds+ , %FpML_RoutingExplicitDetails;"&gt;</P>
<BR>
</FONT>
<HR ALIGN="CENTER">
<H3>
<A NAME="FpML_SettlementInformation"></A><FONT FACE="Courier New,Courier">FpML_SettlementInformation</FONT>
</H3>
<FONT FACE="Arial,Times Roman" SIZE="-1">
<BR>
<B><I>Description:</I></B>
<BR>
<BR>
<P>An entity that represents the choice of methods for settling a potential currency payment resulting from a trade: by means of a standard settlement instruction, by netting it out with other payments, or with an explicit settlement instruction.</P>
</FONT><FONT FACE="Arial,Times Roman" SIZE="-1">
<P>
<BR>
<B><I>Figure:</I></B>
</P>
<P>
<BR>
<IMG SRC="images\FpML_SettlementInformation.gif"></P>
</FONT><FONT FACE="Arial,Times Roman" SIZE="-1">
<P>
<BR>
<B><I>Contents:</I></B>
</P>
</FONT><FONT FACE="Courier New,Courier" SIZE="-1">
			<BR>Either<UL>
<BR>
<B>standardSettlementStyle</B>
  (exactly one occurrence; of type <i>string</i>, an enumerated domain value defined by <i<i><A href="schemeDefinitions.asp#standardSettlementStyleScheme">standardSettlementStyleScheme</A></i>)
   <UL>
<UL>
<BR>
</UL>
<LI>
<P>An optional element used to describe how a trade will settle.  This defines a scheme and is used for identifying trades that are identified as settling standard and/or flagged for settlement netting.</P>
</LI>
</UL>
</UL>
<BR>Or<UL>
<BR>
<B>settlementInstruction</B>
  (exactly one occurrence; contains the sub-element(s) defined by exactly one occurrence of the entity <A HREF="fx-componentDefinitions.asp#FpML_SettlementInstruction">FpML_SettlementInstruction</A>)
  <UL>
<UL>
<BR>
</UL>
<LI>
<P>An explicit specification of how a currency payment is to be made, when the payment is not netted and the route is other than the recipient's standard settlement instruction.</P>
</LI>
</UL>
</UL>
		</FONT><FONT FACE="Arial,Times Roman" SIZE="-1">
<P>
<BR>
<B><I>Used by:</I></B>
</P>
</FONT><FONT FACE="Courier New,Courier" SIZE="-1">
<P>
<BR>
<A href="dataDictionary.asp#settlementInformation">settlementInformation</A>
</P>
</FONT><FONT FACE="Arial,Times Roman" SIZE="-1">
<P>
<BR>
<B><I>DTD Fragment:</I></B>
</P>
</FONT><FONT FACE="Courier New,Courier" SIZE="-1">
<P>
<BR>&lt;!ENTITY % FpML_SettlementInformation "standardSettlementStyle | settlementInstruction"&gt;</P>
<BR>
</FONT>
<HR ALIGN="CENTER">
<H3>
<A NAME="FpML_SettlementInstruction"></A><FONT FACE="Courier New,Courier">FpML_SettlementInstruction</FONT>
</H3>
<FONT FACE="Arial,Times Roman" SIZE="-1">
<BR>
<B><I>Description:</I></B>
<BR>
<BR>
<P>An entity that models a complete instruction for settling a currency payment, including the settlement method to be used, the correspondent bank, any intermediary banks and the ultimate beneficary.</P>
</FONT><FONT FACE="Arial,Times Roman" SIZE="-1">
<P>
<BR>
<B><I>Figure:</I></B>
</P>
<P>
<BR>
<IMG SRC="images\FpML_SettlementInstruction.gif"></P>
</FONT><FONT FACE="Arial,Times Roman" SIZE="-1">
<P>
<BR>
<B><I>Contents:</I></B>
</P>
</FONT><FONT FACE="Courier New,Courier" SIZE="-1">
			<BR>
<B>settlementMethod</B>
  (zero or one occurrence; of type <i>string</i>, an enumerated domain value defined by <i<i><A href="schemeDefinitions.asp#settlementMethodScheme">settlementMethodScheme</A></i>)
   <UL>
<UL>
<BR>
</UL>
<LI>
<P>The mechanism by which settlement is to be made. The scheme of domain values will include standard mechanisms such as CLS, Fedwire, Chips ABA, Chips UID, SWIFT, CHAPS and DDA.</P>
</LI>
</UL>
			<BR>
<B>correspondentInformation</B>
  (zero or one occurrence; contains the sub-element(s) defined by exactly one occurrence of the entity <A HREF="fx-componentDefinitions.asp#FpML_Routing">FpML_Routing</A>)
  <UL>
<UL>
<BR>
</UL>
<LI>
<P>The information required to identify the correspondent bank that will make delivery of the funds on the paying bank's behalf in the country where the payment is to be made</P>
</LI>
</UL>
			<BR>
<B>intermediaryInformation</B>
  (zero or more occurrences; contains the sub-element(s) defined by exactly one occurrence of the entity <A HREF="fx-componentDefinitions.asp#FpML_IntermediaryInformation">FpML_IntermediaryInformation</A>)
  <UL>
<UL>
<BR>
</UL>
<LI>
<P>Information to identify an intermediary through which payment will be made by the correspondent bank to the ultimate beneficiary of the funds.</P>
</LI>
</UL>
			<BR>
<B>beneficiaryBank</B>
  (zero or one occurrence; of type <i>string</i>)
  <UL>
<UL>
<BR>
</UL>
<LI>
<P>The bank that acts for the ultimate beneficiary of the funds in receiving payments.</P>
</LI>
</UL>
			<BR>
<B>beneficiary</B>
  (exactly one occurrence; contains the sub-element(s) defined by exactly one occurrence of the entity <A HREF="fx-componentDefinitions.asp#FpML_Routing">FpML_Routing</A>)
  <UL>
<UL>
<BR>
</UL>
<LI>
<P>The ultimate beneficiary of the funds. The beneficiary can be identified either by an account at the beneficiaryBank (qv) or by explicit routingInformation. This element provides for the latter.</P>
</LI>
</UL>
			<BR>
<B>splitSettlement</B>
  (zero or more occurrences; contains the sub-element(s) defined by exactly one occurrence of the entity <A HREF="fx-componentDefinitions.asp#FpML_SplitSettlement">FpML_SplitSettlement</A>)
  <UL>
<UL>
<BR>
</UL>
<LI>
<P>The set of individual payments that are to be made when a currency payment settling a trade needs to be split between a number of ultimate beneficiaries. Each split payment may need to have its own routing information.</P>
</LI>
</UL>
		</FONT><FONT FACE="Arial,Times Roman" SIZE="-1">
<P>
<BR>
<B><I>Used by:</I></B>
</P>
</FONT><FONT FACE="Courier New,Courier" SIZE="-1">
<P>
<BR>
<A href="dataDictionary.asp#settlementInstruction">settlementInstruction</A>
</P>
</FONT><FONT FACE="Arial,Times Roman" SIZE="-1">
<P>
<BR>
<B><I>DTD Fragment:</I></B>
</P>
</FONT><FONT FACE="Courier New,Courier" SIZE="-1">
<P>
<BR>&lt;!ENTITY % FpML_SettlementInstruction "settlementMethod? , correspondentInformation? , intermediaryInformation* , beneficiaryBank? , beneficiary , splitSettlement*"&gt;</P>
<BR>
</FONT>
<HR ALIGN="CENTER">
<H3>
<A NAME="FpML_SideRate"></A><FONT FACE="Courier New,Courier">FpML_SideRate</FONT>
</H3>
<FONT FACE="Arial,Times Roman" SIZE="-1">
<BR>
<B><I>Description:</I></B>
<BR>
<BR>
<P>An entity that is used for describing a particular rate against base currency.  Exists within FpML_SideRates.</P>
</FONT><FONT FACE="Arial,Times Roman" SIZE="-1">
<P>
<BR>
<B><I>Figure:</I></B>
</P>
<P>
<BR>
<IMG SRC="images\FpML_SideRate.gif"></P>
</FONT><FONT FACE="Arial,Times Roman" SIZE="-1">
<P>
<BR>
<B><I>Contents:</I></B>
</P>
</FONT><FONT FACE="Courier New,Courier" SIZE="-1">
			<BR>
<B>currency</B>
  (exactly one occurrence; of type <i>string</i>, an enumerated domain value defined by <i<i><A href="schemeDefinitions.asp#currencyScheme">currencyScheme</A></i>)
   <UL>
<UL>
<BR>
</UL>
<LI>
<P>The currency in which an amount is denominated.</P>
</LI>
</UL>
			<BR>
<B>sideRateBasis</B>
  (exactly one occurrence; of type <i>string</i>, an enumerated domain value defined by <i<i><A href="schemeDefinitions.asp#sideRateBasisScheme">sideRateBasisScheme</A></i>)
   <UL>
<UL>
<BR>
</UL>
<LI>
<P>The method by which the exchange rate against base currency is quoted.</P>
</LI>
</UL>
			<BR>
<B>rate</B>
  (exactly one occurrence; of type <i>decimal</i>)
  <UL>
<UL>
<BR>
</UL>
<LI>
<P>The rate of exchange between the two currencies of the leg of a deal.  Must be specified with a quote basis.</P>
</LI>
</UL>
			<BR>
<B>spotRate</B>
  (zero or one occurrence; of type <i>string</i>)
  <UL>
<UL>
<BR>
</UL>
<LI>
<P>An optional element used for FX forwards and certain types of FX OTC options.  For deals consumated in the FX Forwards Market, this represents the current market rate for a particular currency pair.  For barrier and digital/binary options, it can be useful to include the spot rate at the time the option was executed to make it easier to know whether the option needs to move "up" or "down" to be triggered.</P>
</LI>
</UL>
			<BR>
<B>forwardPoints</B>
  (zero or one occurrence; of type <i>string</i>)
  <UL>
<UL>
<BR>
</UL>
<LI>
<P>An optional element used for deals consumated in the FX Forwards market. Forward points represent the interest rate differential between the two currencies traded and are quoted as a preminum or a discount.  Forward points are added to, or subtracted from, the spot rate to create the rate of the forward trade.</P>
</LI>
</UL>
		</FONT><FONT FACE="Arial,Times Roman" SIZE="-1">
<P>
<BR>
<B><I>Used by:</I></B>
</P>
</FONT><FONT FACE="Courier New,Courier" SIZE="-1">
<P>
<BR>
<A href="dataDictionary.asp#currency1SideRate">currency1SideRate</A>
<BR>
<A href="dataDictionary.asp#currency2SideRate">currency2SideRate</A>
</P>
</FONT><FONT FACE="Arial,Times Roman" SIZE="-1">
<P>
<BR>
<B><I>DTD Fragment:</I></B>
</P>
</FONT><FONT FACE="Courier New,Courier" SIZE="-1">
<P>
<BR>&lt;!ENTITY % FpML_SideRate "currency , sideRateBasis , rate , spotRate? , forwardPoints?"&gt;</P>
<BR>
</FONT>
<HR ALIGN="CENTER">
<H3>
<A NAME="FpML_SideRates"></A><FONT FACE="Courier New,Courier">FpML_SideRates</FONT>
</H3>
<FONT FACE="Arial,Times Roman" SIZE="-1">
<BR>
<B><I>Description:</I></B>
<BR>
<BR>
<P>An entity that is used for including rates against base currency for non-base currency FX contracts.</P>
</FONT><FONT FACE="Arial,Times Roman" SIZE="-1">
<P>
<BR>
<B><I>Figure:</I></B>
</P>
<P>
<BR>
<IMG SRC="images\FpML_SideRates.gif"></P>
</FONT><FONT FACE="Arial,Times Roman" SIZE="-1">
<P>
<BR>
<B><I>Contents:</I></B>
</P>
</FONT><FONT FACE="Courier New,Courier" SIZE="-1">
			<BR>
<B>baseCurrency</B>
  (exactly one occurrence; of type <i>string</i>)
  <UL>
<UL>
<BR>
</UL>
<LI>
<P>The currency that is used as the basis for the side rates when calculating a cross rate.</P>
</LI>
</UL>
			<BR>
<B>currency1SideRate</B>
  (zero or one occurrence; contains the sub-element(s) defined by exactly one occurrence of the entity <A HREF="fx-componentDefinitions.asp#FpML_SideRate">FpML_SideRate</A>)
  <UL>
<UL>
<BR>
</UL>
<LI>
<P>The exchange rate for the first currency of the trade against base currency.</P>
</LI>
</UL>
			<BR>
<B>currency2SideRate</B>
  (zero or one occurrence; contains the sub-element(s) defined by exactly one occurrence of the entity <A HREF="fx-componentDefinitions.asp#FpML_SideRate">FpML_SideRate</A>)
  <UL>
<UL>
<BR>
</UL>
<LI>
<P>The exchange rate for the second currency of the trade against base currency.</P>
</LI>
</UL>
		</FONT><FONT FACE="Arial,Times Roman" SIZE="-1">
<P>
<BR>
<B><I>Used by:</I></B>
</P>
</FONT><FONT FACE="Courier New,Courier" SIZE="-1">
<P>
<BR>
<A href="dataDictionary.asp#sideRates">sideRates</A>
</P>
</FONT><FONT FACE="Arial,Times Roman" SIZE="-1">
<P>
<BR>
<B><I>DTD Fragment:</I></B>
</P>
</FONT><FONT FACE="Courier New,Courier" SIZE="-1">
<P>
<BR>&lt;!ENTITY % FpML_SideRates "baseCurrency , currency1SideRate? , currency2SideRate?"&gt;</P>
<BR>
</FONT>
<HR ALIGN="CENTER">
<H3>
<A NAME="FpML_SplitSettlement"></A><FONT FACE="Courier New,Courier">FpML_SplitSettlement</FONT>
</H3>
<FONT FACE="Arial,Times Roman" SIZE="-1">
<BR>
<B><I>Description:</I></B>
<BR>
<BR>
<P>An entity that supports the division of a gross settlement amount into a number of split settlements, each requiring its own settlement instruction.</P>
</FONT><FONT FACE="Arial,Times Roman" SIZE="-1">
<P>
<BR>
<B><I>Figure:</I></B>
</P>
<P>
<BR>
<IMG SRC="images\FpML_SplitSettlement.gif"></P>
</FONT><FONT FACE="Arial,Times Roman" SIZE="-1">
<P>
<BR>
<B><I>Contents:</I></B>
</P>
</FONT><FONT FACE="Courier New,Courier" SIZE="-1">
			<BR>
<B>splitSettlementAmount</B>
  (exactly one occurrence; contains the sub-element(s) defined by exactly one occurrence of the entity <A HREF="shared-componentDefinitions.asp#FpML_Money">FpML_Money</A>)
  <UL>
<UL>
<BR>
</UL>
<LI>
<P>One of the monetary amounts in a split settlement payment.</P>
</LI>
</UL>
			<BR>
<B>beneficiaryBank</B>
  (zero or one occurrence; of type <i>string</i>)
  <UL>
<UL>
<BR>
</UL>
<LI>
<P>The bank that acts for the ultimate beneficiary of the funds in receiving payments.</P>
</LI>
</UL>
			<BR>
<B>beneficiary</B>
  (exactly one occurrence; contains the sub-element(s) defined by exactly one occurrence of the entity <A HREF="fx-componentDefinitions.asp#FpML_Routing">FpML_Routing</A>)
  <UL>
<UL>
<BR>
</UL>
<LI>
<P>The ultimate beneficiary of the funds. The beneficiary can be identified either by an account at the beneficiaryBank (qv) or by explicit routingInformation. This element provides for the latter.</P>
</LI>
</UL>
		</FONT><FONT FACE="Arial,Times Roman" SIZE="-1">
<P>
<BR>
<B><I>Used by:</I></B>
</P>
</FONT><FONT FACE="Courier New,Courier" SIZE="-1">
<P>
<BR>
<A href="dataDictionary.asp#splitSettlement">splitSettlement</A>
</P>
</FONT><FONT FACE="Arial,Times Roman" SIZE="-1">
<P>
<BR>
<B><I>DTD Fragment:</I></B>
</P>
</FONT><FONT FACE="Courier New,Courier" SIZE="-1">
<P>
<BR>&lt;!ENTITY % FpML_SplitSettlement "splitSettlementAmount , beneficiaryBank? , beneficiary"&gt;</P>
<BR>
</FONT>
<HR ALIGN="CENTER">
<H3>
<A NAME="FpML_StreetAddress"></A><FONT FACE="Courier New,Courier">FpML_StreetAddress</FONT>
</H3>
<FONT FACE="Arial,Times Roman" SIZE="-1">
<BR>
<B><I>Description:</I></B>
<BR>
<BR>
<P>An entity that describes the set of street and building number information that identifies a postal address within a city.</P>
</FONT><FONT FACE="Arial,Times Roman" SIZE="-1">
<P>
<BR>
<B><I>Figure:</I></B>
</P>
<P>
<BR>
<IMG SRC="images\FpML_StreetAddress.gif"></P>
</FONT><FONT FACE="Arial,Times Roman" SIZE="-1">
<P>
<BR>
<B><I>Contents:</I></B>
</P>
</FONT><FONT FACE="Courier New,Courier" SIZE="-1">
			<BR>
<B>streetLine</B>
  (one or more occurrences; of type <i>string</i>)
  <UL>
<UL>
<BR>
</UL>
<LI>
<P>An individual line of street and building number information, forming part of a postal address.</P>
</LI>
</UL>
		</FONT><FONT FACE="Arial,Times Roman" SIZE="-1">
<P>
<BR>
<B><I>Used by:</I></B>
</P>
</FONT><FONT FACE="Courier New,Courier" SIZE="-1">
<P>
<BR>
<A href="dataDictionary.asp#streetAddress">streetAddress</A>
</P>
</FONT><FONT FACE="Arial,Times Roman" SIZE="-1">
<P>
<BR>
<B><I>DTD Fragment:</I></B>
</P>
</FONT><FONT FACE="Courier New,Courier" SIZE="-1">
<P>
<BR>&lt;!ENTITY % FpML_StreetAddress "streetLine+"&gt;</P>
<BR>
</FONT>
<HR ALIGN="CENTER">
</BODY>
</HTML>
