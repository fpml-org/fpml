<%response.buffer=true%>
<html>
<head>
<TITLE>FpML Interest Rate Derivative Component Definitions</TITLE>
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
<H1 ALIGN="LEFT">FpML Interest Rate Derivative Component Definitions<br>Working Draft 30 January 2002</H1>
<H2 ALIGN="LEFT">Version:
			3.0<br>
</H2>
<H4 ALIGN="LEFT">This version:
			<i>http://www.fpml.org/spec/2002/wd-fpml-ird-componentDefinitions-3-0-2002-01-30</i>
</H4>
<H4 ALIGN="LEFT">Latest version:
			<A HREF="http://www.fpml.org/spec/fpml-3-0"><i>http://www.fpml.org/spec/fpml-3-0</i></A>
</H4>
<H4 ALIGN="LEFT">Previous version:
			<A HREF="http://www.fpml.org/spec/2002/tr-fpml-2-0-2002-01-14"><i>http://www.fpml.org/spec/2002/tr-fpml-2-0-2002-01-14</i></A>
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
<B>DTD:</B>wd-fpml-dtd-ird-3-0-2002-01-30.dtd<H2>Entity Definitions</H2>
<H3>
<A NAME="FpML_BulletPayment"></A><FONT FACE="Courier New,Courier">FpML_BulletPayment</FONT>
</H3>
<FONT FACE="Arial,Times Roman" SIZE="-1">
<BR>
<B><I>Description:</I></B>
<BR>
<BR>
<P>An entity for defining a single known payment between two parties.</P>
</FONT><FONT FACE="Arial,Times Roman" SIZE="-1">
<P>
<BR>
<B><I>Figure:</I></B>
</P>
<P>
<BR>
<IMG SRC="images\FpML_BulletPayment.gif"></P>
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
<B>payment</B>
  (exactly one occurrence; contains the sub-element(s) defined by exactly one occurrence of the entity <A HREF="shared-componentDefinitions.asp#FpML_Payment">FpML_Payment</A>)
  <UL>
<UL>
<BR>
</UL>
<LI>
<P>A known payment between two parties.</P>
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
<A href="dataDictionary.asp#bulletPayment">bulletPayment</A>
</P>
</FONT><FONT FACE="Arial,Times Roman" SIZE="-1">
<P>
<BR>
<B><I>DTD Fragment:</I></B>
</P>
</FONT><FONT FACE="Courier New,Courier" SIZE="-1">
<P>
<BR>&lt;!ENTITY % FpML_BulletPayment "%FpML_Product;, payment"&gt;</P>
<BR>
</FONT>
<HR ALIGN="CENTER">
<H3>
<A NAME="FpML_Calculation"></A><FONT FACE="Courier New,Courier">FpML_Calculation</FONT>
</H3>
<FONT FACE="Arial,Times Roman" SIZE="-1">
<BR>
<B><I>Description:</I></B>
<BR>
<BR>
<P>An entity for defining the parameters used in the calculation of fixed or floating calculation period amounts.</P>
</FONT><FONT FACE="Arial,Times Roman" SIZE="-1">
<P>
<BR>
<B><I>Figure:</I></B>
</P>
<P>
<BR>
<IMG SRC="images\FpML_Calculation.gif"></P>
</FONT><FONT FACE="Arial,Times Roman" SIZE="-1">
<P>
<BR>
<B><I>Contents:</I></B>
</P>
</FONT><FONT FACE="Courier New,Courier" SIZE="-1">
			<BR>Either<UL>
<BR>
<B>notionalSchedule</B>
  (exactly one occurrence; contains the sub-element(s) defined by exactly one occurrence of the entity <A HREF="ird-componentDefinitions.asp#FpML_Notional">FpML_Notional</A>)
  <UL>
<UL>
<BR>
</UL>
<LI>
<P>The notional amount or notional amount schedule.</P>
</LI>
</UL>
</UL>
<BR>Or<UL>
<BR>
<B>fxLinkedNotionalSchedule</B>
  (exactly one occurrence; contains the sub-element(s) defined by exactly one occurrence of the entity <A HREF="ird-componentDefinitions.asp#FpML_FxLinkedNotionalSchedule">FpML_FxLinkedNotionalSchedule</A>)
  <UL>
<UL>
<BR>
</UL>
<LI>
<P>A notional amount schedule where each notional that applies to a calculation period is calculated with reference to a notional amount or notional amount schedule in a different currency by means of a spot currency exchange rate which is normally observed at the beginning of each period.</P>
</LI>
</UL>
</UL>
			<BR>Either<UL>
<BR>
<B>fixedRateSchedule</B>
  (exactly one occurrence; contains the sub-element(s) defined by exactly one occurrence of the entity <A HREF="shared-componentDefinitions.asp#FpML_Schedule">FpML_Schedule</A>)
  <UL>
<UL>
<BR>
</UL>
<LI>
<P>The fixed rate or fixed rate schedule expressed as explicit fixed rates and dates.  In the case of a schedule, the step dates may be subject to adjustment in accordance with any adjustments specified in calculationPeriodDatesAdjustments.</P>
</LI>
</UL>
</UL>
<BR>Or<UL>
<BR>
<B>floatingRateCalculation</B>
  (exactly one occurrence; contains the sub-element(s) defined by exactly one occurrence of the entity <A HREF="ird-componentDefinitions.asp#FpML_FloatingRateCalculation">FpML_FloatingRateCalculation</A>)
  <UL>
<UL>
<BR>
</UL>
<LI>
<P>The floating rate calculation definitions.</P>
</LI>
</UL>
</UL>
			<BR>
<B>dayCountFraction</B>
  (exactly one occurrence; of type <i>string</i>, an enumerated domain value defined by <i<i><A href="schemeDefinitions.asp#dayCountFractionScheme">dayCountFractionScheme</A></i>)
   <UL>
<UL>
<BR>
</UL>
<LI>
<P>The day count fraction.</P>
</LI>
</UL>
			<BR>
<B>discounting</B>
  (zero or one occurrence; contains the sub-element(s) defined by exactly one occurrence of the entity <A HREF="ird-componentDefinitions.asp#FpML_Discounting">FpML_Discounting</A>)
  <UL>
<UL>
<BR>
</UL>
<LI>
<P>The parameters specifying any discounting conventions that may apply. This element must only be included if discounting applies.</P>
</LI>
</UL>
			<BR>
<B>compoundingMethod</B>
  (zero or one occurrence; of type <i>string</i>, an enumerated domain value defined by <i<i><A href="schemeDefinitions.asp#compoundingMethodScheme">compoundingMethodScheme</A></i>)
   <UL>
<UL>
<BR>
</UL>
<LI>
<P>If more than one calculation period contributes to a single payment amount this element specifies whether compounding is applicable, and if so, what compounding method is to be used. This element must only be included when more than one calculation period contributes to a single payment amount.</P>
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
<A href="dataDictionary.asp#calculation">calculation</A>
</P>
</FONT><FONT FACE="Arial,Times Roman" SIZE="-1">
<P>
<BR>
<B><I>DTD Fragment:</I></B>
</P>
</FONT><FONT FACE="Courier New,Courier" SIZE="-1">
<P>
<BR>&lt;!ENTITY % FpML_Calculation "((notionalSchedule | fxLinkedNotionalSchedule) , (fixedRateSchedule | floatingRateCalculation) , dayCountFraction , discounting? , compoundingMethod?)"&gt;</P>
<BR>
</FONT>
<HR ALIGN="CENTER">
<H3>
<A NAME="FpML_CalculationPeriod"></A><FONT FACE="Courier New,Courier">FpML_CalculationPeriod</FONT>
</H3>
<FONT FACE="Arial,Times Roman" SIZE="-1">
<BR>
<B><I>Description:</I></B>
<BR>
<BR>
<P>An entity for defining the parameters used in the calculation of a fixed or floating rate calculation period amount. This entity forms part of the cashflows representation of a swap stream.</P>
</FONT><FONT FACE="Arial,Times Roman" SIZE="-1">
<P>
<BR>
<B><I>Figure:</I></B>
</P>
<P>
<BR>
<IMG SRC="images\FpML_CalculationPeriod.gif"></P>
</FONT><FONT FACE="Arial,Times Roman" SIZE="-1">
<P>
<BR>
<B><I>Contents:</I></B>
</P>
</FONT><FONT FACE="Courier New,Courier" SIZE="-1">
			<BR>
<B>adjustedStartDate</B>
  (exactly one occurrence; of type <i>date</i>)
  <UL>
<UL>
<BR>
</UL>
<LI>
<P>The calculation period start date, adjusted according to any relevant business day convention.</P>
</LI>
</UL>
			<BR>
<B>adjustedEndDate</B>
  (exactly one occurrence; of type <i>date</i>)
  <UL>
<UL>
<BR>
</UL>
<LI>
<P>The calculation period end date, adjusted according to any relevant business day convention.</P>
</LI>
</UL>
			<BR>Either<UL>
<BR>
<B>notionalAmount</B>
  (exactly one occurrence; of type <i>decimal</i>)
  <UL>
<UL>
<BR>
</UL>
<LI>
<P>The calculation period notional amount.</P>
</LI>
</UL>
</UL>
<BR>Or<UL>
<BR>
<B>fxLinkedNotionalAmount</B>
  (exactly one occurrence; contains the sub-element(s) defined by exactly one occurrence of the entity <A HREF="ird-componentDefinitions.asp#FpML_FxLinkedNotionalAmount">FpML_FxLinkedNotionalAmount</A>)
  <UL>
<UL>
<BR>
</UL>
<LI>
<P>The amount that a cashflow will accrue interest on. This is the calculated amount of the fx linked notional - ie the other currency notional amount multiplied by the appropriate fx spot rate.</P>
</LI>
</UL>
</UL>
			<BR>Either<UL>
<BR>
<B>floatingRateDefinition</B>
  (exactly one occurrence; contains the sub-element(s) defined by exactly one occurrence of the entity <A HREF="ird-componentDefinitions.asp#FpML_FloatingRateDefinition">FpML_FloatingRateDefinition</A>)
  <UL>
<UL>
<BR>
</UL>
<LI>
<P>The floating rate reset information for the calculation period.</P>
</LI>
</UL>
</UL>
<BR>Or<UL>
<BR>
<B>fixedRate</B>
  (exactly one occurrence; of type <i>decimal</i>)
  <UL>
<UL>
<BR>
</UL>
<LI>
<P>The calculation period fixed rate. A per annum rate, expressed as a decimal. A fixed rate of 5% would be represented as 0.05.</P>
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
<A href="dataDictionary.asp#calculationPeriod">calculationPeriod</A>
</P>
</FONT><FONT FACE="Arial,Times Roman" SIZE="-1">
<P>
<BR>
<B><I>DTD Fragment:</I></B>
</P>
</FONT><FONT FACE="Courier New,Courier" SIZE="-1">
<P>
<BR>&lt;!ENTITY % FpML_CalculationPeriod "adjustedStartDate , adjustedEndDate , (notionalAmount | fxLinkedNotionalAmount) , (floatingRateDefinition | fixedRate)"&gt;</P>
<BR>
</FONT>
<HR ALIGN="CENTER">
<H3>
<A NAME="FpML_CalculationPeriodAmount"></A><FONT FACE="Courier New,Courier">FpML_CalculationPeriodAmount</FONT>
</H3>
<FONT FACE="Arial,Times Roman" SIZE="-1">
<BR>
<B><I>Description:</I></B>
<BR>
<BR>
<P>An entity for defining the parameters used in the calculation of fixed or floating rate calculation period amounts or for specifying a known calculation period amount or known amount schedule.</P>
</FONT><FONT FACE="Arial,Times Roman" SIZE="-1">
<P>
<BR>
<B><I>Figure:</I></B>
</P>
<P>
<BR>
<IMG SRC="images\FpML_CalculationPeriodAmount.gif"></P>
</FONT><FONT FACE="Arial,Times Roman" SIZE="-1">
<P>
<BR>
<B><I>Contents:</I></B>
</P>
</FONT><FONT FACE="Courier New,Courier" SIZE="-1">
			<BR>Either<UL>
<BR>
<B>calculation</B>
  (exactly one occurrence; contains the sub-element(s) defined by exactly one occurrence of the entity <A HREF="ird-componentDefinitions.asp#FpML_Calculation">FpML_Calculation</A>)
  <UL>
<UL>
<BR>
</UL>
<LI>
<P>The parameters used in the calculation of fixed or floating rate calculation period amounts.</P>
</LI>
</UL>
</UL>
<BR>Or<UL>
<BR>
<B>knownAmountSchedule</B>
  (exactly one occurrence; contains the sub-element(s) defined by exactly one occurrence of the entity <A HREF="shared-componentDefinitions.asp#FpML_AmountSchedule">FpML_AmountSchedule</A>)
  <UL>
<UL>
<BR>
</UL>
<LI>
<P>The known calculation period amount or a known amount schedule expressed as explicit known amounts and dates. In the case of a schedule, the step dates may be subject to adjustment in accordance with any adjustments specified in calculationPeriodDatesAdjustments.</P>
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
<A href="dataDictionary.asp#calculationPeriodAmount">calculationPeriodAmount</A>
</P>
</FONT><FONT FACE="Arial,Times Roman" SIZE="-1">
<P>
<BR>
<B><I>DTD Fragment:</I></B>
</P>
</FONT><FONT FACE="Courier New,Courier" SIZE="-1">
<P>
<BR>&lt;!ENTITY % FpML_CalculationPeriodAmount "calculation | knownAmountSchedule"&gt;</P>
<BR>
</FONT>
<HR ALIGN="CENTER">
<H3>
<A NAME="FpML_CalculationPeriodDates"></A><FONT FACE="Courier New,Courier">FpML_CalculationPeriodDates</FONT>
</H3>
<FONT FACE="Arial,Times Roman" SIZE="-1">
<BR>
<B><I>Description:</I></B>
<BR>
<BR>
<P>An entity for defining the parameters used to generate the calculation periods dates schedule, including the specification of any initial or final stub calculation periods.  A calculation period schedule consists of an optional initial stub calculation period, one or more regular calculation periods and an optional final stub calculation period.  In the absence of any initial or final stub calculation periods, the regular part of the calculation period schedule is assumed to be between the effective date and the termination date. No implicit stubs are allowed, i.e. stubs must be explicitly specified using an appropriate combination of firstPeriodStartDate, firstRegularPeriodStartDate and lastRegularPeriodEndDate.</P>
</FONT><FONT FACE="Arial,Times Roman" SIZE="-1">
<P>
<BR>
<B><I>Figure:</I></B>
</P>
<P>
<BR>
<IMG SRC="images\FpML_CalculationPeriodDates.gif"></P>
</FONT><FONT FACE="Arial,Times Roman" SIZE="-1">
<P>
<BR>
<B><I>Contents:</I></B>
</P>
</FONT><FONT FACE="Courier New,Courier" SIZE="-1">
			<BR>
<B>effectiveDate</B>
  (exactly one occurrence; contains the sub-element(s) defined by exactly one occurrence of the entity <A HREF="shared-componentDefinitions.asp#FpML_AdjustableDate">FpML_AdjustableDate</A>)
  <UL>
<UL>
<BR>
</UL>
<LI>
<P>The first day of the term of the trade. This day may be subject to adjustment in accordance with a business day convention.</P>
</LI>
</UL>
			<BR>
<B>terminationDate</B>
  (exactly one occurrence; contains the sub-element(s) defined by exactly one occurrence of the entity <A HREF="shared-componentDefinitions.asp#FpML_AdjustableDate">FpML_AdjustableDate</A>)
  <UL>
<UL>
<BR>
</UL>
<LI>
<P>The last day of the term of the trade. This day may be subject to adjustment in accordance with a business day convention.</P>
</LI>
</UL>
			<BR>
<B>calculationPeriodDatesAdjustments</B>
  (exactly one occurrence; contains the sub-element(s) defined by exactly one occurrence of the entity <A HREF="shared-componentDefinitions.asp#FpML_BusinessDayAdjustments">FpML_BusinessDayAdjustments</A>)
  <UL>
<UL>
<BR>
</UL>
<LI>
<P>The business day convention to apply to each calculation period end date if it would otherwise fall on a day that is not a business day in the specified financial business centers.</P>
</LI>
</UL>
			<BR>
<B>firstPeriodStartDate</B>
  (zero or one occurrence; contains the sub-element(s) defined by exactly one occurrence of the entity <A HREF="shared-componentDefinitions.asp#FpML_AdjustableDate">FpML_AdjustableDate</A>)
  <UL>
<UL>
<BR>
</UL>
<LI>
<P>The start date of the first calculation period if the date falls before the effective date. It must only be specified if it is not equal to the effective date. This day may be subject to adjustment in accordance with a business day convention.</P>
</LI>
</UL>
			<BR>
<B>firstRegularPeriodStartDate</B>
  (zero or one occurrence; of type <i>date</i>)
  <UL>
<UL>
<BR>
</UL>
<LI>
<P>The start date of the regular part of the calculation period schedule. It must only be specified if there is an initial stub calculation period. This day may be subject to adjustment in accordance with any adjustments specified in calculationPeriodDatesAdjustments.</P>
</LI>
</UL>
			<BR>
<B>lastRegularPeriodEndDate</B>
  (zero or one occurrence; of type <i>date</i>)
  <UL>
<UL>
<BR>
</UL>
<LI>
<P>The end date of the regular part of the calculation period schedule. It must only be specified if there is a final stub calculation period. This day may be subject to adjustment in accordance with any adjustments specified in calculationPeriodDatesAdjustments.</P>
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
<A href="dataDictionary.asp#calculationPeriodDates">calculationPeriodDates</A>
</P>
</FONT><FONT FACE="Arial,Times Roman" SIZE="-1">
<P>
<BR>
<B><I>DTD Fragment:</I></B>
</P>
</FONT><FONT FACE="Courier New,Courier" SIZE="-1">
<P>
<BR>&lt;!ENTITY % FpML_CalculationPeriodDates "effectiveDate , terminationDate , calculationPeriodDatesAdjustments , firstPeriodStartDate? , firstRegularPeriodStartDate? , lastRegularPeriodEndDate? , calculationPeriodFrequency"&gt;</P>
<BR>
</FONT>
<HR ALIGN="CENTER">
<H3>
<A NAME="FpML_CancelableProvision"></A><FONT FACE="Courier New,Courier">FpML_CancelableProvision</FONT>
</H3>
<FONT FACE="Arial,Times Roman" SIZE="-1">
<BR>
<B><I>Description:</I></B>
<BR>
<BR>
<P>An entity to define the the right for a party to cancel a swap transaction on the specified exercise dates. This provision is for 'walkaway' cancellation (ie the fair value of the swap is not paid). A fee on to be paid on exercise can be specified.</P>
</FONT><FONT FACE="Arial,Times Roman" SIZE="-1">
<P>
<BR>
<B><I>Figure:</I></B>
</P>
<P>
<BR>
<IMG SRC="images\FpML_CancelableProvision.gif"></P>
</FONT><FONT FACE="Arial,Times Roman" SIZE="-1">
<P>
<BR>
<B><I>Contents:</I></B>
</P>
</FONT><FONT FACE="Courier New,Courier" SIZE="-1">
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
<B>inherited element(s)</B> (this entity inherits the element(s) defined by
  exactly one occurrence of the entity <A HREF="#FpML_ExerciseSelection">FpML_ExerciseSelection</A>)
  <UL>
<UL>
<BR>
</UL>
<LI>
<P>Entity to defined the types of exercise. The choice is european, bermudan or american exercise.</P>
</LI>
</UL>
			<BR>
<B>exerciseNotice</B>
  (zero or one occurrence; contains the sub-element(s) defined by exactly one occurrence of the entity <A HREF="shared-componentDefinitions.asp#FpML_ExerciseNotice">FpML_ExerciseNotice</A>)
  <UL>
<UL>
<BR>
</UL>
<LI>
<P>Definition of the party to whom notice of exercise should be given.</P>
</LI>
</UL>
			<BR>
<B>followUpConfirmation</B>
  (exactly one occurrence; of type <i>boolean</i>)
  <UL>
<UL>
<BR>
</UL>
<LI>
<P>A flag to indicate whether follow-up confirmation of exercise (written or electronic) is required following telephonic notice by the buyer to the seller or seller's agent.</P>
</LI>
</UL>
			<BR>
<B>cancelableProvisionAdjustedDates</B>
  (zero or one occurrence; contains the sub-element(s) defined by exactly one occurrence of the entity <A HREF="ird-componentDefinitions.asp#FpML_CancelableProvisionAdjustedDates">FpML_CancelableProvisionAdjustedDates</A>)
  <UL>
<UL>
<BR>
</UL>
<LI>
<P>The adjusted dates associated with a cancelable provision. These dates have been adjusted for any applicable business day convention.</P>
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
<A href="dataDictionary.asp#cancelableProvision">cancelableProvision</A>
</P>
</FONT><FONT FACE="Arial,Times Roman" SIZE="-1">
<P>
<BR>
<B><I>DTD Fragment:</I></B>
</P>
</FONT><FONT FACE="Courier New,Courier" SIZE="-1">
<P>
<BR>&lt;!ENTITY % FpML_CancelableProvision "buyerPartyReference , sellerPartyReference , (%FpML_ExerciseSelection;) , exerciseNotice? , followUpConfirmation , cancelableProvisionAdjustedDates?"&gt;</P>
<BR>
</FONT>
<HR ALIGN="CENTER">
<H3>
<A NAME="FpML_CancelableProvisionAdjustedDates"></A><FONT FACE="Courier New,Courier">FpML_CancelableProvisionAdjustedDates</FONT>
</H3>
<FONT FACE="Arial,Times Roman" SIZE="-1">
<BR>
<B><I>Description:</I></B>
<BR>
<BR>
<P>An entity to define the adjusted dates for a cancellable provision on a swap transaction.</P>
</FONT><FONT FACE="Arial,Times Roman" SIZE="-1">
<P>
<BR>
<B><I>Figure:</I></B>
</P>
<P>
<BR>
<IMG SRC="images\FpML_CancelableProvisionAdjustedDates.gif"></P>
</FONT><FONT FACE="Arial,Times Roman" SIZE="-1">
<P>
<BR>
<B><I>Contents:</I></B>
</P>
</FONT><FONT FACE="Courier New,Courier" SIZE="-1">
			<BR>
<B>cancellationEvent</B>
  (one or more occurrences; contains the sub-element(s) defined by exactly one occurrence of the entity <A HREF="ird-componentDefinitions.asp#FpML_CancellationEvent">FpML_CancellationEvent</A>)
  <UL>
<UL>
<BR>
</UL>
<LI>
<P>The adjusted dates for an individual cancellation date.</P>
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
<A href="dataDictionary.asp#cancelableProvisionAdjustedDates">cancelableProvisionAdjustedDates</A>
</P>
</FONT><FONT FACE="Arial,Times Roman" SIZE="-1">
<P>
<BR>
<B><I>DTD Fragment:</I></B>
</P>
</FONT><FONT FACE="Courier New,Courier" SIZE="-1">
<P>
<BR>&lt;!ENTITY % FpML_CancelableProvisionAdjustedDates "cancellationEvent+"&gt;</P>
<BR>
</FONT>
<HR ALIGN="CENTER">
<H3>
<A NAME="FpML_CancellationEvent"></A><FONT FACE="Courier New,Courier">FpML_CancellationEvent</FONT>
</H3>
<FONT FACE="Arial,Times Roman" SIZE="-1">
<BR>
<B><I>Description:</I></B>
<BR>
<BR>
<P>The adjusted dates for a specific cancellation date - this includes the adjusted exercise date and  adjusted termination date</P>
</FONT><FONT FACE="Arial,Times Roman" SIZE="-1">
<P>
<BR>
<B><I>Figure:</I></B>
</P>
<P>
<BR>
<IMG SRC="images\FpML_CancellationEvent.gif"></P>
</FONT><FONT FACE="Arial,Times Roman" SIZE="-1">
<P>
<BR>
<B><I>Contents:</I></B>
</P>
</FONT><FONT FACE="Courier New,Courier" SIZE="-1">
			<BR>
<B>adjustedExerciseDate</B>
  (exactly one occurrence; of type <i>date</i>)
  <UL>
<UL>
<BR>
</UL>
<LI>
<P>The date on which option exercise takes place. This date should already be adjusted for any applicable business day convention.</P>
</LI>
</UL>
			<BR>
<B>adjustedEarlyTerminationDate</B>
  (exactly one occurrence; of type <i>date</i>)
  <UL>
<UL>
<BR>
</UL>
<LI>
<P>The early termination date that is applicable if an early termination provision is exercised. This date should already be adjusted for any applicable business day convention.</P>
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
<A href="dataDictionary.asp#cancellationEvent">cancellationEvent</A>
</P>
</FONT><FONT FACE="Arial,Times Roman" SIZE="-1">
<P>
<BR>
<B><I>DTD Fragment:</I></B>
</P>
</FONT><FONT FACE="Courier New,Courier" SIZE="-1">
<P>
<BR>&lt;!ENTITY % FpML_CancellationEvent "adjustedExerciseDate , adjustedEarlyTerminationDate"&gt;</P>
<BR>
</FONT>
<HR ALIGN="CENTER">
<H3>
<A NAME="FpML_CapFloor"></A><FONT FACE="Courier New,Courier">FpML_CapFloor</FONT>
</H3>
<FONT FACE="Arial,Times Roman" SIZE="-1">
<BR>
<B><I>Description:</I></B>
<BR>
<BR>
<P>An entity for defining an interest rate cap, floor or cap/floor strategy (eg collar) product. This entity inherits from the base entity, FpML_Product.</P>
</FONT><FONT FACE="Arial,Times Roman" SIZE="-1">
<P>
<BR>
<B><I>Figure:</I></B>
</P>
<P>
<BR>
<IMG SRC="images\FpML_CapFloor.gif"></P>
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
<B>capFloorStream</B>
  (exactly one occurrence; contains the sub-element(s) defined by exactly one occurrence of the entity <A HREF="ird-componentDefinitions.asp#FpML_InterestRateStream">FpML_InterestRateStream</A>)
  <UL>
<UL>
<BR>
</UL>
<LI>
<P>A cap, floor or cap floor structure stream.</P>
</LI>
</UL>
			<BR>
<B>additionalPayment</B>
  (zero or more occurrences; contains the sub-element(s) defined by exactly one occurrence of the entity <A HREF="shared-componentDefinitions.asp#FpML_Fee">FpML_Fee</A>)
  <UL>
<UL>
<BR>
</UL>
<LI>
<P>Additional payments between the principal parties.</P>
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
<A href="dataDictionary.asp#capFloor">capFloor</A>
</P>
</FONT><FONT FACE="Arial,Times Roman" SIZE="-1">
<P>
<BR>
<B><I>DTD Fragment:</I></B>
</P>
</FONT><FONT FACE="Courier New,Courier" SIZE="-1">
<P>
<BR>&lt;!ENTITY % FpML_CapFloor "%FpML_Product;, capFloorStream , additionalPayment*"&gt;</P>
<BR>
</FONT>
<HR ALIGN="CENTER">
<H3>
<A NAME="FpML_Cashflows"></A><FONT FACE="Courier New,Courier">FpML_Cashflows</FONT>
</H3>
<FONT FACE="Arial,Times Roman" SIZE="-1">
<BR>
<B><I>Description:</I></B>
<BR>
<BR>
<P>An entity for defining the cashflow representation of a swap trade.</P>
</FONT><FONT FACE="Arial,Times Roman" SIZE="-1">
<P>
<BR>
<B><I>Figure:</I></B>
</P>
<P>
<BR>
<IMG SRC="images\FpML_Cashflows.gif"></P>
</FONT><FONT FACE="Arial,Times Roman" SIZE="-1">
<P>
<BR>
<B><I>Contents:</I></B>
</P>
</FONT><FONT FACE="Courier New,Courier" SIZE="-1">
			<BR>
<B>cashflowsMatchParameters</B>
  (exactly one occurrence; of type <i>boolean</i>)
  <UL>
<UL>
<BR>
</UL>
<LI>
<P>A true/false flag to indicate whether the cashflows match the parametric definition of the stream, i.e. whether the cashflows could be regenerated from the parameters without loss of information.</P>
</LI>
</UL>
			<BR>
<B>principalExchange</B>
  (zero or more occurrences; contains the sub-element(s) defined by exactly one occurrence of the entity <A HREF="ird-componentDefinitions.asp#FpML_PrincipalExchange">FpML_PrincipalExchange</A>)
  <UL>
<UL>
<BR>
</UL>
<LI>
<P>The initial, intermediate and final principal exchange amounts. Typically required on cross currency interest rate swaps where actual exchanges of principal occur. A list of principal exchange elements may be ordered in the document by ascending adjusted principal exchange date. An FpML document containing an unordered principal exchange list is still regarded as a conformant document.</P>
</LI>
</UL>
			<BR>
<B>paymentCalculationPeriod</B>
  (zero or more occurrences; contains the sub-element(s) defined by exactly one occurrence of the entity <A HREF="ird-componentDefinitions.asp#FpML_PaymentCalculationPeriod">FpML_PaymentCalculationPeriod</A>)
  <UL>
<UL>
<BR>
</UL>
<LI>
<P>The adjusted payment date and associated calculation period parameters required to calculate the actual or projected payment amount. A list of payment calculation period elements may be ordered in the document by ascending adjusted payment date. An FpML document containing an unordered list of payment calculation periods is still regarded as a conformant document.</P>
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
<A href="dataDictionary.asp#cashflows">cashflows</A>
</P>
</FONT><FONT FACE="Arial,Times Roman" SIZE="-1">
<P>
<BR>
<B><I>DTD Fragment:</I></B>
</P>
</FONT><FONT FACE="Courier New,Courier" SIZE="-1">
<P>
<BR>&lt;!ENTITY % FpML_Cashflows "cashflowsMatchParameters , principalExchange* , paymentCalculationPeriod*"&gt;</P>
<BR>
</FONT>
<HR ALIGN="CENTER">
<H3>
<A NAME="FpML_CashPriceMethod"></A><FONT FACE="Courier New,Courier">FpML_CashPriceMethod</FONT>
</H3>
<FONT FACE="Arial,Times Roman" SIZE="-1">
<BR>
<B><I>Description:</I></B>
<BR>
<BR>
<P>An entity to define the parameters necessary for each of the ISDA defined cash price methods for cash settlement.</P>
</FONT><FONT FACE="Arial,Times Roman" SIZE="-1">
<P>
<BR>
<B><I>Figure:</I></B>
</P>
<P>
<BR>
<IMG SRC="images\FpML_CashPriceMethod.gif"></P>
</FONT><FONT FACE="Arial,Times Roman" SIZE="-1">
<P>
<BR>
<B><I>Contents:</I></B>
</P>
</FONT><FONT FACE="Courier New,Courier" SIZE="-1">
			<BR>
<B>cashSettlementReferenceBanks</B>
  (zero or one occurrence; contains the sub-element(s) defined by exactly one occurrence of the entity <A HREF="ird-componentDefinitions.asp#FpML_CashSettlementReferenceBanks">FpML_CashSettlementReferenceBanks</A>)
  <UL>
<UL>
<BR>
</UL>
<LI>
<P>A container for a set of reference institutions. These reference institutions may be called upon to provide rate quotations as part of the method to determine the applicable cash settlement amount. If institutions are not specified, it is assumed that reference institutions will be agreed between the parties on the exercise date, or in the case of swap transaction to which mandatory early termination is applicable, the cash settlement valuation date.</P>
</LI>
</UL>
			<BR>
<B>cashSettlementCurrency</B>
  (exactly one occurrence; of type <i>string</i>, an enumerated domain value defined by <i<i><A href="schemeDefinitions.asp#currencyScheme">currencyScheme</A></i>)
   <UL>
<UL>
<BR>
</UL>
<LI>
<P>The currency in which the cash settlement amount will be specified.</P>
</LI>
</UL>
			<BR>
<B>quotationRateType</B>
  (exactly one occurrence; of type <i>string</i>, an enumerated domain value defined by <i<i><A href="schemeDefinitions.asp#quotationRateTypeScheme">quotationRateTypeScheme</A></i>)
   <UL>
<UL>
<BR>
</UL>
<LI>
<P>Which rate quote is to be observed, either Bid, Mid, Offer or Exercising Party Pays.  The meaning of Exercising Party Pays is defined in the 2000 ISDA Definitions, Section 17.2. Certain Definitions Relating to Cash Settlement, paragraph (j)</P>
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
<A href="dataDictionary.asp#cashPriceAlternateMethod">cashPriceAlternateMethod</A>
<BR>
<A href="dataDictionary.asp#cashPriceMethod">cashPriceMethod</A>
</P>
</FONT><FONT FACE="Arial,Times Roman" SIZE="-1">
<P>
<BR>
<B><I>DTD Fragment:</I></B>
</P>
</FONT><FONT FACE="Courier New,Courier" SIZE="-1">
<P>
<BR>&lt;!ENTITY % FpML_CashPriceMethod "cashSettlementReferenceBanks? , cashSettlementCurrency , quotationRateType"&gt;</P>
<BR>
</FONT>
<HR ALIGN="CENTER">
<H3>
<A NAME="FpML_CashSettlement"></A><FONT FACE="Courier New,Courier">FpML_CashSettlement</FONT>
</H3>
<FONT FACE="Arial,Times Roman" SIZE="-1">
<BR>
<B><I>Description:</I></B>
<BR>
<BR>
<P>An entity to define the cash settlement terms for a product where cash settlement is applicable.</P>
</FONT><FONT FACE="Arial,Times Roman" SIZE="-1">
<P>
<BR>
<B><I>Figure:</I></B>
</P>
<P>
<BR>
<IMG SRC="images\FpML_CashSettlement.gif"></P>
</FONT><FONT FACE="Arial,Times Roman" SIZE="-1">
<P>
<BR>
<B><I>Contents:</I></B>
</P>
</FONT><FONT FACE="Courier New,Courier" SIZE="-1">
			<BR>
<B>cashSettlementValuationTime</B>
  (exactly one occurrence; contains the sub-element(s) defined by exactly one occurrence of the entity <A HREF="shared-componentDefinitions.asp#FpML_BusinessCenterTime">FpML_BusinessCenterTime</A>)
  <UL>
<UL>
<BR>
</UL>
<LI>
<P>The time on the cash settlement valuation date when the cash settlement amount will be determined according to the cash settlement method if the parties have not otherwise been able to agree the cash settlement amount.</P>
</LI>
</UL>
			<BR>
<B>cashSettlementValuationDate</B>
  (exactly one occurrence; contains the sub-element(s) defined by exactly one occurrence of the entity <A HREF="shared-componentDefinitions.asp#FpML_RelativeDateOffset">FpML_RelativeDateOffset</A>)
  <UL>
<UL>
<BR>
</UL>
<LI>
<P>The date on which the cash settlement amount will be determined according to the cash settlement method if the parties have not otherwise been able to agree the cash settlement amount.</P>
</LI>
</UL>
			<BR>
<B>cashSettlementPaymentDate</B>
  (zero or one occurrence; contains the sub-element(s) defined by exactly one occurrence of the entity <A HREF="ird-componentDefinitions.asp#FpML_CashSettlementPaymentDate">FpML_CashSettlementPaymentDate</A>)
  <UL>
<UL>
<BR>
</UL>
<LI>
<P>The date on which the cash settlement amount will be paid, subject to adjustment in accordance with any applicable business day convention. This element would not be present for a mandatory early termination provision where the cash settlement date is the mandatory early termination date.</P>
</LI>
</UL>
			<BR>Either<UL>
<BR>
<B>cashPriceMethod</B>
  (exactly one occurrence; contains the sub-element(s) defined by exactly one occurrence of the entity <A HREF="ird-componentDefinitions.asp#FpML_CashPriceMethod">FpML_CashPriceMethod</A>)
  <UL>
<UL>
<BR>
</UL>
<LI>
<P>An ISDA defined cash settlement method used for the determination of the applicable cash settlement amount.  The method is defined in the 2000 ISDA Definitions, Section 17.3. Cash Settlement Methods, paragraph (a).</P>
</LI>
</UL>
</UL>
<BR>Or<UL>
<BR>
<B>cashPriceAlternateMethod</B>
  (exactly one occurrence; contains the sub-element(s) defined by exactly one occurrence of the entity <A HREF="ird-componentDefinitions.asp#FpML_CashPriceMethod">FpML_CashPriceMethod</A>)
  <UL>
<UL>
<BR>
</UL>
<LI>
<P>An ISDA defined cash settlement method used for the determination of the applicable cash settlement amount.  The method is defined in the 2000 ISDA Definitions, Section 17.3. Cash Settlement Methods, paragraph (b).</P>
</LI>
</UL>
</UL>
<BR>Or<UL>
<BR>
<B>parYieldCurveAdjustedMethod</B>
  (exactly one occurrence; contains the sub-element(s) defined by exactly one occurrence of the entity <A HREF="ird-componentDefinitions.asp#FpML_YieldCurveMethod">FpML_YieldCurveMethod</A>)
  <UL>
<UL>
<BR>
</UL>
<LI>
<P>An ISDA defined cash settlement method used for the determination of the applicable cash settlement amount.  The method is defined in the 2000 ISDA Definitions, Section 17.3. Cash Settlement Methods, paragraph (c).</P>
</LI>
</UL>
</UL>
<BR>Or<UL>
<BR>
<B>zeroCouponYieldAdjustedMethod</B>
  (exactly one occurrence; contains the sub-element(s) defined by exactly one occurrence of the entity <A HREF="ird-componentDefinitions.asp#FpML_YieldCurveMethod">FpML_YieldCurveMethod</A>)
  <UL>
<UL>
<BR>
</UL>
<LI>
<P>An ISDA defined cash settlement method used for the determination of the applicable cash settlement amount.  The method is defined in the 2000 ISDA Definitions, Section 17.3. Cash Settlement Methods, paragraph (d).</P>
</LI>
</UL>
</UL>
<BR>Or<UL>
<BR>
<B>parYieldCurveUnadjustedMethod</B>
  (exactly one occurrence; contains the sub-element(s) defined by exactly one occurrence of the entity <A HREF="ird-componentDefinitions.asp#FpML_YieldCurveMethod">FpML_YieldCurveMethod</A>)
  <UL>
<UL>
<BR>
</UL>
<LI>
<P>An ISDA defined cash settlement method used for the determination of the applicable cash settlement amount.  The method is defined in the 2000 ISDA Definitions, Section 17.3. Cash Settlement Methods, paragraph (e).</P>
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
<A href="dataDictionary.asp#cashSettlement">cashSettlement</A>
</P>
</FONT><FONT FACE="Arial,Times Roman" SIZE="-1">
<P>
<BR>
<B><I>DTD Fragment:</I></B>
</P>
</FONT><FONT FACE="Courier New,Courier" SIZE="-1">
<P>
<BR>&lt;!ENTITY % FpML_CashSettlement "cashSettlementValuationTime , cashSettlementValuationDate , cashSettlementPaymentDate? , (cashPriceMethod | cashPriceAlternateMethod | parYieldCurveAdjustedMethod | zeroCouponYieldAdjustedMethod | parYieldCurveUnadjustedMethod)"&gt;</P>
<BR>
</FONT>
<HR ALIGN="CENTER">
<H3>
<A NAME="FpML_CashSettlementPaymentDate"></A><FONT FACE="Courier New,Courier">FpML_CashSettlementPaymentDate</FONT>
</H3>
<FONT FACE="Arial,Times Roman" SIZE="-1">
<BR>
<B><I>Description:</I></B>
<BR>
<BR>
<P>An entity for defining the cash settlement payment date(s) as either a set of explicit dates, together with applicable adjustments, or as a date relative to some other (anchor) date, or as any date in a range of contiguous business days.</P>
</FONT><FONT FACE="Arial,Times Roman" SIZE="-1">
<P>
<BR>
<B><I>Figure:</I></B>
</P>
<P>
<BR>
<IMG SRC="images\FpML_CashSettlementPaymentDate.gif"></P>
</FONT><FONT FACE="Arial,Times Roman" SIZE="-1">
<P>
<BR>
<B><I>Contents:</I></B>
</P>
</FONT><FONT FACE="Courier New,Courier" SIZE="-1">
			<BR>Either<UL>
<BR>
<B>adjustableDates</B>
  (exactly one occurrence; contains the sub-element(s) defined by exactly one occurrence of the entity <A HREF="shared-componentDefinitions.asp#FpML_AdjustableDates">FpML_AdjustableDates</A>)
  <UL>
<UL>
<BR>
</UL>
<LI>
<P>A series of dates that shall be subject to adjustment if they would otherwise fall on a day that is not a business day in the specified business centers, together with the convention for adjusting the date.</P>
</LI>
</UL>
</UL>
<BR>Or<UL>
<BR>
<B>relativeDate</B>
  (exactly one occurrence; contains the sub-element(s) defined by exactly one occurrence of the entity <A HREF="shared-componentDefinitions.asp#FpML_RelativeDateOffset">FpML_RelativeDateOffset</A>)
  <UL>
<UL>
<BR>
</UL>
<LI>
<P>A date specified as some offset to another date (the anchor date).</P>
</LI>
</UL>
</UL>
<BR>Or<UL>
<BR>
<B>businessDateRange</B>
  (exactly one occurrence; contains the sub-element(s) defined by exactly one occurrence of the entity <A HREF="shared-componentDefinitions.asp#FpML_BusinessDateRange">FpML_BusinessDateRange</A>)
  <UL>
<UL>
<BR>
</UL>
<LI>
<P>A range of contiguous business days.</P>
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
<A href="dataDictionary.asp#cashSettlementPaymentDate">cashSettlementPaymentDate</A>
</P>
</FONT><FONT FACE="Arial,Times Roman" SIZE="-1">
<P>
<BR>
<B><I>DTD Fragment:</I></B>
</P>
</FONT><FONT FACE="Courier New,Courier" SIZE="-1">
<P>
<BR>&lt;!ENTITY % FpML_CashSettlementPaymentDate "adjustableDates | relativeDate | businessDateRange"&gt;</P>
<BR>
</FONT>
<HR ALIGN="CENTER">
<H3>
<A NAME="FpML_CashSettlementReferenceBanks"></A><FONT FACE="Courier New,Courier">FpML_CashSettlementReferenceBanks</FONT>
</H3>
<FONT FACE="Arial,Times Roman" SIZE="-1">
<BR>
<B><I>Description:</I></B>
<BR>
<BR>
<P>An entity for defining the list of reference institutions polled for relevant rates or prices when determining the cash settlement amount for a product where cash settlement is applicable.</P>
</FONT><FONT FACE="Arial,Times Roman" SIZE="-1">
<P>
<BR>
<B><I>Figure:</I></B>
</P>
<P>
<BR>
<IMG SRC="images\FpML_CashSettlementReferenceBanks.gif"></P>
</FONT><FONT FACE="Arial,Times Roman" SIZE="-1">
<P>
<BR>
<B><I>Contents:</I></B>
</P>
</FONT><FONT FACE="Courier New,Courier" SIZE="-1">
			<BR>
<B>referenceBank</B>
  (one or more occurrences; contains the sub-element(s) defined by exactly one occurrence of the entity <A HREF="shared-componentDefinitions.asp#FpML_ReferenceBank">FpML_ReferenceBank</A>)
  <UL>
<UL>
<BR>
</UL>
<LI>
<P>An institution (party) identified by means of a coding scheme and an optional name.</P>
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
<A href="dataDictionary.asp#cashSettlementReferenceBanks">cashSettlementReferenceBanks</A>
</P>
</FONT><FONT FACE="Arial,Times Roman" SIZE="-1">
<P>
<BR>
<B><I>DTD Fragment:</I></B>
</P>
</FONT><FONT FACE="Courier New,Courier" SIZE="-1">
<P>
<BR>&lt;!ENTITY % FpML_CashSettlementReferenceBanks "referenceBank+"&gt;</P>
<BR>
</FONT>
<HR ALIGN="CENTER">
<H3>
<A NAME="FpML_Discounting"></A><FONT FACE="Courier New,Courier">FpML_Discounting</FONT>
</H3>
<FONT FACE="Arial,Times Roman" SIZE="-1">
<BR>
<B><I>Description:</I></B>
<BR>
<BR>
<P>An entity for defining discounting information. The 2000 ISDA Definitions, Section 8.4. Discounting (related to the calculation of a discounted fixed amount or floating amount) apply. This entity must only be included if discounting applies.</P>
</FONT><FONT FACE="Arial,Times Roman" SIZE="-1">
<P>
<BR>
<B><I>Figure:</I></B>
</P>
<P>
<BR>
<IMG SRC="images\FpML_Discounting.gif"></P>
</FONT><FONT FACE="Arial,Times Roman" SIZE="-1">
<P>
<BR>
<B><I>Contents:</I></B>
</P>
</FONT><FONT FACE="Courier New,Courier" SIZE="-1">
			<BR>
<B>discountingType</B>
  (exactly one occurrence; of type <i>string</i>, an enumerated domain value defined by <i<i><A href="schemeDefinitions.asp#discountingTypeScheme">discountingTypeScheme</A></i>)
   <UL>
<UL>
<BR>
</UL>
<LI>
<P>The discounting method that is applicable.</P>
</LI>
</UL>
			<BR>
<B>discountRate</B>
  (zero or one occurrence; of type <i>decimal</i>)
  <UL>
<UL>
<BR>
</UL>
<LI>
<P>A discount rate, expressed as a decimal, to be used in the calculation of a discounted amount. A discount rate of 5% would be represented as 0.05.</P>
</LI>
</UL>
			<BR>
<B>discountRateDayCountFraction</B>
  (zero or one occurrence; of type <i>string</i>, an enumerated domain value defined by <i<i><A href="schemeDefinitions.asp#dayCountFractionScheme">dayCountFractionScheme</A></i>)
   <UL>
<UL>
<BR>
</UL>
<LI>
<P>A discount day count fraction to be used in the calculation of a discounted amount.</P>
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
<A href="dataDictionary.asp#discounting">discounting</A>
</P>
</FONT><FONT FACE="Arial,Times Roman" SIZE="-1">
<P>
<BR>
<B><I>DTD Fragment:</I></B>
</P>
</FONT><FONT FACE="Courier New,Courier" SIZE="-1">
<P>
<BR>&lt;!ENTITY % FpML_Discounting "discountingType , discountRate? , discountRateDayCountFraction?"&gt;</P>
<BR>
</FONT>
<HR ALIGN="CENTER">
<H3>
<A NAME="FpML_EarlyTerminationEvent"></A><FONT FACE="Courier New,Courier">FpML_EarlyTerminationEvent</FONT>
</H3>
<FONT FACE="Arial,Times Roman" SIZE="-1">
<BR>
<B><I>Description:</I></B>
<BR>
<BR>
<P>An entity to define the adjusted dates associated with an early termination provision.</P>
</FONT><FONT FACE="Arial,Times Roman" SIZE="-1">
<P>
<BR>
<B><I>Figure:</I></B>
</P>
<P>
<BR>
<IMG SRC="images\FpML_EarlyTerminationEvent.gif"></P>
</FONT><FONT FACE="Arial,Times Roman" SIZE="-1">
<P>
<BR>
<B><I>Contents:</I></B>
</P>
</FONT><FONT FACE="Courier New,Courier" SIZE="-1">
			<BR>
<B>adjustedExerciseDate</B>
  (exactly one occurrence; of type <i>date</i>)
  <UL>
<UL>
<BR>
</UL>
<LI>
<P>The date on which option exercise takes place. This date should already be adjusted for any applicable business day convention.</P>
</LI>
</UL>
			<BR>
<B>adjustedEarlyTerminationDate</B>
  (exactly one occurrence; of type <i>date</i>)
  <UL>
<UL>
<BR>
</UL>
<LI>
<P>The early termination date that is applicable if an early termination provision is exercised. This date should already be adjusted for any applicable business day convention.</P>
</LI>
</UL>
			<BR>
<B>adjustedCashSettlementValuationDate</B>
  (exactly one occurrence; of type <i>date</i>)
  <UL>
<UL>
<BR>
</UL>
<LI>
<P>The date by which the cash settlement amount must be agreed. This date should already be adjusted for any applicable business day convention.</P>
</LI>
</UL>
			<BR>
<B>adjustedCashSettlementPaymentDate</B>
  (exactly one occurrence; of type <i>date</i>)
  <UL>
<UL>
<BR>
</UL>
<LI>
<P>The date on which the cash settlement amount is paid. This date should already be adjusted for any applicable business day convention.</P>
</LI>
</UL>
			<BR>
<B>adjustedExerciseFeePaymentDate</B>
  (zero or one occurrence; of type <i>date</i>)
  <UL>
<UL>
<BR>
</UL>
<LI>
<P>The date on which the exercise fee amount is paid. This date should already be adjusted for any applicable business day convention.</P>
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
<A href="dataDictionary.asp#earlyTerminationEvent">earlyTerminationEvent</A>
</P>
</FONT><FONT FACE="Arial,Times Roman" SIZE="-1">
<P>
<BR>
<B><I>DTD Fragment:</I></B>
</P>
</FONT><FONT FACE="Courier New,Courier" SIZE="-1">
<P>
<BR>&lt;!ENTITY % FpML_EarlyTerminationEvent "adjustedExerciseDate , adjustedEarlyTerminationDate , adjustedCashSettlementValuationDate , adjustedCashSettlementPaymentDate , adjustedExerciseFeePaymentDate?"&gt;</P>
<BR>
</FONT>
<HR ALIGN="CENTER">
<H3>
<A NAME="FpML_EarlyTerminationProvision"></A><FONT FACE="Courier New,Courier">FpML_EarlyTerminationProvision</FONT>
</H3>
<FONT FACE="Arial,Times Roman" SIZE="-1">
<BR>
<B><I>Description:</I></B>
<BR>
<BR>
<P>An entity to define an early termination provision for a swap. This early termination is at fair value, ie on termination the fair value of the product must be settled between the parties.</P>
</FONT><FONT FACE="Arial,Times Roman" SIZE="-1">
<P>
<BR>
<B><I>Figure:</I></B>
</P>
<P>
<BR>
<IMG SRC="images\FpML_EarlyTerminationProvision.gif"></P>
</FONT><FONT FACE="Arial,Times Roman" SIZE="-1">
<P>
<BR>
<B><I>Contents:</I></B>
</P>
</FONT><FONT FACE="Courier New,Courier" SIZE="-1">
			<BR>Either<UL>
<BR>
<B>mandatoryEarlyTermination</B>
  (exactly one occurrence; contains the sub-element(s) defined by exactly one occurrence of the entity <A HREF="ird-componentDefinitions.asp#FpML_MandatoryEarlyTermination">FpML_MandatoryEarlyTermination</A>)
  <UL>
<UL>
<BR>
</UL>
<LI>
<P>A mandatory early termination provision to terminate the swap at fair value.</P>
</LI>
</UL>
</UL>
<BR>Or<UL>
<BR>
<B>optionalEarlyTermination</B>
  (exactly one occurrence; contains the sub-element(s) defined by exactly one occurrence of the entity <A HREF="ird-componentDefinitions.asp#FpML_OptionalEarlyTermination">FpML_OptionalEarlyTermination</A>)
  <UL>
<UL>
<BR>
</UL>
<LI>
<P>An option for either or both parties to terminate the swap at fair value.</P>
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
<A href="dataDictionary.asp#earlyTerminationProvision">earlyTerminationProvision</A>
</P>
</FONT><FONT FACE="Arial,Times Roman" SIZE="-1">
<P>
<BR>
<B><I>DTD Fragment:</I></B>
</P>
</FONT><FONT FACE="Courier New,Courier" SIZE="-1">
<P>
<BR>&lt;!ENTITY % FpML_EarlyTerminationProvision "mandatoryEarlyTermination | optionalEarlyTermination"&gt;</P>
<BR>
</FONT>
<HR ALIGN="CENTER">
<H3>
<A NAME="FpML_ExerciseEvent"></A><FONT FACE="Courier New,Courier">FpML_ExerciseEvent</FONT>
</H3>
<FONT FACE="Arial,Times Roman" SIZE="-1">
<BR>
<B><I>Description:</I></B>
<BR>
<BR>
<P>An entity to define the adjusted dates associated with a particular exercise event.</P>
</FONT><FONT FACE="Arial,Times Roman" SIZE="-1">
<P>
<BR>
<B><I>Figure:</I></B>
</P>
<P>
<BR>
<IMG SRC="images\FpML_ExerciseEvent.gif"></P>
</FONT><FONT FACE="Arial,Times Roman" SIZE="-1">
<P>
<BR>
<B><I>Contents:</I></B>
</P>
</FONT><FONT FACE="Courier New,Courier" SIZE="-1">
			<BR>
<B>adjustedExerciseDate</B>
  (exactly one occurrence; of type <i>date</i>)
  <UL>
<UL>
<BR>
</UL>
<LI>
<P>The date on which option exercise takes place. This date should already be adjusted for any applicable business day convention.</P>
</LI>
</UL>
			<BR>
<B>adjustedRelevantSwapEffectiveDate</B>
  (exactly one occurrence; of type <i>date</i>)
  <UL>
<UL>
<BR>
</UL>
<LI>
<P>The effective date of the underlying swap associated with a given exercise date. This date should already be adjusted for any applicable business day convention.</P>
</LI>
</UL>
			<BR>
<B>adjustedCashSettlementValuationDate</B>
  (zero or one occurrence; of type <i>date</i>)
  <UL>
<UL>
<BR>
</UL>
<LI>
<P>The date by which the cash settlement amount must be agreed. This date should already be adjusted for any applicable business day convention.</P>
</LI>
</UL>
			<BR>
<B>adjustedCashSettlementPaymentDate</B>
  (zero or one occurrence; of type <i>date</i>)
  <UL>
<UL>
<BR>
</UL>
<LI>
<P>The date on which the cash settlement amount is paid. This date should already be adjusted for any applicable business day convention.</P>
</LI>
</UL>
			<BR>
<B>adjustedExerciseFeePaymentDate</B>
  (zero or one occurrence; of type <i>date</i>)
  <UL>
<UL>
<BR>
</UL>
<LI>
<P>The date on which the exercise fee amount is paid. This date should already be adjusted for any applicable business day convention.</P>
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
<A href="dataDictionary.asp#exerciseEvent">exerciseEvent</A>
</P>
</FONT><FONT FACE="Arial,Times Roman" SIZE="-1">
<P>
<BR>
<B><I>DTD Fragment:</I></B>
</P>
</FONT><FONT FACE="Courier New,Courier" SIZE="-1">
<P>
<BR>&lt;!ENTITY % FpML_ExerciseEvent "adjustedExerciseDate , adjustedRelevantSwapEffectiveDate , adjustedCashSettlementValuationDate? , adjustedCashSettlementPaymentDate? , adjustedExerciseFeePaymentDate?"&gt;</P>
<BR>
</FONT>
<HR ALIGN="CENTER">
<H3>
<A NAME="FpML_ExerciseSelection"></A><FONT FACE="Courier New,Courier">FpML_ExerciseSelection</FONT>
</H3>
<FONT FACE="Arial,Times Roman" SIZE="-1">
<BR>
<B><I>Description:</I></B>
<BR>
<BR>
<P>Entity to defined the types of exercise. The choice is european, bermudan or american exercise.</P>
</FONT><FONT FACE="Arial,Times Roman" SIZE="-1">
<P>
<BR>
<B><I>Figure:</I></B>
</P>
<P>
<BR>
<IMG SRC="images\FpML_ExerciseSelection.gif"></P>
</FONT><FONT FACE="Arial,Times Roman" SIZE="-1">
<P>
<BR>
<B><I>Contents:</I></B>
</P>
</FONT><FONT FACE="Courier New,Courier" SIZE="-1">
			<BR>Either<UL>
<BR>
<B>europeanExercise</B>
  (exactly one occurrence; contains the sub-element(s) defined by exactly one occurrence of the entity <A HREF="shared-componentDefinitions.asp#FpML_EuropeanExercise">FpML_EuropeanExercise</A>)
  <UL>
<UL>
<BR>
</UL>
<LI>
<P>The parameters for defining the exercise period for a European style option together with any rules governing the notional amount of the underlying which can be exercised on any given exercise date and any associated exercise fees.</P>
</LI>
</UL>
</UL>
<BR>Or<UL>
<BR>
<B>bermudanExercise</B>
  (exactly one occurrence; contains the sub-element(s) defined by exactly one occurrence of the entity <A HREF="shared-componentDefinitions.asp#FpML_BermudanExercise">FpML_BermudanExercise</A>)
  <UL>
<UL>
<BR>
</UL>
<LI>
<P>The parameters for defining the exercise period for a Bermudan style option together with any rules governing the notional amount of the underlying which can be exercised on any given exercise date and any associated exercise fees.</P>
</LI>
</UL>
</UL>
<BR>Or<UL>
<BR>
<B>americanExercise</B>
  (exactly one occurrence; contains the sub-element(s) defined by exactly one occurrence of the entity <A HREF="shared-componentDefinitions.asp#FpML_AmericanExercise">FpML_AmericanExercise</A>)
  <UL>
<UL>
<BR>
</UL>
<LI>
<P>The parameters for defining the exercise period for an American style option together with any rules governing the notional amount of the underlying which can be exercised on any given exercise date and any associated exercise fees.</P>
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
<A href="ird-componentDefinitions.asp#FpML_CancelableProvision">FpML_CancelableProvision</A>
<BR>
<A href="ird-componentDefinitions.asp#FpML_ExtendibleProvision">FpML_ExtendibleProvision</A>
<BR>
<A href="ird-componentDefinitions.asp#FpML_OptionalEarlyTermination">FpML_OptionalEarlyTermination</A>
<BR>
<A href="ird-componentDefinitions.asp#FpML_Swaption">FpML_Swaption</A>
</P>
</FONT><FONT FACE="Arial,Times Roman" SIZE="-1">
<P>
<BR>
<B><I>DTD Fragment:</I></B>
</P>
</FONT><FONT FACE="Courier New,Courier" SIZE="-1">
<P>
<BR>&lt;!ENTITY % FpML_ExerciseSelection "europeanExercise | bermudanExercise | americanExercise"&gt;</P>
<BR>
</FONT>
<HR ALIGN="CENTER">
<H3>
<A NAME="FpML_ExtendibleProvision"></A><FONT FACE="Courier New,Courier">FpML_ExtendibleProvision</FONT>
</H3>
<FONT FACE="Arial,Times Roman" SIZE="-1">
<BR>
<B><I>Description:</I></B>
<BR>
<BR>
<P>An entity to define an option to extend an existing swap transaction on the specified exercise dates for a term ending on a specified new termination date.</P>
</FONT><FONT FACE="Arial,Times Roman" SIZE="-1">
<P>
<BR>
<B><I>Figure:</I></B>
</P>
<P>
<BR>
<IMG SRC="images\FpML_ExtendibleProvision.gif"></P>
</FONT><FONT FACE="Arial,Times Roman" SIZE="-1">
<P>
<BR>
<B><I>Contents:</I></B>
</P>
</FONT><FONT FACE="Courier New,Courier" SIZE="-1">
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
<B>inherited element(s)</B> (this entity inherits the element(s) defined by
  exactly one occurrence of the entity <A HREF="#FpML_ExerciseSelection">FpML_ExerciseSelection</A>)
  <UL>
<UL>
<BR>
</UL>
<LI>
<P>Entity to defined the types of exercise. The choice is european, bermudan or american exercise.</P>
</LI>
</UL>
			<BR>
<B>exerciseNotice</B>
  (zero or one occurrence; contains the sub-element(s) defined by exactly one occurrence of the entity <A HREF="shared-componentDefinitions.asp#FpML_ExerciseNotice">FpML_ExerciseNotice</A>)
  <UL>
<UL>
<BR>
</UL>
<LI>
<P>Definition of the party to whom notice of exercise should be given.</P>
</LI>
</UL>
			<BR>
<B>followUpConfirmation</B>
  (exactly one occurrence; of type <i>boolean</i>)
  <UL>
<UL>
<BR>
</UL>
<LI>
<P>A flag to indicate whether follow-up confirmation of exercise (written or electronic) is required following telephonic notice by the buyer to the seller or seller's agent.</P>
</LI>
</UL>
			<BR>
<B>extendibleProvisionAdjustedDates</B>
  (zero or one occurrence; contains the sub-element(s) defined by exactly one occurrence of the entity <A HREF="ird-componentDefinitions.asp#FpML_ExtendibleProvisionAdjustedDates">FpML_ExtendibleProvisionAdjustedDates</A>)
  <UL>
<UL>
<BR>
</UL>
<LI>
<P>The adjusted dates associated with a extendible provision. These dates have been adjusted for any applicable business day convention.</P>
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
<A href="dataDictionary.asp#extendibleProvision">extendibleProvision</A>
</P>
</FONT><FONT FACE="Arial,Times Roman" SIZE="-1">
<P>
<BR>
<B><I>DTD Fragment:</I></B>
</P>
</FONT><FONT FACE="Courier New,Courier" SIZE="-1">
<P>
<BR>&lt;!ENTITY % FpML_ExtendibleProvision "buyerPartyReference , sellerPartyReference , (%FpML_ExerciseSelection;) , exerciseNotice? , followUpConfirmation , extendibleProvisionAdjustedDates?"&gt;</P>
<BR>
</FONT>
<HR ALIGN="CENTER">
<H3>
<A NAME="FpML_ExtendibleProvisionAdjustedDates"></A><FONT FACE="Courier New,Courier">FpML_ExtendibleProvisionAdjustedDates</FONT>
</H3>
<FONT FACE="Arial,Times Roman" SIZE="-1">
<BR>
<B><I>Description:</I></B>
<BR>
<BR>
<P>An entity to define the adjusted dates associated with a provision to extend a swap.</P>
</FONT><FONT FACE="Arial,Times Roman" SIZE="-1">
<P>
<BR>
<B><I>Figure:</I></B>
</P>
<P>
<BR>
<IMG SRC="images\FpML_ExtendibleProvisionAdjustedDates.gif"></P>
</FONT><FONT FACE="Arial,Times Roman" SIZE="-1">
<P>
<BR>
<B><I>Contents:</I></B>
</P>
</FONT><FONT FACE="Courier New,Courier" SIZE="-1">
			<BR>
<B>extensionEvent</B>
  (one or more occurrences; contains the sub-element(s) defined by exactly one occurrence of the entity <A HREF="ird-componentDefinitions.asp#FpML_ExtensionEvent">FpML_ExtensionEvent</A>)
  <UL>
<UL>
<BR>
</UL>
<LI>
<P>The adjusted dates associated with a single extendible exercise date.</P>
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
<A href="dataDictionary.asp#extendibleProvisionAdjustedDates">extendibleProvisionAdjustedDates</A>
</P>
</FONT><FONT FACE="Arial,Times Roman" SIZE="-1">
<P>
<BR>
<B><I>DTD Fragment:</I></B>
</P>
</FONT><FONT FACE="Courier New,Courier" SIZE="-1">
<P>
<BR>&lt;!ENTITY % FpML_ExtendibleProvisionAdjustedDates "extensionEvent+"&gt;</P>
<BR>
</FONT>
<HR ALIGN="CENTER">
<H3>
<A NAME="FpML_ExtensionEvent"></A><FONT FACE="Courier New,Courier">FpML_ExtensionEvent</FONT>
</H3>
<FONT FACE="Arial,Times Roman" SIZE="-1">
<BR>
<B><I>Description:</I></B>
<BR>
<BR>
<P>An entity to define the adjusted dates associated with an individual extension event.</P>
</FONT><FONT FACE="Arial,Times Roman" SIZE="-1">
<P>
<BR>
<B><I>Figure:</I></B>
</P>
<P>
<BR>
<IMG SRC="images\FpML_ExtensionEvent.gif"></P>
</FONT><FONT FACE="Arial,Times Roman" SIZE="-1">
<P>
<BR>
<B><I>Contents:</I></B>
</P>
</FONT><FONT FACE="Courier New,Courier" SIZE="-1">
			<BR>
<B>adjustedExerciseDate</B>
  (exactly one occurrence; of type <i>date</i>)
  <UL>
<UL>
<BR>
</UL>
<LI>
<P>The date on which option exercise takes place. This date should already be adjusted for any applicable business day convention.</P>
</LI>
</UL>
			<BR>
<B>adjustedExtendedTerminationDate</B>
  (exactly one occurrence; of type <i>date</i>)
  <UL>
<UL>
<BR>
</UL>
<LI>
<P>The termination date if an extendible provision is exercised. This date should already be adjusted for any applicable business day convention.</P>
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
<A href="dataDictionary.asp#extensionEvent">extensionEvent</A>
</P>
</FONT><FONT FACE="Arial,Times Roman" SIZE="-1">
<P>
<BR>
<B><I>DTD Fragment:</I></B>
</P>
</FONT><FONT FACE="Courier New,Courier" SIZE="-1">
<P>
<BR>&lt;!ENTITY % FpML_ExtensionEvent "adjustedExerciseDate , adjustedExtendedTerminationDate"&gt;</P>
<BR>
</FONT>
<HR ALIGN="CENTER">
<H3>
<A NAME="FpML_FloatingRate"></A><FONT FACE="Courier New,Courier">FpML_FloatingRate</FONT>
</H3>
<FONT FACE="Arial,Times Roman" SIZE="-1">
<BR>
<B><I>Description:</I></B>
<BR>
<BR>
<P>An entity for defining the floating rate definitions.</P>
</FONT><FONT FACE="Arial,Times Roman" SIZE="-1">
<P>
<BR>
<B><I>Figure:</I></B>
</P>
<P>
<BR>
<IMG SRC="images\FpML_FloatingRate.gif"></P>
</FONT><FONT FACE="Arial,Times Roman" SIZE="-1">
<P>
<BR>
<B><I>Contents:</I></B>
</P>
</FONT><FONT FACE="Courier New,Courier" SIZE="-1">
			<BR>
<B>floatingRateIndex</B>
  (exactly one occurrence; of type <i>string</i>, an enumerated domain value defined by <i<i><A href="schemeDefinitions.asp#floatingRateIndexScheme">floatingRateIndexScheme</A></i>)
   <UL>
<UL>
<BR>
</UL>
<LI>
<P>The ISDA Floating Rate Option, i.e. the floating rate index.</P>
</LI>
</UL>
			<BR>
<B>indexTenor</B>
  (zero or one occurrence; contains the sub-element(s) defined by exactly one occurrence of the entity <A HREF="shared-componentDefinitions.asp#FpML_Interval">FpML_Interval</A>)
  <UL>
<UL>
<BR>
</UL>
<LI>
<P>The ISDA Designated Maturity, i.e. the tenor of the floating rate.</P>
</LI>
</UL>
			<BR>
<B>floatingRateMultiplierSchedule</B>
  (zero or one occurrence; contains the sub-element(s) defined by exactly one occurrence of the entity <A HREF="shared-componentDefinitions.asp#FpML_Schedule">FpML_Schedule</A>)
  <UL>
<UL>
<BR>
</UL>
<LI>
<P>A rate mutliplier or multiplier scheduel to apply to the floating rate. A multiplier schedule is expressed as explicit multipliers and dates. In the case of a schedule, the step dates may be subject to adjustment in accordance with any adjustments specified in the calculationPeriodDatesAdjustments. The multiplier can be a positive or negative decimal. This element should only be included if the multiplier is not equal to 1 (one) for the term of the stream.</P>
</LI>
</UL>
			<BR>
<B>spreadSchedule</B>
  (zero or one occurrence; contains the sub-element(s) defined by exactly one occurrence of the entity <A HREF="shared-componentDefinitions.asp#FpML_Schedule">FpML_Schedule</A>)
  <UL>
<UL>
<BR>
</UL>
<LI>
<P>The ISDA Spread or a Spread schedule expressed as explicit spreads and dates. In the case of a schedule, the step dates may be subject to adjustment in accordance with any adjustments specified in calculationPeriodDatesAdjustments. The spread is a per annum rate, expressed as a decimal. For purposes of determining a calculation period amount, if positive the spread will be added to the floating rate and if negative the spread will be subtracted from the floating rate. A positive 10 basis point (0.1%) spread would be represented as 0.001.</P>
</LI>
</UL>
			<BR>
<B>rateTreatment</B>
  (zero or one occurrence; of type <i>string</i>, an enumerated domain value defined by <i<i><A href="schemeDefinitions.asp#rateTreatmentScheme">rateTreatmentScheme</A></i>)
   <UL>
<UL>
<BR>
</UL>
<LI>
<P>The specification of any rate conversion which needs to be applied to the observed rate before being used in any calculations. The two common conversions are for securities quoted on a bank discount basis which will need to be converted to either a Money Market Yield or Bond Equivalent Yield. See the Annex to the 2000 ISDA Definitions, Section 7.3. Certain General Definitions Relating to Floating Rate Options, paragraphs (g) and (h) for definitions of these terms.</P>
</LI>
</UL>
			<BR>
<B>capRateSchedule</B>
  (zero or more occurrences; contains the sub-element(s) defined by exactly one occurrence of the entity <A HREF="shared-componentDefinitions.asp#FpML_StrikeSchedule">FpML_StrikeSchedule</A>)
  <UL>
<UL>
<BR>
</UL>
<LI>
<P>The cap rate or cap rate schedule, if any, which applies to the floating rate. The cap rate (strike) is only required where the floating rate on a swap stream is capped at a certain strike level. A cap rate schedule is expressed as explicit cap rates and dates and the step dates may be subject to adjustment in accordance with any adjustments specified in calculationPeriodDatesAdjustments. The cap rate is assumed to be exclusive of any spread and is a per annum rate, expressed as a decimal. A cap rate of 5% would be represented as 0.05.</P>
</LI>
</UL>
			<BR>
<B>floorRateSchedule</B>
  (zero or more occurrences; contains the sub-element(s) defined by exactly one occurrence of the entity <A HREF="shared-componentDefinitions.asp#FpML_StrikeSchedule">FpML_StrikeSchedule</A>)
  <UL>
<UL>
<BR>
</UL>
<LI>
<P>The floor rate or floor rate schedule, if any, which applies to the floating rate. The floor rate (strike) is only required where the floating rate on a swap stream is floored at a certain strike level. A floor rate schedule is expressed as explicit floor rates and dates and the step dates may be subject to adjustment in accordance with any adjustments specified in calculationPeriodDatesAdjustments. The floor rate is assumed to be exclusive of any spread and is a per annum rate, expressed as a decimal. A floor rate of 5% would be represented as 0.05.</P>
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
<A href="ird-componentDefinitions.asp#FpML_FloatingRateCalculation">FpML_FloatingRateCalculation</A>
<BR>
<A href="dataDictionary.asp#floatingRate">floatingRate</A>
</P>
</FONT><FONT FACE="Arial,Times Roman" SIZE="-1">
<P>
<BR>
<B><I>DTD Fragment:</I></B>
</P>
</FONT><FONT FACE="Courier New,Courier" SIZE="-1">
<P>
<BR>&lt;!ENTITY % FpML_FloatingRate "floatingRateIndex , indexTenor? , floatingRateMultiplierSchedule? , spreadSchedule? , rateTreatment? , capRateSchedule* , floorRateSchedule*"&gt;</P>
<BR>
</FONT>
<HR ALIGN="CENTER">
<H3>
<A NAME="FpML_FloatingRateCalculation"></A><FONT FACE="Courier New,Courier">FpML_FloatingRateCalculation</FONT>
</H3>
<FONT FACE="Arial,Times Roman" SIZE="-1">
<BR>
<B><I>Description:</I></B>
<BR>
<BR>
<P>An entity for defining the floating rate definitions and definitions relating to the calculation of floating rate amounts. This entity inherits from a base entity, FpML_FloatingRate.</P>
</FONT><FONT FACE="Arial,Times Roman" SIZE="-1">
<P>
<BR>
<B><I>Figure:</I></B>
</P>
<P>
<BR>
<IMG SRC="images\FpML_FloatingRateCalculation.gif"></P>
</FONT><FONT FACE="Arial,Times Roman" SIZE="-1">
<P>
<BR>
<B><I>Contents:</I></B>
</P>
</FONT><FONT FACE="Courier New,Courier" SIZE="-1">
			<BR>
<B>inherited element(s)</B> (this entity inherits the element(s) defined by
  exactly one occurrence of the entity <A HREF="#FpML_FloatingRate">FpML_FloatingRate</A>)
  <UL>
<UL>
<BR>
</UL>
<LI>
<P>An entity for defining the floating rate definitions.</P>
</LI>
</UL>
			<BR>
<B>initialRate</B>
  (zero or one occurrence; of type <i>decimal</i>)
  <UL>
<UL>
<BR>
</UL>
<LI>
<P>The initial floating rate reset agreed between the principal parties involved in the trade. This is assumed to be the first required reset rate for the first regular calculation period. It should only be included when the rate is not equal to the rate published on the source implied by the floating rate index. An initial rate of 5% would be represented as 0.05.</P>
</LI>
</UL>
			<BR>
<B>finalRateRounding</B>
  (zero or one occurrence; contains the sub-element(s) defined by exactly one occurrence of the entity <A HREF="shared-componentDefinitions.asp#FpML_Rounding">FpML_Rounding</A>)
  <UL>
<UL>
<BR>
</UL>
<LI>
<P>The rounding convention to apply to the final rate used in determination of a calculation period amount.</P>
</LI>
</UL>
			<BR>
<B>averagingMethod</B>
  (zero or one occurrence; of type <i>string</i>, an enumerated domain value defined by <i<i><A href="schemeDefinitions.asp#averagingMethodScheme">averagingMethodScheme</A></i>)
   <UL>
<UL>
<BR>
</UL>
<LI>
<P>If averaging is applicable, this element specifies whether a weighted or unweighted average method of calculation is to be used. The element must only be included when averaging applies.</P>
</LI>
</UL>
			<BR>
<B>negativeInterestRateTreatment</B>
  (zero or one occurrence; of type <i>string</i>, an enumerated domain value defined by <i<i><A href="schemeDefinitions.asp#negativeInterestRateTreatmentScheme">negativeInterestRateTreatmentScheme</A></i>)
   <UL>
<UL>
<BR>
</UL>
<LI>
<P>The specification of any provisions for calculating payment obligations when a floating rate is negative (either due to a quoted negative floating rate or by operation of a spread that is subtracted from the floating rate).</P>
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
<A href="dataDictionary.asp#floatingRateCalculation">floatingRateCalculation</A>
</P>
</FONT><FONT FACE="Arial,Times Roman" SIZE="-1">
<P>
<BR>
<B><I>DTD Fragment:</I></B>
</P>
</FONT><FONT FACE="Courier New,Courier" SIZE="-1">
<P>
<BR>&lt;!ENTITY % FpML_FloatingRateCalculation "(%FpML_FloatingRate; , initialRate? , finalRateRounding? , averagingMethod? , negativeInterestRateTreatment?)"&gt;</P>
<BR>
</FONT>
<HR ALIGN="CENTER">
<H3>
<A NAME="FpML_FloatingRateDefinition"></A><FONT FACE="Courier New,Courier">FpML_FloatingRateDefinition</FONT>
</H3>
<FONT FACE="Arial,Times Roman" SIZE="-1">
<BR>
<B><I>Description:</I></B>
<BR>
<BR>
<P>An entity defining parameters associated with a floating rate reset. This entity forms part of the cashflows representation of a stream.</P>
</FONT><FONT FACE="Arial,Times Roman" SIZE="-1">
<P>
<BR>
<B><I>Figure:</I></B>
</P>
<P>
<BR>
<IMG SRC="images\FpML_FloatingRateDefinition.gif"></P>
</FONT><FONT FACE="Arial,Times Roman" SIZE="-1">
<P>
<BR>
<B><I>Contents:</I></B>
</P>
</FONT><FONT FACE="Courier New,Courier" SIZE="-1">
			<BR>
<B>calculatedRate</B>
  (zero or one occurrence; of type <i>decimal</i>)
  <UL>
<UL>
<BR>
</UL>
<LI>
<P>The final calculated rate for a calculation period after any required averaging of rates. A calculated rate of 5% would be represented as 0.05.</P>
</LI>
</UL>
			<BR>
<B>rateObservation</B>
  (zero or more occurrences; contains the sub-element(s) defined by exactly one occurrence of the entity <A HREF="shared-componentDefinitions.asp#FpML_RateObservation">FpML_RateObservation</A>)
  <UL>
<UL>
<BR>
</UL>
<LI>
<P>The details of a particular rate observation, including the fixing date and observed rate. A list of rate observation elements may be ordered in the document by ascending adjusted fixing date. An FpML document containing an unordered list of rate observations is still regarded as a conformant document.</P>
</LI>
</UL>
			<BR>
<B>floatingRateMultiplier</B>
  (zero or one occurrence; of type <i>decimal</i>)
  <UL>
<UL>
<BR>
</UL>
<LI>
<P>A rate multiplier to apply to the floating rate. The multiplier can be a positive or negative decimal. This element should only be included if the multiplier is not equal to 1 (one).</P>
</LI>
</UL>
			<BR>
<B>spread</B>
  (zero or one occurrence; of type <i>decimal</i>)
  <UL>
<UL>
<BR>
</UL>
<LI>
<P>The ISDA Spread, if any, which applies for the calculation period. The spread is a per annum rate, expressed as a decimal. For purposes of determining a calculation period amount, if positive the spread will be added to the floating rate and if negative the spread will be subtracted from the floating rate. A positive 10 basis point (0.1%) spread would be represented as 0.001.</P>
</LI>
</UL>
			<BR>
<B>capRate</B>
  (zero or more occurrences; contains the sub-element(s) defined by exactly one occurrence of the entity <A HREF="shared-componentDefinitions.asp#FpML_Strike">FpML_Strike</A>)
  <UL>
<UL>
<BR>
</UL>
<LI>
<P>The cap rate, if any, which applies to the floating rate for the calculation period. The cap rate (strike) is only required where the floating rate on a swap stream is capped at a certain strike level. The cap rate is assumed to be exclusive of any spread and is a per annum rate, expressed as a decimal. A cap rate of 5% would be represented as 0.05.</P>
</LI>
</UL>
			<BR>
<B>floorRate</B>
  (zero or more occurrences; contains the sub-element(s) defined by exactly one occurrence of the entity <A HREF="shared-componentDefinitions.asp#FpML_Strike">FpML_Strike</A>)
  <UL>
<UL>
<BR>
</UL>
<LI>
<P>The floor rate, if any, which applies to the floating rate for the calculation period. The floor rate (strike) is only required where the floating rate on a swap stream is floored at a certain strike level. The floor rate is assumed to be exclusive of any spread and is a per annum rate, expressed as a decimal. A floor rate of 5% would be represented as 0.05.</P>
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
<A href="dataDictionary.asp#floatingRateDefinition">floatingRateDefinition</A>
</P>
</FONT><FONT FACE="Arial,Times Roman" SIZE="-1">
<P>
<BR>
<B><I>DTD Fragment:</I></B>
</P>
</FONT><FONT FACE="Courier New,Courier" SIZE="-1">
<P>
<BR>&lt;!ENTITY % FpML_FloatingRateDefinition "calculatedRate? , rateObservation* , floatingRateMultiplier? , spread? , capRate* , floorRate*"&gt;</P>
<BR>
</FONT>
<HR ALIGN="CENTER">
<H3>
<A NAME="FpML_Fra"></A><FONT FACE="Courier New,Courier">FpML_Fra</FONT>
</H3>
<FONT FACE="Arial,Times Roman" SIZE="-1">
<BR>
<B><I>Description:</I></B>
<BR>
<BR>
<P>An entity for defining the forward rate agreement (FRA) product.</P>
</FONT><FONT FACE="Arial,Times Roman" SIZE="-1">
<P>
<BR>
<B><I>Figure:</I></B>
</P>
<P>
<BR>
<IMG SRC="images\FpML_Fra.gif"></P>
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
<B>adjustedEffectiveDate</B>
  (exactly one occurrence; of type <i>date</i>)
  <UL>
<UL>
<BR>
</UL>
<LI>
<P>The start date of the calculation period. This date should already be adjusted for any applicable business day convention. This is also the date when the observed rate is applied, the reset date.</P>
</LI>
</UL>
			<BR>
<B>adjustedTerminationDate</B>
  (exactly one occurrence; of type <i>date</i>)
  <UL>
<UL>
<BR>
</UL>
<LI>
<P>The end date of the calculation period. This date should already be adjusted for any applicable business day convention.</P>
</LI>
</UL>
			<BR>
<B>paymentDate</B>
  (exactly one occurrence; contains the sub-element(s) defined by exactly one occurrence of the entity <A HREF="shared-componentDefinitions.asp#FpML_AdjustableDate">FpML_AdjustableDate</A>)
  <UL>
<UL>
<BR>
</UL>
<LI>
<P>The payment date. This date is subject to adjustment in accordance with any applicable business day convention.</P>
</LI>
</UL>
			<BR>
<B>fixingDateOffset</B>
  (exactly one occurrence; contains the sub-element(s) defined by exactly one occurrence of the entity <A HREF="shared-componentDefinitions.asp#FpML_RelativeDateOffset">FpML_RelativeDateOffset</A>)
  <UL>
<UL>
<BR>
</UL>
<LI>
<P>Specifies the fixing date relative to the reset date in terms of a business days offset and an associated set of financial business centers. Normally these offset calculation rules will be those specified in the ISDA definition for the relevant floating rate index (ISDA's Floating Rate Option). However, non-standard offset calculation rules may apply for a trade if mutually agreed by the principal parties to the transaction. The href attribute on the dateRelativeTo element should reference the id attribute on the adjustedEffectiveDate element.</P>
</LI>
</UL>
			<BR>
<B>dayCountFraction</B>
  (exactly one occurrence; of type <i>string</i>, an enumerated domain value defined by <i<i><A href="schemeDefinitions.asp#dayCountFractionScheme">dayCountFractionScheme</A></i>)
   <UL>
<UL>
<BR>
</UL>
<LI>
<P>The day count fraction.</P>
</LI>
</UL>
			<BR>
<B>calculationPeriodNumberOfDays</B>
  (exactly one occurrence; of type <i>positiveInteger</i>)
  <UL>
<UL>
<BR>
</UL>
<LI>
<P>The number of days from the adjusted effective date to the adjusted termination date calculated in accordance with the applicable day count fraction.</P>
</LI>
</UL>
			<BR>
<B>notional</B>
  (exactly one occurrence; contains the sub-element(s) defined by exactly one occurrence of the entity <A HREF="shared-componentDefinitions.asp#FpML_Money">FpML_Money</A>)
  <UL>
<UL>
<BR>
</UL>
<LI>
<P>The notional amount.</P>
</LI>
</UL>
			<BR>
<B>fixedRate</B>
  (exactly one occurrence; of type <i>decimal</i>)
  <UL>
<UL>
<BR>
</UL>
<LI>
<P>The calculation period fixed rate. A per annum rate, expressed as a decimal. A fixed rate of 5% would be represented as 0.05.</P>
</LI>
</UL>
			<BR>
<B>floatingRateIndex</B>
  (exactly one occurrence; of type <i>string</i>, an enumerated domain value defined by <i<i><A href="schemeDefinitions.asp#floatingRateIndexScheme">floatingRateIndexScheme</A></i>)
   <UL>
<UL>
<BR>
</UL>
<LI>
<P>The ISDA Floating Rate Option, i.e. the floating rate index.</P>
</LI>
</UL>
			<BR>
<B>indexTenor</B>
  (one or more occurrences; contains the sub-element(s) defined by exactly one occurrence of the entity <A HREF="shared-componentDefinitions.asp#FpML_Interval">FpML_Interval</A>)
  <UL>
<UL>
<BR>
</UL>
<LI>
<P>The ISDA Designated Maturity, i.e. the tenor of the floating rate.</P>
</LI>
</UL>
			<BR>
<B>fraDiscounting</B>
  (exactly one occurrence; of type <i>boolean</i>)
  <UL>
<UL>
<BR>
</UL>
<LI>
<P>A true/false flag to indicate whether ISDA FRA Discounting applies. If false, then the calculation will be based on a par value and no discounting will apply.</P>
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
<A href="dataDictionary.asp#fra">fra</A>
</P>
</FONT><FONT FACE="Arial,Times Roman" SIZE="-1">
<P>
<BR>
<B><I>DTD Fragment:</I></B>
</P>
</FONT><FONT FACE="Courier New,Courier" SIZE="-1">
<P>
<BR>&lt;!ENTITY % FpML_Fra "%FpML_Product; , buyerPartyReference , sellerPartyReference , adjustedEffectiveDate , adjustedTerminationDate , paymentDate , fixingDateOffset , dayCountFraction , calculationPeriodNumberOfDays , notional , fixedRate , floatingRateIndex , indexTenor+ , fraDiscounting"&gt;</P>
<BR>
</FONT>
<HR ALIGN="CENTER">
<H3>
<A NAME="FpML_FxLinkedNotionalAmount"></A><FONT FACE="Courier New,Courier">FpML_FxLinkedNotionalAmount</FONT>
</H3>
<FONT FACE="Arial,Times Roman" SIZE="-1">
<BR>
<B><I>Description:</I></B>
<BR>
<BR>
<P>An entity to describe the cashflow representation for fx linked notionals.</P>
</FONT><FONT FACE="Arial,Times Roman" SIZE="-1">
<P>
<BR>
<B><I>Figure:</I></B>
</P>
<P>
<BR>
<IMG SRC="images\FpML_FxLinkedNotionalAmount.gif"></P>
</FONT><FONT FACE="Arial,Times Roman" SIZE="-1">
<P>
<BR>
<B><I>Contents:</I></B>
</P>
</FONT><FONT FACE="Courier New,Courier" SIZE="-1">
			<BR>
<B>adjustedFxSpotFixingDate</B>
  (exactly one occurrence; of type <i>date</i>)
  <UL>
<UL>
<BR>
</UL>
<LI>
<P>The date on which the fx spot rate is observed. This date should already be adjusted for any applicable business day convention.</P>
</LI>
</UL>
			<BR>
<B>observedFxSpotRate</B>
  (zero or one occurrence; of type <i>decimal</i>)
  <UL>
<UL>
<BR>
</UL>
<LI>
<P>The actual observed fx spot rate.</P>
</LI>
</UL>
			<BR>
<B>notionalAmount</B>
  (zero or one occurrence; of type <i>decimal</i>)
  <UL>
<UL>
<BR>
</UL>
<LI>
<P>The calculation period notional amount.
				The notional in the currency of the stream. This notional can be calculated once the FX Spot rate is known. It is optional since it should not be present prior to the fx spot reset date.
			</P>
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
<A href="dataDictionary.asp#fxLinkedNotionalAmount">fxLinkedNotionalAmount</A>
</P>
</FONT><FONT FACE="Arial,Times Roman" SIZE="-1">
<P>
<BR>
<B><I>DTD Fragment:</I></B>
</P>
</FONT><FONT FACE="Courier New,Courier" SIZE="-1">
<P>
<BR>&lt;!ENTITY % FpML_FxLinkedNotionalAmount "adjustedFxSpotFixingDate , observedFxSpotRate? , notionalAmount?"&gt;</P>
<BR>
</FONT>
<HR ALIGN="CENTER">
<H3>
<A NAME="FpML_FxLinkedNotionalSchedule"></A><FONT FACE="Courier New,Courier">FpML_FxLinkedNotionalSchedule</FONT>
</H3>
<FONT FACE="Arial,Times Roman" SIZE="-1">
<BR>
<B><I>Description:</I></B>
<BR>
<BR>
<P>An entity to describe a notional amount schedule where each notional that applies to a calculation period is calculated with reference to a notional amount or notional amount schedule in a different currency by means of a spot currency exchange rate which is normally observed at the beginning of each period.</P>
</FONT><FONT FACE="Arial,Times Roman" SIZE="-1">
<P>
<BR>
<B><I>Figure:</I></B>
</P>
<P>
<BR>
<IMG SRC="images\FpML_FxLinkedNotionalSchedule.gif"></P>
</FONT><FONT FACE="Arial,Times Roman" SIZE="-1">
<P>
<BR>
<B><I>Contents:</I></B>
</P>
</FONT><FONT FACE="Courier New,Courier" SIZE="-1">
			<BR>
<B>constantNotionalScheduleReference</B>
  (exactly one occurrence; an <i>empty</i> element containing an <i>href</i> attribute)
  <UL>
<UL>
<BR>
</UL>
<LI>
<P>A pointer style reference to the associated constant notional schedule defined elsewhere in the document which contains the currency amounts which will be converted into the varying notional currency amounts using the spot currency exchange rate.</P>
</LI>
</UL>
			<BR>
<B>varyingNotionalCurrency</B>
  (exactly one occurrence; of type <i>string</i>, an enumerated domain value defined by <i<i><A href="schemeDefinitions.asp#currencyScheme">currencyScheme</A></i>)
   <UL>
<UL>
<BR>
</UL>
<LI>
<P>The currency of the varying notional amount, i.e. the notional amount being determined periodically based on observation of a spot currency exchange rate.</P>
</LI>
</UL>
			<BR>
<B>varyingNotionalFixingDates</B>
  (exactly one occurrence; contains the sub-element(s) defined by exactly one occurrence of the entity <A HREF="shared-componentDefinitions.asp#FpML_RelativeDateOffset">FpML_RelativeDateOffset</A>)
  <UL>
<UL>
<BR>
</UL>
<LI>
<P>The dates on which spot currency exchange rates are observed for purposes of determining the varying notional currency amount that will apply to a calculation period.</P>
</LI>
</UL>
			<BR>
<B>fxSpotRateSource</B>
  (exactly one occurrence; contains the sub-element(s) defined by exactly one occurrence of the entity <A HREF="shared-componentDefinitions.asp#FpML_FxSpotRateSource">FpML_FxSpotRateSource</A>)
  <UL>
<UL>
<BR>
</UL>
<LI>
<P>The information source and time at which the spot currency exchange rate will be observed.</P>
</LI>
</UL>
			<BR>
<B>varyingNotionalInterimExchangePaymentDates</B>
  (exactly one occurrence; contains the sub-element(s) defined by exactly one occurrence of the entity <A HREF="shared-componentDefinitions.asp#FpML_RelativeDateOffset">FpML_RelativeDateOffset</A>)
  <UL>
<UL>
<BR>
</UL>
<LI>
<P>The dates on which interim exchanges of notional are paid.  Interim exchanges will arise as a result of changes in the spot currency exchange amount or changes in the constant notional schedule (e.g. amortization).</P>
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
<A href="dataDictionary.asp#fxLinkedNotionalSchedule">fxLinkedNotionalSchedule</A>
</P>
</FONT><FONT FACE="Arial,Times Roman" SIZE="-1">
<P>
<BR>
<B><I>DTD Fragment:</I></B>
</P>
</FONT><FONT FACE="Courier New,Courier" SIZE="-1">
<P>
<BR>&lt;!ENTITY % FpML_FxLinkedNotionalSchedule "constantNotionalScheduleReference , varyingNotionalCurrency , varyingNotionalFixingDates , fxSpotRateSource , varyingNotionalInterimExchangePaymentDates"&gt;</P>
<BR>
</FONT>
<HR ALIGN="CENTER">
<H3>
<A NAME="FpML_InterestRateStream"></A><FONT FACE="Courier New,Courier">FpML_InterestRateStream</FONT>
</H3>
<FONT FACE="Arial,Times Roman" SIZE="-1">
<BR>
<B><I>Description:</I></B>
<BR>
<BR>
<P>An entity for defining the components specifying an interest rate payments stream, including both a parametric and cashflows representation for the stream of payments.</P>
</FONT><FONT FACE="Arial,Times Roman" SIZE="-1">
<P>
<BR>
<B><I>Figure:</I></B>
</P>
<P>
<BR>
<IMG SRC="images\FpML_InterestRateStream.gif"></P>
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
<B>calculationPeriodDates</B>
  (exactly one occurrence; contains the sub-element(s) defined by exactly one occurrence of the entity <A HREF="ird-componentDefinitions.asp#FpML_CalculationPeriodDates">FpML_CalculationPeriodDates</A>)
  <UL>
<UL>
<BR>
</UL>
<LI>
<P>The calculation periods dates schedule.</P>
</LI>
</UL>
			<BR>
<B>paymentDates</B>
  (exactly one occurrence; contains the sub-element(s) defined by exactly one occurrence of the entity <A HREF="ird-componentDefinitions.asp#FpML_PaymentDates">FpML_PaymentDates</A>)
  <UL>
<UL>
<BR>
</UL>
<LI>
<P>The payment dates schedule.</P>
</LI>
</UL>
			<BR>
<B>resetDates</B>
  (zero or one occurrence; contains the sub-element(s) defined by exactly one occurrence of the entity <A HREF="ird-componentDefinitions.asp#FpML_ResetDates">FpML_ResetDates</A>)
  <UL>
<UL>
<BR>
</UL>
<LI>
<P>The reset dates schedule. The reset dates schedule only applies for a floating rate stream.</P>
</LI>
</UL>
			<BR>
<B>calculationPeriodAmount</B>
  (exactly one occurrence; contains the sub-element(s) defined by exactly one occurrence of the entity <A HREF="ird-componentDefinitions.asp#FpML_CalculationPeriodAmount">FpML_CalculationPeriodAmount</A>)
  <UL>
<UL>
<BR>
</UL>
<LI>
<P>The calculation period amount parameters.</P>
</LI>
</UL>
			<BR>
<B>stubCalculationPeriodAmount</B>
  (zero or one occurrence; contains the sub-element(s) defined by exactly one occurrence of the entity <A HREF="ird-componentDefinitions.asp#FpML_StubCalculationPeriodAmount">FpML_StubCalculationPeriodAmount</A>)
  <UL>
<UL>
<BR>
</UL>
<LI>
<P>The stub calculation period amount parameters. This element must only be included if there is an initial or final stub calculation period. Even then, it must only be included if either the stub references a different floating rate tenor to the regular calculation periods, or if the stub is calculated as a linear interpolation of two different floating rate tenors, or if a specific stub rate or stub amount has been negotiated.</P>
</LI>
</UL>
			<BR>
<B>principalExchanges</B>
  (zero or one occurrence; contains the sub-element(s) defined by exactly one occurrence of the entity <A HREF="ird-componentDefinitions.asp#FpML_PrincipalExchanges">FpML_PrincipalExchanges</A>)
  <UL>
<UL>
<BR>
</UL>
<LI>
<P>The true/false flags indicating whether initial, intermediate or final exchanges of principal should occur.</P>
</LI>
</UL>
			<BR>
<B>cashflows</B>
  (zero or one occurrence; contains the sub-element(s) defined by exactly one occurrence of the entity <A HREF="ird-componentDefinitions.asp#FpML_Cashflows">FpML_Cashflows</A>)
  <UL>
<UL>
<BR>
</UL>
<LI>
<P>The cashflows representation of the swap stream.</P>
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
<A href="dataDictionary.asp#capFloorStream">capFloorStream</A>
<BR>
<A href="dataDictionary.asp#swapStream">swapStream</A>
</P>
</FONT><FONT FACE="Arial,Times Roman" SIZE="-1">
<P>
<BR>
<B><I>DTD Fragment:</I></B>
</P>
</FONT><FONT FACE="Courier New,Courier" SIZE="-1">
<P>
<BR>&lt;!ENTITY % FpML_InterestRateStream "payerPartyReference , receiverPartyReference , calculationPeriodDates , paymentDates , resetDates? , calculationPeriodAmount , stubCalculationPeriodAmount? , principalExchanges? , cashflows?"&gt;</P>
<BR>
</FONT>
<HR ALIGN="CENTER">
<H3>
<A NAME="FpML_MandatoryEarlyTermination"></A><FONT FACE="Courier New,Courier">FpML_MandatoryEarlyTermination</FONT>
</H3>
<FONT FACE="Arial,Times Roman" SIZE="-1">
<BR>
<B><I>Description:</I></B>
<BR>
<BR>
<P>An entity to define the an early termination provision for which exercise is mandatory.</P>
</FONT><FONT FACE="Arial,Times Roman" SIZE="-1">
<P>
<BR>
<B><I>Figure:</I></B>
</P>
<P>
<BR>
<IMG SRC="images\FpML_MandatoryEarlyTermination.gif"></P>
</FONT><FONT FACE="Arial,Times Roman" SIZE="-1">
<P>
<BR>
<B><I>Contents:</I></B>
</P>
</FONT><FONT FACE="Courier New,Courier" SIZE="-1">
			<BR>
<B>mandatoryEarlyTerminationDate</B>
  (exactly one occurrence; contains the sub-element(s) defined by exactly one occurrence of the entity <A HREF="shared-componentDefinitions.asp#FpML_AdjustableDate">FpML_AdjustableDate</A>)
  <UL>
<UL>
<BR>
</UL>
<LI>
<P>The early termination date associated with a mandatory early termination of a swap.</P>
</LI>
</UL>
			<BR>
<B>calculationAgentPartyReference</B>
  (one or more occurrences; an <i>empty</i> element containing an <i>href</i> attribute)
  <UL>
<UL>
<BR>
</UL>
<LI>
<P>A pointer style reference to a party identifier defined elsewhere in the document. The party referenced is the ISDA Calculation Agent for the trade.  If more than one party is referenced then the parties are assumed to be co-calculation agents, i.e. they have joint responsibility.</P>
</LI>
</UL>
			<BR>
<B>cashSettlement</B>
  (exactly one occurrence; contains the sub-element(s) defined by exactly one occurrence of the entity <A HREF="ird-componentDefinitions.asp#FpML_CashSettlement">FpML_CashSettlement</A>)
  <UL>
<UL>
<BR>
</UL>
<LI>
<P>If specified, this means that cash settlement is applicable to the transaction and defines the parameters associated with the cash settlement procedure.  If not specified, then physical settlement is applicable.</P>
</LI>
</UL>
			<BR>
<B>mandatoryEarlyTerminationAdjustedDates</B>
  (zero or one occurrence; contains the sub-element(s) defined by exactly one occurrence of the entity <A HREF="ird-componentDefinitions.asp#FpML_MandatoryEarlyTerminationAdjustedDates">FpML_MandatoryEarlyTerminationAdjustedDates</A>)
  <UL>
<UL>
<BR>
</UL>
<LI>
<P>The adjusted dates associated with a mandatory early termination provision. These dates have been adjusted for any applicable business day convention.</P>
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
<A href="dataDictionary.asp#mandatoryEarlyTermination">mandatoryEarlyTermination</A>
</P>
</FONT><FONT FACE="Arial,Times Roman" SIZE="-1">
<P>
<BR>
<B><I>DTD Fragment:</I></B>
</P>
</FONT><FONT FACE="Courier New,Courier" SIZE="-1">
<P>
<BR>&lt;!ENTITY % FpML_MandatoryEarlyTermination "mandatoryEarlyTerminationDate , calculationAgentPartyReference+ , cashSettlement , mandatoryEarlyTerminationAdjustedDates?"&gt;</P>
<BR>
</FONT>
<HR ALIGN="CENTER">
<H3>
<A NAME="FpML_MandatoryEarlyTerminationAdjustedDates"></A><FONT FACE="Courier New,Courier">FpML_MandatoryEarlyTerminationAdjustedDates</FONT>
</H3>
<FONT FACE="Arial,Times Roman" SIZE="-1">
<BR>
<B><I>Description:</I></B>
<BR>
<BR>
<P>An entity to define the adjusted dates associated with a mandatory early termination provision.</P>
</FONT><FONT FACE="Arial,Times Roman" SIZE="-1">
<P>
<BR>
<B><I>Figure:</I></B>
</P>
<P>
<BR>
<IMG SRC="images\FpML_MandatoryEarlyTerminationAdjustedDates.gif"></P>
</FONT><FONT FACE="Arial,Times Roman" SIZE="-1">
<P>
<BR>
<B><I>Contents:</I></B>
</P>
</FONT><FONT FACE="Courier New,Courier" SIZE="-1">
			<BR>
<B>adjustedEarlyTerminationDate</B>
  (exactly one occurrence; of type <i>date</i>)
  <UL>
<UL>
<BR>
</UL>
<LI>
<P>The early termination date that is applicable if an early termination provision is exercised. This date should already be adjusted for any applicable business day convention.</P>
</LI>
</UL>
			<BR>
<B>adjustedCashSettlementValuationDate</B>
  (exactly one occurrence; of type <i>date</i>)
  <UL>
<UL>
<BR>
</UL>
<LI>
<P>The date by which the cash settlement amount must be agreed. This date should already be adjusted for any applicable business day convention.</P>
</LI>
</UL>
			<BR>
<B>adjustedCashSettlementPaymentDate</B>
  (exactly one occurrence; of type <i>date</i>)
  <UL>
<UL>
<BR>
</UL>
<LI>
<P>The date on which the cash settlement amount is paid. This date should already be adjusted for any applicable business day convention.</P>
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
<A href="dataDictionary.asp#mandatoryEarlyTerminationAdjustedDates">mandatoryEarlyTerminationAdjustedDates</A>
</P>
</FONT><FONT FACE="Arial,Times Roman" SIZE="-1">
<P>
<BR>
<B><I>DTD Fragment:</I></B>
</P>
</FONT><FONT FACE="Courier New,Courier" SIZE="-1">
<P>
<BR>&lt;!ENTITY % FpML_MandatoryEarlyTerminationAdjustedDates "adjustedEarlyTerminationDate , adjustedCashSettlementValuationDate , adjustedCashSettlementPaymentDate"&gt;</P>
<BR>
</FONT>
<HR ALIGN="CENTER">
<H3>
<A NAME="FpML_Notional"></A><FONT FACE="Courier New,Courier">FpML_Notional</FONT>
</H3>
<FONT FACE="Arial,Times Roman" SIZE="-1">
<BR>
<B><I>Description:</I></B>
<BR>
<BR>
<P>An entity for defining the notional amount or notional amount schedule associated with a swap stream. The notional schedule will be captured by explicitly specifying the dates that the notional changes and the outstanding notional amount that applies from that date. A parametric representation of the rules defining the notional step schedule can optionally be included.</P>
</FONT><FONT FACE="Arial,Times Roman" SIZE="-1">
<P>
<BR>
<B><I>Figure:</I></B>
</P>
<P>
<BR>
<IMG SRC="images\FpML_Notional.gif"></P>
</FONT><FONT FACE="Arial,Times Roman" SIZE="-1">
<P>
<BR>
<B><I>Contents:</I></B>
</P>
</FONT><FONT FACE="Courier New,Courier" SIZE="-1">
			<BR>
<B>notionalStepSchedule</B>
  (exactly one occurrence; contains the sub-element(s) defined by exactly one occurrence of the entity <A HREF="shared-componentDefinitions.asp#FpML_AmountSchedule">FpML_AmountSchedule</A>)
  <UL>
<UL>
<BR>
</UL>
<LI>
<P>The notional amount or notional amount schedule expressed as explicit outstanding notional amounts and dates. In the case of a schedule, the step dates may be subject to adjustment in accordance with any adjustments specified in calculationPeriodDatesAdjustments.</P>
</LI>
</UL>
			<BR>
<B>notionalStepParameters</B>
  (zero or one occurrence; contains the sub-element(s) defined by exactly one occurrence of the entity <A HREF="ird-componentDefinitions.asp#FpML_NotionalStepRule">FpML_NotionalStepRule</A>)
  <UL>
<UL>
<BR>
</UL>
<LI>
<P>A parametric representation of the notional step schedule, i.e. parameters used to generate the notional schedule.</P>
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
<A href="dataDictionary.asp#notionalSchedule">notionalSchedule</A>
</P>
</FONT><FONT FACE="Arial,Times Roman" SIZE="-1">
<P>
<BR>
<B><I>DTD Fragment:</I></B>
</P>
</FONT><FONT FACE="Courier New,Courier" SIZE="-1">
<P>
<BR>&lt;!ENTITY % FpML_Notional "notionalStepSchedule , notionalStepParameters?"&gt;</P>
<BR>
</FONT>
<HR ALIGN="CENTER">
<H3>
<A NAME="FpML_NotionalStepRule"></A><FONT FACE="Courier New,Courier">FpML_NotionalStepRule</FONT>
</H3>
<FONT FACE="Arial,Times Roman" SIZE="-1">
<BR>
<B><I>Description:</I></B>
<BR>
<BR>
<P>An entity for defining a parametric representation of the notional step schedule, i.e. parameters used to generate the notional balance on each step date. The step change in notional can be expressed in terms of either a fixed amount or as a percentage of either the initial notional or previous notional amount. This parametric representation is intended to cover the more common amortizing/accreting.</P>
</FONT><FONT FACE="Arial,Times Roman" SIZE="-1">
<P>
<BR>
<B><I>Figure:</I></B>
</P>
<P>
<BR>
<IMG SRC="images\FpML_NotionalStepRule.gif"></P>
</FONT><FONT FACE="Arial,Times Roman" SIZE="-1">
<P>
<BR>
<B><I>Contents:</I></B>
</P>
</FONT><FONT FACE="Courier New,Courier" SIZE="-1">
			<BR>
<B>calculationPeriodDatesReference</B>
  (exactly one occurrence; an <i>empty</i> element containing an <i>href</i> attribute)
  <UL>
<UL>
<BR>
</UL>
<LI>
<P>A pointer style reference to the associated calculation period dates component defined elsewhere in the document.</P>
</LI>
</UL>
			<BR>
<B>stepFrequency</B>
  (exactly one occurrence; contains the sub-element(s) defined by exactly one occurrence of the entity <A HREF="shared-componentDefinitions.asp#FpML_Interval">FpML_Interval</A>)
  <UL>
<UL>
<BR>
</UL>
<LI>
<P>The frequency at which the step changes occur. This frequency must be a multiple of the stream calculation period frequency.</P>
</LI>
</UL>
			<BR>
<B>firstNotionalStepDate</B>
  (exactly one occurrence; of type <i>date</i>)
  <UL>
<UL>
<BR>
</UL>
<LI>
<P>The unadjusted calculation period start date of the first change in notional. This day may be subject to adjustment in accordance with any adjustments specified in calculationPeriodDatesAdjustments.</P>
</LI>
</UL>
			<BR>
<B>lastNotionalStepDate</B>
  (exactly one occurrence; of type <i>date</i>)
  <UL>
<UL>
<BR>
</UL>
<LI>
<P>The unadjusted calculation period end date of the last change in notional. This day may be subject to adjustment in accordance with any adjustments specified in calculationPeriodDatesAdjustments.</P>
</LI>
</UL>
			<BR>Either<UL>
<BR>
<B>notionalStepAmount</B>
  (exactly one occurrence; of type <i>decimal</i>)
  <UL>
<UL>
<BR>
</UL>
<LI>
<P>The explicit amount that the notional changes on each step date. This can be a positive or negative amount.</P>
</LI>
</UL>
</UL>
<BR>Or<UL>
<BR>
<B>notionalStepRate</B>
  (exactly one occurrence; of type <i>decimal</i>)
  <UL>
<UL>
<BR>
</UL>
<LI>
<P>The percentage amount by which the notional changes on each step date. The percentage is either a percentage applied to the initial notional amount or the previous outstanding notional, depending on the value of the element stepRelativeTo. The percentage can be either positive or negative. A percentage of 5% would be represented as 0.05.</P>
</LI>
</UL>
</UL>
<BR>Or<UL>
<BR>
<B>stepRelativeTo</B>
  (exactly one occurrence; of type <i>string</i>, an enumerated domain value defined by <i<i><A href="schemeDefinitions.asp#stepRelativeToScheme">stepRelativeToScheme</A></i>)
   <UL>
<UL>
<BR>
</UL>
<LI>
<P>Specifies whether the notionalStepRate should be applied to the initial notional or the previous notional in order to calculate the notional step change amount.</P>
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
<A href="dataDictionary.asp#notionalStepParameters">notionalStepParameters</A>
</P>
</FONT><FONT FACE="Arial,Times Roman" SIZE="-1">
<P>
<BR>
<B><I>DTD Fragment:</I></B>
</P>
</FONT><FONT FACE="Courier New,Courier" SIZE="-1">
<P>
<BR>&lt;!ENTITY % FpML_NotionalStepRule "calculationPeriodDatesReference , stepFrequency , firstNotionalStepDate , lastNotionalStepDate , (notionalStepAmount | (notionalStepRate , stepRelativeTo))"&gt;</P>
<BR>
</FONT>
<HR ALIGN="CENTER">
<H3>
<A NAME="FpML_OptionalEarlyTermination"></A><FONT FACE="Courier New,Courier">FpML_OptionalEarlyTermination</FONT>
</H3>
<FONT FACE="Arial,Times Roman" SIZE="-1">
<BR>
<B><I>Description:</I></B>
<BR>
<BR>
<P>An entity to define an early termination provision where either or both parties have the right to exercise.</P>
</FONT><FONT FACE="Arial,Times Roman" SIZE="-1">
<P>
<BR>
<B><I>Figure:</I></B>
</P>
<P>
<BR>
<IMG SRC="images\FpML_OptionalEarlyTermination.gif"></P>
</FONT><FONT FACE="Arial,Times Roman" SIZE="-1">
<P>
<BR>
<B><I>Contents:</I></B>
</P>
</FONT><FONT FACE="Courier New,Courier" SIZE="-1">
			<BR>
<B>singlePartyOption</B>
  (zero or one occurrence; contains the sub-element(s) defined by exactly one occurrence of the entity <A HREF="ird-componentDefinitions.asp#FpML_SinglePartyOption">FpML_SinglePartyOption</A>)
  <UL>
<UL>
<BR>
</UL>
<LI>
<P>If optional early termination is not available to both parties then this component specifies the buyer and seller of the option.</P>
</LI>
</UL>
			<BR>
<B>inherited element(s)</B> (this entity inherits the element(s) defined by
  exactly one occurrence of the entity <A HREF="#FpML_ExerciseSelection">FpML_ExerciseSelection</A>)
  <UL>
<UL>
<BR>
</UL>
<LI>
<P>Entity to defined the types of exercise. The choice is european, bermudan or american exercise.</P>
</LI>
</UL>
			<BR>
<B>exerciseNotice</B>
  (zero or more occurrences; contains the sub-element(s) defined by exactly one occurrence of the entity <A HREF="shared-componentDefinitions.asp#FpML_ExerciseNotice">FpML_ExerciseNotice</A>)
  <UL>
<UL>
<BR>
</UL>
<LI>
<P>Definition of the party to whom notice of exercise should be given.</P>
</LI>
</UL>
			<BR>
<B>followUpConfirmation</B>
  (exactly one occurrence; of type <i>boolean</i>)
  <UL>
<UL>
<BR>
</UL>
<LI>
<P>A flag to indicate whether follow-up confirmation of exercise (written or electronic) is required following telephonic notice by the buyer to the seller or seller's agent.</P>
</LI>
</UL>
			<BR>
<B>calculationAgent</B>
  (exactly one occurrence; contains the sub-element(s) defined by exactly one occurrence of the entity <A HREF="shared-componentDefinitions.asp#FpML_CalculationAgent">FpML_CalculationAgent</A>)
  <UL>
<UL>
<BR>
</UL>
<LI>
<P>The ISDA Calculation Agent responsible for performing duties associated with an optional early termination.</P>
</LI>
</UL>
			<BR>
<B>cashSettlement</B>
  (exactly one occurrence; contains the sub-element(s) defined by exactly one occurrence of the entity <A HREF="ird-componentDefinitions.asp#FpML_CashSettlement">FpML_CashSettlement</A>)
  <UL>
<UL>
<BR>
</UL>
<LI>
<P>If specified, this means that cash settlement is applicable to the transaction and defines the parameters associated with the cash settlement procedure.  If not specified, then physical settlement is applicable.</P>
</LI>
</UL>
			<BR>
<B>optionalEarlyTerminationAdjustedDates</B>
  (zero or one occurrence; contains the sub-element(s) defined by exactly one occurrence of the entity <A HREF="ird-componentDefinitions.asp#FpML_OptionalEarlyTerminationAdjustedDates">FpML_OptionalEarlyTerminationAdjustedDates</A>)
  <UL>
<UL>
<BR>
</UL>
<LI>
<P>An early termination provision to terminate the trade at fair value where one or both parties have the right to decide on termination.</P>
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
<A href="dataDictionary.asp#optionalEarlyTermination">optionalEarlyTermination</A>
</P>
</FONT><FONT FACE="Arial,Times Roman" SIZE="-1">
<P>
<BR>
<B><I>DTD Fragment:</I></B>
</P>
</FONT><FONT FACE="Courier New,Courier" SIZE="-1">
<P>
<BR>&lt;!ENTITY % FpML_OptionalEarlyTermination "singlePartyOption? , (%FpML_ExerciseSelection;) , exerciseNotice* , followUpConfirmation , calculationAgent , cashSettlement , optionalEarlyTerminationAdjustedDates?"&gt;</P>
<BR>
</FONT>
<HR ALIGN="CENTER">
<H3>
<A NAME="FpML_OptionalEarlyTerminationAdjustedDates"></A><FONT FACE="Courier New,Courier">FpML_OptionalEarlyTerminationAdjustedDates</FONT>
</H3>
<FONT FACE="Arial,Times Roman" SIZE="-1">
<BR>
<B><I>Description:</I></B>
<BR>
<BR>
<P>An entity to define the adjusted dates associated with an optional early termination provision.</P>
</FONT><FONT FACE="Arial,Times Roman" SIZE="-1">
<P>
<BR>
<B><I>Figure:</I></B>
</P>
<P>
<BR>
<IMG SRC="images\FpML_OptionalEarlyTerminationAdjustedDates.gif"></P>
</FONT><FONT FACE="Arial,Times Roman" SIZE="-1">
<P>
<BR>
<B><I>Contents:</I></B>
</P>
</FONT><FONT FACE="Courier New,Courier" SIZE="-1">
			<BR>
<B>earlyTerminationEvent</B>
  (one or more occurrences; contains the sub-element(s) defined by exactly one occurrence of the entity <A HREF="ird-componentDefinitions.asp#FpML_EarlyTerminationEvent">FpML_EarlyTerminationEvent</A>)
  <UL>
<UL>
<BR>
</UL>
<LI>
<P>The adjusted dates associated with an individual early termination date.</P>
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
<A href="dataDictionary.asp#optionalEarlyTerminationAdjustedDates">optionalEarlyTerminationAdjustedDates</A>
</P>
</FONT><FONT FACE="Arial,Times Roman" SIZE="-1">
<P>
<BR>
<B><I>DTD Fragment:</I></B>
</P>
</FONT><FONT FACE="Courier New,Courier" SIZE="-1">
<P>
<BR>&lt;!ENTITY % FpML_OptionalEarlyTerminationAdjustedDates "earlyTerminationEvent+"&gt;</P>
<BR>
</FONT>
<HR ALIGN="CENTER">
<H3>
<A NAME="FpML_PaymentCalculationPeriod"></A><FONT FACE="Courier New,Courier">FpML_PaymentCalculationPeriod</FONT>
</H3>
<FONT FACE="Arial,Times Roman" SIZE="-1">
<BR>
<B><I>Description:</I></B>
<BR>
<BR>
<P>An entity defining the adjusted payment date and associated calculation period parameters required to calculate the actual or projected payment amount. This entity forms part of the cashflows representation of a swap stream.</P>
</FONT><FONT FACE="Arial,Times Roman" SIZE="-1">
<P>
<BR>
<B><I>Figure:</I></B>
</P>
<P>
<BR>
<IMG SRC="images\FpML_PaymentCalculationPeriod.gif"></P>
</FONT><FONT FACE="Arial,Times Roman" SIZE="-1">
<P>
<BR>
<B><I>Contents:</I></B>
</P>
</FONT><FONT FACE="Courier New,Courier" SIZE="-1">
			<BR>
<B>adjustedPaymentDate</B>
  (exactly one occurrence; of type <i>date</i>)
  <UL>
<UL>
<BR>
</UL>
<LI>
<P>The adjusted payment date. This date should already be adjusted for any applicable business day convention.</P>
</LI>
</UL>
			<BR>Either<UL>
<BR>
<B>calculationPeriod</B>
  (one or more occurrences; contains the sub-element(s) defined by exactly one occurrence of the entity <A HREF="ird-componentDefinitions.asp#FpML_CalculationPeriod">FpML_CalculationPeriod</A>)
  <UL>
<UL>
<BR>
</UL>
<LI>
<P>The parameters used in the calculation of a fixed or floating rate calculation period amount. A list of calculation period elements may be ordered in the document by ascending adjusted start date.  An FpML document which contains an unordered list of calculation periods is still regarded as a conformant document.</P>
</LI>
</UL>
</UL>
<BR>Or<UL>
<BR>
<B>fixedPaymentAmount</B>
  (exactly one occurrence; of type <i>decimal</i>)
  <UL>
<UL>
<BR>
</UL>
<LI>
<P>A known fixed payment amount.</P>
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
<A href="dataDictionary.asp#paymentCalculationPeriod">paymentCalculationPeriod</A>
</P>
</FONT><FONT FACE="Arial,Times Roman" SIZE="-1">
<P>
<BR>
<B><I>DTD Fragment:</I></B>
</P>
</FONT><FONT FACE="Courier New,Courier" SIZE="-1">
<P>
<BR>&lt;!ENTITY % FpML_PaymentCalculationPeriod "adjustedPaymentDate , (calculationPeriod+ | fixedPaymentAmount)"&gt;</P>
<BR>
</FONT>
<HR ALIGN="CENTER">
<H3>
<A NAME="FpML_PaymentDates"></A><FONT FACE="Courier New,Courier">FpML_PaymentDates</FONT>
</H3>
<FONT FACE="Arial,Times Roman" SIZE="-1">
<BR>
<B><I>Description:</I></B>
<BR>
<BR>
<P>An entity for defining the parameters used to generate the payment dates schedule, including the specification of early or delayed payments. Payment dates are determined relative to the calculation periods dates or the reset dates.</P>
</FONT><FONT FACE="Arial,Times Roman" SIZE="-1">
<P>
<BR>
<B><I>Figure:</I></B>
</P>
<P>
<BR>
<IMG SRC="images\FpML_PaymentDates.gif"></P>
</FONT><FONT FACE="Arial,Times Roman" SIZE="-1">
<P>
<BR>
<B><I>Contents:</I></B>
</P>
</FONT><FONT FACE="Courier New,Courier" SIZE="-1">
			<BR>Either<UL>
<BR>
<B>calculationPeriodDatesReference</B>
  (exactly one occurrence; an <i>empty</i> element containing an <i>href</i> attribute)
  <UL>
<UL>
<BR>
</UL>
<LI>
<P>A pointer style reference to the associated calculation period dates component defined elsewhere in the document.</P>
</LI>
</UL>
</UL>
<BR>Or<UL>
<BR>
<B>resetDatesReference</B>
  (exactly one occurrence; an <i>empty</i> element containing an <i>href</i> attribute)
  <UL>
<UL>
<BR>
</UL>
<LI>
<P>A pointer style reference to the associated reset dates component defined elsewhere in the document.</P>
</LI>
</UL>
</UL>
			<BR>
<B>paymentFrequency</B>
  (exactly one occurrence; contains the sub-element(s) defined by exactly one occurrence of the entity <A HREF="shared-componentDefinitions.asp#FpML_Interval">FpML_Interval</A>)
  <UL>
<UL>
<BR>
</UL>
<LI>
<P>The frequency at which regular payment dates occur. If the payment frequency is equal to the frequency defined in the calculation period dates component then one calculation period contributes to each payment amount. If the payment frequency is less frequent than the frequency defined in the calculation period dates component then more than one calculation period will contribute to each payment amount. A payment frequency more frequent than the calculation period frequency or one that is not a multiple of the calculation period frequency is invalid.</P>
</LI>
</UL>
			<BR>
<B>firstPaymentDate</B>
  (zero or one occurrence; of type <i>date</i>)
  <UL>
<UL>
<BR>
</UL>
<LI>
<P>The first unadjusted payment date. This day may be subject to adjustment in accordance with any business day convention specified in paymentDatesAdjustments. This element must only be included if there is an initial stub. This date will normally correspond to an unadjusted calculation period start or end date. This is true even if early or delayed payment is specified to be applicable since the actual first payment date will be the specified number of days before or after the applicable adjusted calculation period start or end date with the resulting payment date then being adjusted in accordance with any business day convention specified in paymentDatesAdjustments.</P>
</LI>
</UL>
			<BR>
<B>lastRegularPaymentDate</B>
  (zero or one occurrence; of type <i>date</i>)
  <UL>
<UL>
<BR>
</UL>
<LI>
<P>The last regular unadjusted payment date. This day may be subject to adjustment in accordance with any business day convention specified in paymentDatesAdjustments. This element must only be included if there is a final stub. All calculation periods after this date contribute to the final payment. The final payment is made relative to the final set of calculation periods or the final reset date as the case may be. This date will normally correspond to an unadjusted calculation period start or end date. This is true even if early or delayed payment is specified to be applicable since the actual last regular payment date will be the specified number of days before or after the applicable adjusted calculation period start or end date with the resulting payment date then being adjusted in accordance with any business day convention specified in paymentDatesAdjustments.</P>
</LI>
</UL>
			<BR>
<B>payRelativeTo</B>
  (exactly one occurrence; of type <i>string</i>, an enumerated domain value defined by <i<i><A href="schemeDefinitions.asp#payRelativeToScheme">payRelativeToScheme</A></i>)
   <UL>
<UL>
<BR>
</UL>
<LI>
<P>Specifies whether the payments occur relative to each adjusted calculation period start date, adjusted calculation period end date or each reset date. The reset date is applicable in the case of certain euro (former French Franc) floating rate indices. Calculation period start date means relative to the start of the first calculation period contributing to a given payment. Similarly, calculation period end date means the end of the last calculation period contributing to a given payment.</P>
</LI>
</UL>
			<BR>
<B>paymentDaysOffset</B>
  (zero or one occurrence; contains the sub-element(s) defined by exactly one occurrence of the entity <A HREF="shared-componentDefinitions.asp#FpML_Offset">FpML_Offset</A>)
  <UL>
<UL>
<BR>
</UL>
<LI>
<P>If early payment or delayed payment is required, specifies the number of days offset that the payment occurs relative to what would otherwise be the unadjusted payment date.  The offset can be specified in terms of either calendar or business days.  Even in the case of a calendar days offset, the resulting payment date, adjusted for the specified calendar days offset, will still be adjusted in accordance with the specified payment dates adjustments.  This element should only be included if early or delayed payment is applicable, i.e. if the periodMultiplier element value is not equal to zero.  An early payment would be indicated by a negative periodMultiplier element value and a delayed payment (or payment lag) would be indicated by a positive periodMultiplier element value.</P>
</LI>
</UL>
			<BR>
<B>paymentDatesAdjustments</B>
  (exactly one occurrence; contains the sub-element(s) defined by exactly one occurrence of the entity <A HREF="shared-componentDefinitions.asp#FpML_BusinessDayAdjustments">FpML_BusinessDayAdjustments</A>)
  <UL>
<UL>
<BR>
</UL>
<LI>
<P>The business day convention to apply to each payment date if it would otherwise fall on a day that is not a business day in the specified financial business centers.</P>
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
<A href="dataDictionary.asp#paymentDates">paymentDates</A>
</P>
</FONT><FONT FACE="Arial,Times Roman" SIZE="-1">
<P>
<BR>
<B><I>DTD Fragment:</I></B>
</P>
</FONT><FONT FACE="Courier New,Courier" SIZE="-1">
<P>
<BR>&lt;!ENTITY % FpML_PaymentDates "((calculationPeriodDatesReference | resetDatesReference) , paymentFrequency , firstPaymentDate? , lastRegularPaymentDate? , payRelativeTo , paymentDaysOffset? , paymentDatesAdjustments)"&gt;</P>
<BR>
</FONT>
<HR ALIGN="CENTER">
<H3>
<A NAME="FpML_PrincipalExchange"></A><FONT FACE="Courier New,Courier">FpML_PrincipalExchange</FONT>
</H3>
<FONT FACE="Arial,Times Roman" SIZE="-1">
<BR>
<B><I>Description:</I></B>
<BR>
<BR>
<P>An entity for defining a principal exchange amount and adjusted exchange date. This entity forms part of the cashflows representation of a swap stream.</P>
</FONT><FONT FACE="Arial,Times Roman" SIZE="-1">
<P>
<BR>
<B><I>Figure:</I></B>
</P>
<P>
<BR>
<IMG SRC="images\FpML_PrincipalExchange.gif"></P>
</FONT><FONT FACE="Arial,Times Roman" SIZE="-1">
<P>
<BR>
<B><I>Contents:</I></B>
</P>
</FONT><FONT FACE="Courier New,Courier" SIZE="-1">
			<BR>
<B>adjustedPrincipalExchangeDate</B>
  (exactly one occurrence; of type <i>date</i>)
  <UL>
<UL>
<BR>
</UL>
<LI>
<P>The principal exchange date. This date should already be adjusted for any applicable business day convention.</P>
</LI>
</UL>
			<BR>
<B>principalExchangeAmount</B>
  (zero or one occurrence; of type <i>decimal</i>)
  <UL>
<UL>
<BR>
</UL>
<LI>
<P>The principal exchange amount. This amount should be positive if the stream payer is paying the exchange amount and signed negative if they are receiving it.</P>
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
<A href="dataDictionary.asp#principalExchange">principalExchange</A>
</P>
</FONT><FONT FACE="Arial,Times Roman" SIZE="-1">
<P>
<BR>
<B><I>DTD Fragment:</I></B>
</P>
</FONT><FONT FACE="Courier New,Courier" SIZE="-1">
<P>
<BR>&lt;!ENTITY % FpML_PrincipalExchange "adjustedPrincipalExchangeDate , principalExchangeAmount?"&gt;</P>
<BR>
</FONT>
<HR ALIGN="CENTER">
<H3>
<A NAME="FpML_PrincipalExchanges"></A><FONT FACE="Courier New,Courier">FpML_PrincipalExchanges</FONT>
</H3>
<FONT FACE="Arial,Times Roman" SIZE="-1">
<BR>
<B><I>Description:</I></B>
<BR>
<BR>
<P>An entity for defining which principal exchanges occur for the stream.</P>
</FONT><FONT FACE="Arial,Times Roman" SIZE="-1">
<P>
<BR>
<B><I>Figure:</I></B>
</P>
<P>
<BR>
<IMG SRC="images\FpML_PrincipalExchanges.gif"></P>
</FONT><FONT FACE="Arial,Times Roman" SIZE="-1">
<P>
<BR>
<B><I>Contents:</I></B>
</P>
</FONT><FONT FACE="Courier New,Courier" SIZE="-1">
			<BR>
<B>initialExchange</B>
  (exactly one occurrence; of type <i>boolean</i>)
  <UL>
<UL>
<BR>
</UL>
<LI>
<P>A true/false flag to indicate whether there is an initial exchange of principal on the effective date.</P>
</LI>
</UL>
			<BR>
<B>finalExchange</B>
  (exactly one occurrence; of type <i>boolean</i>)
  <UL>
<UL>
<BR>
</UL>
<LI>
<P>A true/false flag to indicate whether there is a final exchange of principal on the termination date.</P>
</LI>
</UL>
			<BR>
<B>intermediateExchange</B>
  (exactly one occurrence; of type <i>boolean</i>)
  <UL>
<UL>
<BR>
</UL>
<LI>
<P>A true/false flag to indicate whether there are intermediate or interim exchanges of principal during the term of the swap.</P>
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
<A href="dataDictionary.asp#principalExchanges">principalExchanges</A>
</P>
</FONT><FONT FACE="Arial,Times Roman" SIZE="-1">
<P>
<BR>
<B><I>DTD Fragment:</I></B>
</P>
</FONT><FONT FACE="Courier New,Courier" SIZE="-1">
<P>
<BR>&lt;!ENTITY % FpML_PrincipalExchanges "initialExchange , finalExchange , intermediateExchange"&gt;</P>
<BR>
</FONT>
<HR ALIGN="CENTER">
<H3>
<A NAME="FpML_ResetDates"></A><FONT FACE="Courier New,Courier">FpML_ResetDates</FONT>
</H3>
<FONT FACE="Arial,Times Roman" SIZE="-1">
<BR>
<B><I>Description:</I></B>
<BR>
<BR>
<P>An entity for defining the parameters used to generate the reset dates schedule and associated fixing dates. The reset dates are determined relative to the calculation periods schedule dates.</P>
</FONT><FONT FACE="Arial,Times Roman" SIZE="-1">
<P>
<BR>
<B><I>Figure:</I></B>
</P>
<P>
<BR>
<IMG SRC="images\FpML_ResetDates.gif"></P>
</FONT><FONT FACE="Arial,Times Roman" SIZE="-1">
<P>
<BR>
<B><I>Contents:</I></B>
</P>
</FONT><FONT FACE="Courier New,Courier" SIZE="-1">
			<BR>
<B>calculationPeriodDatesReference</B>
  (exactly one occurrence; an <i>empty</i> element containing an <i>href</i> attribute)
  <UL>
<UL>
<BR>
</UL>
<LI>
<P>A pointer style reference to the associated calculation period dates component defined elsewhere in the document.</P>
</LI>
</UL>
			<BR>
<B>resetRelativeTo</B>
  (zero or one occurrence; of type <i>string</i>, an enumerated domain value defined by <i<i><A href="schemeDefinitions.asp#resetRelativeToScheme">resetRelativeToScheme</A></i>)
   <UL>
<UL>
<BR>
</UL>
<LI>
<P>Specifies whether the reset dates are determined with respect to each adjusted calculation period start date or adjusted calculation period end date. If the reset frequency is specified as daily this element must not be included.</P>
</LI>
</UL>
			<BR>
<B>fixingDates</B>
  (exactly one occurrence; contains the sub-element(s) defined by exactly one occurrence of the entity <A HREF="shared-componentDefinitions.asp#FpML_RelativeDateOffset">FpML_RelativeDateOffset</A>)
  <UL>
<UL>
<BR>
</UL>
<LI>
<P>Specifies the fixing date relative to each reset date in terms of a business days offset and an associated set of financial business centers.  Normally these offset calculation rules will be those specified in the ISDA definition for the relevant floating rate index (ISDA's Floating Rate Option). However, non-standard offset calculation rules may apply for a trade if mutually agreed by the principal parties to the transaction. The href attribute on the dateRelativeTo element should reference the id attribute on the resetDates element.</P>
</LI>
</UL>
			<BR>
<B>rateCutOffDaysOffset</B>
  (zero or one occurrence; contains the sub-element(s) defined by exactly one occurrence of the entity <A HREF="shared-componentDefinitions.asp#FpML_Offset">FpML_Offset</A>)
  <UL>
<UL>
<BR>
</UL>
<LI>
<P>Specifies the number of business days before the period end date when the rate cut-off date is assumed to apply. The financial business centers associated with determining the rate cut-off date are those specified in the reset dates adjustments. The rate cut-off number of days must be a negative integer (a value of zero would imply no rate cut off applies in which case the rateCutOffDaysOffset element should not be included). The relevant rate for each reset date in the period from, and including, a rate cut-off date to, but excluding, the next applicable period end date (or, in the case of the last calculation period, the termination date) will (solely for purposes of calculating the floating amount payable on the next applicable payment date) be deemed to be the relevant rate in effect on that rate cut-off date. For example, if rate cut-off days for a daily averaging deal is -2 business days, then the refix rate applied on (period end date - 2 days) will also be applied as the reset on (period end date - 1 day), i.e. the actual number of reset dates remains the same but from the rate cut-off date until the period end date, the same refix rate is applied. Note that in the case of several calculation periods contributing to a single payment, the rate cut-off is assumed only to apply to the final calculation period contributing to that payment. The day type associated with the offset must imply a business days offset.</P>
</LI>
</UL>
			<BR>
<B>resetFrequency</B>
  (exactly one occurrence; contains the sub-element(s) defined by exactly one occurrence of the entity <A HREF="ird-componentDefinitions.asp#FpML_ResetFrequency">FpML_ResetFrequency</A>)
  <UL>
<UL>
<BR>
</UL>
<LI>
<P>The frequency at which reset dates occur. In the case of a weekly reset frequency, also specifies the day of the week that the reset occurs. If the reset frequency is greater than the calculation period frequency then this implies that more than one reset date is established for each calculation period and some form of rate averaging is applicable.</P>
</LI>
</UL>
			<BR>
<B>resetDatesAdjustments</B>
  (exactly one occurrence; contains the sub-element(s) defined by exactly one occurrence of the entity <A HREF="shared-componentDefinitions.asp#FpML_BusinessDayAdjustments">FpML_BusinessDayAdjustments</A>)
  <UL>
<UL>
<BR>
</UL>
<LI>
<P>The business day convention to apply to each reset date if it would otherwise fall on a day that is not a business day in the specified financial business centers.</P>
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
<A href="dataDictionary.asp#resetDates">resetDates</A>
</P>
</FONT><FONT FACE="Arial,Times Roman" SIZE="-1">
<P>
<BR>
<B><I>DTD Fragment:</I></B>
</P>
</FONT><FONT FACE="Courier New,Courier" SIZE="-1">
<P>
<BR>&lt;!ENTITY % FpML_ResetDates "calculationPeriodDatesReference , resetRelativeTo? , fixingDates , rateCutOffDaysOffset? , resetFrequency , resetDatesAdjustments"&gt;</P>
<BR>
</FONT>
<HR ALIGN="CENTER">
<H3>
<A NAME="FpML_ResetFrequency"></A><FONT FACE="Courier New,Courier">FpML_ResetFrequency</FONT>
</H3>
<FONT FACE="Arial,Times Roman" SIZE="-1">
<BR>
<B><I>Description:</I></B>
<BR>
<BR>
<P>An entity for defining the reset frequency. In the case of a weekly reset, also specifies the day of the week that the reset occurs. This entity inherits from a base entity, FpML_Interval. If the reset frequency is greater than the calculation period frequency then this implies that more than one reset date is established for each calculation period and some form of rate averaging is applicable. The specific averaging method of calculation is specified in the entity FpML_FloatingRateCalculation.</P>
</FONT><FONT FACE="Arial,Times Roman" SIZE="-1">
<P>
<BR>
<B><I>Figure:</I></B>
</P>
<P>
<BR>
<IMG SRC="images\FpML_ResetFrequency.gif"></P>
</FONT><FONT FACE="Arial,Times Roman" SIZE="-1">
<P>
<BR>
<B><I>Contents:</I></B>
</P>
</FONT><FONT FACE="Courier New,Courier" SIZE="-1">
			<BR>
<B>inherited element(s)</B> (this entity inherits the element(s) defined by
  exactly one occurrence of the entity <A HREF="#FpML_Interval">FpML_Interval</A>)
  <UL>
<UL>
<BR>
</UL>
<LI>
<P>An entity for defining a time interval or offset, e.g. one day, three months. Used for specifying frequencies at which events occur, the tenor of a floating rate or an offset relative to another date.</P>
</LI>
</UL>
			<BR>
<B>weeklyRollConvention</B>
  (zero or one occurrence; of type <i>string</i>, an enumerated domain value defined by <i<i><A href="schemeDefinitions.asp#weeklyRollConventionScheme">weeklyRollConventionScheme</A></i>)
   <UL>
<UL>
<BR>
</UL>
<LI>
<P>The day of the week on which a weekly reset date occurs. This element must be included if the reset frequency is defined as weekly and not otherwise.</P>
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
<A href="dataDictionary.asp#resetFrequency">resetFrequency</A>
</P>
</FONT><FONT FACE="Arial,Times Roman" SIZE="-1">
<P>
<BR>
<B><I>DTD Fragment:</I></B>
</P>
</FONT><FONT FACE="Courier New,Courier" SIZE="-1">
<P>
<BR>&lt;!ENTITY % FpML_ResetFrequency "(%FpML_Interval; , weeklyRollConvention?)"&gt;</P>
<BR>
</FONT>
<HR ALIGN="CENTER">
<H3>
<A NAME="FpML_SettlementRateSource"></A><FONT FACE="Courier New,Courier">FpML_SettlementRateSource</FONT>
</H3>
<FONT FACE="Arial,Times Roman" SIZE="-1">
<BR>
<B><I>Description:</I></B>
<BR>
<BR>
<P>An entity to describe the method for obtaining a settlement rate.</P>
</FONT><FONT FACE="Arial,Times Roman" SIZE="-1">
<P>
<BR>
<B><I>Figure:</I></B>
</P>
<P>
<BR>
<IMG SRC="images\FpML_SettlementRateSource.gif"></P>
</FONT><FONT FACE="Arial,Times Roman" SIZE="-1">
<P>
<BR>
<B><I>Contents:</I></B>
</P>
</FONT><FONT FACE="Courier New,Courier" SIZE="-1">
			<BR>Either<UL>
<BR>
<B>informationSource</B>
  (exactly one occurrence; contains the sub-element(s) defined by exactly one occurrence of the entity <A HREF="shared-componentDefinitions.asp#FpML_InformationSource">FpML_InformationSource</A>)
  <UL>
<UL>
<BR>
</UL>
<LI>
<P>The information source where a published or displayed market rate will be obtained, e.g. Telerate Page 3750.</P>
</LI>
</UL>
</UL>
<BR>Or<UL>
<BR>
<B>cashSettlementReferenceBanks</B>
  (exactly one occurrence; contains the sub-element(s) defined by exactly one occurrence of the entity <A HREF="ird-componentDefinitions.asp#FpML_CashSettlementReferenceBanks">FpML_CashSettlementReferenceBanks</A>)
  <UL>
<UL>
<BR>
</UL>
<LI>
<P>A container for a set of reference institutions. These reference institutions may be called upon to provide rate quotations as part of the method to determine the applicable cash settlement amount. If institutions are not specified, it is assumed that reference institutions will be agreed between the parties on the exercise date, or in the case of swap transaction to which mandatory early termination is applicable, the cash settlement valuation date.</P>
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
<A href="dataDictionary.asp#settlementRateSource">settlementRateSource</A>
</P>
</FONT><FONT FACE="Arial,Times Roman" SIZE="-1">
<P>
<BR>
<B><I>DTD Fragment:</I></B>
</P>
</FONT><FONT FACE="Courier New,Courier" SIZE="-1">
<P>
<BR>&lt;!ENTITY % FpML_SettlementRateSource "informationSource | cashSettlementReferenceBanks"&gt;</P>
<BR>
</FONT>
<HR ALIGN="CENTER">
<H3>
<A NAME="FpML_SinglePartyOption"></A><FONT FACE="Courier New,Courier">FpML_SinglePartyOption</FONT>
</H3>
<FONT FACE="Arial,Times Roman" SIZE="-1">
<BR>
<B><I>Description:</I></B>
<BR>
<BR>
<P>An entity to describe the buyer and seller of a n option.</P>
</FONT><FONT FACE="Arial,Times Roman" SIZE="-1">
<P>
<BR>
<B><I>Figure:</I></B>
</P>
<P>
<BR>
<IMG SRC="images\FpML_SinglePartyOption.gif"></P>
</FONT><FONT FACE="Arial,Times Roman" SIZE="-1">
<P>
<BR>
<B><I>Contents:</I></B>
</P>
</FONT><FONT FACE="Courier New,Courier" SIZE="-1">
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
		</FONT><FONT FACE="Arial,Times Roman" SIZE="-1">
<P>
<BR>
<B><I>Used by:</I></B>
</P>
</FONT><FONT FACE="Courier New,Courier" SIZE="-1">
<P>
<BR>
<A href="dataDictionary.asp#singlePartyOption">singlePartyOption</A>
</P>
</FONT><FONT FACE="Arial,Times Roman" SIZE="-1">
<P>
<BR>
<B><I>DTD Fragment:</I></B>
</P>
</FONT><FONT FACE="Courier New,Courier" SIZE="-1">
<P>
<BR>&lt;!ENTITY % FpML_SinglePartyOption "buyerPartyReference , sellerPartyReference"&gt;</P>
<BR>
</FONT>
<HR ALIGN="CENTER">
<H3>
<A NAME="FpML_Stub"></A><FONT FACE="Courier New,Courier">FpML_Stub</FONT>
</H3>
<FONT FACE="Arial,Times Roman" SIZE="-1">
<BR>
<B><I>Description:</I></B>
<BR>
<BR>
<P>An entity for defining how a stub calculation period amount is calculated. A single floating rate tenor different to that used for the regular part of the calculation periods schedule may be specified, or two floating rate tenors may be specified. If two floating rate tenors are specified then Linear Interpolation (in accordance with the 2000 ISDA Definitions, Section 8.3. Interpolation) is assumed to apply. Alternatively, an actual known stub rate or stub amount may be specified.</P>
</FONT><FONT FACE="Arial,Times Roman" SIZE="-1">
<P>
<BR>
<B><I>Figure:</I></B>
</P>
<P>
<BR>
<IMG SRC="images\FpML_Stub.gif"></P>
</FONT><FONT FACE="Arial,Times Roman" SIZE="-1">
<P>
<BR>
<B><I>Contents:</I></B>
</P>
</FONT><FONT FACE="Courier New,Courier" SIZE="-1">
			<BR>Either<UL>
<BR>
<B>floatingRate</B>
  (one or more occurrences; contains the sub-element(s) defined by exactly one occurrence of the entity <A HREF="ird-componentDefinitions.asp#FpML_FloatingRate">FpML_FloatingRate</A>)
  <UL>
<UL>
<BR>
</UL>
<LI>
<P>The rates to be applied to the initial or final stub may be the linear interpolation of two different rates. While the majority of the time, the rate indices will be the same as that specified in the stream and only the tenor itself will be different, it is possible to specify two different rates. For example, a 2 month stub period may use the linear interpolation of a 1 month and 3 month rate. The different rates would be specified in this component. Note that a maximum of two rates can be specified. If a stub period uses the same floating rate index, including tenor, as the regular calculation periods then this should not be specified again within this component, i.e. the stub calculation period amount component may not need to be specified even if there is an initial or final stub period. If a stub period uses a different floating rate index compared to the regular calculation periods then this should be specified within this component. If specified here, they are likely to have id attributes, allowing them to be referenced from within the cashflows component.</P>
</LI>
</UL>
</UL>
<BR>Or<UL>
<BR>
<B>stubRate</B>
  (exactly one occurrence; of type <i>decimal</i>)
  <UL>
<UL>
<BR>
</UL>
<LI>
<P>An actual rate to apply for the initial or final stub period may have been agreed between the principal parties (in a similar way to how an initial rate may have been agreed for the first regular period). If an actual stub rate has been agreed then it would be included in this component. It will be a per annum rate, expressed as a decimal. A stub rate of 5% would be represented as 0.05.</P>
</LI>
</UL>
</UL>
<BR>Or<UL>
<BR>
<B>stubAmount</B>
  (exactly one occurrence; contains the sub-element(s) defined by exactly one occurrence of the entity <A HREF="shared-componentDefinitions.asp#FpML_Money">FpML_Money</A>)
  <UL>
<UL>
<BR>
</UL>
<LI>
<P>An actual amount to apply for the initial or final stub period may have been agreed between the two parties. If an actual stub amount has been agreed then it would be included in this component.</P>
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
<A href="dataDictionary.asp#finalStub">finalStub</A>
<BR>
<A href="dataDictionary.asp#initialStub">initialStub</A>
</P>
</FONT><FONT FACE="Arial,Times Roman" SIZE="-1">
<P>
<BR>
<B><I>DTD Fragment:</I></B>
</P>
</FONT><FONT FACE="Courier New,Courier" SIZE="-1">
<P>
<BR>&lt;!ENTITY % FpML_Stub "(floatingRate+ | stubRate | stubAmount)"&gt;</P>
<BR>
</FONT>
<HR ALIGN="CENTER">
<H3>
<A NAME="FpML_StubCalculationPeriodAmount"></A><FONT FACE="Courier New,Courier">FpML_StubCalculationPeriodAmount</FONT>
</H3>
<FONT FACE="Arial,Times Roman" SIZE="-1">
<BR>
<B><I>Description:</I></B>
<BR>
<BR>
<P>An entity for defining how the initial or final stub calculation period amounts is calculated. For example, the rate to be applied to the initial or final stub calculation period may be the linear interpolation of two different tenors for the floating rate index specified in the calculation period amount component, e.g. A two month stub period may use the linear interpolation of a one month and three month floating rate. The different rate tenors would be specified in this component. Note that a maximum of two rate tenors can be specified. If a stub period uses a single index tenor and this is the same as that specified in the calculation period amount component then the initial stub or final stub element, as the case may be, must not be included.</P>
</FONT><FONT FACE="Arial,Times Roman" SIZE="-1">
<P>
<BR>
<B><I>Figure:</I></B>
</P>
<P>
<BR>
<IMG SRC="images\FpML_StubCalculationPeriodAmount.gif"></P>
</FONT><FONT FACE="Arial,Times Roman" SIZE="-1">
<P>
<BR>
<B><I>Contents:</I></B>
</P>
</FONT><FONT FACE="Courier New,Courier" SIZE="-1">
			<BR>
<B>calculationPeriodDatesReference</B>
  (exactly one occurrence; an <i>empty</i> element containing an <i>href</i> attribute)
  <UL>
<UL>
<BR>
</UL>
<LI>
<P>A pointer style reference to the associated calculation period dates component defined elsewhere in the document.</P>
</LI>
</UL>
			<BR>
<B>initialStub</B>
  (zero or one occurrence; contains the sub-element(s) defined by exactly one occurrence of the entity <A HREF="ird-componentDefinitions.asp#FpML_Stub">FpML_Stub</A>)
  <UL>
<UL>
<BR>
</UL>
<LI>
<P>Specifies how the initial stub amount is calculated. A single floating rate tenor different to that used for the regular part of the calculation periods schedule may be specified, or two floating tenors may be specified. If two floating rate tenors are specified then Linear Interpolation (in accordance with the 2000 ISDA Definitions, Section 8.3. Interpolation) is assumed to apply. Alternatively, an actual known stub rate or stub amount may be specified.</P>
</LI>
</UL>
			<BR>
<B>finalStub</B>
  (zero or one occurrence; contains the sub-element(s) defined by exactly one occurrence of the entity <A HREF="ird-componentDefinitions.asp#FpML_Stub">FpML_Stub</A>)
  <UL>
<UL>
<BR>
</UL>
<LI>
<P>Specifies how the final stub amount is calculated. A single floating rate tenor different to that used for the regular part of the calculation periods schedule may be specified, or two floating tenors may be specified. If two floating rate tenors are specified then Linear Interpolation (in accordance with the 2000 ISDA Definitions, Section 8.3. Interpolation) is assumed to apply. Alternatively, an actual known stub rate or stub amount may be specified.</P>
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
<A href="dataDictionary.asp#stubCalculationPeriodAmount">stubCalculationPeriodAmount</A>
</P>
</FONT><FONT FACE="Arial,Times Roman" SIZE="-1">
<P>
<BR>
<B><I>DTD Fragment:</I></B>
</P>
</FONT><FONT FACE="Courier New,Courier" SIZE="-1">
<P>
<BR>&lt;!ENTITY % FpML_StubCalculationPeriodAmount "calculationPeriodDatesReference , initialStub? , finalStub?"&gt;</P>
<BR>
</FONT>
<HR ALIGN="CENTER">
<H3>
<A NAME="FpML_Swap"></A><FONT FACE="Courier New,Courier">FpML_Swap</FONT>
</H3>
<FONT FACE="Arial,Times Roman" SIZE="-1">
<BR>
<B><I>Description:</I></B>
<BR>
<BR>
<P>An entity for defining swap streams and additional payments between the principal parties involved in the swap.</P>
</FONT><FONT FACE="Arial,Times Roman" SIZE="-1">
<P>
<BR>
<B><I>Figure:</I></B>
</P>
<P>
<BR>
<IMG SRC="images\FpML_Swap.gif"></P>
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
<B>swapStream</B>
  (one or more occurrences; contains the sub-element(s) defined by exactly one occurrence of the entity <A HREF="ird-componentDefinitions.asp#FpML_InterestRateStream">FpML_InterestRateStream</A>)
  <UL>
<UL>
<BR>
</UL>
<LI>
<P>The swap streams.</P>
</LI>
</UL>
			<BR>
<B>earlyTerminationProvision</B>
  (zero or one occurrence; contains the sub-element(s) defined by exactly one occurrence of the entity <A HREF="ird-componentDefinitions.asp#FpML_EarlyTerminationProvision">FpML_EarlyTerminationProvision</A>)
  <UL>
<UL>
<BR>
</UL>
<LI>
<P>Parameters specifying provisions relating to the optional and mandatory early termination of a swap transaction.</P>
</LI>
</UL>
			<BR>
<B>cancelableProvision</B>
  (zero or one occurrence; contains the sub-element(s) defined by exactly one occurrence of the entity <A HREF="ird-componentDefinitions.asp#FpML_CancelableProvision">FpML_CancelableProvision</A>)
  <UL>
<UL>
<BR>
</UL>
<LI>
<P>A provision that allows the specification of an embedded option within a swap giving the buyer of the option the right to terminate the swap, in whole or in part, on the early termination date.</P>
</LI>
</UL>
			<BR>
<B>extendibleProvision</B>
  (zero or one occurrence; contains the sub-element(s) defined by exactly one occurrence of the entity <A HREF="ird-componentDefinitions.asp#FpML_ExtendibleProvision">FpML_ExtendibleProvision</A>)
  <UL>
<UL>
<BR>
</UL>
<LI>
<P>A provision that allows the specification of an embedded option within a swap giving the buyer of the option the right to extend the swap, in whole or in part, to the extended termination date.</P>
</LI>
</UL>
			<BR>
<B>additionalPayment</B>
  (zero or more occurrences; contains the sub-element(s) defined by exactly one occurrence of the entity <A HREF="shared-componentDefinitions.asp#FpML_Fee">FpML_Fee</A>)
  <UL>
<UL>
<BR>
</UL>
<LI>
<P>Additional payments between the principal parties.</P>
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
<A href="dataDictionary.asp#swap">swap</A>
</P>
</FONT><FONT FACE="Arial,Times Roman" SIZE="-1">
<P>
<BR>
<B><I>DTD Fragment:</I></B>
</P>
</FONT><FONT FACE="Courier New,Courier" SIZE="-1">
<P>
<BR>&lt;!ENTITY % FpML_Swap "%FpML_Product; , swapStream+ , earlyTerminationProvision? , cancelableProvision? , extendibleProvision? , additionalPayment*"&gt;</P>
<BR>
</FONT>
<HR ALIGN="CENTER">
<H3>
<A NAME="FpML_Swaption"></A><FONT FACE="Courier New,Courier">FpML_Swaption</FONT>
</H3>
<FONT FACE="Arial,Times Roman" SIZE="-1">
<BR>
<B><I>Description:</I></B>
<BR>
<BR>
<P>An entity to define a option on a swap.</P>
</FONT><FONT FACE="Arial,Times Roman" SIZE="-1">
<P>
<BR>
<B><I>Figure:</I></B>
</P>
<P>
<BR>
<IMG SRC="images\FpML_Swaption.gif"></P>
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
<B>premium</B>
  (zero or more occurrences; contains the sub-element(s) defined by exactly one occurrence of the entity <A HREF="shared-componentDefinitions.asp#FpML_Payment">FpML_Payment</A>)
  <UL>
<UL>
<BR>
</UL>
<LI>
<P>The option premium amount payable by buyer to seller on the specified payment date.</P>
</LI>
</UL>
			<BR>
<B>inherited element(s)</B> (this entity inherits the element(s) defined by
  exactly one occurrence of the entity <A HREF="#FpML_ExerciseSelection">FpML_ExerciseSelection</A>)
  <UL>
<UL>
<BR>
</UL>
<LI>
<P>Entity to defined the types of exercise. The choice is european, bermudan or american exercise.</P>
</LI>
</UL>
			<BR>
<B>exerciseProcedure</B>
  (exactly one occurrence; contains the sub-element(s) defined by exactly one occurrence of the entity <A HREF="shared-componentDefinitions.asp#FpML_ExerciseProcedure">FpML_ExerciseProcedure</A>)
  <UL>
<UL>
<BR>
</UL>
<LI>
<P>A set of parameters defining procedures associated with the exercise.</P>
</LI>
</UL>
			<BR>
<B>calculationAgentPartyReference</B>
  (one or more occurrences; an <i>empty</i> element containing an <i>href</i> attribute)
  <UL>
<UL>
<BR>
</UL>
<LI>
<P>A pointer style reference to a party identifier defined elsewhere in the document. The party referenced is the ISDA Calculation Agent for the trade.  If more than one party is referenced then the parties are assumed to be co-calculation agents, i.e. they have joint responsibility.</P>
</LI>
</UL>
			<BR>
<B>cashSettlement</B>
  (zero or one occurrence; contains the sub-element(s) defined by exactly one occurrence of the entity <A HREF="ird-componentDefinitions.asp#FpML_CashSettlement">FpML_CashSettlement</A>)
  <UL>
<UL>
<BR>
</UL>
<LI>
<P>If specified, this means that cash settlement is applicable to the transaction and defines the parameters associated with the cash settlement procedure.  If not specified, then physical settlement is applicable.</P>
</LI>
</UL>
			<BR>
<B>swaptionStraddle</B>
  (exactly one occurrence; of type <i>boolean</i>)
  <UL>
<UL>
<BR>
</UL>
<LI>
<P>Whether the option is a swaption or a swaption straddle</P>
</LI>
</UL>
			<BR>
<B>swaptionAdjustedDates</B>
  (zero or one occurrence; contains the sub-element(s) defined by exactly one occurrence of the entity <A HREF="ird-componentDefinitions.asp#FpML_SwaptionAdjustedDates">FpML_SwaptionAdjustedDates</A>)
  <UL>
<UL>
<BR>
</UL>
<LI>
<P>The adjusted dates associated with swaption exercise. These dates have been adjusted for any applicable business day convention.</P>
</LI>
</UL>
			<BR>
<B>swap</B>
  (exactly one occurrence; contains the sub-element(s) defined by exactly one occurrence of the entity <A HREF="ird-componentDefinitions.asp#FpML_Swap">FpML_Swap</A>)
  <UL>
<UL>
<BR>
</UL>
<LI>
<P>A swap product definition.</P>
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
<A href="dataDictionary.asp#swaption">swaption</A>
</P>
</FONT><FONT FACE="Arial,Times Roman" SIZE="-1">
<P>
<BR>
<B><I>DTD Fragment:</I></B>
</P>
</FONT><FONT FACE="Courier New,Courier" SIZE="-1">
<P>
<BR>&lt;!ENTITY % FpML_Swaption "%FpML_Product; , buyerPartyReference , sellerPartyReference , premium* , (%FpML_ExerciseSelection;) , exerciseProcedure , calculationAgentPartyReference+ , cashSettlement? , swaptionStraddle , swaptionAdjustedDates? , swap"&gt;</P>
<BR>
</FONT>
<HR ALIGN="CENTER">
<H3>
<A NAME="FpML_SwaptionAdjustedDates"></A><FONT FACE="Courier New,Courier">FpML_SwaptionAdjustedDates</FONT>
</H3>
<FONT FACE="Arial,Times Roman" SIZE="-1">
<BR>
<B><I>Description:</I></B>
<BR>
<BR>
<P>An entity to describe the adjusted dates associated with swaption exercise and settlement. </P>
</FONT><FONT FACE="Arial,Times Roman" SIZE="-1">
<P>
<BR>
<B><I>Figure:</I></B>
</P>
<P>
<BR>
<IMG SRC="images\FpML_SwaptionAdjustedDates.gif"></P>
</FONT><FONT FACE="Arial,Times Roman" SIZE="-1">
<P>
<BR>
<B><I>Contents:</I></B>
</P>
</FONT><FONT FACE="Courier New,Courier" SIZE="-1">
			<BR>
<B>exerciseEvent</B>
  (one or more occurrences; contains the sub-element(s) defined by exactly one occurrence of the entity <A HREF="ird-componentDefinitions.asp#FpML_ExerciseEvent">FpML_ExerciseEvent</A>)
  <UL>
<UL>
<BR>
</UL>
<LI>
<P>The adjusted dates associated with an individual swaption exercise date.</P>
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
<A href="dataDictionary.asp#swaptionAdjustedDates">swaptionAdjustedDates</A>
</P>
</FONT><FONT FACE="Arial,Times Roman" SIZE="-1">
<P>
<BR>
<B><I>DTD Fragment:</I></B>
</P>
</FONT><FONT FACE="Courier New,Courier" SIZE="-1">
<P>
<BR>&lt;!ENTITY % FpML_SwaptionAdjustedDates "exerciseEvent+"&gt;</P>
<BR>
</FONT>
<HR ALIGN="CENTER">
<H3>
<A NAME="FpML_YieldCurveMethod"></A><FONT FACE="Courier New,Courier">FpML_YieldCurveMethod</FONT>
</H3>
<FONT FACE="Arial,Times Roman" SIZE="-1">
<BR>
<B><I>Description:</I></B>
<BR>
<BR>
<P>An entity to define the parameters required for each of the ISDA defined yield curve methods for cash settlement.</P>
</FONT><FONT FACE="Arial,Times Roman" SIZE="-1">
<P>
<BR>
<B><I>Figure:</I></B>
</P>
<P>
<BR>
<IMG SRC="images\FpML_YieldCurveMethod.gif"></P>
</FONT><FONT FACE="Arial,Times Roman" SIZE="-1">
<P>
<BR>
<B><I>Contents:</I></B>
</P>
</FONT><FONT FACE="Courier New,Courier" SIZE="-1">
			<BR>
<B>settlementRateSource</B>
  (zero or one occurrence; contains the sub-element(s) defined by exactly one occurrence of the entity <A HREF="ird-componentDefinitions.asp#FpML_SettlementRateSource">FpML_SettlementRateSource</A>)
  <UL>
<UL>
<BR>
</UL>
<LI>
<P>The method for obtaining a settlement rate.  This may be from some information source (e.g. Reuters) or from a set of reference banks.</P>
</LI>
</UL>
			<BR>
<B>quotationRateType</B>
  (exactly one occurrence; of type <i>string</i>, an enumerated domain value defined by <i<i><A href="schemeDefinitions.asp#quotationRateTypeScheme">quotationRateTypeScheme</A></i>)
   <UL>
<UL>
<BR>
</UL>
<LI>
<P>Which rate quote is to be observed, either Bid, Mid, Offer or Exercising Party Pays.  The meaning of Exercising Party Pays is defined in the 2000 ISDA Definitions, Section 17.2. Certain Definitions Relating to Cash Settlement, paragraph (j)</P>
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
<A href="dataDictionary.asp#parYieldCurveAdjustedMethod">parYieldCurveAdjustedMethod</A>
<BR>
<A href="dataDictionary.asp#parYieldCurveUnadjustedMethod">parYieldCurveUnadjustedMethod</A>
<BR>
<A href="dataDictionary.asp#zeroCouponYieldAdjustedMethod">zeroCouponYieldAdjustedMethod</A>
</P>
</FONT><FONT FACE="Arial,Times Roman" SIZE="-1">
<P>
<BR>
<B><I>DTD Fragment:</I></B>
</P>
</FONT><FONT FACE="Courier New,Courier" SIZE="-1">
<P>
<BR>&lt;!ENTITY % FpML_YieldCurveMethod "settlementRateSource? , quotationRateType"&gt;</P>
<BR>
</FONT>
<HR ALIGN="CENTER">
</BODY>
</HTML>
