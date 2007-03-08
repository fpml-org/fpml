<%response.buffer=true%>
<html>
<head>
<TITLE>FpML Data Dictionary</TITLE>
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
<H1 ALIGN="LEFT">FpML Data Dictionary<br>Working Draft 30 January 2002</H1>
<H2 ALIGN="LEFT">Version:
			3.0<br>
</H2>
<H4 ALIGN="LEFT">This version:
			<i>http://www.fpml.org/spec/2002/wip-fpml-dataDictionary-3-0-2002-01-30</i>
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
			A copy of this license is available at <A href="@url">http://www.fpml.org/documents/license</A>
</P>
<br>
<br>
<br>
<br>
<H2>Element Definitions</H2>
<TABLE BORDER="1" CELLSPACING="1" CELLPADDING="7">
<TR>
<TD>Element/Description</TD><TD>Used By</TD>
</TR>
<TR>
<TD VALIGN="TOP"><FONT FACE="Courier New,Courier">
<BR>
<A name="additionalPayment"></A><B>additionalPayment</B></FONT><FONT FACE="Times"> ; entity type: <A HREF="shared-componentDefinitions.asp#FpML_Fee">FpML_Fee</A></FONT><FONT FACE="Times">
<BR>
<BR>Additional payments between the principal parties.<BR>
<BR>
			
			
		</FONT><FONT FACE="Times"><I>
<BR>Source: wd-fpml-dtd-ird-3-0-2002-01-30.dtd<BR>
<BR>
</I></FONT></TD><TD VALIGN="TOP">
<BR>
<FONT FACE="Courier New,Courier">
			<A HREF="ird-componentDefinitions.asp#FpML_Swap">FpML_Swap</A>
<BR>
			<A HREF="ird-componentDefinitions.asp#FpML_CapFloor">FpML_CapFloor</A>
<BR>
		</FONT></TD>
</TR>
<TR>
<TD VALIGN="TOP"><FONT FACE="Courier New,Courier">
<BR>
<A name="adjustableDate"></A><B>adjustableDate</B></FONT><FONT FACE="Times"> ; entity type: <A HREF="shared-componentDefinitions.asp#FpML_AdjustableDate">FpML_AdjustableDate</A></FONT><FONT FACE="Times">
<BR>
<BR>A date that shall be subject to adjustment if it would otherwise fall on a day that is not a business day in the specified business centers, together with the convention for adjusting the date.<BR>
<BR>
			
		</FONT><FONT FACE="Times"><I>
<BR>Source: wd-fpml-dtd-shared-3-0-2002-01-30.dtd<BR>
<BR>
</I></FONT></TD><TD VALIGN="TOP">
<BR>
<FONT FACE="Courier New,Courier">
			<A HREF="shared-componentDefinitions.asp#FpML_AdjustableOrRelativeDate">FpML_AdjustableOrRelativeDate</A>
<BR>
		</FONT></TD>
</TR>
<TR>
<TD VALIGN="TOP"><FONT FACE="Courier New,Courier">
<BR>
<A name="adjustableDates"></A><B>adjustableDates</B></FONT><FONT FACE="Times"> ; entity type: <A HREF="shared-componentDefinitions.asp#FpML_AdjustableDates">FpML_AdjustableDates</A></FONT><FONT FACE="Times">
<BR>
<BR>A series of dates that shall be subject to adjustment if they would otherwise fall on a day that is not a business day in the specified business centers, together with the convention for adjusting the date.<BR>
<BR>
			
			
		</FONT><FONT FACE="Times"><I>
<BR>Source: wd-fpml-dtd-shared-3-0-2002-01-30.dtd<BR>
<BR>
</I></FONT></TD><TD VALIGN="TOP">
<BR>
<FONT FACE="Courier New,Courier">
			<A HREF="shared-componentDefinitions.asp#FpML_AdjustableOrRelativeDates">FpML_AdjustableOrRelativeDates</A>
<BR>
			<A HREF="ird-componentDefinitions.asp#FpML_CashSettlementPaymentDate">FpML_CashSettlementPaymentDate</A>
<BR>
		</FONT></TD>
</TR>
<TR>
<TD VALIGN="TOP"><FONT FACE="Courier New,Courier">
<BR>
<A name="adjustedCashSettlementPaymentDate"></A><B>adjustedCashSettlementPaymentDate</B></FONT><FONT FACE="Times"> ; built-in datatype: <FONT FACE="Courier New,Courier">date</FONT></FONT><FONT FACE="Times">
<BR>
<BR>The date on which the cash settlement amount is paid. This date should already be adjusted for any applicable business day convention.<BR>
<BR>
			
			
			
		</FONT><FONT FACE="Times"><I>
<BR>Source: wd-fpml-dtd-ird-3-0-2002-01-30.dtd<BR>
<BR>
</I></FONT></TD><TD VALIGN="TOP">
<BR>
<FONT FACE="Courier New,Courier">
			<A HREF="ird-componentDefinitions.asp#FpML_EarlyTerminationEvent">FpML_EarlyTerminationEvent</A>
<BR>
			<A HREF="ird-componentDefinitions.asp#FpML_ExerciseEvent">FpML_ExerciseEvent</A>
<BR>
			<A HREF="ird-componentDefinitions.asp#FpML_MandatoryEarlyTerminationAdjustedDates">FpML_MandatoryEarlyTerminationAdjustedDates</A>
<BR>
		</FONT></TD>
</TR>
<TR>
<TD VALIGN="TOP"><FONT FACE="Courier New,Courier">
<BR>
<A name="adjustedCashSettlementValuationDate"></A><B>adjustedCashSettlementValuationDate</B></FONT><FONT FACE="Times"> ; built-in datatype: <FONT FACE="Courier New,Courier">date</FONT></FONT><FONT FACE="Times">
<BR>
<BR>The date by which the cash settlement amount must be agreed. This date should already be adjusted for any applicable business day convention.<BR>
<BR>
			
			
			
		</FONT><FONT FACE="Times"><I>
<BR>Source: wd-fpml-dtd-ird-3-0-2002-01-30.dtd<BR>
<BR>
</I></FONT></TD><TD VALIGN="TOP">
<BR>
<FONT FACE="Courier New,Courier">
			<A HREF="ird-componentDefinitions.asp#FpML_EarlyTerminationEvent">FpML_EarlyTerminationEvent</A>
<BR>
			<A HREF="ird-componentDefinitions.asp#FpML_ExerciseEvent">FpML_ExerciseEvent</A>
<BR>
			<A HREF="ird-componentDefinitions.asp#FpML_MandatoryEarlyTerminationAdjustedDates">FpML_MandatoryEarlyTerminationAdjustedDates</A>
<BR>
		</FONT></TD>
</TR>
<TR>
<TD VALIGN="TOP"><FONT FACE="Courier New,Courier">
<BR>
<A name="adjustedEarlyTerminationDate"></A><B>adjustedEarlyTerminationDate</B></FONT><FONT FACE="Times"> ; built-in datatype: <FONT FACE="Courier New,Courier">date</FONT></FONT><FONT FACE="Times">
<BR>
<BR>The early termination date that is applicable if an early termination provision is exercised. This date should already be adjusted for any applicable business day convention.<BR>
<BR>
			
			
			
		</FONT><FONT FACE="Times"><I>
<BR>Source: wd-fpml-dtd-ird-3-0-2002-01-30.dtd<BR>
<BR>
</I></FONT></TD><TD VALIGN="TOP">
<BR>
<FONT FACE="Courier New,Courier">
			<A HREF="ird-componentDefinitions.asp#FpML_CancellationEvent">FpML_CancellationEvent</A>
<BR>
			<A HREF="ird-componentDefinitions.asp#FpML_EarlyTerminationEvent">FpML_EarlyTerminationEvent</A>
<BR>
			<A HREF="ird-componentDefinitions.asp#FpML_MandatoryEarlyTerminationAdjustedDates">FpML_MandatoryEarlyTerminationAdjustedDates</A>
<BR>
		</FONT></TD>
</TR>
<TR>
<TD VALIGN="TOP"><FONT FACE="Courier New,Courier">
<BR>
<A name="adjustedEffectiveDate"></A><B>adjustedEffectiveDate</B></FONT><FONT FACE="Times"> ; built-in datatype: <FONT FACE="Courier New,Courier">date</FONT></FONT><FONT FACE="Times">
<BR>
<BR>The start date of the calculation period. This date should already be adjusted for any applicable business day convention. This is also the date when the observed rate is applied, the reset date.<BR>
<BR>
			
		</FONT><FONT FACE="Times"><I>
<BR>Source: wd-fpml-dtd-ird-3-0-2002-01-30.dtd<BR>
<BR>
</I></FONT></TD><TD VALIGN="TOP">
<BR>
<FONT FACE="Courier New,Courier">
			<A HREF="ird-componentDefinitions.asp#FpML_Fra">FpML_Fra</A>
<BR>
		</FONT></TD>
</TR>
<TR>
<TD VALIGN="TOP"><FONT FACE="Courier New,Courier">
<BR>
<A name="adjustedEndDate"></A><B>adjustedEndDate</B></FONT><FONT FACE="Times"> ; built-in datatype: <FONT FACE="Courier New,Courier">date</FONT></FONT><FONT FACE="Times">
<BR>
<BR>The calculation period end date, adjusted according to any relevant business day convention.<BR>
<BR>
			
		</FONT><FONT FACE="Times"><I>
<BR>Source: wd-fpml-dtd-ird-3-0-2002-01-30.dtd<BR>
<BR>
</I></FONT></TD><TD VALIGN="TOP">
<BR>
<FONT FACE="Courier New,Courier">
			<A HREF="ird-componentDefinitions.asp#FpML_CalculationPeriod">FpML_CalculationPeriod</A>
<BR>
		</FONT></TD>
</TR>
<TR>
<TD VALIGN="TOP"><FONT FACE="Courier New,Courier">
<BR>
<A name="adjustedExerciseDate"></A><B>adjustedExerciseDate</B></FONT><FONT FACE="Times"> ; built-in datatype: <FONT FACE="Courier New,Courier">date</FONT></FONT><FONT FACE="Times">
<BR>
<BR>The date on which option exercise takes place. This date should already be adjusted for any applicable business day convention.<BR>
<BR>
			
			
			
			
		</FONT><FONT FACE="Times"><I>
<BR>Source: wd-fpml-dtd-ird-3-0-2002-01-30.dtd<BR>
<BR>
</I></FONT></TD><TD VALIGN="TOP">
<BR>
<FONT FACE="Courier New,Courier">
			<A HREF="ird-componentDefinitions.asp#FpML_CancellationEvent">FpML_CancellationEvent</A>
<BR>
			<A HREF="ird-componentDefinitions.asp#FpML_EarlyTerminationEvent">FpML_EarlyTerminationEvent</A>
<BR>
			<A HREF="ird-componentDefinitions.asp#FpML_ExerciseEvent">FpML_ExerciseEvent</A>
<BR>
			<A HREF="ird-componentDefinitions.asp#FpML_ExtensionEvent">FpML_ExtensionEvent</A>
<BR>
		</FONT></TD>
</TR>
<TR>
<TD VALIGN="TOP"><FONT FACE="Courier New,Courier">
<BR>
<A name="adjustedExerciseFeePaymentDate"></A><B>adjustedExerciseFeePaymentDate</B></FONT><FONT FACE="Times"> ; built-in datatype: <FONT FACE="Courier New,Courier">date</FONT></FONT><FONT FACE="Times">
<BR>
<BR>The date on which the exercise fee amount is paid. This date should already be adjusted for any applicable business day convention.<BR>
<BR>
			
			
		</FONT><FONT FACE="Times"><I>
<BR>Source: wd-fpml-dtd-ird-3-0-2002-01-30.dtd<BR>
<BR>
</I></FONT></TD><TD VALIGN="TOP">
<BR>
<FONT FACE="Courier New,Courier">
			<A HREF="ird-componentDefinitions.asp#FpML_EarlyTerminationEvent">FpML_EarlyTerminationEvent</A>
<BR>
			<A HREF="ird-componentDefinitions.asp#FpML_ExerciseEvent">FpML_ExerciseEvent</A>
<BR>
		</FONT></TD>
</TR>
<TR>
<TD VALIGN="TOP"><FONT FACE="Courier New,Courier">
<BR>
<A name="adjustedExtendedTerminationDate"></A><B>adjustedExtendedTerminationDate</B></FONT><FONT FACE="Times"> ; built-in datatype: <FONT FACE="Courier New,Courier">date</FONT></FONT><FONT FACE="Times">
<BR>
<BR>The termination date if an extendible provision is exercised. This date should already be adjusted for any applicable business day convention.<BR>
<BR>
			
		</FONT><FONT FACE="Times"><I>
<BR>Source: wd-fpml-dtd-ird-3-0-2002-01-30.dtd<BR>
<BR>
</I></FONT></TD><TD VALIGN="TOP">
<BR>
<FONT FACE="Courier New,Courier">
			<A HREF="ird-componentDefinitions.asp#FpML_ExtensionEvent">FpML_ExtensionEvent</A>
<BR>
		</FONT></TD>
</TR>
<TR>
<TD VALIGN="TOP"><FONT FACE="Courier New,Courier">
<BR>
<A name="adjustedFixingDate"></A><B>adjustedFixingDate</B></FONT><FONT FACE="Times"> ; built-in datatype: <FONT FACE="Courier New,Courier">date</FONT></FONT><FONT FACE="Times">
<BR>
<BR>The adjusted fixing date, i.e. the actual date the rate is observed. This date should already be adjusted for any applicable business day convention.<BR>
<BR>
			
		</FONT><FONT FACE="Times"><I>
<BR>Source: wd-fpml-dtd-shared-3-0-2002-01-30.dtd<BR>
<BR>
</I></FONT></TD><TD VALIGN="TOP">
<BR>
<FONT FACE="Courier New,Courier">
			<A HREF="shared-componentDefinitions.asp#FpML_RateObservation">FpML_RateObservation</A>
<BR>
		</FONT></TD>
</TR>
<TR>
<TD VALIGN="TOP"><FONT FACE="Courier New,Courier">
<BR>
<A name="adjustedFxSpotFixingDate"></A><B>adjustedFxSpotFixingDate</B></FONT><FONT FACE="Times"> ; built-in datatype: <FONT FACE="Courier New,Courier">date</FONT></FONT><FONT FACE="Times">
<BR>
<BR>The date on which the fx spot rate is observed. This date should already be adjusted for any applicable business day convention.<BR>
<BR>
			
		</FONT><FONT FACE="Times"><I>
<BR>Source: wd-fpml-dtd-ird-3-0-2002-01-30.dtd<BR>
<BR>
</I></FONT></TD><TD VALIGN="TOP">
<BR>
<FONT FACE="Courier New,Courier">
			<A HREF="ird-componentDefinitions.asp#FpML_FxLinkedNotionalAmount">FpML_FxLinkedNotionalAmount</A>
<BR>
		</FONT></TD>
</TR>
<TR>
<TD VALIGN="TOP"><FONT FACE="Courier New,Courier">
<BR>
<A name="adjustedPaymentDate"></A><B>adjustedPaymentDate</B></FONT><FONT FACE="Times"> ; built-in datatype: <FONT FACE="Courier New,Courier">date</FONT></FONT><FONT FACE="Times">
<BR>
<BR>The adjusted payment date. This date should already be adjusted for any applicable business day convention.<BR>
<BR>
			
			
		</FONT><FONT FACE="Times"><I>
<BR>Source: wd-fpml-dtd-shared-3-0-2002-01-30.dtd<BR>
<BR>
</I></FONT></TD><TD VALIGN="TOP">
<BR>
<FONT FACE="Courier New,Courier">
			<A HREF="shared-componentDefinitions.asp#FpML_Payment">FpML_Payment</A>
<BR>
			<A HREF="ird-componentDefinitions.asp#FpML_PaymentCalculationPeriod">FpML_PaymentCalculationPeriod</A>
<BR>
		</FONT></TD>
</TR>
<TR>
<TD VALIGN="TOP"><FONT FACE="Courier New,Courier">
<BR>
<A name="adjustedPrincipalExchangeDate"></A><B>adjustedPrincipalExchangeDate</B></FONT><FONT FACE="Times"> ; built-in datatype: <FONT FACE="Courier New,Courier">date</FONT></FONT><FONT FACE="Times">
<BR>
<BR>The principal exchange date. This date should already be adjusted for any applicable business day convention.<BR>
<BR>
			
		</FONT><FONT FACE="Times"><I>
<BR>Source: wd-fpml-dtd-ird-3-0-2002-01-30.dtd<BR>
<BR>
</I></FONT></TD><TD VALIGN="TOP">
<BR>
<FONT FACE="Courier New,Courier">
			<A HREF="ird-componentDefinitions.asp#FpML_PrincipalExchange">FpML_PrincipalExchange</A>
<BR>
		</FONT></TD>
</TR>
<TR>
<TD VALIGN="TOP"><FONT FACE="Courier New,Courier">
<BR>
<A name="adjustedRelevantSwapEffectiveDate"></A><B>adjustedRelevantSwapEffectiveDate</B></FONT><FONT FACE="Times"> ; built-in datatype: <FONT FACE="Courier New,Courier">date</FONT></FONT><FONT FACE="Times">
<BR>
<BR>The effective date of the underlying swap associated with a given exercise date. This date should already be adjusted for any applicable business day convention.<BR>
<BR>
			
		</FONT><FONT FACE="Times"><I>
<BR>Source: wd-fpml-dtd-ird-3-0-2002-01-30.dtd<BR>
<BR>
</I></FONT></TD><TD VALIGN="TOP">
<BR>
<FONT FACE="Courier New,Courier">
			<A HREF="ird-componentDefinitions.asp#FpML_ExerciseEvent">FpML_ExerciseEvent</A>
<BR>
		</FONT></TD>
</TR>
<TR>
<TD VALIGN="TOP"><FONT FACE="Courier New,Courier">
<BR>
<A name="adjustedStartDate"></A><B>adjustedStartDate</B></FONT><FONT FACE="Times"> ; built-in datatype: <FONT FACE="Courier New,Courier">date</FONT></FONT><FONT FACE="Times">
<BR>
<BR>The calculation period start date, adjusted according to any relevant business day convention.<BR>
<BR>
			
		</FONT><FONT FACE="Times"><I>
<BR>Source: wd-fpml-dtd-ird-3-0-2002-01-30.dtd<BR>
<BR>
</I></FONT></TD><TD VALIGN="TOP">
<BR>
<FONT FACE="Courier New,Courier">
			<A HREF="ird-componentDefinitions.asp#FpML_CalculationPeriod">FpML_CalculationPeriod</A>
<BR>
		</FONT></TD>
</TR>
<TR>
<TD VALIGN="TOP"><FONT FACE="Courier New,Courier">
<BR>
<A name="adjustedTerminationDate"></A><B>adjustedTerminationDate</B></FONT><FONT FACE="Times"> ; built-in datatype: <FONT FACE="Courier New,Courier">date</FONT></FONT><FONT FACE="Times">
<BR>
<BR>The end date of the calculation period. This date should already be adjusted for any applicable business day convention.<BR>
<BR>
			
		</FONT><FONT FACE="Times"><I>
<BR>Source: wd-fpml-dtd-ird-3-0-2002-01-30.dtd<BR>
<BR>
</I></FONT></TD><TD VALIGN="TOP">
<BR>
<FONT FACE="Courier New,Courier">
			<A HREF="ird-componentDefinitions.asp#FpML_Fra">FpML_Fra</A>
<BR>
		</FONT></TD>
</TR>
<TR>
<TD VALIGN="TOP"><FONT FACE="Courier New,Courier">
<BR>
<A name="americanExercise"></A><B>americanExercise</B></FONT><FONT FACE="Times"> ; entity type: <A HREF="shared-componentDefinitions.asp#FpML_AmericanExercise">FpML_AmericanExercise</A></FONT><FONT FACE="Times">
<BR>
<BR>The parameters for defining the exercise period for an American style option together with any rules governing the notional amount of the underlying which can be exercised on any given exercise date and any associated exercise fees.<BR>
<BR>
			
		</FONT><FONT FACE="Times"><I>
<BR>Source: wd-fpml-dtd-shared-3-0-2002-01-30.dtd<BR>
<BR>
</I></FONT></TD><TD VALIGN="TOP">
<BR>
<FONT FACE="Courier New,Courier">
			<A HREF="ird-componentDefinitions.asp#FpML_ExerciseSelection">FpML_ExerciseSelection</A>
<BR>
		</FONT></TD>
</TR>
<TR>
<TD VALIGN="TOP"><FONT FACE="Courier New,Courier">
<BR>
<A name="amount"></A><B>amount</B></FONT><FONT FACE="Times"> ; built-in datatype: <FONT FACE="Courier New,Courier">decimal</FONT></FONT><FONT FACE="Times">
<BR>
<BR>The monetary quantity in currency units.<BR>
<BR>
			
		</FONT><FONT FACE="Times"><I>
<BR>Source: wd-fpml-dtd-shared-3-0-2002-01-30.dtd<BR>
<BR>
</I></FONT></TD><TD VALIGN="TOP">
<BR>
<FONT FACE="Courier New,Courier">
			<A HREF="shared-componentDefinitions.asp#FpML_Money">FpML_Money</A>
<BR>
		</FONT></TD>
</TR>
<TR>
<TD VALIGN="TOP"><FONT FACE="Courier New,Courier">
<BR>
<A name="automaticExercise"></A><B>automaticExercise</B></FONT><FONT FACE="Times"> ; entity type: <A HREF="shared-componentDefinitions.asp#FpML_AutomaticExercise">FpML_AutomaticExercise</A></FONT><FONT FACE="Times">
<BR>
<BR>If automatic exercise is specified then the notional amount of the underlying swap, not previously exercised under the swaption, will be automatically exercised at the expiration time on the expiration date if at such time the buyer is in-the-money, provided that the difference between the settlement rate and the fixed rate under the relevant underlying swap is not less than the specified thresholdRate. The term In-the-money is assumed to have the meaning defined in the 2000 ISDA Definitions, Section 17.4. In-the-money.<BR>
<BR>
			
		</FONT><FONT FACE="Times"><I>
<BR>Source: wd-fpml-dtd-shared-3-0-2002-01-30.dtd<BR>
<BR>
</I></FONT></TD><TD VALIGN="TOP">
<BR>
<FONT FACE="Courier New,Courier">
			<A HREF="shared-componentDefinitions.asp#FpML_ExerciseProcedure">FpML_ExerciseProcedure</A>
<BR>
		</FONT></TD>
</TR>
<TR>
<TD VALIGN="TOP"><FONT FACE="Courier New,Courier">
<BR>
<A name="averageRateObservationDate"></A><B>averageRateObservationDate</B></FONT><FONT FACE="Times"> ; entity type: <A HREF="fx-componentDefinitions.asp#FpML_FXAverageRateObservationDate">FpML_FXAverageRateObservationDate</A></FONT><FONT FACE="Times">
<BR>
<BR>One of more specific rate observation dates.<BR>
<BR>
			
		</FONT><FONT FACE="Times"><I>
<BR>Source: wd-fpml-dtd-fx-3-0-2002-01-30.dtd<BR>
<BR>
</I></FONT></TD><TD VALIGN="TOP">
<BR>
<FONT FACE="Courier New,Courier">
			<A HREF="fx-componentDefinitions.asp#FpML_FXAverageRateOption">FpML_FXAverageRateOption</A>
<BR>
		</FONT></TD>
</TR>
<TR>
<TD VALIGN="TOP"><FONT FACE="Courier New,Courier">
<BR>
<A name="averageRateObservationSchedule"></A><B>averageRateObservationSchedule</B></FONT><FONT FACE="Times"> ; entity type: <A HREF="fx-componentDefinitions.asp#FpML_FXAverageRateObservationSchedule">FpML_FXAverageRateObservationSchedule</A></FONT><FONT FACE="Times">
<BR>
<BR>Parametric schedule of rate observations.<BR>
<BR>
			
		</FONT><FONT FACE="Times"><I>
<BR>Source: wd-fpml-dtd-fx-3-0-2002-01-30.dtd<BR>
<BR>
</I></FONT></TD><TD VALIGN="TOP">
<BR>
<FONT FACE="Courier New,Courier">
			<A HREF="fx-componentDefinitions.asp#FpML_FXAverageRateOption">FpML_FXAverageRateOption</A>
<BR>
		</FONT></TD>
</TR>
<TR>
<TD VALIGN="TOP"><FONT FACE="Courier New,Courier">
<BR>
<A name="averageRateQuoteBasis"></A><B>averageRateQuoteBasis</B></FONT><FONT FACE="Times"> ; built-in datatype: <FONT FACE="Courier New,Courier">string</FONT>
  ; coding scheme: <FONT FACE="Courier New,Courier"><i><A href="schemeDefinitions.asp#strikeQuoteBasisScheme">strikeQuoteBasisScheme</A></FONT></FONT><FONT FACE="Times">
 <BR>
<BR>The method by which the average rate that is being observed is quoted.<BR>
<BR>
			
		</FONT><FONT FACE="Times"><I>
<BR>Source: wd-fpml-dtd-fx-3-0-2002-01-30.dtd<BR>
<BR>
</I></FONT></TD><TD VALIGN="TOP">
<BR>
<FONT FACE="Courier New,Courier">
			<A HREF="fx-componentDefinitions.asp#FpML_FXAverageRateOption">FpML_FXAverageRateOption</A>
<BR>
		</FONT></TD>
</TR>
<TR>
<TD VALIGN="TOP"><FONT FACE="Courier New,Courier">
<BR>
<A name="averageRateWeightingFactor"></A><B>averageRateWeightingFactor</B></FONT><FONT FACE="Times"> ; built-in datatype: <FONT FACE="Courier New,Courier">string</FONT></FONT><FONT FACE="Times">
<BR>
<BR>An optional factor that can be used for weighting certain observation dates.  Typically, firms will weight each date with a factor of 1 if there are standard, unweighted adjustments.<BR>
<BR>
			
		</FONT><FONT FACE="Times"><I>
<BR>Source: wd-fpml-dtd-fx-3-0-2002-01-30.dtd<BR>
<BR>
</I></FONT></TD><TD VALIGN="TOP">
<BR>
<FONT FACE="Courier New,Courier">
			<A HREF="fx-componentDefinitions.asp#FpML_FXAverageRateObservationDate">FpML_FXAverageRateObservationDate</A>
<BR>
		</FONT></TD>
</TR>
<TR>
<TD VALIGN="TOP"><FONT FACE="Courier New,Courier">
<BR>
<A name="averagingMethod"></A><B>averagingMethod</B></FONT><FONT FACE="Times"> ; built-in datatype: <FONT FACE="Courier New,Courier">string</FONT>
  ; coding scheme: <FONT FACE="Courier New,Courier"><i><A href="schemeDefinitions.asp#averagingMethodScheme">averagingMethodScheme</A></FONT></FONT><FONT FACE="Times">
 <BR>
<BR>If averaging is applicable, this element specifies whether a weighted or unweighted average method of calculation is to be used. The element must only be included when averaging applies.<BR>
<BR>
			
		</FONT><FONT FACE="Times"><I>
<BR>Source: wd-fpml-dtd-ird-3-0-2002-01-30.dtd<BR>
<BR>
</I></FONT></TD><TD VALIGN="TOP">
<BR>
<FONT FACE="Courier New,Courier">
			<A HREF="ird-componentDefinitions.asp#FpML_FloatingRateCalculation">FpML_FloatingRateCalculation</A>
<BR>
		</FONT></TD>
</TR>
<TR>
<TD VALIGN="TOP"><FONT FACE="Courier New,Courier">
<BR>
<A name="baseCurrency"></A><B>baseCurrency</B></FONT><FONT FACE="Times"> ; built-in datatype: <FONT FACE="Courier New,Courier">string</FONT></FONT><FONT FACE="Times">
<BR>
<BR>The currency that is used as the basis for the side rates when calculating a cross rate.<BR>
<BR>
			
		</FONT><FONT FACE="Times"><I>
<BR>Source: wd-fpml-dtd-fx-3-0-2002-01-30.dtd<BR>
<BR>
</I></FONT></TD><TD VALIGN="TOP">
<BR>
<FONT FACE="Courier New,Courier">
			<A HREF="fx-componentDefinitions.asp#FpML_SideRates">FpML_SideRates</A>
<BR>
		</FONT></TD>
</TR>
<TR>
<TD VALIGN="TOP"><FONT FACE="Courier New,Courier">
<BR>
<A name="beneficiary"></A><B>beneficiary</B></FONT><FONT FACE="Times"> ; entity type: <A HREF="fx-componentDefinitions.asp#FpML_Routing">FpML_Routing</A></FONT><FONT FACE="Times">
<BR>
<BR>The ultimate beneficiary of the funds. The beneficiary can be identified either by an account at the beneficiaryBank (qv) or by explicit routingInformation. This element provides for the latter.<BR>
<BR>
			
			
		</FONT><FONT FACE="Times"><I>
<BR>Source: wd-fpml-dtd-fx-3-0-2002-01-30.dtd<BR>
<BR>
</I></FONT></TD><TD VALIGN="TOP">
<BR>
<FONT FACE="Courier New,Courier">
			<A HREF="fx-componentDefinitions.asp#FpML_SettlementInstruction">FpML_SettlementInstruction</A>
<BR>
			<A HREF="fx-componentDefinitions.asp#FpML_SplitSettlement">FpML_SplitSettlement</A>
<BR>
		</FONT></TD>
</TR>
<TR>
<TD VALIGN="TOP"><FONT FACE="Courier New,Courier">
<BR>
<A name="beneficiaryBank"></A><B>beneficiaryBank</B></FONT><FONT FACE="Times"> ; built-in datatype: <FONT FACE="Courier New,Courier">string</FONT></FONT><FONT FACE="Times">
<BR>
<BR>The bank that acts for the ultimate beneficiary of the funds in receiving payments.<BR>
<BR>
			
			
		</FONT><FONT FACE="Times"><I>
<BR>Source: wd-fpml-dtd-fx-3-0-2002-01-30.dtd<BR>
<BR>
</I></FONT></TD><TD VALIGN="TOP">
<BR>
<FONT FACE="Courier New,Courier">
			<A HREF="fx-componentDefinitions.asp#FpML_SettlementInstruction">FpML_SettlementInstruction</A>
<BR>
			<A HREF="fx-componentDefinitions.asp#FpML_SplitSettlement">FpML_SplitSettlement</A>
<BR>
		</FONT></TD>
</TR>
<TR>
<TD VALIGN="TOP"><FONT FACE="Courier New,Courier">
<BR>
<A name="bermudanExercise"></A><B>bermudanExercise</B></FONT><FONT FACE="Times"> ; entity type: <A HREF="shared-componentDefinitions.asp#FpML_BermudanExercise">FpML_BermudanExercise</A></FONT><FONT FACE="Times">
<BR>
<BR>The parameters for defining the exercise period for a Bermudan style option together with any rules governing the notional amount of the underlying which can be exercised on any given exercise date and any associated exercise fees.<BR>
<BR>
			
		</FONT><FONT FACE="Times"><I>
<BR>Source: wd-fpml-dtd-shared-3-0-2002-01-30.dtd<BR>
<BR>
</I></FONT></TD><TD VALIGN="TOP">
<BR>
<FONT FACE="Courier New,Courier">
			<A HREF="ird-componentDefinitions.asp#FpML_ExerciseSelection">FpML_ExerciseSelection</A>
<BR>
		</FONT></TD>
</TR>
<TR>
<TD VALIGN="TOP"><FONT FACE="Courier New,Courier">
<BR>
<A name="bermudanExerciseDates"></A><B>bermudanExerciseDates</B></FONT><FONT FACE="Times"> ; entity type: <A HREF="shared-componentDefinitions.asp#FpML_AdjustableOrRelativeDates">FpML_AdjustableOrRelativeDates</A></FONT><FONT FACE="Times">
<BR>
<BR>The dates that define the bermudan option exercise dates and the expiration date.  The last specified exercise date is assumed to be the expiration date.  The dates can either be specified as a series of explicit dates and associated adjustments or as a series of dates defined relative to another schedule of dates, for example, the calculation period start dates.  Where a relative series of dates are defined the first and last possible exercise dates can be separately specified.<BR>
<BR>
			
		</FONT><FONT FACE="Times"><I>
<BR>Source: wd-fpml-dtd-shared-3-0-2002-01-30.dtd<BR>
<BR>
</I></FONT></TD><TD VALIGN="TOP">
<BR>
<FONT FACE="Courier New,Courier">
			<A HREF="shared-componentDefinitions.asp#FpML_BermudanExercise">FpML_BermudanExercise</A>
<BR>
		</FONT></TD>
</TR>
<TR>
<TD VALIGN="TOP"><FONT FACE="Courier New,Courier">
<BR>
<A name="bulletPayment"></A><B>bulletPayment</B></FONT><FONT FACE="Times"> ; entity type: <A HREF="ird-componentDefinitions.asp#FpML_BulletPayment">FpML_BulletPayment</A></FONT><FONT FACE="Times">
<BR>
<BR>A product to represent one or more known payments.<BR>
<BR>
			
		</FONT><FONT FACE="Times"><I>
<BR>Source: wd-fpml-dtd-ird-3-0-2002-01-30.dtd<BR>
<BR>
</I></FONT></TD><TD VALIGN="TOP">
<BR>
<FONT FACE="Courier New,Courier">
			<A HREF="main-componentDefinitions.asp#FpML_ProductSelection">FpML_ProductSelection</A>
<BR>
		</FONT></TD>
</TR>
<TR>
<TD VALIGN="TOP"><FONT FACE="Courier New,Courier">
<BR>
<A name="businessCenter"></A><B>businessCenter</B></FONT><FONT FACE="Times"> ; built-in datatype: <FONT FACE="Courier New,Courier">string</FONT>
  ; coding scheme: <FONT FACE="Courier New,Courier"><i><A href="schemeDefinitions.asp#businessCenterScheme">businessCenterScheme</A></FONT></FONT><FONT FACE="Times">
 <BR>
<BR>A code identifying a financial business center location.   A list of business centers may be ordered in the document alphabetically based on business center code. An FpML document containing an unordered business center list is still regarded as a conformant document.<BR>
<BR>
			
			
			
		</FONT><FONT FACE="Times"><I>
<BR>Source: wd-fpml-dtd-shared-3-0-2002-01-30.dtd<BR>
<BR>
</I></FONT></TD><TD VALIGN="TOP">
<BR>
<FONT FACE="Courier New,Courier">
			<A HREF="shared-componentDefinitions.asp#FpML_BusinessCenters">FpML_BusinessCenters</A>
<BR>
			<A HREF="shared-componentDefinitions.asp#FpML_BusinessCenterTime">FpML_BusinessCenterTime</A>
<BR>
			<A HREF="shared-componentDefinitions.asp#FpML_ExerciseNotice">FpML_ExerciseNotice</A>
<BR>
		</FONT></TD>
</TR>
<TR>
<TD VALIGN="TOP"><FONT FACE="Courier New,Courier">
<BR>
<A name="businessCenters"></A><B>businessCenters</B></FONT><FONT FACE="Times"> ; entity type: <A HREF="shared-componentDefinitions.asp#FpML_BusinessCenters">FpML_BusinessCenters</A></FONT><FONT FACE="Times">
<BR>
<BR>A container for a set of financial business centers. This set of business centers is used to determine whether a day is a business day or not.<BR>
<BR>
			
			
			
		</FONT><FONT FACE="Times"><I>
<BR>Source: wd-fpml-dtd-shared-3-0-2002-01-30.dtd<BR>
<BR>
</I></FONT></TD><TD VALIGN="TOP">
<BR>
<FONT FACE="Courier New,Courier">
			<A HREF="shared-componentDefinitions.asp#FpML_BusinessDayAdjustments">FpML_BusinessDayAdjustments</A>
<BR>
			<A HREF="shared-componentDefinitions.asp#FpML_RelativeDateOffset">FpML_RelativeDateOffset</A>
<BR>
			<A HREF="shared-componentDefinitions.asp#FpML_BusinessDateRange">FpML_BusinessDateRange</A>
<BR>
		</FONT></TD>
</TR>
<TR>
<TD VALIGN="TOP"><FONT FACE="Courier New,Courier">
<BR>
<A name="businessCentersReference"></A><B>businessCentersReference</B></FONT><FONT FACE="Times"> ; empty element</FONT><FONT FACE="Times">
<BR>
<BR>A pointer style reference to a set of financial business centers defined elsewhere in the document.  This set of business centers is used to determine whether a particular day is a business day or not.<BR>
<BR>
			
			
			
		</FONT><FONT FACE="Times"><I>
<BR>Source: wd-fpml-dtd-shared-3-0-2002-01-30.dtd<BR>
<BR>
</I></FONT></TD><TD VALIGN="TOP">
<BR>
<FONT FACE="Courier New,Courier">
			<A HREF="shared-componentDefinitions.asp#FpML_BusinessDayAdjustments">FpML_BusinessDayAdjustments</A>
<BR>
			<A HREF="shared-componentDefinitions.asp#FpML_RelativeDateOffset">FpML_RelativeDateOffset</A>
<BR>
			<A HREF="shared-componentDefinitions.asp#FpML_BusinessDateRange">FpML_BusinessDateRange</A>
<BR>
		</FONT></TD>
</TR>
<TR>
<TD VALIGN="TOP"><FONT FACE="Courier New,Courier">
<BR>
<A name="businessDateRange"></A><B>businessDateRange</B></FONT><FONT FACE="Times"> ; entity type: <A HREF="shared-componentDefinitions.asp#FpML_BusinessDateRange">FpML_BusinessDateRange</A></FONT><FONT FACE="Times">
<BR>
<BR>A range of contiguous business days.<BR>
<BR>
			
		</FONT><FONT FACE="Times"><I>
<BR>Source: wd-fpml-dtd-shared-3-0-2002-01-30.dtd<BR>
<BR>
</I></FONT></TD><TD VALIGN="TOP">
<BR>
<FONT FACE="Courier New,Courier">
			<A HREF="ird-componentDefinitions.asp#FpML_CashSettlementPaymentDate">FpML_CashSettlementPaymentDate</A>
<BR>
		</FONT></TD>
</TR>
<TR>
<TD VALIGN="TOP"><FONT FACE="Courier New,Courier">
<BR>
<A name="businessDayConvention"></A><B>businessDayConvention</B></FONT><FONT FACE="Times"> ; built-in datatype: <FONT FACE="Courier New,Courier">string</FONT>
  ; coding scheme: <FONT FACE="Courier New,Courier"><i><A href="schemeDefinitions.asp#businessDayConventionScheme">businessDayConventionScheme</A></FONT></FONT><FONT FACE="Times">
 <BR>
<BR>The convention for adjusting a date if it would otherwise fall on a day that is not a business day.<BR>
<BR>
			
    (<FONT FACE="Courier New,Courier"><A HREF="#FpML_BusinessDayAdjustments">FpML_BusinessDayAdjustments</A></FONT> usage)
    If the business day convention value is NONE then neither the businessCentersReference or businessCenters element should be included<BR>
<BR>
			
    (<FONT FACE="Courier New,Courier"><A HREF="#FpML_RelativeDateOffset">FpML_RelativeDateOffset</A></FONT> usage)
    If the business day convention value is NONE then the businessCentersReference or businessCenters element should still be included if the dayType element contains a value of Business since the business centers defined are those used for determining good business days.<BR>
<BR>
			
		</FONT><FONT FACE="Times"><I>
<BR>Source: wd-fpml-dtd-shared-3-0-2002-01-30.dtd<BR>
<BR>
</I></FONT></TD><TD VALIGN="TOP">
<BR>
<FONT FACE="Courier New,Courier">
			<A HREF=".asp#FpML_BusinessDayAdjustments">FpML_BusinessDayAdjustments</A>
<BR>
			<A HREF=".asp#FpML_RelativeDateOffset">FpML_RelativeDateOffset</A>
<BR>
			<A HREF="shared-componentDefinitions.asp#FpML_BusinessDateRange">FpML_BusinessDateRange</A>
<BR>
		</FONT></TD>
</TR>
<TR>
<TD VALIGN="TOP"><FONT FACE="Courier New,Courier">
<BR>
<A name="buyer"></A><B>buyer</B></FONT><FONT FACE="Times"> ; built-in datatype: <FONT FACE="Courier New,Courier">string</FONT>
  ; coding scheme: <FONT FACE="Courier New,Courier"><i><A href="schemeDefinitions.asp#payerReceiverScheme">payerReceiverScheme</A></FONT></FONT><FONT FACE="Times">
 <BR>
<BR>The buyer of the option<BR>
<BR>
			
			
		</FONT><FONT FACE="Times"><I>
<BR>Source: wd-fpml-dtd-shared-3-0-2002-01-30.dtd<BR>
<BR>
</I></FONT></TD><TD VALIGN="TOP">
<BR>
<FONT FACE="Courier New,Courier">
			<A HREF="shared-componentDefinitions.asp#FpML_Strike">FpML_Strike</A>
<BR>
			<A HREF="shared-componentDefinitions.asp#FpML_StrikeSchedule">FpML_StrikeSchedule</A>
<BR>
		</FONT></TD>
</TR>
<TR>
<TD VALIGN="TOP"><FONT FACE="Courier New,Courier">
<BR>
<A name="buyerPartyReference"></A><B>buyerPartyReference</B></FONT><FONT FACE="Times"> ; empty element</FONT><FONT FACE="Times">
<BR>
<BR>A pointer style reference to a party identifier defined elsewhere in the document. The party referenced is the buyer of the instrument.<BR>
<BR>
			
			
			
			
			
			
			
			
		</FONT><FONT FACE="Times"><I>
<BR>Source: wd-fpml-dtd-shared-3-0-2002-01-30.dtd<BR>
<BR>
</I></FONT></TD><TD VALIGN="TOP">
<BR>
<FONT FACE="Courier New,Courier">
			<A HREF="fx-componentDefinitions.asp#FpML_FXOptionLeg">FpML_FXOptionLeg</A>
<BR>
			<A HREF="fx-componentDefinitions.asp#FpML_FXDigitalOption">FpML_FXDigitalOption</A>
<BR>
			<A HREF="fx-componentDefinitions.asp#FpML_FXAverageRateOption">FpML_FXAverageRateOption</A>
<BR>
			<A HREF="ird-componentDefinitions.asp#FpML_Fra">FpML_Fra</A>
<BR>
			<A HREF="ird-componentDefinitions.asp#FpML_CancelableProvision">FpML_CancelableProvision</A>
<BR>
			<A HREF="ird-componentDefinitions.asp#FpML_ExtendibleProvision">FpML_ExtendibleProvision</A>
<BR>
			<A HREF="ird-componentDefinitions.asp#FpML_SinglePartyOption">FpML_SinglePartyOption</A>
<BR>
			<A HREF="ird-componentDefinitions.asp#FpML_Swaption">FpML_Swaption</A>
<BR>
		</FONT></TD>
</TR>
<TR>
<TD VALIGN="TOP"><FONT FACE="Courier New,Courier">
<BR>
<A name="calculatedRate"></A><B>calculatedRate</B></FONT><FONT FACE="Times"> ; built-in datatype: <FONT FACE="Courier New,Courier">decimal</FONT></FONT><FONT FACE="Times">
<BR>
<BR>The final calculated rate for a calculation period after any required averaging of rates. A calculated rate of 5% would be represented as 0.05.<BR>
<BR>
			
		</FONT><FONT FACE="Times"><I>
<BR>Source: wd-fpml-dtd-ird-3-0-2002-01-30.dtd<BR>
<BR>
</I></FONT></TD><TD VALIGN="TOP">
<BR>
<FONT FACE="Courier New,Courier">
			<A HREF="ird-componentDefinitions.asp#FpML_FloatingRateDefinition">FpML_FloatingRateDefinition</A>
<BR>
		</FONT></TD>
</TR>
<TR>
<TD VALIGN="TOP"><FONT FACE="Courier New,Courier">
<BR>
<A name="calculation"></A><B>calculation</B></FONT><FONT FACE="Times"> ; entity type: <A HREF="ird-componentDefinitions.asp#FpML_Calculation">FpML_Calculation</A></FONT><FONT FACE="Times">
<BR>
<BR>The parameters used in the calculation of fixed or floating rate calculation period amounts.<BR>
<BR>
			
		</FONT><FONT FACE="Times"><I>
<BR>Source: wd-fpml-dtd-ird-3-0-2002-01-30.dtd<BR>
<BR>
</I></FONT></TD><TD VALIGN="TOP">
<BR>
<FONT FACE="Courier New,Courier">
			<A HREF="ird-componentDefinitions.asp#FpML_CalculationPeriodAmount">FpML_CalculationPeriodAmount</A>
<BR>
		</FONT></TD>
</TR>
<TR>
<TD VALIGN="TOP"><FONT FACE="Courier New,Courier">
<BR>
<A name="calculationAgent"></A><B>calculationAgent</B></FONT><FONT FACE="Times"> ; entity type: <A HREF="shared-componentDefinitions.asp#FpML_CalculationAgent">FpML_CalculationAgent</A></FONT><FONT FACE="Times">
<BR>
<BR>The ISDA Calculation Agent responsible for performing duties associated with an optional early termination.<BR>
<BR>
			
		</FONT><FONT FACE="Times"><I>
<BR>Source: wd-fpml-dtd-shared-3-0-2002-01-30.dtd<BR>
<BR>
</I></FONT></TD><TD VALIGN="TOP">
<BR>
<FONT FACE="Courier New,Courier">
			<A HREF="ird-componentDefinitions.asp#FpML_OptionalEarlyTermination">FpML_OptionalEarlyTermination</A>
<BR>
		</FONT></TD>
</TR>
<TR>
<TD VALIGN="TOP"><FONT FACE="Courier New,Courier">
<BR>
<A name="calculationAgentParty"></A><B>calculationAgentParty</B></FONT><FONT FACE="Times"> ; built-in datatype: <FONT FACE="Courier New,Courier">string</FONT>
  ; coding scheme: <FONT FACE="Courier New,Courier"><i><A href="schemeDefinitions.asp#calculationAgentPartyScheme">calculationAgentPartyScheme</A></FONT></FONT><FONT FACE="Times">
 <BR>
<BR>The ISDA Calculation Agent where the actual party responsible for performing the duties associated with an optional early termination provision will be determined at exercise. For example, the Calculation Agent may be defined as being the Non-exercising Party.<BR>
<BR>
			
		</FONT><FONT FACE="Times"><I>
<BR>Source: wd-fpml-dtd-shared-3-0-2002-01-30.dtd<BR>
<BR>
</I></FONT></TD><TD VALIGN="TOP">
<BR>
<FONT FACE="Courier New,Courier">
			<A HREF="shared-componentDefinitions.asp#FpML_CalculationAgent">FpML_CalculationAgent</A>
<BR>
		</FONT></TD>
</TR>
<TR>
<TD VALIGN="TOP"><FONT FACE="Courier New,Courier">
<BR>
<A name="calculationAgentPartyReference"></A><B>calculationAgentPartyReference</B></FONT><FONT FACE="Times"> ; empty element</FONT><FONT FACE="Times">
<BR>
<BR>A pointer style reference to a party identifier defined elsewhere in the document. The party referenced is the ISDA Calculation Agent for the trade.  If more than one party is referenced then the parties are assumed to be co-calculation agents, i.e. they have joint responsibility.<BR>
<BR>
			
			
			
			
		</FONT><FONT FACE="Times"><I>
<BR>Source: wd-fpml-dtd-shared-3-0-2002-01-30.dtd<BR>
<BR>
</I></FONT></TD><TD VALIGN="TOP">
<BR>
<FONT FACE="Courier New,Courier">
			<A HREF="shared-componentDefinitions.asp#FpML_CalculationAgent">FpML_CalculationAgent</A>
<BR>
			<A HREF="ird-componentDefinitions.asp#FpML_MandatoryEarlyTermination">FpML_MandatoryEarlyTermination</A>
<BR>
			<A HREF="ird-componentDefinitions.asp#FpML_Swaption">FpML_Swaption</A>
<BR>
			<A HREF="main-componentDefinitions.asp#FpML_TradeHeader">FpML_TradeHeader</A>
<BR>
		</FONT></TD>
</TR>
<TR>
<TD VALIGN="TOP"><FONT FACE="Courier New,Courier">
<BR>
<A name="calculationPeriod"></A><B>calculationPeriod</B></FONT><FONT FACE="Times"> ; entity type: <A HREF="ird-componentDefinitions.asp#FpML_CalculationPeriod">FpML_CalculationPeriod</A></FONT><FONT FACE="Times">
<BR>
<BR>The parameters used in the calculation of a fixed or floating rate calculation period amount. A list of calculation period elements may be ordered in the document by ascending adjusted start date.  An FpML document which contains an unordered list of calculation periods is still regarded as a conformant document.<BR>
<BR>
			
		</FONT><FONT FACE="Times"><I>
<BR>Source: wd-fpml-dtd-ird-3-0-2002-01-30.dtd<BR>
<BR>
</I></FONT></TD><TD VALIGN="TOP">
<BR>
<FONT FACE="Courier New,Courier">
			<A HREF="ird-componentDefinitions.asp#FpML_PaymentCalculationPeriod">FpML_PaymentCalculationPeriod</A>
<BR>
		</FONT></TD>
</TR>
<TR>
<TD VALIGN="TOP"><FONT FACE="Courier New,Courier">
<BR>
<A name="calculationPeriodAmount"></A><B>calculationPeriodAmount</B></FONT><FONT FACE="Times"> ; entity type: <A HREF="ird-componentDefinitions.asp#FpML_CalculationPeriodAmount">FpML_CalculationPeriodAmount</A></FONT><FONT FACE="Times">
<BR>
<BR>The calculation period amount parameters.<BR>
<BR>
			
		</FONT><FONT FACE="Times"><I>
<BR>Source: wd-fpml-dtd-ird-3-0-2002-01-30.dtd<BR>
<BR>
</I></FONT></TD><TD VALIGN="TOP">
<BR>
<FONT FACE="Courier New,Courier">
			<A HREF="ird-componentDefinitions.asp#FpML_InterestRateStream">FpML_InterestRateStream</A>
<BR>
		</FONT></TD>
</TR>
<TR>
<TD VALIGN="TOP"><FONT FACE="Courier New,Courier">
<BR>
<A name="calculationPeriodDates"></A><B>calculationPeriodDates</B></FONT><FONT FACE="Times"> ; entity type: <A HREF="ird-componentDefinitions.asp#FpML_CalculationPeriodDates">FpML_CalculationPeriodDates</A></FONT><FONT FACE="Times">
<BR>
<BR>The calculation periods dates schedule.<BR>
<BR>
			
		</FONT><FONT FACE="Times"><I>
<BR>Source: wd-fpml-dtd-ird-3-0-2002-01-30.dtd<BR>
<BR>
</I></FONT></TD><TD VALIGN="TOP">
<BR>
<FONT FACE="Courier New,Courier">
			<A HREF="ird-componentDefinitions.asp#FpML_InterestRateStream">FpML_InterestRateStream</A>
<BR>
		</FONT></TD>
</TR>
<TR>
<TD VALIGN="TOP"><FONT FACE="Courier New,Courier">
<BR>
<A name="calculationPeriodDatesAdjustments"></A><B>calculationPeriodDatesAdjustments</B></FONT><FONT FACE="Times"> ; entity type: <A HREF="shared-componentDefinitions.asp#FpML_BusinessDayAdjustments">FpML_BusinessDayAdjustments</A></FONT><FONT FACE="Times">
<BR>
<BR>The business day convention to apply to each calculation period end date if it would otherwise fall on a day that is not a business day in the specified financial business centers.<BR>
<BR>
			
		</FONT><FONT FACE="Times"><I>
<BR>Source: wd-fpml-dtd-ird-3-0-2002-01-30.dtd<BR>
<BR>
</I></FONT></TD><TD VALIGN="TOP">
<BR>
<FONT FACE="Courier New,Courier">
			<A HREF="ird-componentDefinitions.asp#FpML_CalculationPeriodDates">FpML_CalculationPeriodDates</A>
<BR>
		</FONT></TD>
</TR>
<TR>
<TD VALIGN="TOP"><FONT FACE="Courier New,Courier">
<BR>
<A name="calculationPeriodDatesReference"></A><B>calculationPeriodDatesReference</B></FONT><FONT FACE="Times"> ; empty element</FONT><FONT FACE="Times">
<BR>
<BR>A pointer style reference to the associated calculation period dates component defined elsewhere in the document.<BR>
<BR>
			
			
			
			
		</FONT><FONT FACE="Times"><I>
<BR>Source: wd-fpml-dtd-ird-3-0-2002-01-30.dtd<BR>
<BR>
</I></FONT></TD><TD VALIGN="TOP">
<BR>
<FONT FACE="Courier New,Courier">
			<A HREF="ird-componentDefinitions.asp#FpML_NotionalStepRule">FpML_NotionalStepRule</A>
<BR>
			<A HREF="ird-componentDefinitions.asp#FpML_PaymentDates">FpML_PaymentDates</A>
<BR>
			<A HREF="ird-componentDefinitions.asp#FpML_ResetDates">FpML_ResetDates</A>
<BR>
			<A HREF="ird-componentDefinitions.asp#FpML_StubCalculationPeriodAmount">FpML_StubCalculationPeriodAmount</A>
<BR>
		</FONT></TD>
</TR>
<TR>
<TD VALIGN="TOP"><FONT FACE="Courier New,Courier">
<BR>
<A name="calculationPeriodFrequency"></A><B>calculationPeriodFrequency</B></FONT><FONT FACE="Times"> ; entity type: <A HREF="shared-componentDefinitions.asp#FpML_CalculationPeriodFrequency">FpML_CalculationPeriodFrequency</A></FONT><FONT FACE="Times">
<BR>
<BR>The frequency at which calculation period end dates occur within the regular part of the calculation period schedule and their roll date convention.<BR>
<BR>
			
			
		</FONT><FONT FACE="Times"><I>
<BR>Source: wd-fpml-dtd-shared-3-0-2002-01-30.dtd<BR>
<BR>
</I></FONT></TD><TD VALIGN="TOP">
<BR>
<FONT FACE="Courier New,Courier">
			<A HREF="fx-componentDefinitions.asp#FpML_FXAverageRateObservationSchedule">FpML_FXAverageRateObservationSchedule</A>
<BR>
			<A HREF="ird-componentDefinitions.asp#FpML_CalculationPeriodDates">FpML_CalculationPeriodDates</A>
<BR>
		</FONT></TD>
</TR>
<TR>
<TD VALIGN="TOP"><FONT FACE="Courier New,Courier">
<BR>
<A name="calculationPeriodNumberOfDays"></A><B>calculationPeriodNumberOfDays</B></FONT><FONT FACE="Times"> ; built-in datatype: <FONT FACE="Courier New,Courier">positiveInteger</FONT></FONT><FONT FACE="Times">
<BR>
<BR>The number of days from the adjusted effective date to the adjusted termination date calculated in accordance with the applicable day count fraction.<BR>
<BR>
			
		</FONT><FONT FACE="Times"><I>
<BR>Source: wd-fpml-dtd-ird-3-0-2002-01-30.dtd<BR>
<BR>
</I></FONT></TD><TD VALIGN="TOP">
<BR>
<FONT FACE="Courier New,Courier">
			<A HREF="ird-componentDefinitions.asp#FpML_Fra">FpML_Fra</A>
<BR>
		</FONT></TD>
</TR>
<TR>
<TD VALIGN="TOP"><FONT FACE="Courier New,Courier">
<BR>
<A name="callCurrencyAmount"></A><B>callCurrencyAmount</B></FONT><FONT FACE="Times"> ; entity type: <A HREF="shared-componentDefinitions.asp#FpML_Money">FpML_Money</A></FONT><FONT FACE="Times">
<BR>
<BR>The currency amount that the option gives the right to buy.<BR>
<BR>
			
			
		</FONT><FONT FACE="Times"><I>
<BR>Source: wd-fpml-dtd-fx-3-0-2002-01-30.dtd<BR>
<BR>
</I></FONT></TD><TD VALIGN="TOP">
<BR>
<FONT FACE="Courier New,Courier">
			<A HREF="fx-componentDefinitions.asp#FpML_FXOptionLeg">FpML_FXOptionLeg</A>
<BR>
			<A HREF="fx-componentDefinitions.asp#FpML_FXAverageRateOption">FpML_FXAverageRateOption</A>
<BR>
		</FONT></TD>
</TR>
<TR>
<TD VALIGN="TOP"><FONT FACE="Courier New,Courier">
<BR>
<A name="cancelableProvision"></A><B>cancelableProvision</B></FONT><FONT FACE="Times"> ; entity type: <A HREF="ird-componentDefinitions.asp#FpML_CancelableProvision">FpML_CancelableProvision</A></FONT><FONT FACE="Times">
<BR>
<BR>A provision that allows the specification of an embedded option within a swap giving the buyer of the option the right to terminate the swap, in whole or in part, on the early termination date.<BR>
<BR>
			
		</FONT><FONT FACE="Times"><I>
<BR>Source: wd-fpml-dtd-ird-3-0-2002-01-30.dtd<BR>
<BR>
</I></FONT></TD><TD VALIGN="TOP">
<BR>
<FONT FACE="Courier New,Courier">
			<A HREF="ird-componentDefinitions.asp#FpML_Swap">FpML_Swap</A>
<BR>
		</FONT></TD>
</TR>
<TR>
<TD VALIGN="TOP"><FONT FACE="Courier New,Courier">
<BR>
<A name="cancelableProvisionAdjustedDates"></A><B>cancelableProvisionAdjustedDates</B></FONT><FONT FACE="Times"> ; entity type: <A HREF="ird-componentDefinitions.asp#FpML_CancelableProvisionAdjustedDates">FpML_CancelableProvisionAdjustedDates</A></FONT><FONT FACE="Times">
<BR>
<BR>The adjusted dates associated with a cancelable provision. These dates have been adjusted for any applicable business day convention.<BR>
<BR>
			
		</FONT><FONT FACE="Times"><I>
<BR>Source: wd-fpml-dtd-ird-3-0-2002-01-30.dtd<BR>
<BR>
</I></FONT></TD><TD VALIGN="TOP">
<BR>
<FONT FACE="Courier New,Courier">
			<A HREF="ird-componentDefinitions.asp#FpML_CancelableProvision">FpML_CancelableProvision</A>
<BR>
		</FONT></TD>
</TR>
<TR>
<TD VALIGN="TOP"><FONT FACE="Courier New,Courier">
<BR>
<A name="cancellationEvent"></A><B>cancellationEvent</B></FONT><FONT FACE="Times"> ; entity type: <A HREF="ird-componentDefinitions.asp#FpML_CancellationEvent">FpML_CancellationEvent</A></FONT><FONT FACE="Times">
<BR>
<BR>The adjusted dates for an individual cancellation date.<BR>
<BR>
			
		</FONT><FONT FACE="Times"><I>
<BR>Source: wd-fpml-dtd-ird-3-0-2002-01-30.dtd<BR>
<BR>
</I></FONT></TD><TD VALIGN="TOP">
<BR>
<FONT FACE="Courier New,Courier">
			<A HREF="ird-componentDefinitions.asp#FpML_CancelableProvisionAdjustedDates">FpML_CancelableProvisionAdjustedDates</A>
<BR>
		</FONT></TD>
</TR>
<TR>
<TD VALIGN="TOP"><FONT FACE="Courier New,Courier">
<BR>
<A name="capFloor"></A><B>capFloor</B></FONT><FONT FACE="Times"> ; entity type: <A HREF="ird-componentDefinitions.asp#FpML_CapFloor">FpML_CapFloor</A></FONT><FONT FACE="Times">
<BR>
<BR>A cap, floor or cap floor structures product definition.<BR>
<BR>
			
		</FONT><FONT FACE="Times"><I>
<BR>Source: wd-fpml-dtd-ird-3-0-2002-01-30.dtd<BR>
<BR>
</I></FONT></TD><TD VALIGN="TOP">
<BR>
<FONT FACE="Courier New,Courier">
			<A HREF="main-componentDefinitions.asp#FpML_ProductSelection">FpML_ProductSelection</A>
<BR>
		</FONT></TD>
</TR>
<TR>
<TD VALIGN="TOP"><FONT FACE="Courier New,Courier">
<BR>
<A name="capFloorStream"></A><B>capFloorStream</B></FONT><FONT FACE="Times"> ; entity type: <A HREF="ird-componentDefinitions.asp#FpML_InterestRateStream">FpML_InterestRateStream</A></FONT><FONT FACE="Times">
<BR>
<BR>A cap, floor or cap floor structure stream.<BR>
<BR>
			
		</FONT><FONT FACE="Times"><I>
<BR>Source: wd-fpml-dtd-ird-3-0-2002-01-30.dtd<BR>
<BR>
</I></FONT></TD><TD VALIGN="TOP">
<BR>
<FONT FACE="Courier New,Courier">
			<A HREF="ird-componentDefinitions.asp#FpML_CapFloor">FpML_CapFloor</A>
<BR>
		</FONT></TD>
</TR>
<TR>
<TD VALIGN="TOP"><FONT FACE="Courier New,Courier">
<BR>
<A name="capRate"></A><B>capRate</B></FONT><FONT FACE="Times"> ; entity type: <A HREF="shared-componentDefinitions.asp#FpML_Strike">FpML_Strike</A></FONT><FONT FACE="Times">
<BR>
<BR>The cap rate, if any, which applies to the floating rate for the calculation period. The cap rate (strike) is only required where the floating rate on a swap stream is capped at a certain strike level. The cap rate is assumed to be exclusive of any spread and is a per annum rate, expressed as a decimal. A cap rate of 5% would be represented as 0.05.<BR>
<BR>
			
		</FONT><FONT FACE="Times"><I>
<BR>Source: wd-fpml-dtd-ird-3-0-2002-01-30.dtd<BR>
<BR>
</I></FONT></TD><TD VALIGN="TOP">
<BR>
<FONT FACE="Courier New,Courier">
			<A HREF="ird-componentDefinitions.asp#FpML_FloatingRateDefinition">FpML_FloatingRateDefinition</A>
<BR>
		</FONT></TD>
</TR>
<TR>
<TD VALIGN="TOP"><FONT FACE="Courier New,Courier">
<BR>
<A name="capRateSchedule"></A><B>capRateSchedule</B></FONT><FONT FACE="Times"> ; entity type: <A HREF="shared-componentDefinitions.asp#FpML_StrikeSchedule">FpML_StrikeSchedule</A></FONT><FONT FACE="Times">
<BR>
<BR>The cap rate or cap rate schedule, if any, which applies to the floating rate. The cap rate (strike) is only required where the floating rate on a swap stream is capped at a certain strike level. A cap rate schedule is expressed as explicit cap rates and dates and the step dates may be subject to adjustment in accordance with any adjustments specified in calculationPeriodDatesAdjustments. The cap rate is assumed to be exclusive of any spread and is a per annum rate, expressed as a decimal. A cap rate of 5% would be represented as 0.05.<BR>
<BR>
			
		</FONT><FONT FACE="Times"><I>
<BR>Source: wd-fpml-dtd-ird-3-0-2002-01-30.dtd<BR>
<BR>
</I></FONT></TD><TD VALIGN="TOP">
<BR>
<FONT FACE="Courier New,Courier">
			<A HREF="ird-componentDefinitions.asp#FpML_FloatingRate">FpML_FloatingRate</A>
<BR>
		</FONT></TD>
</TR>
<TR>
<TD VALIGN="TOP"><FONT FACE="Courier New,Courier">
<BR>
<A name="cashflows"></A><B>cashflows</B></FONT><FONT FACE="Times"> ; entity type: <A HREF="ird-componentDefinitions.asp#FpML_Cashflows">FpML_Cashflows</A></FONT><FONT FACE="Times">
<BR>
<BR>The cashflows representation of the swap stream.<BR>
<BR>
			
		</FONT><FONT FACE="Times"><I>
<BR>Source: wd-fpml-dtd-ird-3-0-2002-01-30.dtd<BR>
<BR>
</I></FONT></TD><TD VALIGN="TOP">
<BR>
<FONT FACE="Courier New,Courier">
			<A HREF="ird-componentDefinitions.asp#FpML_InterestRateStream">FpML_InterestRateStream</A>
<BR>
		</FONT></TD>
</TR>
<TR>
<TD VALIGN="TOP"><FONT FACE="Courier New,Courier">
<BR>
<A name="cashflowsMatchParameters"></A><B>cashflowsMatchParameters</B></FONT><FONT FACE="Times"> ; built-in datatype: <FONT FACE="Courier New,Courier">boolean</FONT></FONT><FONT FACE="Times">
<BR>
<BR>A true/false flag to indicate whether the cashflows match the parametric definition of the stream, i.e. whether the cashflows could be regenerated from the parameters without loss of information.<BR>
<BR>
			
		</FONT><FONT FACE="Times"><I>
<BR>Source: wd-fpml-dtd-ird-3-0-2002-01-30.dtd<BR>
<BR>
</I></FONT></TD><TD VALIGN="TOP">
<BR>
<FONT FACE="Courier New,Courier">
			<A HREF="ird-componentDefinitions.asp#FpML_Cashflows">FpML_Cashflows</A>
<BR>
		</FONT></TD>
</TR>
<TR>
<TD VALIGN="TOP"><FONT FACE="Courier New,Courier">
<BR>
<A name="cashPriceAlternateMethod"></A><B>cashPriceAlternateMethod</B></FONT><FONT FACE="Times"> ; entity type: <A HREF="ird-componentDefinitions.asp#FpML_CashPriceMethod">FpML_CashPriceMethod</A></FONT><FONT FACE="Times">
<BR>
<BR>An ISDA defined cash settlement method used for the determination of the applicable cash settlement amount.  The method is defined in the 2000 ISDA Definitions, Section 17.3. Cash Settlement Methods, paragraph (b).<BR>
<BR>
			
		</FONT><FONT FACE="Times"><I>
<BR>Source: wd-fpml-dtd-ird-3-0-2002-01-30.dtd<BR>
<BR>
</I></FONT></TD><TD VALIGN="TOP">
<BR>
<FONT FACE="Courier New,Courier">
			<A HREF="ird-componentDefinitions.asp#FpML_CashSettlement">FpML_CashSettlement</A>
<BR>
		</FONT></TD>
</TR>
<TR>
<TD VALIGN="TOP"><FONT FACE="Courier New,Courier">
<BR>
<A name="cashPriceMethod"></A><B>cashPriceMethod</B></FONT><FONT FACE="Times"> ; entity type: <A HREF="ird-componentDefinitions.asp#FpML_CashPriceMethod">FpML_CashPriceMethod</A></FONT><FONT FACE="Times">
<BR>
<BR>An ISDA defined cash settlement method used for the determination of the applicable cash settlement amount.  The method is defined in the 2000 ISDA Definitions, Section 17.3. Cash Settlement Methods, paragraph (a).<BR>
<BR>
			
		</FONT><FONT FACE="Times"><I>
<BR>Source: wd-fpml-dtd-ird-3-0-2002-01-30.dtd<BR>
<BR>
</I></FONT></TD><TD VALIGN="TOP">
<BR>
<FONT FACE="Courier New,Courier">
			<A HREF="ird-componentDefinitions.asp#FpML_CashSettlement">FpML_CashSettlement</A>
<BR>
		</FONT></TD>
</TR>
<TR>
<TD VALIGN="TOP"><FONT FACE="Courier New,Courier">
<BR>
<A name="cashSettlement"></A><B>cashSettlement</B></FONT><FONT FACE="Times"> ; entity type: <A HREF="ird-componentDefinitions.asp#FpML_CashSettlement">FpML_CashSettlement</A></FONT><FONT FACE="Times">
<BR>
<BR>If specified, this means that cash settlement is applicable to the transaction and defines the parameters associated with the cash settlement procedure.  If not specified, then physical settlement is applicable.<BR>
<BR>
			
			
			
		</FONT><FONT FACE="Times"><I>
<BR>Source: wd-fpml-dtd-ird-3-0-2002-01-30.dtd<BR>
<BR>
</I></FONT></TD><TD VALIGN="TOP">
<BR>
<FONT FACE="Courier New,Courier">
			<A HREF="ird-componentDefinitions.asp#FpML_MandatoryEarlyTermination">FpML_MandatoryEarlyTermination</A>
<BR>
			<A HREF="ird-componentDefinitions.asp#FpML_OptionalEarlyTermination">FpML_OptionalEarlyTermination</A>
<BR>
			<A HREF="ird-componentDefinitions.asp#FpML_Swaption">FpML_Swaption</A>
<BR>
		</FONT></TD>
</TR>
<TR>
<TD VALIGN="TOP"><FONT FACE="Courier New,Courier">
<BR>
<A name="cashSettlementCurrency"></A><B>cashSettlementCurrency</B></FONT><FONT FACE="Times"> ; built-in datatype: <FONT FACE="Courier New,Courier">string</FONT>
  ; coding scheme: <FONT FACE="Courier New,Courier"><i><A href="schemeDefinitions.asp#currencyScheme">currencyScheme</A></FONT></FONT><FONT FACE="Times">
 <BR>
<BR>The currency in which the cash settlement amount will be specified.<BR>
<BR>
			
		</FONT><FONT FACE="Times"><I>
<BR>Source: wd-fpml-dtd-ird-3-0-2002-01-30.dtd<BR>
<BR>
</I></FONT></TD><TD VALIGN="TOP">
<BR>
<FONT FACE="Courier New,Courier">
			<A HREF="ird-componentDefinitions.asp#FpML_CashPriceMethod">FpML_CashPriceMethod</A>
<BR>
		</FONT></TD>
</TR>
<TR>
<TD VALIGN="TOP"><FONT FACE="Courier New,Courier">
<BR>
<A name="cashSettlementPaymentDate"></A><B>cashSettlementPaymentDate</B></FONT><FONT FACE="Times"> ; entity type: <A HREF="ird-componentDefinitions.asp#FpML_CashSettlementPaymentDate">FpML_CashSettlementPaymentDate</A></FONT><FONT FACE="Times">
<BR>
<BR>The date on which the cash settlement amount will be paid, subject to adjustment in accordance with any applicable business day convention. This element would not be present for a mandatory early termination provision where the cash settlement date is the mandatory early termination date.<BR>
<BR>
			
		</FONT><FONT FACE="Times"><I>
<BR>Source: wd-fpml-dtd-ird-3-0-2002-01-30.dtd<BR>
<BR>
</I></FONT></TD><TD VALIGN="TOP">
<BR>
<FONT FACE="Courier New,Courier">
			<A HREF="ird-componentDefinitions.asp#FpML_CashSettlement">FpML_CashSettlement</A>
<BR>
		</FONT></TD>
</TR>
<TR>
<TD VALIGN="TOP"><FONT FACE="Courier New,Courier">
<BR>
<A name="cashSettlementReferenceBanks"></A><B>cashSettlementReferenceBanks</B></FONT><FONT FACE="Times"> ; entity type: <A HREF="ird-componentDefinitions.asp#FpML_CashSettlementReferenceBanks">FpML_CashSettlementReferenceBanks</A></FONT><FONT FACE="Times">
<BR>
<BR>A container for a set of reference institutions. These reference institutions may be called upon to provide rate quotations as part of the method to determine the applicable cash settlement amount. If institutions are not specified, it is assumed that reference institutions will be agreed between the parties on the exercise date, or in the case of swap transaction to which mandatory early termination is applicable, the cash settlement valuation date.<BR>
<BR>
			
			
		</FONT><FONT FACE="Times"><I>
<BR>Source: wd-fpml-dtd-ird-3-0-2002-01-30.dtd<BR>
<BR>
</I></FONT></TD><TD VALIGN="TOP">
<BR>
<FONT FACE="Courier New,Courier">
			<A HREF="ird-componentDefinitions.asp#FpML_CashPriceMethod">FpML_CashPriceMethod</A>
<BR>
			<A HREF="ird-componentDefinitions.asp#FpML_SettlementRateSource">FpML_SettlementRateSource</A>
<BR>
		</FONT></TD>
</TR>
<TR>
<TD VALIGN="TOP"><FONT FACE="Courier New,Courier">
<BR>
<A name="cashSettlementTerms"></A><B>cashSettlementTerms</B></FONT><FONT FACE="Times"> ; entity type: <A HREF="fx-componentDefinitions.asp#FpML_FXCashSettlement">FpML_FXCashSettlement</A></FONT><FONT FACE="Times">
<BR>
<BR>This optional element is only used if an option has been specified at execution time to be settled into a single cash payment.  This would be used for a non-deliverable option.<BR>
<BR>
			
		</FONT><FONT FACE="Times"><I>
<BR>Source: wd-fpml-dtd-fx-3-0-2002-01-30.dtd<BR>
<BR>
</I></FONT></TD><TD VALIGN="TOP">
<BR>
<FONT FACE="Courier New,Courier">
			<A HREF="fx-componentDefinitions.asp#FpML_FXOptionLeg">FpML_FXOptionLeg</A>
<BR>
		</FONT></TD>
</TR>
<TR>
<TD VALIGN="TOP"><FONT FACE="Courier New,Courier">
<BR>
<A name="cashSettlementValuationDate"></A><B>cashSettlementValuationDate</B></FONT><FONT FACE="Times"> ; entity type: <A HREF="shared-componentDefinitions.asp#FpML_RelativeDateOffset">FpML_RelativeDateOffset</A></FONT><FONT FACE="Times">
<BR>
<BR>The date on which the cash settlement amount will be determined according to the cash settlement method if the parties have not otherwise been able to agree the cash settlement amount.<BR>
<BR>
			
		</FONT><FONT FACE="Times"><I>
<BR>Source: wd-fpml-dtd-ird-3-0-2002-01-30.dtd<BR>
<BR>
</I></FONT></TD><TD VALIGN="TOP">
<BR>
<FONT FACE="Courier New,Courier">
			<A HREF="ird-componentDefinitions.asp#FpML_CashSettlement">FpML_CashSettlement</A>
<BR>
		</FONT></TD>
</TR>
<TR>
<TD VALIGN="TOP"><FONT FACE="Courier New,Courier">
<BR>
<A name="cashSettlementValuationTime"></A><B>cashSettlementValuationTime</B></FONT><FONT FACE="Times"> ; entity type: <A HREF="shared-componentDefinitions.asp#FpML_BusinessCenterTime">FpML_BusinessCenterTime</A></FONT><FONT FACE="Times">
<BR>
<BR>The time on the cash settlement valuation date when the cash settlement amount will be determined according to the cash settlement method if the parties have not otherwise been able to agree the cash settlement amount.<BR>
<BR>
			
		</FONT><FONT FACE="Times"><I>
<BR>Source: wd-fpml-dtd-ird-3-0-2002-01-30.dtd<BR>
<BR>
</I></FONT></TD><TD VALIGN="TOP">
<BR>
<FONT FACE="Courier New,Courier">
			<A HREF="ird-componentDefinitions.asp#FpML_CashSettlement">FpML_CashSettlement</A>
<BR>
		</FONT></TD>
</TR>
<TR>
<TD VALIGN="TOP"><FONT FACE="Courier New,Courier">
<BR>
<A name="city"></A><B>city</B></FONT><FONT FACE="Times"> ; built-in datatype: <FONT FACE="Courier New,Courier">string</FONT></FONT><FONT FACE="Times">
<BR>
<BR>The city component of a postal address.<BR>
<BR>
			
		</FONT><FONT FACE="Times"><I>
<BR>Source: wd-fpml-dtd-fx-3-0-2002-01-30.dtd<BR>
<BR>
</I></FONT></TD><TD VALIGN="TOP">
<BR>
<FONT FACE="Courier New,Courier">
			<A HREF="fx-componentDefinitions.asp#FpML_Address">FpML_Address</A>
<BR>
		</FONT></TD>
</TR>
<TR>
<TD VALIGN="TOP"><FONT FACE="Courier New,Courier">
<BR>
<A name="commencementDate"></A><B>commencementDate</B></FONT><FONT FACE="Times"> ; entity type: <A HREF="shared-componentDefinitions.asp#FpML_AdjustableOrRelativeDate">FpML_AdjustableOrRelativeDate</A></FONT><FONT FACE="Times">
<BR>
<BR>The first day of the exercise period for an American style option.<BR>
<BR>
			
		</FONT><FONT FACE="Times"><I>
<BR>Source: wd-fpml-dtd-shared-3-0-2002-01-30.dtd<BR>
<BR>
</I></FONT></TD><TD VALIGN="TOP">
<BR>
<FONT FACE="Courier New,Courier">
			<A HREF="shared-componentDefinitions.asp#FpML_AmericanExercise">FpML_AmericanExercise</A>
<BR>
		</FONT></TD>
</TR>
<TR>
<TD VALIGN="TOP"><FONT FACE="Courier New,Courier">
<BR>
<A name="compoundingMethod"></A><B>compoundingMethod</B></FONT><FONT FACE="Times"> ; built-in datatype: <FONT FACE="Courier New,Courier">string</FONT>
  ; coding scheme: <FONT FACE="Courier New,Courier"><i><A href="schemeDefinitions.asp#compoundingMethodScheme">compoundingMethodScheme</A></FONT></FONT><FONT FACE="Times">
 <BR>
<BR>If more than one calculation period contributes to a single payment amount this element specifies whether compounding is applicable, and if so, what compounding method is to be used. This element must only be included when more than one calculation period contributes to a single payment amount.<BR>
<BR>
			
		</FONT><FONT FACE="Times"><I>
<BR>Source: wd-fpml-dtd-ird-3-0-2002-01-30.dtd<BR>
<BR>
</I></FONT></TD><TD VALIGN="TOP">
<BR>
<FONT FACE="Courier New,Courier">
			<A HREF="ird-componentDefinitions.asp#FpML_Calculation">FpML_Calculation</A>
<BR>
		</FONT></TD>
</TR>
<TR>
<TD VALIGN="TOP"><FONT FACE="Courier New,Courier">
<BR>
<A name="confirmationSenderPartyReference"></A><B>confirmationSenderPartyReference</B></FONT><FONT FACE="Times"> ; empty element</FONT><FONT FACE="Times">
<BR>
<BR>The party that is sending the current document as a confirmation of the trade.<BR>
<BR>
			
		</FONT><FONT FACE="Times"><I>
<BR>Source: wd-fpml-dtd-fx-3-0-2002-01-30.dtd<BR>
<BR>
</I></FONT></TD><TD VALIGN="TOP">
<BR>
<FONT FACE="Courier New,Courier">
			<A HREF="fx-componentDefinitions.asp#FpML_FXLeg">FpML_FXLeg</A>
<BR>
		</FONT></TD>
</TR>
<TR>
<TD VALIGN="TOP"><FONT FACE="Courier New,Courier">
<BR>
<A name="constantNotionalScheduleReference"></A><B>constantNotionalScheduleReference</B></FONT><FONT FACE="Times"> ; empty element</FONT><FONT FACE="Times">
<BR>
<BR>A pointer style reference to the associated constant notional schedule defined elsewhere in the document which contains the currency amounts which will be converted into the varying notional currency amounts using the spot currency exchange rate.<BR>
<BR>
			
		</FONT><FONT FACE="Times"><I>
<BR>Source: wd-fpml-dtd-ird-3-0-2002-01-30.dtd<BR>
<BR>
</I></FONT></TD><TD VALIGN="TOP">
<BR>
<FONT FACE="Courier New,Courier">
			<A HREF="ird-componentDefinitions.asp#FpML_FxLinkedNotionalSchedule">FpML_FxLinkedNotionalSchedule</A>
<BR>
		</FONT></TD>
</TR>
<TR>
<TD VALIGN="TOP"><FONT FACE="Courier New,Courier">
<BR>
<A name="correspondentInformation"></A><B>correspondentInformation</B></FONT><FONT FACE="Times"> ; entity type: <A HREF="fx-componentDefinitions.asp#FpML_Routing">FpML_Routing</A></FONT><FONT FACE="Times">
<BR>
<BR>The information required to identify the correspondent bank that will make delivery of the funds on the paying bank's behalf in the country where the payment is to be made<BR>
<BR>
			
			
		</FONT><FONT FACE="Times"><I>
<BR>Source: wd-fpml-dtd-fx-3-0-2002-01-30.dtd<BR>
<BR>
</I></FONT></TD><TD VALIGN="TOP">
<BR>
<FONT FACE="Courier New,Courier">
			<A HREF="fx-componentDefinitions.asp#FpML_PaymentRouting">FpML_PaymentRouting</A>
<BR>
			<A HREF="fx-componentDefinitions.asp#FpML_SettlementInstruction">FpML_SettlementInstruction</A>
<BR>
		</FONT></TD>
</TR>
<TR>
<TD VALIGN="TOP"><FONT FACE="Courier New,Courier">
<BR>
<A name="country"></A><B>country</B></FONT><FONT FACE="Times"> ; built-in datatype: <FONT FACE="Courier New,Courier">string</FONT>
  ; coding scheme: <FONT FACE="Courier New,Courier"><i><A href="schemeDefinitions.asp#countryScheme">countryScheme</A></FONT></FONT><FONT FACE="Times">
 <BR>
<BR>The ISO 3166 standard code for the country within which the postal address is located.<BR>
<BR>
			
		</FONT><FONT FACE="Times"><I>
<BR>Source: wd-fpml-dtd-fx-3-0-2002-01-30.dtd<BR>
<BR>
</I></FONT></TD><TD VALIGN="TOP">
<BR>
<FONT FACE="Courier New,Courier">
			<A HREF="fx-componentDefinitions.asp#FpML_Address">FpML_Address</A>
<BR>
		</FONT></TD>
</TR>
<TR>
<TD VALIGN="TOP"><FONT FACE="Courier New,Courier">
<BR>
<A name="currency"></A><B>currency</B></FONT><FONT FACE="Times"> ; built-in datatype: <FONT FACE="Courier New,Courier">string</FONT>
  ; coding scheme: <FONT FACE="Courier New,Courier"><i><A href="schemeDefinitions.asp#currencyScheme">currencyScheme</A></FONT></FONT><FONT FACE="Times">
 <BR>
<BR>The currency in which an amount is denominated.<BR>
<BR>
			
			
			
		</FONT><FONT FACE="Times"><I>
<BR>Source: wd-fpml-dtd-shared-3-0-2002-01-30.dtd<BR>
<BR>
</I></FONT></TD><TD VALIGN="TOP">
<BR>
<FONT FACE="Courier New,Courier">
			<A HREF="shared-componentDefinitions.asp#FpML_Money">FpML_Money</A>
<BR>
			<A HREF="shared-componentDefinitions.asp#FpML_AmountSchedule">FpML_AmountSchedule</A>
<BR>
			<A HREF="fx-componentDefinitions.asp#FpML_SideRate">FpML_SideRate</A>
<BR>
		</FONT></TD>
</TR>
<TR>
<TD VALIGN="TOP"><FONT FACE="Courier New,Courier">
<BR>
<A name="currency1"></A><B>currency1</B></FONT><FONT FACE="Times"> ; built-in datatype: <FONT FACE="Courier New,Courier">string</FONT>
  ; coding scheme: <FONT FACE="Courier New,Courier"><i><A href="schemeDefinitions.asp#currencyScheme">currencyScheme</A></FONT></FONT><FONT FACE="Times">
 <BR>
<BR>The first currency specified when a pair of currencies is to be evaluated.<BR>
<BR>
			
		</FONT><FONT FACE="Times"><I>
<BR>Source: wd-fpml-dtd-fx-3-0-2002-01-30.dtd<BR>
<BR>
</I></FONT></TD><TD VALIGN="TOP">
<BR>
<FONT FACE="Courier New,Courier">
			<A HREF="fx-componentDefinitions.asp#FpML_QuotedCurrencyPair">FpML_QuotedCurrencyPair</A>
<BR>
		</FONT></TD>
</TR>
<TR>
<TD VALIGN="TOP"><FONT FACE="Courier New,Courier">
<BR>
<A name="currency1SideRate"></A><B>currency1SideRate</B></FONT><FONT FACE="Times"> ; entity type: <A HREF="fx-componentDefinitions.asp#FpML_SideRate">FpML_SideRate</A></FONT><FONT FACE="Times">
<BR>
<BR>The exchange rate for the first currency of the trade against base currency.<BR>
<BR>
			
		</FONT><FONT FACE="Times"><I>
<BR>Source: wd-fpml-dtd-fx-3-0-2002-01-30.dtd<BR>
<BR>
</I></FONT></TD><TD VALIGN="TOP">
<BR>
<FONT FACE="Courier New,Courier">
			<A HREF="fx-componentDefinitions.asp#FpML_SideRates">FpML_SideRates</A>
<BR>
		</FONT></TD>
</TR>
<TR>
<TD VALIGN="TOP"><FONT FACE="Courier New,Courier">
<BR>
<A name="currency1ValueDate"></A><B>currency1ValueDate</B></FONT><FONT FACE="Times"> ; built-in datatype: <FONT FACE="Courier New,Courier">date</FONT></FONT><FONT FACE="Times">
<BR>
<BR>The date on which the currency1 amount will be settled.  To be used in a split value date scenario.<BR>
<BR>
			
		</FONT><FONT FACE="Times"><I>
<BR>Source: wd-fpml-dtd-fx-3-0-2002-01-30.dtd<BR>
<BR>
</I></FONT></TD><TD VALIGN="TOP">
<BR>
<FONT FACE="Courier New,Courier">
			<A HREF="fx-componentDefinitions.asp#FpML_FXLeg">FpML_FXLeg</A>
<BR>
		</FONT></TD>
</TR>
<TR>
<TD VALIGN="TOP"><FONT FACE="Courier New,Courier">
<BR>
<A name="currency2"></A><B>currency2</B></FONT><FONT FACE="Times"> ; built-in datatype: <FONT FACE="Courier New,Courier">string</FONT>
  ; coding scheme: <FONT FACE="Courier New,Courier"><i><A href="schemeDefinitions.asp#currencyScheme">currencyScheme</A></FONT></FONT><FONT FACE="Times">
 <BR>
<BR>The second currency specified when a pair of currencies is to be evaluated.<BR>
<BR>
			
		</FONT><FONT FACE="Times"><I>
<BR>Source: wd-fpml-dtd-fx-3-0-2002-01-30.dtd<BR>
<BR>
</I></FONT></TD><TD VALIGN="TOP">
<BR>
<FONT FACE="Courier New,Courier">
			<A HREF="fx-componentDefinitions.asp#FpML_QuotedCurrencyPair">FpML_QuotedCurrencyPair</A>
<BR>
		</FONT></TD>
</TR>
<TR>
<TD VALIGN="TOP"><FONT FACE="Courier New,Courier">
<BR>
<A name="currency2SideRate"></A><B>currency2SideRate</B></FONT><FONT FACE="Times"> ; entity type: <A HREF="fx-componentDefinitions.asp#FpML_SideRate">FpML_SideRate</A></FONT><FONT FACE="Times">
<BR>
<BR>The exchange rate for the second currency of the trade against base currency.<BR>
<BR>
			
		</FONT><FONT FACE="Times"><I>
<BR>Source: wd-fpml-dtd-fx-3-0-2002-01-30.dtd<BR>
<BR>
</I></FONT></TD><TD VALIGN="TOP">
<BR>
<FONT FACE="Courier New,Courier">
			<A HREF="fx-componentDefinitions.asp#FpML_SideRates">FpML_SideRates</A>
<BR>
		</FONT></TD>
</TR>
<TR>
<TD VALIGN="TOP"><FONT FACE="Courier New,Courier">
<BR>
<A name="currency2ValueDate"></A><B>currency2ValueDate</B></FONT><FONT FACE="Times"> ; built-in datatype: <FONT FACE="Courier New,Courier">date</FONT></FONT><FONT FACE="Times">
<BR>
<BR>The date on which the currency2 amount will be settled.  To be used in a split value date scenario.<BR>
<BR>
			
		</FONT><FONT FACE="Times"><I>
<BR>Source: wd-fpml-dtd-fx-3-0-2002-01-30.dtd<BR>
<BR>
</I></FONT></TD><TD VALIGN="TOP">
<BR>
<FONT FACE="Courier New,Courier">
			<A HREF="fx-componentDefinitions.asp#FpML_FXLeg">FpML_FXLeg</A>
<BR>
		</FONT></TD>
</TR>
<TR>
<TD VALIGN="TOP"><FONT FACE="Courier New,Courier">
<BR>
<A name="cutName"></A><B>cutName</B></FONT><FONT FACE="Times"> ; built-in datatype: <FONT FACE="Courier New,Courier">string</FONT>
  ; coding scheme: <FONT FACE="Courier New,Courier"><i><A href="schemeDefinitions.asp#cutNameScheme">cutNameScheme</A></FONT></FONT><FONT FACE="Times">
 <BR>
<BR>Allows for an expiryDateTime cut to be described by name.<BR>
<BR>
			
		</FONT><FONT FACE="Times"><I>
<BR>Source: wd-fpml-dtd-fx-3-0-2002-01-30.dtd<BR>
<BR>
</I></FONT></TD><TD VALIGN="TOP">
<BR>
<FONT FACE="Courier New,Courier">
			<A HREF="fx-componentDefinitions.asp#FpML_ExpiryDateTime">FpML_ExpiryDateTime</A>
<BR>
		</FONT></TD>
</TR>
<TR>
<TD VALIGN="TOP"><FONT FACE="Courier New,Courier">
<BR>
<A name="dateAdjustments"></A><B>dateAdjustments</B></FONT><FONT FACE="Times"> ; entity type: <A HREF="shared-componentDefinitions.asp#FpML_BusinessDayAdjustments">FpML_BusinessDayAdjustments</A></FONT><FONT FACE="Times">
<BR>
<BR>The business day convention and financial business centers used for adjusting the date if it would otherwise fall on a day that is not a business day in the specified business centers.<BR>
<BR>
			
			
		</FONT><FONT FACE="Times"><I>
<BR>Source: wd-fpml-dtd-shared-3-0-2002-01-30.dtd<BR>
<BR>
</I></FONT></TD><TD VALIGN="TOP">
<BR>
<FONT FACE="Courier New,Courier">
			<A HREF="shared-componentDefinitions.asp#FpML_AdjustableDate">FpML_AdjustableDate</A>
<BR>
			<A HREF="shared-componentDefinitions.asp#FpML_AdjustableDates">FpML_AdjustableDates</A>
<BR>
		</FONT></TD>
</TR>
<TR>
<TD VALIGN="TOP"><FONT FACE="Courier New,Courier">
<BR>
<A name="dateRelativeTo"></A><B>dateRelativeTo</B></FONT><FONT FACE="Times"> ; built-in datatype: <FONT FACE="Courier New,Courier">string</FONT>
  ; coding scheme: <FONT FACE="Courier New,Courier"><i><A href="schemeDefinitions.asp#dateRelativeToScheme">dateRelativeToScheme</A></FONT></FONT><FONT FACE="Times">
 <BR>
<BR>Specifies the anchor date. This element also carries an href attribute.  The href attribute value will be a pointer style reference to the element or component elsewhere in the document where the anchor date is defined.<BR>
<BR>
			
		</FONT><FONT FACE="Times"><I>
<BR>Source: wd-fpml-dtd-shared-3-0-2002-01-30.dtd<BR>
<BR>
</I></FONT></TD><TD VALIGN="TOP">
<BR>
<FONT FACE="Courier New,Courier">
			<A HREF="shared-componentDefinitions.asp#FpML_RelativeDateOffset">FpML_RelativeDateOffset</A>
<BR>
		</FONT></TD>
</TR>
<TR>
<TD VALIGN="TOP"><FONT FACE="Courier New,Courier">
<BR>
<A name="dayCountFraction"></A><B>dayCountFraction</B></FONT><FONT FACE="Times"> ; built-in datatype: <FONT FACE="Courier New,Courier">string</FONT>
  ; coding scheme: <FONT FACE="Courier New,Courier"><i><A href="schemeDefinitions.asp#dayCountFractionScheme">dayCountFractionScheme</A></FONT></FONT><FONT FACE="Times">
 <BR>
<BR>The day count fraction.<BR>
<BR>
			
			
		</FONT><FONT FACE="Times"><I>
<BR>Source: wd-fpml-dtd-ird-3-0-2002-01-30.dtd<BR>
<BR>
</I></FONT></TD><TD VALIGN="TOP">
<BR>
<FONT FACE="Courier New,Courier">
			<A HREF="ird-componentDefinitions.asp#FpML_Calculation">FpML_Calculation</A>
<BR>
			<A HREF="ird-componentDefinitions.asp#FpML_Fra">FpML_Fra</A>
<BR>
		</FONT></TD>
</TR>
<TR>
<TD VALIGN="TOP"><FONT FACE="Courier New,Courier">
<BR>
<A name="dayType"></A><B>dayType</B></FONT><FONT FACE="Times"> ; built-in datatype: <FONT FACE="Courier New,Courier">string</FONT>
  ; coding scheme: <FONT FACE="Courier New,Courier"><i><A href="schemeDefinitions.asp#dayTypeScheme">dayTypeScheme</A></FONT></FONT><FONT FACE="Times">
 <BR>
<BR>In the case of an offset specified as a number of days, this element defines whether consideration is given as to whether a day is a good business day or not. If a day type of business days is specified then non-business days are ignored when calculating the offset. The financial business centers to use for determination of business days are implied by the context in which this element is used. This element must only be included when the offset is specified as a number of days. If the offset is zero days then the dayType element should not be included.<BR>
<BR>
			
		</FONT><FONT FACE="Times"><I>
<BR>Source: wd-fpml-dtd-shared-3-0-2002-01-30.dtd<BR>
<BR>
</I></FONT></TD><TD VALIGN="TOP">
<BR>
<FONT FACE="Courier New,Courier">
			<A HREF="shared-componentDefinitions.asp#FpML_Offset">FpML_Offset</A>
<BR>
		</FONT></TD>
</TR>
<TR>
<TD VALIGN="TOP"><FONT FACE="Courier New,Courier">
<BR>
<A name="discounting"></A><B>discounting</B></FONT><FONT FACE="Times"> ; entity type: <A HREF="ird-componentDefinitions.asp#FpML_Discounting">FpML_Discounting</A></FONT><FONT FACE="Times">
<BR>
<BR>The parameters specifying any discounting conventions that may apply. This element must only be included if discounting applies.<BR>
<BR>
			
		</FONT><FONT FACE="Times"><I>
<BR>Source: wd-fpml-dtd-ird-3-0-2002-01-30.dtd<BR>
<BR>
</I></FONT></TD><TD VALIGN="TOP">
<BR>
<FONT FACE="Courier New,Courier">
			<A HREF="ird-componentDefinitions.asp#FpML_Calculation">FpML_Calculation</A>
<BR>
		</FONT></TD>
</TR>
<TR>
<TD VALIGN="TOP"><FONT FACE="Courier New,Courier">
<BR>
<A name="discountingType"></A><B>discountingType</B></FONT><FONT FACE="Times"> ; built-in datatype: <FONT FACE="Courier New,Courier">string</FONT>
  ; coding scheme: <FONT FACE="Courier New,Courier"><i><A href="schemeDefinitions.asp#discountingTypeScheme">discountingTypeScheme</A></FONT></FONT><FONT FACE="Times">
 <BR>
<BR>The discounting method that is applicable.<BR>
<BR>
			
		</FONT><FONT FACE="Times"><I>
<BR>Source: wd-fpml-dtd-ird-3-0-2002-01-30.dtd<BR>
<BR>
</I></FONT></TD><TD VALIGN="TOP">
<BR>
<FONT FACE="Courier New,Courier">
			<A HREF="ird-componentDefinitions.asp#FpML_Discounting">FpML_Discounting</A>
<BR>
		</FONT></TD>
</TR>
<TR>
<TD VALIGN="TOP"><FONT FACE="Courier New,Courier">
<BR>
<A name="discountRate"></A><B>discountRate</B></FONT><FONT FACE="Times"> ; built-in datatype: <FONT FACE="Courier New,Courier">decimal</FONT></FONT><FONT FACE="Times">
<BR>
<BR>A discount rate, expressed as a decimal, to be used in the calculation of a discounted amount. A discount rate of 5% would be represented as 0.05.<BR>
<BR>
			
		</FONT><FONT FACE="Times"><I>
<BR>Source: wd-fpml-dtd-ird-3-0-2002-01-30.dtd<BR>
<BR>
</I></FONT></TD><TD VALIGN="TOP">
<BR>
<FONT FACE="Courier New,Courier">
			<A HREF="ird-componentDefinitions.asp#FpML_Discounting">FpML_Discounting</A>
<BR>
		</FONT></TD>
</TR>
<TR>
<TD VALIGN="TOP"><FONT FACE="Courier New,Courier">
<BR>
<A name="discountRateDayCountFraction"></A><B>discountRateDayCountFraction</B></FONT><FONT FACE="Times"> ; built-in datatype: <FONT FACE="Courier New,Courier">string</FONT>
  ; coding scheme: <FONT FACE="Courier New,Courier"><i><A href="schemeDefinitions.asp#dayCountFractionScheme">dayCountFractionScheme</A></FONT></FONT><FONT FACE="Times">
 <BR>
<BR>A discount day count fraction to be used in the calculation of a discounted amount.<BR>
<BR>
			
		</FONT><FONT FACE="Times"><I>
<BR>Source: wd-fpml-dtd-ird-3-0-2002-01-30.dtd<BR>
<BR>
</I></FONT></TD><TD VALIGN="TOP">
<BR>
<FONT FACE="Courier New,Courier">
			<A HREF="ird-componentDefinitions.asp#FpML_Discounting">FpML_Discounting</A>
<BR>
		</FONT></TD>
</TR>
<TR>
<TD VALIGN="TOP"><FONT FACE="Courier New,Courier">
<BR>
<A name="earliestExerciseTime"></A><B>earliestExerciseTime</B></FONT><FONT FACE="Times"> ; entity type: <A HREF="shared-componentDefinitions.asp#FpML_BusinessCenterTime">FpML_BusinessCenterTime</A></FONT><FONT FACE="Times">
<BR>
<BR>The earliest time at which notice of exercise can be given by the buyer to the seller (or seller's agent) i) on the expiration date, in the case of a European style option, (ii) on each bermuda option exercise date and the expiration date, in the case of a Bermudan style option and (iii) all days that are exercise business days from and including the commencement date to, and including, the expiration date, in the case of an American style option.<BR>
<BR>
			
			
			
		</FONT><FONT FACE="Times"><I>
<BR>Source: wd-fpml-dtd-shared-3-0-2002-01-30.dtd<BR>
<BR>
</I></FONT></TD><TD VALIGN="TOP">
<BR>
<FONT FACE="Courier New,Courier">
			<A HREF="shared-componentDefinitions.asp#FpML_AmericanExercise">FpML_AmericanExercise</A>
<BR>
			<A HREF="shared-componentDefinitions.asp#FpML_BermudanExercise">FpML_BermudanExercise</A>
<BR>
			<A HREF="shared-componentDefinitions.asp#FpML_EuropeanExercise">FpML_EuropeanExercise</A>
<BR>
		</FONT></TD>
</TR>
<TR>
<TD VALIGN="TOP"><FONT FACE="Courier New,Courier">
<BR>
<A name="earlyTerminationEvent"></A><B>earlyTerminationEvent</B></FONT><FONT FACE="Times"> ; entity type: <A HREF="ird-componentDefinitions.asp#FpML_EarlyTerminationEvent">FpML_EarlyTerminationEvent</A></FONT><FONT FACE="Times">
<BR>
<BR>The adjusted dates associated with an individual early termination date.<BR>
<BR>
			
		</FONT><FONT FACE="Times"><I>
<BR>Source: wd-fpml-dtd-ird-3-0-2002-01-30.dtd<BR>
<BR>
</I></FONT></TD><TD VALIGN="TOP">
<BR>
<FONT FACE="Courier New,Courier">
			<A HREF="ird-componentDefinitions.asp#FpML_OptionalEarlyTerminationAdjustedDates">FpML_OptionalEarlyTerminationAdjustedDates</A>
<BR>
		</FONT></TD>
</TR>
<TR>
<TD VALIGN="TOP"><FONT FACE="Courier New,Courier">
<BR>
<A name="earlyTerminationProvision"></A><B>earlyTerminationProvision</B></FONT><FONT FACE="Times"> ; entity type: <A HREF="ird-componentDefinitions.asp#FpML_EarlyTerminationProvision">FpML_EarlyTerminationProvision</A></FONT><FONT FACE="Times">
<BR>
<BR>Parameters specifying provisions relating to the optional and mandatory early termination of a swap transaction.<BR>
<BR>
			
		</FONT><FONT FACE="Times"><I>
<BR>Source: wd-fpml-dtd-ird-3-0-2002-01-30.dtd<BR>
<BR>
</I></FONT></TD><TD VALIGN="TOP">
<BR>
<FONT FACE="Courier New,Courier">
			<A HREF="ird-componentDefinitions.asp#FpML_Swap">FpML_Swap</A>
<BR>
		</FONT></TD>
</TR>
<TR>
<TD VALIGN="TOP"><FONT FACE="Courier New,Courier">
<BR>
<A name="effectiveDate"></A><B>effectiveDate</B></FONT><FONT FACE="Times"> ; entity type: <A HREF="shared-componentDefinitions.asp#FpML_AdjustableDate">FpML_AdjustableDate</A></FONT><FONT FACE="Times">
<BR>
<BR>The first day of the term of the trade. This day may be subject to adjustment in accordance with a business day convention.<BR>
<BR>
			
		</FONT><FONT FACE="Times"><I>
<BR>Source: wd-fpml-dtd-ird-3-0-2002-01-30.dtd<BR>
<BR>
</I></FONT></TD><TD VALIGN="TOP">
<BR>
<FONT FACE="Courier New,Courier">
			<A HREF="ird-componentDefinitions.asp#FpML_CalculationPeriodDates">FpML_CalculationPeriodDates</A>
<BR>
		</FONT></TD>
</TR>
<TR>
<TD VALIGN="TOP"><FONT FACE="Courier New,Courier">
<BR>
<A name="europeanExercise"></A><B>europeanExercise</B></FONT><FONT FACE="Times"> ; entity type: <A HREF="shared-componentDefinitions.asp#FpML_EuropeanExercise">FpML_EuropeanExercise</A></FONT><FONT FACE="Times">
<BR>
<BR>The parameters for defining the exercise period for a European style option together with any rules governing the notional amount of the underlying which can be exercised on any given exercise date and any associated exercise fees.<BR>
<BR>
			
		</FONT><FONT FACE="Times"><I>
<BR>Source: wd-fpml-dtd-shared-3-0-2002-01-30.dtd<BR>
<BR>
</I></FONT></TD><TD VALIGN="TOP">
<BR>
<FONT FACE="Courier New,Courier">
			<A HREF="ird-componentDefinitions.asp#FpML_ExerciseSelection">FpML_ExerciseSelection</A>
<BR>
		</FONT></TD>
</TR>
<TR>
<TD VALIGN="TOP"><FONT FACE="Courier New,Courier">
<BR>
<A name="exchangedCurrency1"></A><B>exchangedCurrency1</B></FONT><FONT FACE="Times"> ; entity type: <A HREF="fx-componentDefinitions.asp#FpML_CurrencyFlow">FpML_CurrencyFlow</A></FONT><FONT FACE="Times">
<BR>
<BR>This is the first of the two currency flows that define a single leg of a standard foreign exchange transaction.<BR>
<BR>
			
		</FONT><FONT FACE="Times"><I>
<BR>Source: wd-fpml-dtd-fx-3-0-2002-01-30.dtd<BR>
<BR>
</I></FONT></TD><TD VALIGN="TOP">
<BR>
<FONT FACE="Courier New,Courier">
			<A HREF="fx-componentDefinitions.asp#FpML_FXLeg">FpML_FXLeg</A>
<BR>
		</FONT></TD>
</TR>
<TR>
<TD VALIGN="TOP"><FONT FACE="Courier New,Courier">
<BR>
<A name="exchangedCurrency2"></A><B>exchangedCurrency2</B></FONT><FONT FACE="Times"> ; entity type: <A HREF="fx-componentDefinitions.asp#FpML_CurrencyFlow">FpML_CurrencyFlow</A></FONT><FONT FACE="Times">
<BR>
<BR>This is the second of the two currency flows that define a single leg of a standard foreign exchange transaction.<BR>
<BR>
			
		</FONT><FONT FACE="Times"><I>
<BR>Source: wd-fpml-dtd-fx-3-0-2002-01-30.dtd<BR>
<BR>
</I></FONT></TD><TD VALIGN="TOP">
<BR>
<FONT FACE="Courier New,Courier">
			<A HREF="fx-componentDefinitions.asp#FpML_FXLeg">FpML_FXLeg</A>
<BR>
		</FONT></TD>
</TR>
<TR>
<TD VALIGN="TOP"><FONT FACE="Courier New,Courier">
<BR>
<A name="exchangeRate"></A><B>exchangeRate</B></FONT><FONT FACE="Times"> ; entity type: <A HREF="fx-componentDefinitions.asp#FpML_FXRate">FpML_FXRate</A></FONT><FONT FACE="Times">
<BR>
<BR>The rate of exchange between the two currencies.<BR>
<BR>
			
		</FONT><FONT FACE="Times"><I>
<BR>Source: wd-fpml-dtd-fx-3-0-2002-01-30.dtd<BR>
<BR>
</I></FONT></TD><TD VALIGN="TOP">
<BR>
<FONT FACE="Courier New,Courier">
			<A HREF="fx-componentDefinitions.asp#FpML_FXLeg">FpML_FXLeg</A>
<BR>
		</FONT></TD>
</TR>
<TR>
<TD VALIGN="TOP"><FONT FACE="Courier New,Courier">
<BR>
<A name="exerciseEvent"></A><B>exerciseEvent</B></FONT><FONT FACE="Times"> ; entity type: <A HREF="ird-componentDefinitions.asp#FpML_ExerciseEvent">FpML_ExerciseEvent</A></FONT><FONT FACE="Times">
<BR>
<BR>The adjusted dates associated with an individual swaption exercise date.<BR>
<BR>
			
		</FONT><FONT FACE="Times"><I>
<BR>Source: wd-fpml-dtd-ird-3-0-2002-01-30.dtd<BR>
<BR>
</I></FONT></TD><TD VALIGN="TOP">
<BR>
<FONT FACE="Courier New,Courier">
			<A HREF="ird-componentDefinitions.asp#FpML_SwaptionAdjustedDates">FpML_SwaptionAdjustedDates</A>
<BR>
		</FONT></TD>
</TR>
<TR>
<TD VALIGN="TOP"><FONT FACE="Courier New,Courier">
<BR>
<A name="exerciseFee"></A><B>exerciseFee</B></FONT><FONT FACE="Times"> ; entity type: <A HREF="shared-componentDefinitions.asp#FpML_ExerciseFee">FpML_ExerciseFee</A></FONT><FONT FACE="Times">
<BR>
<BR>A fee to be paid on exercise. This could be represented as an amount or a rate and notional reference on which to apply the rate.<BR>
<BR>
			
		</FONT><FONT FACE="Times"><I>
<BR>Source: wd-fpml-dtd-shared-3-0-2002-01-30.dtd<BR>
<BR>
</I></FONT></TD><TD VALIGN="TOP">
<BR>
<FONT FACE="Courier New,Courier">
			<A HREF="shared-componentDefinitions.asp#FpML_EuropeanExercise">FpML_EuropeanExercise</A>
<BR>
		</FONT></TD>
</TR>
<TR>
<TD VALIGN="TOP"><FONT FACE="Courier New,Courier">
<BR>
<A name="exerciseFeeSchedule"></A><B>exerciseFeeSchedule</B></FONT><FONT FACE="Times"> ; entity type: <A HREF="shared-componentDefinitions.asp#FpML_ExerciseFeeSchedule">FpML_ExerciseFeeSchedule</A></FONT><FONT FACE="Times">
<BR>
<BR>The fees associated with an exercise date.  The fees are conditional on the exercise occurring.  The fees can be specified as actual currency amounts or as percentages of the notional amount being exercised. <BR>
<BR>
			
			
		</FONT><FONT FACE="Times"><I>
<BR>Source: wd-fpml-dtd-shared-3-0-2002-01-30.dtd<BR>
<BR>
</I></FONT></TD><TD VALIGN="TOP">
<BR>
<FONT FACE="Courier New,Courier">
			<A HREF="shared-componentDefinitions.asp#FpML_AmericanExercise">FpML_AmericanExercise</A>
<BR>
			<A HREF="shared-componentDefinitions.asp#FpML_BermudanExercise">FpML_BermudanExercise</A>
<BR>
		</FONT></TD>
</TR>
<TR>
<TD VALIGN="TOP"><FONT FACE="Courier New,Courier">
<BR>
<A name="exerciseNotice"></A><B>exerciseNotice</B></FONT><FONT FACE="Times"> ; entity type: <A HREF="shared-componentDefinitions.asp#FpML_ExerciseNotice">FpML_ExerciseNotice</A></FONT><FONT FACE="Times">
<BR>
<BR>Definition of the party to whom notice of exercise should be given.<BR>
<BR>
			
			
			
			
		</FONT><FONT FACE="Times"><I>
<BR>Source: wd-fpml-dtd-shared-3-0-2002-01-30.dtd<BR>
<BR>
</I></FONT></TD><TD VALIGN="TOP">
<BR>
<FONT FACE="Courier New,Courier">
			<A HREF="shared-componentDefinitions.asp#FpML_ManualExercise">FpML_ManualExercise</A>
<BR>
			<A HREF="ird-componentDefinitions.asp#FpML_CancelableProvision">FpML_CancelableProvision</A>
<BR>
			<A HREF="ird-componentDefinitions.asp#FpML_ExtendibleProvision">FpML_ExtendibleProvision</A>
<BR>
			<A HREF="ird-componentDefinitions.asp#FpML_OptionalEarlyTermination">FpML_OptionalEarlyTermination</A>
<BR>
		</FONT></TD>
</TR>
<TR>
<TD VALIGN="TOP"><FONT FACE="Courier New,Courier">
<BR>
<A name="exerciseNoticePartyReference"></A><B>exerciseNoticePartyReference</B></FONT><FONT FACE="Times"> ; empty element</FONT><FONT FACE="Times">
<BR>
<BR>A pointer style reference to a party identifier defined elsewhere in the document.  The party referenced is the party to which notice of exercise should be given by the buyer.<BR>
<BR>
			
		</FONT><FONT FACE="Times"><I>
<BR>Source: wd-fpml-dtd-shared-3-0-2002-01-30.dtd<BR>
<BR>
</I></FONT></TD><TD VALIGN="TOP">
<BR>
<FONT FACE="Courier New,Courier">
			<A HREF="shared-componentDefinitions.asp#FpML_ExerciseNotice">FpML_ExerciseNotice</A>
<BR>
		</FONT></TD>
</TR>
<TR>
<TD VALIGN="TOP"><FONT FACE="Courier New,Courier">
<BR>
<A name="exerciseProcedure"></A><B>exerciseProcedure</B></FONT><FONT FACE="Times"> ; entity type: <A HREF="shared-componentDefinitions.asp#FpML_ExerciseProcedure">FpML_ExerciseProcedure</A></FONT><FONT FACE="Times">
<BR>
<BR>A set of parameters defining procedures associated with the exercise.<BR>
<BR>
			
		</FONT><FONT FACE="Times"><I>
<BR>Source: wd-fpml-dtd-shared-3-0-2002-01-30.dtd<BR>
<BR>
</I></FONT></TD><TD VALIGN="TOP">
<BR>
<FONT FACE="Courier New,Courier">
			<A HREF="ird-componentDefinitions.asp#FpML_Swaption">FpML_Swaption</A>
<BR>
		</FONT></TD>
</TR>
<TR>
<TD VALIGN="TOP"><FONT FACE="Courier New,Courier">
<BR>
<A name="exerciseStyle"></A><B>exerciseStyle</B></FONT><FONT FACE="Times"> ; built-in datatype: <FONT FACE="Courier New,Courier">string</FONT>
  ; coding scheme: <FONT FACE="Courier New,Courier"><i><A href="schemeDefinitions.asp#exerciseStyleScheme">exerciseStyleScheme</A></FONT></FONT><FONT FACE="Times">
 <BR>
<BR>The manner in which the option can be exercised.<BR>
<BR>
			
			
		</FONT><FONT FACE="Times"><I>
<BR>Source: wd-fpml-dtd-fx-3-0-2002-01-30.dtd<BR>
<BR>
</I></FONT></TD><TD VALIGN="TOP">
<BR>
<FONT FACE="Courier New,Courier">
			<A HREF="fx-componentDefinitions.asp#FpML_FXOptionLeg">FpML_FXOptionLeg</A>
<BR>
			<A HREF="fx-componentDefinitions.asp#FpML_FXAverageRateOption">FpML_FXAverageRateOption</A>
<BR>
		</FONT></TD>
</TR>
<TR>
<TD VALIGN="TOP"><FONT FACE="Courier New,Courier">
<BR>
<A name="expirationDate"></A><B>expirationDate</B></FONT><FONT FACE="Times"> ; entity type: <A HREF="shared-componentDefinitions.asp#FpML_AdjustableOrRelativeDate">FpML_AdjustableOrRelativeDate</A></FONT><FONT FACE="Times">
<BR>
<BR>The last day within an exercise period for an American style option. For a European style option it is the only day within the exercise period.<BR>
<BR>
			
			
		</FONT><FONT FACE="Times"><I>
<BR>Source: wd-fpml-dtd-shared-3-0-2002-01-30.dtd<BR>
<BR>
</I></FONT></TD><TD VALIGN="TOP">
<BR>
<FONT FACE="Courier New,Courier">
			<A HREF="shared-componentDefinitions.asp#FpML_AmericanExercise">FpML_AmericanExercise</A>
<BR>
			<A HREF="shared-componentDefinitions.asp#FpML_EuropeanExercise">FpML_EuropeanExercise</A>
<BR>
		</FONT></TD>
</TR>
<TR>
<TD VALIGN="TOP"><FONT FACE="Courier New,Courier">
<BR>
<A name="expirationTime"></A><B>expirationTime</B></FONT><FONT FACE="Times"> ; entity type: <A HREF="shared-componentDefinitions.asp#FpML_BusinessCenterTime">FpML_BusinessCenterTime</A></FONT><FONT FACE="Times">
<BR>
<BR>The latest time for expiration on expirationDate.<BR>
<BR>
			
			
			
		</FONT><FONT FACE="Times"><I>
<BR>Source: wd-fpml-dtd-shared-3-0-2002-01-30.dtd<BR>
<BR>
</I></FONT></TD><TD VALIGN="TOP">
<BR>
<FONT FACE="Courier New,Courier">
			<A HREF="shared-componentDefinitions.asp#FpML_AmericanExercise">FpML_AmericanExercise</A>
<BR>
			<A HREF="shared-componentDefinitions.asp#FpML_BermudanExercise">FpML_BermudanExercise</A>
<BR>
			<A HREF="shared-componentDefinitions.asp#FpML_EuropeanExercise">FpML_EuropeanExercise</A>
<BR>
		</FONT></TD>
</TR>
<TR>
<TD VALIGN="TOP"><FONT FACE="Courier New,Courier">
<BR>
<A name="expiryDate"></A><B>expiryDate</B></FONT><FONT FACE="Times"> ; built-in datatype: <FONT FACE="Courier New,Courier">date</FONT></FONT><FONT FACE="Times">
<BR>
<BR>Represents a standard expiry date as defined for an FX OTC option.<BR>
<BR>
			
		</FONT><FONT FACE="Times"><I>
<BR>Source: wd-fpml-dtd-fx-3-0-2002-01-30.dtd<BR>
<BR>
</I></FONT></TD><TD VALIGN="TOP">
<BR>
<FONT FACE="Courier New,Courier">
			<A HREF="fx-componentDefinitions.asp#FpML_ExpiryDateTime">FpML_ExpiryDateTime</A>
<BR>
		</FONT></TD>
</TR>
<TR>
<TD VALIGN="TOP"><FONT FACE="Courier New,Courier">
<BR>
<A name="expiryDateTime"></A><B>expiryDateTime</B></FONT><FONT FACE="Times"> ; entity type: <A HREF="fx-componentDefinitions.asp#FpML_ExpiryDateTime">FpML_ExpiryDateTime</A></FONT><FONT FACE="Times">
<BR>
<BR>The date and time in a location of the option expiry. In the case of american options this is the latest possible expiry date and time.<BR>
<BR>
			
			
			
		</FONT><FONT FACE="Times"><I>
<BR>Source: wd-fpml-dtd-fx-3-0-2002-01-30.dtd<BR>
<BR>
</I></FONT></TD><TD VALIGN="TOP">
<BR>
<FONT FACE="Courier New,Courier">
			<A HREF="fx-componentDefinitions.asp#FpML_FXOptionLeg">FpML_FXOptionLeg</A>
<BR>
			<A HREF="fx-componentDefinitions.asp#FpML_FXDigitalOption">FpML_FXDigitalOption</A>
<BR>
			<A HREF="fx-componentDefinitions.asp#FpML_FXAverageRateOption">FpML_FXAverageRateOption</A>
<BR>
		</FONT></TD>
</TR>
<TR>
<TD VALIGN="TOP"><FONT FACE="Courier New,Courier">
<BR>
<A name="extendibleProvision"></A><B>extendibleProvision</B></FONT><FONT FACE="Times"> ; entity type: <A HREF="ird-componentDefinitions.asp#FpML_ExtendibleProvision">FpML_ExtendibleProvision</A></FONT><FONT FACE="Times">
<BR>
<BR>A provision that allows the specification of an embedded option within a swap giving the buyer of the option the right to extend the swap, in whole or in part, to the extended termination date.<BR>
<BR>
			
		</FONT><FONT FACE="Times"><I>
<BR>Source: wd-fpml-dtd-ird-3-0-2002-01-30.dtd<BR>
<BR>
</I></FONT></TD><TD VALIGN="TOP">
<BR>
<FONT FACE="Courier New,Courier">
			<A HREF="ird-componentDefinitions.asp#FpML_Swap">FpML_Swap</A>
<BR>
		</FONT></TD>
</TR>
<TR>
<TD VALIGN="TOP"><FONT FACE="Courier New,Courier">
<BR>
<A name="extendibleProvisionAdjustedDates"></A><B>extendibleProvisionAdjustedDates</B></FONT><FONT FACE="Times"> ; entity type: <A HREF="ird-componentDefinitions.asp#FpML_ExtendibleProvisionAdjustedDates">FpML_ExtendibleProvisionAdjustedDates</A></FONT><FONT FACE="Times">
<BR>
<BR>The adjusted dates associated with a extendible provision. These dates have been adjusted for any applicable business day convention.<BR>
<BR>
			
		</FONT><FONT FACE="Times"><I>
<BR>Source: wd-fpml-dtd-ird-3-0-2002-01-30.dtd<BR>
<BR>
</I></FONT></TD><TD VALIGN="TOP">
<BR>
<FONT FACE="Courier New,Courier">
			<A HREF="ird-componentDefinitions.asp#FpML_ExtendibleProvision">FpML_ExtendibleProvision</A>
<BR>
		</FONT></TD>
</TR>
<TR>
<TD VALIGN="TOP"><FONT FACE="Courier New,Courier">
<BR>
<A name="extensionEvent"></A><B>extensionEvent</B></FONT><FONT FACE="Times"> ; entity type: <A HREF="ird-componentDefinitions.asp#FpML_ExtensionEvent">FpML_ExtensionEvent</A></FONT><FONT FACE="Times">
<BR>
<BR>The adjusted dates associated with a single extendible exercise date.<BR>
<BR>
			
		</FONT><FONT FACE="Times"><I>
<BR>Source: wd-fpml-dtd-ird-3-0-2002-01-30.dtd<BR>
<BR>
</I></FONT></TD><TD VALIGN="TOP">
<BR>
<FONT FACE="Courier New,Courier">
			<A HREF="ird-componentDefinitions.asp#FpML_ExtendibleProvisionAdjustedDates">FpML_ExtendibleProvisionAdjustedDates</A>
<BR>
		</FONT></TD>
</TR>
<TR>
<TD VALIGN="TOP"><FONT FACE="Courier New,Courier">
<BR>
<A name="faceOnCurrency"></A><B>faceOnCurrency</B></FONT><FONT FACE="Times"> ; built-in datatype: <FONT FACE="Courier New,Courier">string</FONT>
  ; coding scheme: <FONT FACE="Courier New,Courier"><i><A href="schemeDefinitions.asp#currencyScheme">currencyScheme</A></FONT></FONT><FONT FACE="Times">
 <BR>
<BR>Either the callCurrencyAmount or the putCurrencyAmount defined elsewhere in the document.The currency reference denotes the face currency as the option was quoted (as opposed to the option currency).<BR>
<BR>
			
		</FONT><FONT FACE="Times"><I>
<BR>Source: wd-fpml-dtd-fx-3-0-2002-01-30.dtd<BR>
<BR>
</I></FONT></TD><TD VALIGN="TOP">
<BR>
<FONT FACE="Courier New,Courier">
			<A HREF="fx-componentDefinitions.asp#FpML_QuotedAs">FpML_QuotedAs</A>
<BR>
		</FONT></TD>
</TR>
<TR>
<TD VALIGN="TOP"><FONT FACE="Courier New,Courier">
<BR>
<A name="fallbackExercise"></A><B>fallbackExercise</B></FONT><FONT FACE="Times"> ; built-in datatype: <FONT FACE="Courier New,Courier">boolean</FONT></FONT><FONT FACE="Times">
<BR>
<BR>If fallback exercise is specified then the notional amount of the underlying swap, not previously exercised under the swaption, will be automatically exercised at the expiration time on the expiration date if at such time the buyer is in-the-money, provided that the difference between the settlement rate and the fixed rate under the relevant underlying swap is not less than one tenth of a percentage point (0.10% or 0.001). The term In-the-money is assumed to have the meaning defined in the 2000 ISDA Definitions, Section 17.4. In-the-money.<BR>
<BR>
			
		</FONT><FONT FACE="Times"><I>
<BR>Source: wd-fpml-dtd-shared-3-0-2002-01-30.dtd<BR>
<BR>
</I></FONT></TD><TD VALIGN="TOP">
<BR>
<FONT FACE="Courier New,Courier">
			<A HREF="shared-componentDefinitions.asp#FpML_ManualExercise">FpML_ManualExercise</A>
<BR>
		</FONT></TD>
</TR>
<TR>
<TD VALIGN="TOP"><FONT FACE="Courier New,Courier">
<BR>
<A name="feeAmount"></A><B>feeAmount</B></FONT><FONT FACE="Times"> ; built-in datatype: <FONT FACE="Courier New,Courier">decimal</FONT></FONT><FONT FACE="Times">
<BR>
<BR>The amount of fee to be paid on exercise. The currency of this fee is the currency of the referenced notional<BR>
<BR>
			
		</FONT><FONT FACE="Times"><I>
<BR>Source: wd-fpml-dtd-shared-3-0-2002-01-30.dtd<BR>
<BR>
</I></FONT></TD><TD VALIGN="TOP">
<BR>
<FONT FACE="Courier New,Courier">
			<A HREF="shared-componentDefinitions.asp#FpML_ExerciseFee">FpML_ExerciseFee</A>
<BR>
		</FONT></TD>
</TR>
<TR>
<TD VALIGN="TOP"><FONT FACE="Courier New,Courier">
<BR>
<A name="feeAmountSchedule"></A><B>feeAmountSchedule</B></FONT><FONT FACE="Times"> ; entity type: <A HREF="shared-componentDefinitions.asp#FpML_AmountSchedule">FpML_AmountSchedule</A></FONT><FONT FACE="Times">
<BR>
<BR>A schedule of fee amounts to be paid on exercise. The currency of this fee is the currency of the referenced notional<BR>
<BR>
			
		</FONT><FONT FACE="Times"><I>
<BR>Source: wd-fpml-dtd-shared-3-0-2002-01-30.dtd<BR>
<BR>
</I></FONT></TD><TD VALIGN="TOP">
<BR>
<FONT FACE="Courier New,Courier">
			<A HREF="shared-componentDefinitions.asp#FpML_ExerciseFeeSchedule">FpML_ExerciseFeeSchedule</A>
<BR>
		</FONT></TD>
</TR>
<TR>
<TD VALIGN="TOP"><FONT FACE="Courier New,Courier">
<BR>
<A name="feePaymentDate"></A><B>feePaymentDate</B></FONT><FONT FACE="Times"> ; entity type: <A HREF="shared-componentDefinitions.asp#FpML_RelativeDateOffset">FpML_RelativeDateOffset</A></FONT><FONT FACE="Times">
<BR>
<BR>The date on which exercise fees will be paid.  It can be specified as a relative date.<BR>
<BR>
			
			
		</FONT><FONT FACE="Times"><I>
<BR>Source: wd-fpml-dtd-shared-3-0-2002-01-30.dtd<BR>
<BR>
</I></FONT></TD><TD VALIGN="TOP">
<BR>
<FONT FACE="Courier New,Courier">
			<A HREF="shared-componentDefinitions.asp#FpML_ExerciseFee">FpML_ExerciseFee</A>
<BR>
			<A HREF="shared-componentDefinitions.asp#FpML_ExerciseFeeSchedule">FpML_ExerciseFeeSchedule</A>
<BR>
		</FONT></TD>
</TR>
<TR>
<TD VALIGN="TOP"><FONT FACE="Courier New,Courier">
<BR>
<A name="feeRate"></A><B>feeRate</B></FONT><FONT FACE="Times"> ; built-in datatype: <FONT FACE="Courier New,Courier">decimal</FONT></FONT><FONT FACE="Times">
<BR>
<BR>A fee represented as a percentage of some referenced notional<BR>
<BR>
			
		</FONT><FONT FACE="Times"><I>
<BR>Source: wd-fpml-dtd-shared-3-0-2002-01-30.dtd<BR>
<BR>
</I></FONT></TD><TD VALIGN="TOP">
<BR>
<FONT FACE="Courier New,Courier">
			<A HREF="shared-componentDefinitions.asp#FpML_ExerciseFee">FpML_ExerciseFee</A>
<BR>
		</FONT></TD>
</TR>
<TR>
<TD VALIGN="TOP"><FONT FACE="Courier New,Courier">
<BR>
<A name="feeRateSchedule"></A><B>feeRateSchedule</B></FONT><FONT FACE="Times"> ; entity type: <A HREF="shared-componentDefinitions.asp#FpML_Schedule">FpML_Schedule</A></FONT><FONT FACE="Times">
<BR>
<BR>A schedule of rates used to calculate an exercise fee based on the referenced notional.<BR>
<BR>
			
		</FONT><FONT FACE="Times"><I>
<BR>Source: wd-fpml-dtd-shared-3-0-2002-01-30.dtd<BR>
<BR>
</I></FONT></TD><TD VALIGN="TOP">
<BR>
<FONT FACE="Courier New,Courier">
			<A HREF="shared-componentDefinitions.asp#FpML_ExerciseFeeSchedule">FpML_ExerciseFeeSchedule</A>
<BR>
		</FONT></TD>
</TR>
<TR>
<TD VALIGN="TOP"><FONT FACE="Courier New,Courier">
<BR>
<A name="finalExchange"></A><B>finalExchange</B></FONT><FONT FACE="Times"> ; built-in datatype: <FONT FACE="Courier New,Courier">boolean</FONT></FONT><FONT FACE="Times">
<BR>
<BR>A true/false flag to indicate whether there is a final exchange of principal on the termination date.<BR>
<BR>
			
		</FONT><FONT FACE="Times"><I>
<BR>Source: wd-fpml-dtd-ird-3-0-2002-01-30.dtd<BR>
<BR>
</I></FONT></TD><TD VALIGN="TOP">
<BR>
<FONT FACE="Courier New,Courier">
			<A HREF="ird-componentDefinitions.asp#FpML_PrincipalExchanges">FpML_PrincipalExchanges</A>
<BR>
		</FONT></TD>
</TR>
<TR>
<TD VALIGN="TOP"><FONT FACE="Courier New,Courier">
<BR>
<A name="finalRateRounding"></A><B>finalRateRounding</B></FONT><FONT FACE="Times"> ; entity type: <A HREF="shared-componentDefinitions.asp#FpML_Rounding">FpML_Rounding</A></FONT><FONT FACE="Times">
<BR>
<BR>The rounding convention to apply to the final rate used in determination of a calculation period amount.<BR>
<BR>
			
		</FONT><FONT FACE="Times"><I>
<BR>Source: wd-fpml-dtd-ird-3-0-2002-01-30.dtd<BR>
<BR>
</I></FONT></TD><TD VALIGN="TOP">
<BR>
<FONT FACE="Courier New,Courier">
			<A HREF="ird-componentDefinitions.asp#FpML_FloatingRateCalculation">FpML_FloatingRateCalculation</A>
<BR>
		</FONT></TD>
</TR>
<TR>
<TD VALIGN="TOP"><FONT FACE="Courier New,Courier">
<BR>
<A name="finalStub"></A><B>finalStub</B></FONT><FONT FACE="Times"> ; entity type: <A HREF="ird-componentDefinitions.asp#FpML_Stub">FpML_Stub</A></FONT><FONT FACE="Times">
<BR>
<BR>Specifies how the final stub amount is calculated. A single floating rate tenor different to that used for the regular part of the calculation periods schedule may be specified, or two floating tenors may be specified. If two floating rate tenors are specified then Linear Interpolation (in accordance with the 2000 ISDA Definitions, Section 8.3. Interpolation) is assumed to apply. Alternatively, an actual known stub rate or stub amount may be specified.<BR>
<BR>
			
		</FONT><FONT FACE="Times"><I>
<BR>Source: wd-fpml-dtd-ird-3-0-2002-01-30.dtd<BR>
<BR>
</I></FONT></TD><TD VALIGN="TOP">
<BR>
<FONT FACE="Courier New,Courier">
			<A HREF="ird-componentDefinitions.asp#FpML_StubCalculationPeriodAmount">FpML_StubCalculationPeriodAmount</A>
<BR>
		</FONT></TD>
</TR>
<TR>
<TD VALIGN="TOP"><FONT FACE="Courier New,Courier">
<BR>
<A name="firstNotionalStepDate"></A><B>firstNotionalStepDate</B></FONT><FONT FACE="Times"> ; built-in datatype: <FONT FACE="Courier New,Courier">date</FONT></FONT><FONT FACE="Times">
<BR>
<BR>The unadjusted calculation period start date of the first change in notional. This day may be subject to adjustment in accordance with any adjustments specified in calculationPeriodDatesAdjustments.<BR>
<BR>
			
		</FONT><FONT FACE="Times"><I>
<BR>Source: wd-fpml-dtd-ird-3-0-2002-01-30.dtd<BR>
<BR>
</I></FONT></TD><TD VALIGN="TOP">
<BR>
<FONT FACE="Courier New,Courier">
			<A HREF="ird-componentDefinitions.asp#FpML_NotionalStepRule">FpML_NotionalStepRule</A>
<BR>
		</FONT></TD>
</TR>
<TR>
<TD VALIGN="TOP"><FONT FACE="Courier New,Courier">
<BR>
<A name="firstPaymentDate"></A><B>firstPaymentDate</B></FONT><FONT FACE="Times"> ; built-in datatype: <FONT FACE="Courier New,Courier">date</FONT></FONT><FONT FACE="Times">
<BR>
<BR>The first unadjusted payment date. This day may be subject to adjustment in accordance with any business day convention specified in paymentDatesAdjustments. This element must only be included if there is an initial stub. This date will normally correspond to an unadjusted calculation period start or end date. This is true even if early or delayed payment is specified to be applicable since the actual first payment date will be the specified number of days before or after the applicable adjusted calculation period start or end date with the resulting payment date then being adjusted in accordance with any business day convention specified in paymentDatesAdjustments.<BR>
<BR>
			
		</FONT><FONT FACE="Times"><I>
<BR>Source: wd-fpml-dtd-ird-3-0-2002-01-30.dtd<BR>
<BR>
</I></FONT></TD><TD VALIGN="TOP">
<BR>
<FONT FACE="Courier New,Courier">
			<A HREF="ird-componentDefinitions.asp#FpML_PaymentDates">FpML_PaymentDates</A>
<BR>
		</FONT></TD>
</TR>
<TR>
<TD VALIGN="TOP"><FONT FACE="Courier New,Courier">
<BR>
<A name="firstPeriodStartDate"></A><B>firstPeriodStartDate</B></FONT><FONT FACE="Times"> ; entity type: <A HREF="shared-componentDefinitions.asp#FpML_AdjustableDate">FpML_AdjustableDate</A></FONT><FONT FACE="Times">
<BR>
<BR>The start date of the first calculation period if the date falls before the effective date. It must only be specified if it is not equal to the effective date. This day may be subject to adjustment in accordance with a business day convention.<BR>
<BR>
			
		</FONT><FONT FACE="Times"><I>
<BR>Source: wd-fpml-dtd-ird-3-0-2002-01-30.dtd<BR>
<BR>
</I></FONT></TD><TD VALIGN="TOP">
<BR>
<FONT FACE="Courier New,Courier">
			<A HREF="ird-componentDefinitions.asp#FpML_CalculationPeriodDates">FpML_CalculationPeriodDates</A>
<BR>
		</FONT></TD>
</TR>
<TR>
<TD VALIGN="TOP"><FONT FACE="Courier New,Courier">
<BR>
<A name="firstRegularPeriodStartDate"></A><B>firstRegularPeriodStartDate</B></FONT><FONT FACE="Times"> ; built-in datatype: <FONT FACE="Courier New,Courier">date</FONT></FONT><FONT FACE="Times">
<BR>
<BR>The start date of the regular part of the calculation period schedule. It must only be specified if there is an initial stub calculation period. This day may be subject to adjustment in accordance with any adjustments specified in calculationPeriodDatesAdjustments.<BR>
<BR>
			
		</FONT><FONT FACE="Times"><I>
<BR>Source: wd-fpml-dtd-ird-3-0-2002-01-30.dtd<BR>
<BR>
</I></FONT></TD><TD VALIGN="TOP">
<BR>
<FONT FACE="Courier New,Courier">
			<A HREF="ird-componentDefinitions.asp#FpML_CalculationPeriodDates">FpML_CalculationPeriodDates</A>
<BR>
		</FONT></TD>
</TR>
<TR>
<TD VALIGN="TOP"><FONT FACE="Courier New,Courier">
<BR>
<A name="fixedPaymentAmount"></A><B>fixedPaymentAmount</B></FONT><FONT FACE="Times"> ; built-in datatype: <FONT FACE="Courier New,Courier">decimal</FONT></FONT><FONT FACE="Times">
<BR>
<BR>A known fixed payment amount.<BR>
<BR>
			
		</FONT><FONT FACE="Times"><I>
<BR>Source: wd-fpml-dtd-ird-3-0-2002-01-30.dtd<BR>
<BR>
</I></FONT></TD><TD VALIGN="TOP">
<BR>
<FONT FACE="Courier New,Courier">
			<A HREF="ird-componentDefinitions.asp#FpML_PaymentCalculationPeriod">FpML_PaymentCalculationPeriod</A>
<BR>
		</FONT></TD>
</TR>
<TR>
<TD VALIGN="TOP"><FONT FACE="Courier New,Courier">
<BR>
<A name="fixedRate"></A><B>fixedRate</B></FONT><FONT FACE="Times"> ; built-in datatype: <FONT FACE="Courier New,Courier">decimal</FONT></FONT><FONT FACE="Times">
<BR>
<BR>The calculation period fixed rate. A per annum rate, expressed as a decimal. A fixed rate of 5% would be represented as 0.05.<BR>
<BR>
			
			
		</FONT><FONT FACE="Times"><I>
<BR>Source: wd-fpml-dtd-ird-3-0-2002-01-30.dtd<BR>
<BR>
</I></FONT></TD><TD VALIGN="TOP">
<BR>
<FONT FACE="Courier New,Courier">
			<A HREF="ird-componentDefinitions.asp#FpML_CalculationPeriod">FpML_CalculationPeriod</A>
<BR>
			<A HREF="ird-componentDefinitions.asp#FpML_Fra">FpML_Fra</A>
<BR>
		</FONT></TD>
</TR>
<TR>
<TD VALIGN="TOP"><FONT FACE="Courier New,Courier">
<BR>
<A name="fixedRateSchedule"></A><B>fixedRateSchedule</B></FONT><FONT FACE="Times"> ; entity type: <A HREF="shared-componentDefinitions.asp#FpML_Schedule">FpML_Schedule</A></FONT><FONT FACE="Times">
<BR>
<BR>The fixed rate or fixed rate schedule expressed as explicit fixed rates and dates.  In the case of a schedule, the step dates may be subject to adjustment in accordance with any adjustments specified in calculationPeriodDatesAdjustments.<BR>
<BR>
			
		</FONT><FONT FACE="Times"><I>
<BR>Source: wd-fpml-dtd-ird-3-0-2002-01-30.dtd<BR>
<BR>
</I></FONT></TD><TD VALIGN="TOP">
<BR>
<FONT FACE="Courier New,Courier">
			<A HREF="ird-componentDefinitions.asp#FpML_Calculation">FpML_Calculation</A>
<BR>
		</FONT></TD>
</TR>
<TR>
<TD VALIGN="TOP"><FONT FACE="Courier New,Courier">
<BR>
<A name="fixing"></A><B>fixing</B></FONT><FONT FACE="Times"> ; entity type: <A HREF="fx-componentDefinitions.asp#FpML_FXFixing">FpML_FXFixing</A></FONT><FONT FACE="Times">
<BR>
<BR>Specifies the source for and timing of a fixing of an exchange rate.  This is used in the agreement of non-deliverable forward trades as well as various types of FX OTC options that require observations against a particular rate.<BR>
<BR>
			
		</FONT><FONT FACE="Times"><I>
<BR>Source: wd-fpml-dtd-fx-3-0-2002-01-30.dtd<BR>
<BR>
</I></FONT></TD><TD VALIGN="TOP">
<BR>
<FONT FACE="Courier New,Courier">
			<A HREF="fx-componentDefinitions.asp#FpML_FXCashSettlement">FpML_FXCashSettlement</A>
<BR>
		</FONT></TD>
</TR>
<TR>
<TD VALIGN="TOP"><FONT FACE="Courier New,Courier">
<BR>
<A name="fixingDate"></A><B>fixingDate</B></FONT><FONT FACE="Times"> ; built-in datatype: <FONT FACE="Courier New,Courier">date</FONT></FONT><FONT FACE="Times">
<BR>
<BR>Describes the specific date when a non-deliverable forward or non-deliverable option will "fix" against a particular rate, which will be used to compute the ultimate cash settlement.<BR>
<BR>
			
		</FONT><FONT FACE="Times"><I>
<BR>Source: wd-fpml-dtd-fx-3-0-2002-01-30.dtd<BR>
<BR>
</I></FONT></TD><TD VALIGN="TOP">
<BR>
<FONT FACE="Courier New,Courier">
			<A HREF="fx-componentDefinitions.asp#FpML_FXFixing">FpML_FXFixing</A>
<BR>
		</FONT></TD>
</TR>
<TR>
<TD VALIGN="TOP"><FONT FACE="Courier New,Courier">
<BR>
<A name="fixingDateOffset"></A><B>fixingDateOffset</B></FONT><FONT FACE="Times"> ; entity type: <A HREF="shared-componentDefinitions.asp#FpML_RelativeDateOffset">FpML_RelativeDateOffset</A></FONT><FONT FACE="Times">
<BR>
<BR>Specifies the fixing date relative to the reset date in terms of a business days offset and an associated set of financial business centers. Normally these offset calculation rules will be those specified in the ISDA definition for the relevant floating rate index (ISDA's Floating Rate Option). However, non-standard offset calculation rules may apply for a trade if mutually agreed by the principal parties to the transaction. The href attribute on the dateRelativeTo element should reference the id attribute on the adjustedEffectiveDate element.<BR>
<BR>
			
		</FONT><FONT FACE="Times"><I>
<BR>Source: wd-fpml-dtd-ird-3-0-2002-01-30.dtd<BR>
<BR>
</I></FONT></TD><TD VALIGN="TOP">
<BR>
<FONT FACE="Courier New,Courier">
			<A HREF="ird-componentDefinitions.asp#FpML_Fra">FpML_Fra</A>
<BR>
		</FONT></TD>
</TR>
<TR>
<TD VALIGN="TOP"><FONT FACE="Courier New,Courier">
<BR>
<A name="fixingDates"></A><B>fixingDates</B></FONT><FONT FACE="Times"> ; entity type: <A HREF="shared-componentDefinitions.asp#FpML_RelativeDateOffset">FpML_RelativeDateOffset</A></FONT><FONT FACE="Times">
<BR>
<BR>Specifies the fixing date relative to each reset date in terms of a business days offset and an associated set of financial business centers.  Normally these offset calculation rules will be those specified in the ISDA definition for the relevant floating rate index (ISDA's Floating Rate Option). However, non-standard offset calculation rules may apply for a trade if mutually agreed by the principal parties to the transaction. The href attribute on the dateRelativeTo element should reference the id attribute on the resetDates element.<BR>
<BR>
			
		</FONT><FONT FACE="Times"><I>
<BR>Source: wd-fpml-dtd-ird-3-0-2002-01-30.dtd<BR>
<BR>
</I></FONT></TD><TD VALIGN="TOP">
<BR>
<FONT FACE="Courier New,Courier">
			<A HREF="ird-componentDefinitions.asp#FpML_ResetDates">FpML_ResetDates</A>
<BR>
		</FONT></TD>
</TR>
<TR>
<TD VALIGN="TOP"><FONT FACE="Courier New,Courier">
<BR>
<A name="fixingTime"></A><B>fixingTime</B></FONT><FONT FACE="Times"> ; entity type: <A HREF="shared-componentDefinitions.asp#FpML_BusinessCenterTime">FpML_BusinessCenterTime</A></FONT><FONT FACE="Times">
<BR>
<BR>The time at which the spot currency exchange rate will be observed.  It is specified as a time in a specific business center, e.g. 11:00 am London time.<BR>
<BR>
			
			
			
		</FONT><FONT FACE="Times"><I>
<BR>Source: wd-fpml-dtd-shared-3-0-2002-01-30.dtd<BR>
<BR>
</I></FONT></TD><TD VALIGN="TOP">
<BR>
<FONT FACE="Courier New,Courier">
			<A HREF="shared-componentDefinitions.asp#FpML_FxSpotRateSource">FpML_FxSpotRateSource</A>
<BR>
			<A HREF="fx-componentDefinitions.asp#FpML_FXFixing">FpML_FXFixing</A>
<BR>
			<A HREF="fx-componentDefinitions.asp#FpML_FXAverageRateOption">FpML_FXAverageRateOption</A>
<BR>
		</FONT></TD>
</TR>
<TR>
<TD VALIGN="TOP"><FONT FACE="Courier New,Courier">
<BR>
<A name="floatingRate"></A><B>floatingRate</B></FONT><FONT FACE="Times"> ; entity type: <A HREF="ird-componentDefinitions.asp#FpML_FloatingRate">FpML_FloatingRate</A></FONT><FONT FACE="Times">
<BR>
<BR>The rates to be applied to the initial or final stub may be the linear interpolation of two different rates. While the majority of the time, the rate indices will be the same as that specified in the stream and only the tenor itself will be different, it is possible to specify two different rates. For example, a 2 month stub period may use the linear interpolation of a 1 month and 3 month rate. The different rates would be specified in this component. Note that a maximum of two rates can be specified. If a stub period uses the same floating rate index, including tenor, as the regular calculation periods then this should not be specified again within this component, i.e. the stub calculation period amount component may not need to be specified even if there is an initial or final stub period. If a stub period uses a different floating rate index compared to the regular calculation periods then this should be specified within this component. If specified here, they are likely to have id attributes, allowing them to be referenced from within the cashflows component.<BR>
<BR>
			
		</FONT><FONT FACE="Times"><I>
<BR>Source: wd-fpml-dtd-ird-3-0-2002-01-30.dtd<BR>
<BR>
</I></FONT></TD><TD VALIGN="TOP">
<BR>
<FONT FACE="Courier New,Courier">
			<A HREF="ird-componentDefinitions.asp#FpML_Stub">FpML_Stub</A>
<BR>
		</FONT></TD>
</TR>
<TR>
<TD VALIGN="TOP"><FONT FACE="Courier New,Courier">
<BR>
<A name="floatingRateCalculation"></A><B>floatingRateCalculation</B></FONT><FONT FACE="Times"> ; entity type: <A HREF="ird-componentDefinitions.asp#FpML_FloatingRateCalculation">FpML_FloatingRateCalculation</A></FONT><FONT FACE="Times">
<BR>
<BR>The floating rate calculation definitions.<BR>
<BR>
			
		</FONT><FONT FACE="Times"><I>
<BR>Source: wd-fpml-dtd-ird-3-0-2002-01-30.dtd<BR>
<BR>
</I></FONT></TD><TD VALIGN="TOP">
<BR>
<FONT FACE="Courier New,Courier">
			<A HREF="ird-componentDefinitions.asp#FpML_Calculation">FpML_Calculation</A>
<BR>
		</FONT></TD>
</TR>
<TR>
<TD VALIGN="TOP"><FONT FACE="Courier New,Courier">
<BR>
<A name="floatingRateDefinition"></A><B>floatingRateDefinition</B></FONT><FONT FACE="Times"> ; entity type: <A HREF="ird-componentDefinitions.asp#FpML_FloatingRateDefinition">FpML_FloatingRateDefinition</A></FONT><FONT FACE="Times">
<BR>
<BR>The floating rate reset information for the calculation period.<BR>
<BR>
			
		</FONT><FONT FACE="Times"><I>
<BR>Source: wd-fpml-dtd-ird-3-0-2002-01-30.dtd<BR>
<BR>
</I></FONT></TD><TD VALIGN="TOP">
<BR>
<FONT FACE="Courier New,Courier">
			<A HREF="ird-componentDefinitions.asp#FpML_CalculationPeriod">FpML_CalculationPeriod</A>
<BR>
		</FONT></TD>
</TR>
<TR>
<TD VALIGN="TOP"><FONT FACE="Courier New,Courier">
<BR>
<A name="floatingRateIndex"></A><B>floatingRateIndex</B></FONT><FONT FACE="Times"> ; built-in datatype: <FONT FACE="Courier New,Courier">string</FONT>
  ; coding scheme: <FONT FACE="Courier New,Courier"><i><A href="schemeDefinitions.asp#floatingRateIndexScheme">floatingRateIndexScheme</A></FONT></FONT><FONT FACE="Times">
 <BR>
<BR>The ISDA Floating Rate Option, i.e. the floating rate index.<BR>
<BR>
			
			
		</FONT><FONT FACE="Times"><I>
<BR>Source: wd-fpml-dtd-ird-3-0-2002-01-30.dtd<BR>
<BR>
</I></FONT></TD><TD VALIGN="TOP">
<BR>
<FONT FACE="Courier New,Courier">
			<A HREF="ird-componentDefinitions.asp#FpML_FloatingRate">FpML_FloatingRate</A>
<BR>
			<A HREF="ird-componentDefinitions.asp#FpML_Fra">FpML_Fra</A>
<BR>
		</FONT></TD>
</TR>
<TR>
<TD VALIGN="TOP"><FONT FACE="Courier New,Courier">
<BR>
<A name="floatingRateMultiplier"></A><B>floatingRateMultiplier</B></FONT><FONT FACE="Times"> ; built-in datatype: <FONT FACE="Courier New,Courier">decimal</FONT></FONT><FONT FACE="Times">
<BR>
<BR>A rate multiplier to apply to the floating rate. The multiplier can be a positive or negative decimal. This element should only be included if the multiplier is not equal to 1 (one).<BR>
<BR>
			
		</FONT><FONT FACE="Times"><I>
<BR>Source: wd-fpml-dtd-ird-3-0-2002-01-30.dtd<BR>
<BR>
</I></FONT></TD><TD VALIGN="TOP">
<BR>
<FONT FACE="Courier New,Courier">
			<A HREF="ird-componentDefinitions.asp#FpML_FloatingRateDefinition">FpML_FloatingRateDefinition</A>
<BR>
		</FONT></TD>
</TR>
<TR>
<TD VALIGN="TOP"><FONT FACE="Courier New,Courier">
<BR>
<A name="floatingRateMultiplierSchedule"></A><B>floatingRateMultiplierSchedule</B></FONT><FONT FACE="Times"> ; entity type: <A HREF="shared-componentDefinitions.asp#FpML_Schedule">FpML_Schedule</A></FONT><FONT FACE="Times">
<BR>
<BR>A rate mutliplier or multiplier scheduel to apply to the floating rate. A multiplier schedule is expressed as explicit multipliers and dates. In the case of a schedule, the step dates may be subject to adjustment in accordance with any adjustments specified in the calculationPeriodDatesAdjustments. The multiplier can be a positive or negative decimal. This element should only be included if the multiplier is not equal to 1 (one) for the term of the stream.<BR>
<BR>
			
		</FONT><FONT FACE="Times"><I>
<BR>Source: wd-fpml-dtd-ird-3-0-2002-01-30.dtd<BR>
<BR>
</I></FONT></TD><TD VALIGN="TOP">
<BR>
<FONT FACE="Courier New,Courier">
			<A HREF="ird-componentDefinitions.asp#FpML_FloatingRate">FpML_FloatingRate</A>
<BR>
		</FONT></TD>
</TR>
<TR>
<TD VALIGN="TOP"><FONT FACE="Courier New,Courier">
<BR>
<A name="floorRate"></A><B>floorRate</B></FONT><FONT FACE="Times"> ; entity type: <A HREF="shared-componentDefinitions.asp#FpML_Strike">FpML_Strike</A></FONT><FONT FACE="Times">
<BR>
<BR>The floor rate, if any, which applies to the floating rate for the calculation period. The floor rate (strike) is only required where the floating rate on a swap stream is floored at a certain strike level. The floor rate is assumed to be exclusive of any spread and is a per annum rate, expressed as a decimal. A floor rate of 5% would be represented as 0.05.<BR>
<BR>
			
		</FONT><FONT FACE="Times"><I>
<BR>Source: wd-fpml-dtd-ird-3-0-2002-01-30.dtd<BR>
<BR>
</I></FONT></TD><TD VALIGN="TOP">
<BR>
<FONT FACE="Courier New,Courier">
			<A HREF="ird-componentDefinitions.asp#FpML_FloatingRateDefinition">FpML_FloatingRateDefinition</A>
<BR>
		</FONT></TD>
</TR>
<TR>
<TD VALIGN="TOP"><FONT FACE="Courier New,Courier">
<BR>
<A name="floorRateSchedule"></A><B>floorRateSchedule</B></FONT><FONT FACE="Times"> ; entity type: <A HREF="shared-componentDefinitions.asp#FpML_StrikeSchedule">FpML_StrikeSchedule</A></FONT><FONT FACE="Times">
<BR>
<BR>The floor rate or floor rate schedule, if any, which applies to the floating rate. The floor rate (strike) is only required where the floating rate on a swap stream is floored at a certain strike level. A floor rate schedule is expressed as explicit floor rates and dates and the step dates may be subject to adjustment in accordance with any adjustments specified in calculationPeriodDatesAdjustments. The floor rate is assumed to be exclusive of any spread and is a per annum rate, expressed as a decimal. A floor rate of 5% would be represented as 0.05.<BR>
<BR>
			
		</FONT><FONT FACE="Times"><I>
<BR>Source: wd-fpml-dtd-ird-3-0-2002-01-30.dtd<BR>
<BR>
</I></FONT></TD><TD VALIGN="TOP">
<BR>
<FONT FACE="Courier New,Courier">
			<A HREF="ird-componentDefinitions.asp#FpML_FloatingRate">FpML_FloatingRate</A>
<BR>
		</FONT></TD>
</TR>
<TR>
<TD VALIGN="TOP"><FONT FACE="Courier New,Courier">
<BR>
<A name="followUpConfirmation"></A><B>followUpConfirmation</B></FONT><FONT FACE="Times"> ; built-in datatype: <FONT FACE="Courier New,Courier">boolean</FONT></FONT><FONT FACE="Times">
<BR>
<BR>A flag to indicate whether follow-up confirmation of exercise (written or electronic) is required following telephonic notice by the buyer to the seller or seller's agent.<BR>
<BR>
			
			
			
			
		</FONT><FONT FACE="Times"><I>
<BR>Source: wd-fpml-dtd-shared-3-0-2002-01-30.dtd<BR>
<BR>
</I></FONT></TD><TD VALIGN="TOP">
<BR>
<FONT FACE="Courier New,Courier">
			<A HREF="shared-componentDefinitions.asp#FpML_ExerciseProcedure">FpML_ExerciseProcedure</A>
<BR>
			<A HREF="ird-componentDefinitions.asp#FpML_CancelableProvision">FpML_CancelableProvision</A>
<BR>
			<A HREF="ird-componentDefinitions.asp#FpML_ExtendibleProvision">FpML_ExtendibleProvision</A>
<BR>
			<A HREF="ird-componentDefinitions.asp#FpML_OptionalEarlyTermination">FpML_OptionalEarlyTermination</A>
<BR>
		</FONT></TD>
</TR>
<TR>
<TD VALIGN="TOP"><FONT FACE="Courier New,Courier">
<BR>
<A name="forwardPoints"></A><B>forwardPoints</B></FONT><FONT FACE="Times"> ; built-in datatype: <FONT FACE="Courier New,Courier">string</FONT></FONT><FONT FACE="Times">
<BR>
<BR>An optional element used for deals consumated in the FX Forwards market. Forward points represent the interest rate differential between the two currencies traded and are quoted as a preminum or a discount.  Forward points are added to, or subtracted from, the spot rate to create the rate of the forward trade.<BR>
<BR>
			
			
		</FONT><FONT FACE="Times"><I>
<BR>Source: wd-fpml-dtd-fx-3-0-2002-01-30.dtd<BR>
<BR>
</I></FONT></TD><TD VALIGN="TOP">
<BR>
<FONT FACE="Courier New,Courier">
			<A HREF="fx-componentDefinitions.asp#FpML_FXRate">FpML_FXRate</A>
<BR>
			<A HREF="fx-componentDefinitions.asp#FpML_SideRate">FpML_SideRate</A>
<BR>
		</FONT></TD>
</TR>
<TR>
<TD VALIGN="TOP"><FONT FACE="Courier New,Courier">
<BR>
<A name="fra"></A><B>fra</B></FONT><FONT FACE="Times"> ; entity type: <A HREF="ird-componentDefinitions.asp#FpML_Fra">FpML_Fra</A></FONT><FONT FACE="Times">
<BR>
<BR>A forward rate agreement product definition.<BR>
<BR>
			
		</FONT><FONT FACE="Times"><I>
<BR>Source: wd-fpml-dtd-ird-3-0-2002-01-30.dtd<BR>
<BR>
</I></FONT></TD><TD VALIGN="TOP">
<BR>
<FONT FACE="Courier New,Courier">
			<A HREF="main-componentDefinitions.asp#FpML_ProductSelection">FpML_ProductSelection</A>
<BR>
		</FONT></TD>
</TR>
<TR>
<TD VALIGN="TOP"><FONT FACE="Courier New,Courier">
<BR>
<A name="fraDiscounting"></A><B>fraDiscounting</B></FONT><FONT FACE="Times"> ; built-in datatype: <FONT FACE="Courier New,Courier">boolean</FONT></FONT><FONT FACE="Times">
<BR>
<BR>A true/false flag to indicate whether ISDA FRA Discounting applies. If false, then the calculation will be based on a par value and no discounting will apply.<BR>
<BR>
			
		</FONT><FONT FACE="Times"><I>
<BR>Source: wd-fpml-dtd-ird-3-0-2002-01-30.dtd<BR>
<BR>
</I></FONT></TD><TD VALIGN="TOP">
<BR>
<FONT FACE="Courier New,Courier">
			<A HREF="ird-componentDefinitions.asp#FpML_Fra">FpML_Fra</A>
<BR>
		</FONT></TD>
</TR>
<TR>
<TD VALIGN="TOP"><FONT FACE="Courier New,Courier">
<BR>
<A name="fxAmericanTrigger"></A><B>fxAmericanTrigger</B></FONT><FONT FACE="Times"> ; entity type: <A HREF="fx-componentDefinitions.asp#FpML_FXAmericanTrigger">FpML_FXAmericanTrigger</A></FONT><FONT FACE="Times">
<BR>
<BR>An American trigger occurs if the trigger criteria are met at any time from the initiation to the maturity of the option.<BR>
<BR>
			
		</FONT><FONT FACE="Times"><I>
<BR>Source: wd-fpml-dtd-fx-3-0-2002-01-30.dtd<BR>
<BR>
</I></FONT></TD><TD VALIGN="TOP">
<BR>
<FONT FACE="Courier New,Courier">
			<A HREF="fx-componentDefinitions.asp#FpML_FXDigitalOption">FpML_FXDigitalOption</A>
<BR>
		</FONT></TD>
</TR>
<TR>
<TD VALIGN="TOP"><FONT FACE="Courier New,Courier">
<BR>
<A name="fxAverageRateOption"></A><B>fxAverageRateOption</B></FONT><FONT FACE="Times"> ; entity type: <A HREF="fx-componentDefinitions.asp#FpML_FXAverageRateOption">FpML_FXAverageRateOption</A></FONT><FONT FACE="Times">
<BR>
<BR>An average rate option definition.<BR>
<BR>
			
		</FONT><FONT FACE="Times"><I>
<BR>Source: wd-fpml-dtd-fx-3-0-2002-01-30.dtd<BR>
<BR>
</I></FONT></TD><TD VALIGN="TOP">
<BR>
<FONT FACE="Courier New,Courier">
			<A HREF="main-componentDefinitions.asp#FpML_ProductSelection">FpML_ProductSelection</A>
<BR>
		</FONT></TD>
</TR>
<TR>
<TD VALIGN="TOP"><FONT FACE="Courier New,Courier">
<BR>
<A name="fxBarrier"></A><B>fxBarrier</B></FONT><FONT FACE="Times"> ; entity type: <A HREF="fx-componentDefinitions.asp#FpML_FXBarrier">FpML_FXBarrier</A></FONT><FONT FACE="Times">
<BR>
<BR>Information about a barrier rate in a Barrier Option - specifying the exact criteria for a trigger event to occur.<BR>
<BR>
			
		</FONT><FONT FACE="Times"><I>
<BR>Source: wd-fpml-dtd-fx-3-0-2002-01-30.dtd<BR>
<BR>
</I></FONT></TD><TD VALIGN="TOP">
<BR>
<FONT FACE="Courier New,Courier">
			<A HREF="fx-componentDefinitions.asp#FpML_FXBarrierOption">FpML_FXBarrierOption</A>
<BR>
		</FONT></TD>
</TR>
<TR>
<TD VALIGN="TOP"><FONT FACE="Courier New,Courier">
<BR>
<A name="fxBarrierOption"></A><B>fxBarrierOption</B></FONT><FONT FACE="Times"> ; entity type: <A HREF="fx-componentDefinitions.asp#FpML_FXBarrierOption">FpML_FXBarrierOption</A></FONT><FONT FACE="Times">
<BR>
<BR>A barrier option definition.  Accommodates one or many barriers, with or without a payout.<BR>
<BR>
			
		</FONT><FONT FACE="Times"><I>
<BR>Source: wd-fpml-dtd-fx-3-0-2002-01-30.dtd<BR>
<BR>
</I></FONT></TD><TD VALIGN="TOP">
<BR>
<FONT FACE="Courier New,Courier">
			<A HREF="main-componentDefinitions.asp#FpML_ProductSelection">FpML_ProductSelection</A>
<BR>
		</FONT></TD>
</TR>
<TR>
<TD VALIGN="TOP"><FONT FACE="Courier New,Courier">
<BR>
<A name="fxBarrierType"></A><B>fxBarrierType</B></FONT><FONT FACE="Times"> ; built-in datatype: <FONT FACE="Courier New,Courier">string</FONT>
  ; coding scheme: <FONT FACE="Courier New,Courier"><i><A href="schemeDefinitions.asp#fxBarrierTypeScheme">fxBarrierTypeScheme</A></FONT></FONT><FONT FACE="Times">
 <BR>
<BR>This specifies whether the option becomes effective ("knock-in") or is annulled ("knock-out") when the respective trigger event occurs.<BR>
<BR>
			
		</FONT><FONT FACE="Times"><I>
<BR>Source: wd-fpml-dtd-fx-3-0-2002-01-30.dtd<BR>
<BR>
</I></FONT></TD><TD VALIGN="TOP">
<BR>
<FONT FACE="Courier New,Courier">
			<A HREF="fx-componentDefinitions.asp#FpML_FXBarrier">FpML_FXBarrier</A>
<BR>
		</FONT></TD>
</TR>
<TR>
<TD VALIGN="TOP"><FONT FACE="Courier New,Courier">
<BR>
<A name="fxDigitalOption"></A><B>fxDigitalOption</B></FONT><FONT FACE="Times"> ; built-in datatype: <FONT FACE="Courier New,Courier">string</FONT></FONT><FONT FACE="Times">
<BR>
<BR>Defines different types of digital and binary options.<BR>
<BR>
			
		</FONT><FONT FACE="Times"><I>
<BR>Source: wd-fpml-dtd-fx-3-0-2002-01-30.dtd<BR>
<BR>
</I></FONT></TD><TD VALIGN="TOP">
<BR>
<FONT FACE="Courier New,Courier">
			<A HREF="main-componentDefinitions.asp#FpML_ProductSelection">FpML_ProductSelection</A>
<BR>
		</FONT></TD>
</TR>
<TR>
<TD VALIGN="TOP"><FONT FACE="Courier New,Courier">
<BR>
<A name="fxEuropeanTrigger"></A><B>fxEuropeanTrigger</B></FONT><FONT FACE="Times"> ; entity type: <A HREF="fx-componentDefinitions.asp#FpML_FXEuropeanTrigger">FpML_FXEuropeanTrigger</A></FONT><FONT FACE="Times">
<BR>
<BR>A European trigger occurs if the trigger criteria are met, but these are valid (and an observation is made) only at the maturity of the option.<BR>
<BR>
			
		</FONT><FONT FACE="Times"><I>
<BR>Source: wd-fpml-dtd-fx-3-0-2002-01-30.dtd<BR>
<BR>
</I></FONT></TD><TD VALIGN="TOP">
<BR>
<FONT FACE="Courier New,Courier">
			<A HREF="fx-componentDefinitions.asp#FpML_FXDigitalOption">FpML_FXDigitalOption</A>
<BR>
		</FONT></TD>
</TR>
<TR>
<TD VALIGN="TOP"><FONT FACE="Courier New,Courier">
<BR>
<A name="fxLinkedNotionalAmount"></A><B>fxLinkedNotionalAmount</B></FONT><FONT FACE="Times"> ; entity type: <A HREF="ird-componentDefinitions.asp#FpML_FxLinkedNotionalAmount">FpML_FxLinkedNotionalAmount</A></FONT><FONT FACE="Times">
<BR>
<BR>The amount that a cashflow will accrue interest on. This is the calculated amount of the fx linked notional - ie the other currency notional amount multiplied by the appropriate fx spot rate.<BR>
<BR>
			
		</FONT><FONT FACE="Times"><I>
<BR>Source: wd-fpml-dtd-ird-3-0-2002-01-30.dtd<BR>
<BR>
</I></FONT></TD><TD VALIGN="TOP">
<BR>
<FONT FACE="Courier New,Courier">
			<A HREF="ird-componentDefinitions.asp#FpML_CalculationPeriod">FpML_CalculationPeriod</A>
<BR>
		</FONT></TD>
</TR>
<TR>
<TD VALIGN="TOP"><FONT FACE="Courier New,Courier">
<BR>
<A name="fxLinkedNotionalSchedule"></A><B>fxLinkedNotionalSchedule</B></FONT><FONT FACE="Times"> ; entity type: <A HREF="ird-componentDefinitions.asp#FpML_FxLinkedNotionalSchedule">FpML_FxLinkedNotionalSchedule</A></FONT><FONT FACE="Times">
<BR>
<BR>A notional amount schedule where each notional that applies to a calculation period is calculated with reference to a notional amount or notional amount schedule in a different currency by means of a spot currency exchange rate which is normally observed at the beginning of each period.<BR>
<BR>
			
		</FONT><FONT FACE="Times"><I>
<BR>Source: wd-fpml-dtd-ird-3-0-2002-01-30.dtd<BR>
<BR>
</I></FONT></TD><TD VALIGN="TOP">
<BR>
<FONT FACE="Courier New,Courier">
			<A HREF="ird-componentDefinitions.asp#FpML_Calculation">FpML_Calculation</A>
<BR>
		</FONT></TD>
</TR>
<TR>
<TD VALIGN="TOP"><FONT FACE="Courier New,Courier">
<BR>
<A name="fxOptionPremium"></A><B>fxOptionPremium</B></FONT><FONT FACE="Times"> ; entity type: <A HREF="fx-componentDefinitions.asp#FpML_FXOptionPremium">FpML_FXOptionPremium</A></FONT><FONT FACE="Times">
<BR>
<BR>Premium amount or premium installment amount for an option.<BR>
<BR>
			
			
			
		</FONT><FONT FACE="Times"><I>
<BR>Source: wd-fpml-dtd-fx-3-0-2002-01-30.dtd<BR>
<BR>
</I></FONT></TD><TD VALIGN="TOP">
<BR>
<FONT FACE="Courier New,Courier">
			<A HREF="fx-componentDefinitions.asp#FpML_FXOptionLeg">FpML_FXOptionLeg</A>
<BR>
			<A HREF="fx-componentDefinitions.asp#FpML_FXDigitalOption">FpML_FXDigitalOption</A>
<BR>
			<A HREF="fx-componentDefinitions.asp#FpML_FXAverageRateOption">FpML_FXAverageRateOption</A>
<BR>
		</FONT></TD>
</TR>
<TR>
<TD VALIGN="TOP"><FONT FACE="Courier New,Courier">
<BR>
<A name="fxSimpleOption"></A><B>fxSimpleOption</B></FONT><FONT FACE="Times"> ; entity type: <A HREF="fx-componentDefinitions.asp#FpML_FXOptionLeg">FpML_FXOptionLeg</A></FONT><FONT FACE="Times">
<BR>
<BR>Defines a simple FX OTC option.<BR>
<BR>
			
		</FONT><FONT FACE="Times"><I>
<BR>Source: wd-fpml-dtd-fx-3-0-2002-01-30.dtd<BR>
<BR>
</I></FONT></TD><TD VALIGN="TOP">
<BR>
<FONT FACE="Courier New,Courier">
			<A HREF="main-componentDefinitions.asp#FpML_ProductSelection">FpML_ProductSelection</A>
<BR>
		</FONT></TD>
</TR>
<TR>
<TD VALIGN="TOP"><FONT FACE="Courier New,Courier">
<BR>
<A name="fxSingleLeg"></A><B>fxSingleLeg</B></FONT><FONT FACE="Times"> ; entity type: <A HREF="fx-componentDefinitions.asp#FpML_FXLeg">FpML_FXLeg</A></FONT><FONT FACE="Times">
<BR>
<BR>A single-legged FX transaction definition (e.g., spot or forward).<BR>
<BR>
			
			
		</FONT><FONT FACE="Times"><I>
<BR>Source: wd-fpml-dtd-fx-3-0-2002-01-30.dtd<BR>
<BR>
</I></FONT></TD><TD VALIGN="TOP">
<BR>
<FONT FACE="Courier New,Courier">
			<A HREF="fx-componentDefinitions.asp#FpML_FXSwap">FpML_FXSwap</A>
<BR>
			<A HREF="main-componentDefinitions.asp#FpML_ProductSelection">FpML_ProductSelection</A>
<BR>
		</FONT></TD>
</TR>
<TR>
<TD VALIGN="TOP"><FONT FACE="Courier New,Courier">
<BR>
<A name="fxSpotRateSource"></A><B>fxSpotRateSource</B></FONT><FONT FACE="Times"> ; entity type: <A HREF="shared-componentDefinitions.asp#FpML_FxSpotRateSource">FpML_FxSpotRateSource</A></FONT><FONT FACE="Times">
<BR>
<BR>The information source and time at which the spot currency exchange rate will be observed.<BR>
<BR>
			
		</FONT><FONT FACE="Times"><I>
<BR>Source: wd-fpml-dtd-ird-3-0-2002-01-30.dtd<BR>
<BR>
</I></FONT></TD><TD VALIGN="TOP">
<BR>
<FONT FACE="Courier New,Courier">
			<A HREF="ird-componentDefinitions.asp#FpML_FxLinkedNotionalSchedule">FpML_FxLinkedNotionalSchedule</A>
<BR>
		</FONT></TD>
</TR>
<TR>
<TD VALIGN="TOP"><FONT FACE="Courier New,Courier">
<BR>
<A name="fxStrikePrice"></A><B>fxStrikePrice</B></FONT><FONT FACE="Times"> ; entity type: <A HREF="fx-componentDefinitions.asp#FpML_FXStrikePrice">FpML_FXStrikePrice</A></FONT><FONT FACE="Times">
<BR>
<BR>TBA<BR>
<BR>
			
			
		</FONT><FONT FACE="Times"><I>
<BR>Source: wd-fpml-dtd-fx-3-0-2002-01-30.dtd<BR>
<BR>
</I></FONT></TD><TD VALIGN="TOP">
<BR>
<FONT FACE="Courier New,Courier">
			<A HREF="fx-componentDefinitions.asp#FpML_FXOptionLeg">FpML_FXOptionLeg</A>
<BR>
			<A HREF="fx-componentDefinitions.asp#FpML_FXAverageRateOption">FpML_FXAverageRateOption</A>
<BR>
		</FONT></TD>
</TR>
<TR>
<TD VALIGN="TOP"><FONT FACE="Courier New,Courier">
<BR>
<A name="fxSwap"></A><B>fxSwap</B></FONT><FONT FACE="Times"> ; entity type: <A HREF="fx-componentDefinitions.asp#FpML_FXSwap">FpML_FXSwap</A></FONT><FONT FACE="Times">
<BR>
<BR>An FX deal consisting of two single FX legs.<BR>
<BR>
			
		</FONT><FONT FACE="Times"><I>
<BR>Source: wd-fpml-dtd-fx-3-0-2002-01-30.dtd<BR>
<BR>
</I></FONT></TD><TD VALIGN="TOP">
<BR>
<FONT FACE="Courier New,Courier">
			<A HREF="main-componentDefinitions.asp#FpML_ProductSelection">FpML_ProductSelection</A>
<BR>
		</FONT></TD>
</TR>
<TR>
<TD VALIGN="TOP"><FONT FACE="Courier New,Courier">
<BR>
<A name="hourMinuteTime"></A><B>hourMinuteTime</B></FONT><FONT FACE="Times"> ; built-in datatype: <FONT FACE="Courier New,Courier">time</FONT></FONT><FONT FACE="Times">
<BR>
<BR>A time specified in hh:mm:ss format where the second component must be '00', e.g. 11am would be represented as 11:00:00.<BR>
<BR>
			
		</FONT><FONT FACE="Times"><I>
<BR>Source: wd-fpml-dtd-shared-3-0-2002-01-30.dtd<BR>
<BR>
</I></FONT></TD><TD VALIGN="TOP">
<BR>
<FONT FACE="Courier New,Courier">
			<A HREF="shared-componentDefinitions.asp#FpML_BusinessCenterTime">FpML_BusinessCenterTime</A>
<BR>
		</FONT></TD>
</TR>
<TR>
<TD VALIGN="TOP"><FONT FACE="Courier New,Courier">
<BR>
<A name="indexTenor"></A><B>indexTenor</B></FONT><FONT FACE="Times"> ; entity type: <A HREF="shared-componentDefinitions.asp#FpML_Interval">FpML_Interval</A></FONT><FONT FACE="Times">
<BR>
<BR>The ISDA Designated Maturity, i.e. the tenor of the floating rate.<BR>
<BR>
			
			
		</FONT><FONT FACE="Times"><I>
<BR>Source: wd-fpml-dtd-ird-3-0-2002-01-30.dtd<BR>
<BR>
</I></FONT></TD><TD VALIGN="TOP">
<BR>
<FONT FACE="Courier New,Courier">
			<A HREF="ird-componentDefinitions.asp#FpML_FloatingRate">FpML_FloatingRate</A>
<BR>
			<A HREF="ird-componentDefinitions.asp#FpML_Fra">FpML_Fra</A>
<BR>
		</FONT></TD>
</TR>
<TR>
<TD VALIGN="TOP"><FONT FACE="Courier New,Courier">
<BR>
<A name="informationOnly"></A><B>informationOnly</B></FONT><FONT FACE="Times"> ; built-in datatype: <FONT FACE="Courier New,Courier">boolean</FONT></FONT><FONT FACE="Times">
<BR>
<BR>Flag to indicate that the premium details are for information only. This will be used where premiums are included both within individual option legs and also at the strategy level.<BR>
<BR>
			
		</FONT><FONT FACE="Times"><I>
<BR>Source: wd-fpml-dtd-fx-3-0-2002-01-30.dtd<BR>
<BR>
</I></FONT></TD><TD VALIGN="TOP">
<BR>
<FONT FACE="Courier New,Courier">
			<A HREF="fx-componentDefinitions.asp#FpML_FXOptionPremium">FpML_FXOptionPremium</A>
<BR>
		</FONT></TD>
</TR>
<TR>
<TD VALIGN="TOP"><FONT FACE="Courier New,Courier">
<BR>
<A name="informationSource"></A><B>informationSource</B></FONT><FONT FACE="Times"> ; entity type: <A HREF="shared-componentDefinitions.asp#FpML_InformationSource">FpML_InformationSource</A></FONT><FONT FACE="Times">
<BR>
<BR>The information source where a published or displayed market rate will be obtained, e.g. Telerate Page 3750.<BR>
<BR>
			
			
			
			
			
		</FONT><FONT FACE="Times"><I>
<BR>Source: wd-fpml-dtd-shared-3-0-2002-01-30.dtd<BR>
<BR>
</I></FONT></TD><TD VALIGN="TOP">
<BR>
<FONT FACE="Courier New,Courier">
			<A HREF="shared-componentDefinitions.asp#FpML_FxSpotRateSource">FpML_FxSpotRateSource</A>
<BR>
			<A HREF="fx-componentDefinitions.asp#FpML_FXBarrier">FpML_FXBarrier</A>
<BR>
			<A HREF="fx-componentDefinitions.asp#FpML_FXAmericanTrigger">FpML_FXAmericanTrigger</A>
<BR>
			<A HREF="fx-componentDefinitions.asp#FpML_FXEuropeanTrigger">FpML_FXEuropeanTrigger</A>
<BR>
			<A HREF="ird-componentDefinitions.asp#FpML_SettlementRateSource">FpML_SettlementRateSource</A>
<BR>
		</FONT></TD>
</TR>
<TR>
<TD VALIGN="TOP"><FONT FACE="Courier New,Courier">
<BR>
<A name="initialExchange"></A><B>initialExchange</B></FONT><FONT FACE="Times"> ; built-in datatype: <FONT FACE="Courier New,Courier">boolean</FONT></FONT><FONT FACE="Times">
<BR>
<BR>A true/false flag to indicate whether there is an initial exchange of principal on the effective date.<BR>
<BR>
			
		</FONT><FONT FACE="Times"><I>
<BR>Source: wd-fpml-dtd-ird-3-0-2002-01-30.dtd<BR>
<BR>
</I></FONT></TD><TD VALIGN="TOP">
<BR>
<FONT FACE="Courier New,Courier">
			<A HREF="ird-componentDefinitions.asp#FpML_PrincipalExchanges">FpML_PrincipalExchanges</A>
<BR>
		</FONT></TD>
</TR>
<TR>
<TD VALIGN="TOP"><FONT FACE="Courier New,Courier">
<BR>
<A name="initialRate"></A><B>initialRate</B></FONT><FONT FACE="Times"> ; built-in datatype: <FONT FACE="Courier New,Courier">decimal</FONT></FONT><FONT FACE="Times">
<BR>
<BR>The initial floating rate reset agreed between the principal parties involved in the trade. This is assumed to be the first required reset rate for the first regular calculation period. It should only be included when the rate is not equal to the rate published on the source implied by the floating rate index. An initial rate of 5% would be represented as 0.05.<BR>
<BR>
			
		</FONT><FONT FACE="Times"><I>
<BR>Source: wd-fpml-dtd-ird-3-0-2002-01-30.dtd<BR>
<BR>
</I></FONT></TD><TD VALIGN="TOP">
<BR>
<FONT FACE="Courier New,Courier">
			<A HREF="ird-componentDefinitions.asp#FpML_FloatingRateCalculation">FpML_FloatingRateCalculation</A>
<BR>
		</FONT></TD>
</TR>
<TR>
<TD VALIGN="TOP"><FONT FACE="Courier New,Courier">
<BR>
<A name="initialStub"></A><B>initialStub</B></FONT><FONT FACE="Times"> ; entity type: <A HREF="ird-componentDefinitions.asp#FpML_Stub">FpML_Stub</A></FONT><FONT FACE="Times">
<BR>
<BR>Specifies how the initial stub amount is calculated. A single floating rate tenor different to that used for the regular part of the calculation periods schedule may be specified, or two floating tenors may be specified. If two floating rate tenors are specified then Linear Interpolation (in accordance with the 2000 ISDA Definitions, Section 8.3. Interpolation) is assumed to apply. Alternatively, an actual known stub rate or stub amount may be specified.<BR>
<BR>
			
		</FONT><FONT FACE="Times"><I>
<BR>Source: wd-fpml-dtd-ird-3-0-2002-01-30.dtd<BR>
<BR>
</I></FONT></TD><TD VALIGN="TOP">
<BR>
<FONT FACE="Courier New,Courier">
			<A HREF="ird-componentDefinitions.asp#FpML_StubCalculationPeriodAmount">FpML_StubCalculationPeriodAmount</A>
<BR>
		</FONT></TD>
</TR>
<TR>
<TD VALIGN="TOP"><FONT FACE="Courier New,Courier">
<BR>
<A name="initialValue"></A><B>initialValue</B></FONT><FONT FACE="Times"> ; built-in datatype: <FONT FACE="Courier New,Courier">decimal</FONT></FONT><FONT FACE="Times">
<BR>
<BR>The initial rate or amount, as the case may be. An initial rate of 5% would be represented as 0.05.<BR>
<BR>
			
		</FONT><FONT FACE="Times"><I>
<BR>Source: wd-fpml-dtd-shared-3-0-2002-01-30.dtd<BR>
<BR>
</I></FONT></TD><TD VALIGN="TOP">
<BR>
<FONT FACE="Courier New,Courier">
			<A HREF="shared-componentDefinitions.asp#FpML_Schedule">FpML_Schedule</A>
<BR>
		</FONT></TD>
</TR>
<TR>
<TD VALIGN="TOP"><FONT FACE="Courier New,Courier">
<BR>
<A name="integralMultipleAmount"></A><B>integralMultipleAmount</B></FONT><FONT FACE="Times"> ; built-in datatype: <FONT FACE="Courier New,Courier">decimal</FONT></FONT><FONT FACE="Times">
<BR>
<BR>A notional amount which restricts the amount of notional that can be exercised when partial exercise or multiple exercise is applicable.  The integral multiple amount defines a lower limit of notional that can be exercised and also defines a unit multiple of notional that can be exercised, i.e. only integer multiples of this amount can be exercised.<BR>
<BR>
			
		</FONT><FONT FACE="Times"><I>
<BR>Source: wd-fpml-dtd-shared-3-0-2002-01-30.dtd<BR>
<BR>
</I></FONT></TD><TD VALIGN="TOP">
<BR>
<FONT FACE="Courier New,Courier">
			<A HREF="shared-componentDefinitions.asp#FpML_PartialExercise">FpML_PartialExercise</A>
<BR>
		</FONT></TD>
</TR>
<TR>
<TD VALIGN="TOP"><FONT FACE="Courier New,Courier">
<BR>
<A name="intermediaryInformation"></A><B>intermediaryInformation</B></FONT><FONT FACE="Times"> ; entity type: <A HREF="fx-componentDefinitions.asp#FpML_IntermediaryInformation">FpML_IntermediaryInformation</A></FONT><FONT FACE="Times">
<BR>
<BR>Information to identify an intermediary through which payment will be made by the correspondent bank to the ultimate beneficiary of the funds.<BR>
<BR>
			
			
		</FONT><FONT FACE="Times"><I>
<BR>Source: wd-fpml-dtd-fx-3-0-2002-01-30.dtd<BR>
<BR>
</I></FONT></TD><TD VALIGN="TOP">
<BR>
<FONT FACE="Courier New,Courier">
			<A HREF="fx-componentDefinitions.asp#FpML_PaymentRouting">FpML_PaymentRouting</A>
<BR>
			<A HREF="fx-componentDefinitions.asp#FpML_SettlementInstruction">FpML_SettlementInstruction</A>
<BR>
		</FONT></TD>
</TR>
<TR>
<TD VALIGN="TOP"><FONT FACE="Courier New,Courier">
<BR>
<A name="intermediarySequenceNumber"></A><B>intermediarySequenceNumber</B></FONT><FONT FACE="Times"> ; built-in datatype: <FONT FACE="Courier New,Courier">integer</FONT></FONT><FONT FACE="Times">
<BR>
<BR>A sequence number that gives the position of the current intermediary in the chain of payment intermediaries. The assumed domain value set is an ascending sequence of integers starting from 1.<BR>
<BR>
			
		</FONT><FONT FACE="Times"><I>
<BR>Source: wd-fpml-dtd-fx-3-0-2002-01-30.dtd<BR>
<BR>
</I></FONT></TD><TD VALIGN="TOP">
<BR>
<FONT FACE="Courier New,Courier">
			<A HREF="fx-componentDefinitions.asp#FpML_IntermediaryInformation">FpML_IntermediaryInformation</A>
<BR>
		</FONT></TD>
</TR>
<TR>
<TD VALIGN="TOP"><FONT FACE="Courier New,Courier">
<BR>
<A name="intermediateExchange"></A><B>intermediateExchange</B></FONT><FONT FACE="Times"> ; built-in datatype: <FONT FACE="Courier New,Courier">boolean</FONT></FONT><FONT FACE="Times">
<BR>
<BR>A true/false flag to indicate whether there are intermediate or interim exchanges of principal during the term of the swap.<BR>
<BR>
			
		</FONT><FONT FACE="Times"><I>
<BR>Source: wd-fpml-dtd-ird-3-0-2002-01-30.dtd<BR>
<BR>
</I></FONT></TD><TD VALIGN="TOP">
<BR>
<FONT FACE="Courier New,Courier">
			<A HREF="ird-componentDefinitions.asp#FpML_PrincipalExchanges">FpML_PrincipalExchanges</A>
<BR>
		</FONT></TD>
</TR>
<TR>
<TD VALIGN="TOP"><FONT FACE="Courier New,Courier">
<BR>
<A name="knownAmountSchedule"></A><B>knownAmountSchedule</B></FONT><FONT FACE="Times"> ; entity type: <A HREF="shared-componentDefinitions.asp#FpML_AmountSchedule">FpML_AmountSchedule</A></FONT><FONT FACE="Times">
<BR>
<BR>The known calculation period amount or a known amount schedule expressed as explicit known amounts and dates. In the case of a schedule, the step dates may be subject to adjustment in accordance with any adjustments specified in calculationPeriodDatesAdjustments.<BR>
<BR>
			
		</FONT><FONT FACE="Times"><I>
<BR>Source: wd-fpml-dtd-ird-3-0-2002-01-30.dtd<BR>
<BR>
</I></FONT></TD><TD VALIGN="TOP">
<BR>
<FONT FACE="Courier New,Courier">
			<A HREF="ird-componentDefinitions.asp#FpML_CalculationPeriodAmount">FpML_CalculationPeriodAmount</A>
<BR>
		</FONT></TD>
</TR>
<TR>
<TD VALIGN="TOP"><FONT FACE="Courier New,Courier">
<BR>
<A name="lastNotionalStepDate"></A><B>lastNotionalStepDate</B></FONT><FONT FACE="Times"> ; built-in datatype: <FONT FACE="Courier New,Courier">date</FONT></FONT><FONT FACE="Times">
<BR>
<BR>The unadjusted calculation period end date of the last change in notional. This day may be subject to adjustment in accordance with any adjustments specified in calculationPeriodDatesAdjustments.<BR>
<BR>
			
		</FONT><FONT FACE="Times"><I>
<BR>Source: wd-fpml-dtd-ird-3-0-2002-01-30.dtd<BR>
<BR>
</I></FONT></TD><TD VALIGN="TOP">
<BR>
<FONT FACE="Courier New,Courier">
			<A HREF="ird-componentDefinitions.asp#FpML_NotionalStepRule">FpML_NotionalStepRule</A>
<BR>
		</FONT></TD>
</TR>
<TR>
<TD VALIGN="TOP"><FONT FACE="Courier New,Courier">
<BR>
<A name="lastRegularPaymentDate"></A><B>lastRegularPaymentDate</B></FONT><FONT FACE="Times"> ; built-in datatype: <FONT FACE="Courier New,Courier">date</FONT></FONT><FONT FACE="Times">
<BR>
<BR>The last regular unadjusted payment date. This day may be subject to adjustment in accordance with any business day convention specified in paymentDatesAdjustments. This element must only be included if there is a final stub. All calculation periods after this date contribute to the final payment. The final payment is made relative to the final set of calculation periods or the final reset date as the case may be. This date will normally correspond to an unadjusted calculation period start or end date. This is true even if early or delayed payment is specified to be applicable since the actual last regular payment date will be the specified number of days before or after the applicable adjusted calculation period start or end date with the resulting payment date then being adjusted in accordance with any business day convention specified in paymentDatesAdjustments.<BR>
<BR>
			
		</FONT><FONT FACE="Times"><I>
<BR>Source: wd-fpml-dtd-ird-3-0-2002-01-30.dtd<BR>
<BR>
</I></FONT></TD><TD VALIGN="TOP">
<BR>
<FONT FACE="Courier New,Courier">
			<A HREF="ird-componentDefinitions.asp#FpML_PaymentDates">FpML_PaymentDates</A>
<BR>
		</FONT></TD>
</TR>
<TR>
<TD VALIGN="TOP"><FONT FACE="Courier New,Courier">
<BR>
<A name="lastRegularPeriodEndDate"></A><B>lastRegularPeriodEndDate</B></FONT><FONT FACE="Times"> ; built-in datatype: <FONT FACE="Courier New,Courier">date</FONT></FONT><FONT FACE="Times">
<BR>
<BR>The end date of the regular part of the calculation period schedule. It must only be specified if there is a final stub calculation period. This day may be subject to adjustment in accordance with any adjustments specified in calculationPeriodDatesAdjustments.<BR>
<BR>
			
		</FONT><FONT FACE="Times"><I>
<BR>Source: wd-fpml-dtd-ird-3-0-2002-01-30.dtd<BR>
<BR>
</I></FONT></TD><TD VALIGN="TOP">
<BR>
<FONT FACE="Courier New,Courier">
			<A HREF="ird-componentDefinitions.asp#FpML_CalculationPeriodDates">FpML_CalculationPeriodDates</A>
<BR>
		</FONT></TD>
</TR>
<TR>
<TD VALIGN="TOP"><FONT FACE="Courier New,Courier">
<BR>
<A name="latestExerciseTime"></A><B>latestExerciseTime</B></FONT><FONT FACE="Times"> ; entity type: <A HREF="shared-componentDefinitions.asp#FpML_BusinessCenterTime">FpML_BusinessCenterTime</A></FONT><FONT FACE="Times">
<BR>
<BR>For a Bermudan or American style options, the latest time on an exercise business day (excluding the expiration date) within the exercise period that notice of exercise can be given by buyer to the seller or seller's agent.  Notice of exercise given after this time will be deemed to have been given on the next exercise business day.<BR>
<BR>
			
			
		</FONT><FONT FACE="Times"><I>
<BR>Source: wd-fpml-dtd-shared-3-0-2002-01-30.dtd<BR>
<BR>
</I></FONT></TD><TD VALIGN="TOP">
<BR>
<FONT FACE="Courier New,Courier">
			<A HREF="shared-componentDefinitions.asp#FpML_AmericanExercise">FpML_AmericanExercise</A>
<BR>
			<A HREF="shared-componentDefinitions.asp#FpML_BermudanExercise">FpML_BermudanExercise</A>
<BR>
		</FONT></TD>
</TR>
<TR>
<TD VALIGN="TOP"><FONT FACE="Courier New,Courier">
<BR>
<A name="linkId"></A><B>linkId</B></FONT><FONT FACE="Times"> ; built-in datatype: <FONT FACE="Courier New,Courier">string</FONT>
  ; coding scheme: <FONT FACE="Courier New,Courier"><i><A href="schemeDefinitions.asp#linkIdScheme">linkIdScheme</A></FONT></FONT><FONT FACE="Times">
 <BR>
<BR>A link identifier allowing the trade to be associated with other related trades, e.g. the linkId may contain a tradeId for an associated trade or several related trades may be given the same linkId. FpML does not define the domain values associated with this element. Note that the domain values for this element are not strictly an enumerated list.<BR>
<BR>
			
		</FONT><FONT FACE="Times"><I>
<BR>Source: wd-fpml-dtd-main-3-0-2002-01-30.dtd<BR>
<BR>
</I></FONT></TD><TD VALIGN="TOP">
<BR>
<FONT FACE="Courier New,Courier">
			<A HREF="main-componentDefinitions.asp#FpML_PartyTradeIdentifier">FpML_PartyTradeIdentifier</A>
<BR>
		</FONT></TD>
</TR>
<TR>
<TD VALIGN="TOP"><FONT FACE="Courier New,Courier">
<BR>
<A name="mandatoryEarlyTermination"></A><B>mandatoryEarlyTermination</B></FONT><FONT FACE="Times"> ; entity type: <A HREF="ird-componentDefinitions.asp#FpML_MandatoryEarlyTermination">FpML_MandatoryEarlyTermination</A></FONT><FONT FACE="Times">
<BR>
<BR>A mandatory early termination provision to terminate the swap at fair value.<BR>
<BR>
			
		</FONT><FONT FACE="Times"><I>
<BR>Source: wd-fpml-dtd-ird-3-0-2002-01-30.dtd<BR>
<BR>
</I></FONT></TD><TD VALIGN="TOP">
<BR>
<FONT FACE="Courier New,Courier">
			<A HREF="ird-componentDefinitions.asp#FpML_EarlyTerminationProvision">FpML_EarlyTerminationProvision</A>
<BR>
		</FONT></TD>
</TR>
<TR>
<TD VALIGN="TOP"><FONT FACE="Courier New,Courier">
<BR>
<A name="mandatoryEarlyTerminationAdjustedDates"></A><B>mandatoryEarlyTerminationAdjustedDates</B></FONT><FONT FACE="Times"> ; entity type: <A HREF="ird-componentDefinitions.asp#FpML_MandatoryEarlyTerminationAdjustedDates">FpML_MandatoryEarlyTerminationAdjustedDates</A></FONT><FONT FACE="Times">
<BR>
<BR>The adjusted dates associated with a mandatory early termination provision. These dates have been adjusted for any applicable business day convention.<BR>
<BR>
			
		</FONT><FONT FACE="Times"><I>
<BR>Source: wd-fpml-dtd-ird-3-0-2002-01-30.dtd<BR>
<BR>
</I></FONT></TD><TD VALIGN="TOP">
<BR>
<FONT FACE="Courier New,Courier">
			<A HREF="ird-componentDefinitions.asp#FpML_MandatoryEarlyTermination">FpML_MandatoryEarlyTermination</A>
<BR>
		</FONT></TD>
</TR>
<TR>
<TD VALIGN="TOP"><FONT FACE="Courier New,Courier">
<BR>
<A name="mandatoryEarlyTerminationDate"></A><B>mandatoryEarlyTerminationDate</B></FONT><FONT FACE="Times"> ; entity type: <A HREF="shared-componentDefinitions.asp#FpML_AdjustableDate">FpML_AdjustableDate</A></FONT><FONT FACE="Times">
<BR>
<BR>The early termination date associated with a mandatory early termination of a swap.<BR>
<BR>
			
		</FONT><FONT FACE="Times"><I>
<BR>Source: wd-fpml-dtd-ird-3-0-2002-01-30.dtd<BR>
<BR>
</I></FONT></TD><TD VALIGN="TOP">
<BR>
<FONT FACE="Courier New,Courier">
			<A HREF="ird-componentDefinitions.asp#FpML_MandatoryEarlyTermination">FpML_MandatoryEarlyTermination</A>
<BR>
		</FONT></TD>
</TR>
<TR>
<TD VALIGN="TOP"><FONT FACE="Courier New,Courier">
<BR>
<A name="manualExercise"></A><B>manualExercise</B></FONT><FONT FACE="Times"> ; entity type: <A HREF="shared-componentDefinitions.asp#FpML_ManualExercise">FpML_ManualExercise</A></FONT><FONT FACE="Times">
<BR>
<BR>Specifies that the notice of exercise must be given by the buyer to the seller or seller's agent.<BR>
<BR>
			
		</FONT><FONT FACE="Times"><I>
<BR>Source: wd-fpml-dtd-shared-3-0-2002-01-30.dtd<BR>
<BR>
</I></FONT></TD><TD VALIGN="TOP">
<BR>
<FONT FACE="Courier New,Courier">
			<A HREF="shared-componentDefinitions.asp#FpML_ExerciseProcedure">FpML_ExerciseProcedure</A>
<BR>
		</FONT></TD>
</TR>
<TR>
<TD VALIGN="TOP"><FONT FACE="Courier New,Courier">
<BR>
<A name="maximumNotionalAmount"></A><B>maximumNotionalAmount</B></FONT><FONT FACE="Times"> ; built-in datatype: <FONT FACE="Courier New,Courier">decimal</FONT></FONT><FONT FACE="Times">
<BR>
<BR>The maximum notional amount that can be exercised on a given exercise date.<BR>
<BR>
			
		</FONT><FONT FACE="Times"><I>
<BR>Source: wd-fpml-dtd-shared-3-0-2002-01-30.dtd<BR>
<BR>
</I></FONT></TD><TD VALIGN="TOP">
<BR>
<FONT FACE="Courier New,Courier">
			<A HREF="shared-componentDefinitions.asp#FpML_MultipleExercise">FpML_MultipleExercise</A>
<BR>
		</FONT></TD>
</TR>
<TR>
<TD VALIGN="TOP"><FONT FACE="Courier New,Courier">
<BR>
<A name="minimumNotionalAmount"></A><B>minimumNotionalAmount</B></FONT><FONT FACE="Times"> ; built-in datatype: <FONT FACE="Courier New,Courier">decimal</FONT></FONT><FONT FACE="Times">
<BR>
<BR>The minimum notional amount that can be exercised on a given exercise date. See multipleExercise.<BR>
<BR>
			
		</FONT><FONT FACE="Times"><I>
<BR>Source: wd-fpml-dtd-shared-3-0-2002-01-30.dtd<BR>
<BR>
</I></FONT></TD><TD VALIGN="TOP">
<BR>
<FONT FACE="Courier New,Courier">
			<A HREF="shared-componentDefinitions.asp#FpML_PartialExercise">FpML_PartialExercise</A>
<BR>
		</FONT></TD>
</TR>
<TR>
<TD VALIGN="TOP"><FONT FACE="Courier New,Courier">
<BR>
<A name="multipleExercise"></A><B>multipleExercise</B></FONT><FONT FACE="Times"> ; entity type: <A HREF="shared-componentDefinitions.asp#FpML_MultipleExercise">FpML_MultipleExercise</A></FONT><FONT FACE="Times">
<BR>
<BR>As defined in the 2000 ISDA Definitions, Section 12.4. Multiple Exercise, the buyer of the option has the right to exercise all or less than all the unexercised notional amount of the underlying swap on one or more days in the exercise period, but on any such day may not exercise less than the minimum notional amount or more than the maximum notional amount, and if an integral multiple amount is specified, the notional amount exercised must be equal to, or be an integral multiple of, the integral multiple amount.<BR>
<BR>
			
			
		</FONT><FONT FACE="Times"><I>
<BR>Source: wd-fpml-dtd-shared-3-0-2002-01-30.dtd<BR>
<BR>
</I></FONT></TD><TD VALIGN="TOP">
<BR>
<FONT FACE="Courier New,Courier">
			<A HREF="shared-componentDefinitions.asp#FpML_AmericanExercise">FpML_AmericanExercise</A>
<BR>
			<A HREF="shared-componentDefinitions.asp#FpML_BermudanExercise">FpML_BermudanExercise</A>
<BR>
		</FONT></TD>
</TR>
<TR>
<TD VALIGN="TOP"><FONT FACE="Courier New,Courier">
<BR>
<A name="negativeInterestRateTreatment"></A><B>negativeInterestRateTreatment</B></FONT><FONT FACE="Times"> ; built-in datatype: <FONT FACE="Courier New,Courier">string</FONT>
  ; coding scheme: <FONT FACE="Courier New,Courier"><i><A href="schemeDefinitions.asp#negativeInterestRateTreatmentScheme">negativeInterestRateTreatmentScheme</A></FONT></FONT><FONT FACE="Times">
 <BR>
<BR>The specification of any provisions for calculating payment obligations when a floating rate is negative (either due to a quoted negative floating rate or by operation of a spread that is subtracted from the floating rate).<BR>
<BR>
			
		</FONT><FONT FACE="Times"><I>
<BR>Source: wd-fpml-dtd-ird-3-0-2002-01-30.dtd<BR>
<BR>
</I></FONT></TD><TD VALIGN="TOP">
<BR>
<FONT FACE="Courier New,Courier">
			<A HREF="ird-componentDefinitions.asp#FpML_FloatingRateCalculation">FpML_FloatingRateCalculation</A>
<BR>
		</FONT></TD>
</TR>
<TR>
<TD VALIGN="TOP"><FONT FACE="Courier New,Courier">
<BR>
<A name="nonDeliverableForward"></A><B>nonDeliverableForward</B></FONT><FONT FACE="Times"> ; entity type: <A HREF="fx-componentDefinitions.asp#FpML_FXCashSettlement">FpML_FXCashSettlement</A></FONT><FONT FACE="Times">
<BR>
<BR>Used to describe a particular type of FX forward transaction that is settled in a single currency.<BR>
<BR>
			
		</FONT><FONT FACE="Times"><I>
<BR>Source: wd-fpml-dtd-fx-3-0-2002-01-30.dtd<BR>
<BR>
</I></FONT></TD><TD VALIGN="TOP">
<BR>
<FONT FACE="Courier New,Courier">
			<A HREF="fx-componentDefinitions.asp#FpML_FXLeg">FpML_FXLeg</A>
<BR>
		</FONT></TD>
</TR>
<TR>
<TD VALIGN="TOP"><FONT FACE="Courier New,Courier">
<BR>
<A name="notional"></A><B>notional</B></FONT><FONT FACE="Times"> ; entity type: <A HREF="shared-componentDefinitions.asp#FpML_Money">FpML_Money</A></FONT><FONT FACE="Times">
<BR>
<BR>The notional amount.<BR>
<BR>
			
		</FONT><FONT FACE="Times"><I>
<BR>Source: wd-fpml-dtd-ird-3-0-2002-01-30.dtd<BR>
<BR>
</I></FONT></TD><TD VALIGN="TOP">
<BR>
<FONT FACE="Courier New,Courier">
			<A HREF="ird-componentDefinitions.asp#FpML_Fra">FpML_Fra</A>
<BR>
		</FONT></TD>
</TR>
<TR>
<TD VALIGN="TOP"><FONT FACE="Courier New,Courier">
<BR>
<A name="notionalAmount"></A><B>notionalAmount</B></FONT><FONT FACE="Times"> ; built-in datatype: <FONT FACE="Courier New,Courier">decimal</FONT></FONT><FONT FACE="Times">
<BR>
<BR>The calculation period notional amount.<BR>
<BR>
			
			
    (<FONT FACE="Courier New,Courier"><A HREF="#FpML_FxLinkedNotionalAmount">FpML_FxLinkedNotionalAmount</A></FONT> usage)
    The notional in the currency of the stream. This notional can be calculated once the FX Spot rate is known. It is optional since it should not be present prior to the fx spot reset date.<BR>
<BR>
		</FONT><FONT FACE="Times"><I>
<BR>Source: wd-fpml-dtd-ird-3-0-2002-01-30.dtd<BR>
<BR>
</I></FONT></TD><TD VALIGN="TOP">
<BR>
<FONT FACE="Courier New,Courier">
			<A HREF="ird-componentDefinitions.asp#FpML_CalculationPeriod">FpML_CalculationPeriod</A>
<BR>
			<A HREF=".asp#FpML_FxLinkedNotionalAmount">FpML_FxLinkedNotionalAmount</A>
<BR>
		</FONT></TD>
</TR>
<TR>
<TD VALIGN="TOP"><FONT FACE="Courier New,Courier">
<BR>
<A name="notionalReference"></A><B>notionalReference</B></FONT><FONT FACE="Times"> ; empty element</FONT><FONT FACE="Times">
<BR>
<BR>A pointer style reference to the associated notional schedule defined elsewhere in the document.<BR>
<BR>
			
			
			
		</FONT><FONT FACE="Times"><I>
<BR>Source: wd-fpml-dtd-shared-3-0-2002-01-30.dtd<BR>
<BR>
</I></FONT></TD><TD VALIGN="TOP">
<BR>
<FONT FACE="Courier New,Courier">
			<A HREF="shared-componentDefinitions.asp#FpML_ExerciseFee">FpML_ExerciseFee</A>
<BR>
			<A HREF="shared-componentDefinitions.asp#FpML_ExerciseFeeSchedule">FpML_ExerciseFeeSchedule</A>
<BR>
			<A HREF="shared-componentDefinitions.asp#FpML_PartialExercise">FpML_PartialExercise</A>
<BR>
		</FONT></TD>
</TR>
<TR>
<TD VALIGN="TOP"><FONT FACE="Courier New,Courier">
<BR>
<A name="notionalSchedule"></A><B>notionalSchedule</B></FONT><FONT FACE="Times"> ; entity type: <A HREF="ird-componentDefinitions.asp#FpML_Notional">FpML_Notional</A></FONT><FONT FACE="Times">
<BR>
<BR>The notional amount or notional amount schedule.<BR>
<BR>
			
		</FONT><FONT FACE="Times"><I>
<BR>Source: wd-fpml-dtd-ird-3-0-2002-01-30.dtd<BR>
<BR>
</I></FONT></TD><TD VALIGN="TOP">
<BR>
<FONT FACE="Courier New,Courier">
			<A HREF="ird-componentDefinitions.asp#FpML_Calculation">FpML_Calculation</A>
<BR>
		</FONT></TD>
</TR>
<TR>
<TD VALIGN="TOP"><FONT FACE="Courier New,Courier">
<BR>
<A name="notionalStepAmount"></A><B>notionalStepAmount</B></FONT><FONT FACE="Times"> ; built-in datatype: <FONT FACE="Courier New,Courier">decimal</FONT></FONT><FONT FACE="Times">
<BR>
<BR>The explicit amount that the notional changes on each step date. This can be a positive or negative amount.<BR>
<BR>
			
		</FONT><FONT FACE="Times"><I>
<BR>Source: wd-fpml-dtd-ird-3-0-2002-01-30.dtd<BR>
<BR>
</I></FONT></TD><TD VALIGN="TOP">
<BR>
<FONT FACE="Courier New,Courier">
			<A HREF="ird-componentDefinitions.asp#FpML_NotionalStepRule">FpML_NotionalStepRule</A>
<BR>
		</FONT></TD>
</TR>
<TR>
<TD VALIGN="TOP"><FONT FACE="Courier New,Courier">
<BR>
<A name="notionalStepParameters"></A><B>notionalStepParameters</B></FONT><FONT FACE="Times"> ; entity type: <A HREF="ird-componentDefinitions.asp#FpML_NotionalStepRule">FpML_NotionalStepRule</A></FONT><FONT FACE="Times">
<BR>
<BR>A parametric representation of the notional step schedule, i.e. parameters used to generate the notional schedule.<BR>
<BR>
			
		</FONT><FONT FACE="Times"><I>
<BR>Source: wd-fpml-dtd-ird-3-0-2002-01-30.dtd<BR>
<BR>
</I></FONT></TD><TD VALIGN="TOP">
<BR>
<FONT FACE="Courier New,Courier">
			<A HREF="ird-componentDefinitions.asp#FpML_Notional">FpML_Notional</A>
<BR>
		</FONT></TD>
</TR>
<TR>
<TD VALIGN="TOP"><FONT FACE="Courier New,Courier">
<BR>
<A name="notionalStepRate"></A><B>notionalStepRate</B></FONT><FONT FACE="Times"> ; built-in datatype: <FONT FACE="Courier New,Courier">decimal</FONT></FONT><FONT FACE="Times">
<BR>
<BR>The percentage amount by which the notional changes on each step date. The percentage is either a percentage applied to the initial notional amount or the previous outstanding notional, depending on the value of the element stepRelativeTo. The percentage can be either positive or negative. A percentage of 5% would be represented as 0.05.<BR>
<BR>
			
		</FONT><FONT FACE="Times"><I>
<BR>Source: wd-fpml-dtd-ird-3-0-2002-01-30.dtd<BR>
<BR>
</I></FONT></TD><TD VALIGN="TOP">
<BR>
<FONT FACE="Courier New,Courier">
			<A HREF="ird-componentDefinitions.asp#FpML_NotionalStepRule">FpML_NotionalStepRule</A>
<BR>
		</FONT></TD>
</TR>
<TR>
<TD VALIGN="TOP"><FONT FACE="Courier New,Courier">
<BR>
<A name="notionalStepSchedule"></A><B>notionalStepSchedule</B></FONT><FONT FACE="Times"> ; entity type: <A HREF="shared-componentDefinitions.asp#FpML_AmountSchedule">FpML_AmountSchedule</A></FONT><FONT FACE="Times">
<BR>
<BR>The notional amount or notional amount schedule expressed as explicit outstanding notional amounts and dates. In the case of a schedule, the step dates may be subject to adjustment in accordance with any adjustments specified in calculationPeriodDatesAdjustments.<BR>
<BR>
			
		</FONT><FONT FACE="Times"><I>
<BR>Source: wd-fpml-dtd-ird-3-0-2002-01-30.dtd<BR>
<BR>
</I></FONT></TD><TD VALIGN="TOP">
<BR>
<FONT FACE="Courier New,Courier">
			<A HREF="ird-componentDefinitions.asp#FpML_Notional">FpML_Notional</A>
<BR>
		</FONT></TD>
</TR>
<TR>
<TD VALIGN="TOP"><FONT FACE="Courier New,Courier">
<BR>
<A name="observationDate"></A><B>observationDate</B></FONT><FONT FACE="Times"> ; built-in datatype: <FONT FACE="Courier New,Courier">date</FONT></FONT><FONT FACE="Times">
<BR>
<BR>A specific date for which an observation against a particular rate will be made and will be used for subsequent computations.<BR>
<BR>
			
			
		</FONT><FONT FACE="Times"><I>
<BR>Source: wd-fpml-dtd-fx-3-0-2002-01-30.dtd<BR>
<BR>
</I></FONT></TD><TD VALIGN="TOP">
<BR>
<FONT FACE="Courier New,Courier">
			<A HREF="fx-componentDefinitions.asp#FpML_FXAverageRateObservationDate">FpML_FXAverageRateObservationDate</A>
<BR>
			<A HREF="fx-componentDefinitions.asp#FpML_ObservedRates">FpML_ObservedRates</A>
<BR>
		</FONT></TD>
</TR>
<TR>
<TD VALIGN="TOP"><FONT FACE="Courier New,Courier">
<BR>
<A name="observationEndDate"></A><B>observationEndDate</B></FONT><FONT FACE="Times"> ; built-in datatype: <FONT FACE="Courier New,Courier">date</FONT></FONT><FONT FACE="Times">
<BR>
<BR>The end of the period over which observations are made to determine whether a trigger event has occurred.<BR>
<BR>
			
			
			
		</FONT><FONT FACE="Times"><I>
<BR>Source: wd-fpml-dtd-fx-3-0-2002-01-30.dtd<BR>
<BR>
</I></FONT></TD><TD VALIGN="TOP">
<BR>
<FONT FACE="Courier New,Courier">
			<A HREF="fx-componentDefinitions.asp#FpML_FXAverageRateObservationSchedule">FpML_FXAverageRateObservationSchedule</A>
<BR>
			<A HREF="fx-componentDefinitions.asp#FpML_FXBarrier">FpML_FXBarrier</A>
<BR>
			<A HREF="fx-componentDefinitions.asp#FpML_FXAmericanTrigger">FpML_FXAmericanTrigger</A>
<BR>
		</FONT></TD>
</TR>
<TR>
<TD VALIGN="TOP"><FONT FACE="Courier New,Courier">
<BR>
<A name="observationStartDate"></A><B>observationStartDate</B></FONT><FONT FACE="Times"> ; built-in datatype: <FONT FACE="Courier New,Courier">date</FONT></FONT><FONT FACE="Times">
<BR>
<BR>The start of the period over which observations are made to determine whether a trigger event has occurred.<BR>
<BR>
			
			
			
		</FONT><FONT FACE="Times"><I>
<BR>Source: wd-fpml-dtd-fx-3-0-2002-01-30.dtd<BR>
<BR>
</I></FONT></TD><TD VALIGN="TOP">
<BR>
<FONT FACE="Courier New,Courier">
			<A HREF="fx-componentDefinitions.asp#FpML_FXAverageRateObservationSchedule">FpML_FXAverageRateObservationSchedule</A>
<BR>
			<A HREF="fx-componentDefinitions.asp#FpML_FXBarrier">FpML_FXBarrier</A>
<BR>
			<A HREF="fx-componentDefinitions.asp#FpML_FXAmericanTrigger">FpML_FXAmericanTrigger</A>
<BR>
		</FONT></TD>
</TR>
<TR>
<TD VALIGN="TOP"><FONT FACE="Courier New,Courier">
<BR>
<A name="observationWeight"></A><B>observationWeight</B></FONT><FONT FACE="Times"> ; built-in datatype: <FONT FACE="Courier New,Courier">positiveInteger</FONT></FONT><FONT FACE="Times">
<BR>
<BR>The number of days weighting to be associated with the rate observation, i.e. the number of days such rate is in effect. This is applicable in the case of a weighted average method of calculation where more than one reset date is established for a single calculation period.<BR>
<BR>
			
		</FONT><FONT FACE="Times"><I>
<BR>Source: wd-fpml-dtd-shared-3-0-2002-01-30.dtd<BR>
<BR>
</I></FONT></TD><TD VALIGN="TOP">
<BR>
<FONT FACE="Courier New,Courier">
			<A HREF="shared-componentDefinitions.asp#FpML_RateObservation">FpML_RateObservation</A>
<BR>
		</FONT></TD>
</TR>
<TR>
<TD VALIGN="TOP"><FONT FACE="Courier New,Courier">
<BR>
<A name="observedFxSpotRate"></A><B>observedFxSpotRate</B></FONT><FONT FACE="Times"> ; built-in datatype: <FONT FACE="Courier New,Courier">decimal</FONT></FONT><FONT FACE="Times">
<BR>
<BR>The actual observed fx spot rate.<BR>
<BR>
			
		</FONT><FONT FACE="Times"><I>
<BR>Source: wd-fpml-dtd-ird-3-0-2002-01-30.dtd<BR>
<BR>
</I></FONT></TD><TD VALIGN="TOP">
<BR>
<FONT FACE="Courier New,Courier">
			<A HREF="ird-componentDefinitions.asp#FpML_FxLinkedNotionalAmount">FpML_FxLinkedNotionalAmount</A>
<BR>
		</FONT></TD>
</TR>
<TR>
<TD VALIGN="TOP"><FONT FACE="Courier New,Courier">
<BR>
<A name="observedRate"></A><B>observedRate</B></FONT><FONT FACE="Times"> ; built-in datatype: <FONT FACE="Courier New,Courier">decimal</FONT></FONT><FONT FACE="Times">
<BR>
<BR>The actual observed rate before any required rate treatment is applied, e.g. before converting a rate quoted on a discount basis to an equivalent yield. An observed rate of 5% would be represented as 0.05.<BR>
<BR>
			
			
		</FONT><FONT FACE="Times"><I>
<BR>Source: wd-fpml-dtd-shared-3-0-2002-01-30.dtd<BR>
<BR>
</I></FONT></TD><TD VALIGN="TOP">
<BR>
<FONT FACE="Courier New,Courier">
			<A HREF="shared-componentDefinitions.asp#FpML_RateObservation">FpML_RateObservation</A>
<BR>
			<A HREF="fx-componentDefinitions.asp#FpML_ObservedRates">FpML_ObservedRates</A>
<BR>
		</FONT></TD>
</TR>
<TR>
<TD VALIGN="TOP"><FONT FACE="Courier New,Courier">
<BR>
<A name="observedRates"></A><B>observedRates</B></FONT><FONT FACE="Times"> ; entity type: <A HREF="fx-componentDefinitions.asp#FpML_ObservedRates">FpML_ObservedRates</A></FONT><FONT FACE="Times">
<BR>
<BR>Describes prior rate observations within average rate options.  Periodically, an average rate option agreement will be struck whereby some rates have already been observed in the past but will become part of computation of the average rate of the option.  This structure provides for these previously observed rates to be included in the description of the trade.<BR>
<BR>
			
		</FONT><FONT FACE="Times"><I>
<BR>Source: wd-fpml-dtd-fx-3-0-2002-01-30.dtd<BR>
<BR>
</I></FONT></TD><TD VALIGN="TOP">
<BR>
<FONT FACE="Courier New,Courier">
			<A HREF="fx-componentDefinitions.asp#FpML_FXAverageRateOption">FpML_FXAverageRateOption</A>
<BR>
		</FONT></TD>
</TR>
<TR>
<TD VALIGN="TOP"><FONT FACE="Courier New,Courier">
<BR>
<A name="optionalEarlyTermination"></A><B>optionalEarlyTermination</B></FONT><FONT FACE="Times"> ; entity type: <A HREF="ird-componentDefinitions.asp#FpML_OptionalEarlyTermination">FpML_OptionalEarlyTermination</A></FONT><FONT FACE="Times">
<BR>
<BR>An option for either or both parties to terminate the swap at fair value.<BR>
<BR>
			
		</FONT><FONT FACE="Times"><I>
<BR>Source: wd-fpml-dtd-ird-3-0-2002-01-30.dtd<BR>
<BR>
</I></FONT></TD><TD VALIGN="TOP">
<BR>
<FONT FACE="Courier New,Courier">
			<A HREF="ird-componentDefinitions.asp#FpML_EarlyTerminationProvision">FpML_EarlyTerminationProvision</A>
<BR>
		</FONT></TD>
</TR>
<TR>
<TD VALIGN="TOP"><FONT FACE="Courier New,Courier">
<BR>
<A name="optionalEarlyTerminationAdjustedDates"></A><B>optionalEarlyTerminationAdjustedDates</B></FONT><FONT FACE="Times"> ; entity type: <A HREF="ird-componentDefinitions.asp#FpML_OptionalEarlyTerminationAdjustedDates">FpML_OptionalEarlyTerminationAdjustedDates</A></FONT><FONT FACE="Times">
<BR>
<BR>An early termination provision to terminate the trade at fair value where one or both parties have the right to decide on termination.<BR>
<BR>
			
		</FONT><FONT FACE="Times"><I>
<BR>Source: wd-fpml-dtd-ird-3-0-2002-01-30.dtd<BR>
<BR>
</I></FONT></TD><TD VALIGN="TOP">
<BR>
<FONT FACE="Courier New,Courier">
			<A HREF="ird-componentDefinitions.asp#FpML_OptionalEarlyTermination">FpML_OptionalEarlyTermination</A>
<BR>
		</FONT></TD>
</TR>
<TR>
<TD VALIGN="TOP"><FONT FACE="Courier New,Courier">
<BR>
<A name="optionOnCurrency"></A><B>optionOnCurrency</B></FONT><FONT FACE="Times"> ; built-in datatype: <FONT FACE="Courier New,Courier">string</FONT>
  ; coding scheme: <FONT FACE="Courier New,Courier"><i><A href="schemeDefinitions.asp#currencyScheme">currencyScheme</A></FONT></FONT><FONT FACE="Times">
 <BR>
<BR>Either the callCurrencyAmount or the putCurrencyAmount defined elsewhere in the document. The currency reference denotes the option currency as the option was quoted (as opposed to the face currency).<BR>
<BR>
			
		</FONT><FONT FACE="Times"><I>
<BR>Source: wd-fpml-dtd-fx-3-0-2002-01-30.dtd<BR>
<BR>
</I></FONT></TD><TD VALIGN="TOP">
<BR>
<FONT FACE="Courier New,Courier">
			<A HREF="fx-componentDefinitions.asp#FpML_QuotedAs">FpML_QuotedAs</A>
<BR>
		</FONT></TD>
</TR>
<TR>
<TD VALIGN="TOP"><FONT FACE="Courier New,Courier">
<BR>
<A name="otherPartyPayment"></A><B>otherPartyPayment</B></FONT><FONT FACE="Times"> ; entity type: <A HREF="shared-componentDefinitions.asp#FpML_Fee">FpML_Fee</A></FONT><FONT FACE="Times">
<BR>
<BR>Other fees or additional payments associated with the trade, e.g. broker commissions, where one or more of the parties involved are not principal parties involved in the trade.<BR>
<BR>
			
		</FONT><FONT FACE="Times"><I>
<BR>Source: wd-fpml-dtd-main-3-0-2002-01-30.dtd<BR>
<BR>
</I></FONT></TD><TD VALIGN="TOP">
<BR>
<FONT FACE="Courier New,Courier">
			<A HREF="main-componentDefinitions.asp#FpML_Trade">FpML_Trade</A>
<BR>
		</FONT></TD>
</TR>
<TR>
<TD VALIGN="TOP"><FONT FACE="Courier New,Courier">
<BR>
<A name="partialExercise"></A><B>partialExercise</B></FONT><FONT FACE="Times"> ; entity type: <A HREF="shared-componentDefinitions.asp#FpML_PartialExercise">FpML_PartialExercise</A></FONT><FONT FACE="Times">
<BR>
<BR>As defined in the 2000 ISDA Definitions, Section 12.3. Partial Exercise, the buyer of the option has the right to exercise all or less than all the notional amount of the underlying swap on the expiration date, but may not exercise less than the minimum notional amount, and if an integral multiple amount is specified, the notional amount exercised must be equal to, or be an integral multiple of, the integral multiple amount.  <BR>
<BR>
			
		</FONT><FONT FACE="Times"><I>
<BR>Source: wd-fpml-dtd-shared-3-0-2002-01-30.dtd<BR>
<BR>
</I></FONT></TD><TD VALIGN="TOP">
<BR>
<FONT FACE="Courier New,Courier">
			<A HREF="shared-componentDefinitions.asp#FpML_EuropeanExercise">FpML_EuropeanExercise</A>
<BR>
		</FONT></TD>
</TR>
<TR>
<TD VALIGN="TOP"><FONT FACE="Courier New,Courier">
<BR>
<A name="party"></A><B>party</B></FONT><FONT FACE="Times"> ; entity type: <A HREF="main-componentDefinitions.asp#FpML_Party">FpML_Party</A></FONT><FONT FACE="Times">
<BR>
<BR>The parties obligated to make payments from time to time during the term of the trade. This will include, at a minimum, the principal parties involved in the swap or forward rate agreement. Other parties paying or receiving fees, commissions etc. must also be specified if referenced in other party payments.<BR>
<BR>
			
		</FONT><FONT FACE="Times"><I>
<BR>Source: wd-fpml-dtd-main-3-0-2002-01-30.dtd<BR>
<BR>
</I></FONT></TD><TD VALIGN="TOP">
<BR>
<FONT FACE="Courier New,Courier">
			<A HREF="main-componentDefinitions.asp#FpML_Trade">FpML_Trade</A>
<BR>
		</FONT></TD>
</TR>
<TR>
<TD VALIGN="TOP"><FONT FACE="Courier New,Courier">
<BR>
<A name="partyId"></A><B>partyId</B></FONT><FONT FACE="Times"> ; built-in datatype: <FONT FACE="Courier New,Courier">string</FONT>
  ; coding scheme: <FONT FACE="Courier New,Courier"><i><A href="schemeDefinitions.asp#partyIdScheme">partyIdScheme</A></FONT></FONT><FONT FACE="Times">
 <BR>
<BR>A party identifier, e.g. a S.W.I.F.T. bank identifier code (BIC).<BR>
<BR>
			
		</FONT><FONT FACE="Times"><I>
<BR>Source: wd-fpml-dtd-main-3-0-2002-01-30.dtd<BR>
<BR>
</I></FONT></TD><TD VALIGN="TOP">
<BR>
<FONT FACE="Courier New,Courier">
			<A HREF="main-componentDefinitions.asp#FpML_Party">FpML_Party</A>
<BR>
		</FONT></TD>
</TR>
<TR>
<TD VALIGN="TOP"><FONT FACE="Courier New,Courier">
<BR>
<A name="partyName"></A><B>partyName</B></FONT><FONT FACE="Times"> ; built-in datatype: <FONT FACE="Courier New,Courier">string</FONT></FONT><FONT FACE="Times">
<BR>
<BR>The name of the party. A free format string. FpML does not define usage rules for this element<BR>
<BR>
			
		</FONT><FONT FACE="Times"><I>
<BR>Source: wd-fpml-dtd-main-3-0-2002-01-30.dtd<BR>
<BR>
</I></FONT></TD><TD VALIGN="TOP">
<BR>
<FONT FACE="Courier New,Courier">
			<A HREF="main-componentDefinitions.asp#FpML_Party">FpML_Party</A>
<BR>
		</FONT></TD>
</TR>
<TR>
<TD VALIGN="TOP"><FONT FACE="Courier New,Courier">
<BR>
<A name="partyReference"></A><B>partyReference</B></FONT><FONT FACE="Times"> ; empty element</FONT><FONT FACE="Times">
<BR>
<BR>A pointer style reference to a party identifier defined elsewhere in the document. The party referenced has allocated the trade identifier.<BR>
<BR>
			
			
		</FONT><FONT FACE="Times"><I>
<BR>Source: wd-fpml-dtd-shared-3-0-2002-01-30.dtd<BR>
<BR>
</I></FONT></TD><TD VALIGN="TOP">
<BR>
<FONT FACE="Courier New,Courier">
			<A HREF="shared-componentDefinitions.asp#FpML_ExerciseNotice">FpML_ExerciseNotice</A>
<BR>
			<A HREF="main-componentDefinitions.asp#FpML_PartyTradeIdentifier">FpML_PartyTradeIdentifier</A>
<BR>
		</FONT></TD>
</TR>
<TR>
<TD VALIGN="TOP"><FONT FACE="Courier New,Courier">
<BR>
<A name="partyTradeIdentifier"></A><B>partyTradeIdentifier</B></FONT><FONT FACE="Times"> ; entity type: <A HREF="main-componentDefinitions.asp#FpML_PartyTradeIdentifier">FpML_PartyTradeIdentifier</A></FONT><FONT FACE="Times">
<BR>
<BR>The trade reference identifier(s) allocated to the trade by the parties involved.<BR>
<BR>
			
		</FONT><FONT FACE="Times"><I>
<BR>Source: wd-fpml-dtd-main-3-0-2002-01-30.dtd<BR>
<BR>
</I></FONT></TD><TD VALIGN="TOP">
<BR>
<FONT FACE="Courier New,Courier">
			<A HREF="main-componentDefinitions.asp#FpML_TradeHeader">FpML_TradeHeader</A>
<BR>
		</FONT></TD>
</TR>
<TR>
<TD VALIGN="TOP"><FONT FACE="Courier New,Courier">
<BR>
<A name="parYieldCurveAdjustedMethod"></A><B>parYieldCurveAdjustedMethod</B></FONT><FONT FACE="Times"> ; entity type: <A HREF="ird-componentDefinitions.asp#FpML_YieldCurveMethod">FpML_YieldCurveMethod</A></FONT><FONT FACE="Times">
<BR>
<BR>An ISDA defined cash settlement method used for the determination of the applicable cash settlement amount.  The method is defined in the 2000 ISDA Definitions, Section 17.3. Cash Settlement Methods, paragraph (c).<BR>
<BR>
			
		</FONT><FONT FACE="Times"><I>
<BR>Source: wd-fpml-dtd-ird-3-0-2002-01-30.dtd<BR>
<BR>
</I></FONT></TD><TD VALIGN="TOP">
<BR>
<FONT FACE="Courier New,Courier">
			<A HREF="ird-componentDefinitions.asp#FpML_CashSettlement">FpML_CashSettlement</A>
<BR>
		</FONT></TD>
</TR>
<TR>
<TD VALIGN="TOP"><FONT FACE="Courier New,Courier">
<BR>
<A name="parYieldCurveUnadjustedMethod"></A><B>parYieldCurveUnadjustedMethod</B></FONT><FONT FACE="Times"> ; entity type: <A HREF="ird-componentDefinitions.asp#FpML_YieldCurveMethod">FpML_YieldCurveMethod</A></FONT><FONT FACE="Times">
<BR>
<BR>An ISDA defined cash settlement method used for the determination of the applicable cash settlement amount.  The method is defined in the 2000 ISDA Definitions, Section 17.3. Cash Settlement Methods, paragraph (e).<BR>
<BR>
			
		</FONT><FONT FACE="Times"><I>
<BR>Source: wd-fpml-dtd-ird-3-0-2002-01-30.dtd<BR>
<BR>
</I></FONT></TD><TD VALIGN="TOP">
<BR>
<FONT FACE="Courier New,Courier">
			<A HREF="ird-componentDefinitions.asp#FpML_CashSettlement">FpML_CashSettlement</A>
<BR>
		</FONT></TD>
</TR>
<TR>
<TD VALIGN="TOP"><FONT FACE="Courier New,Courier">
<BR>
<A name="payerPartyReference"></A><B>payerPartyReference</B></FONT><FONT FACE="Times"> ; empty element</FONT><FONT FACE="Times">
<BR>
<BR>A pointer style reference to a party identifier defined elsewhere in the document.<BR>
<BR>
			
			
			
			
			
		</FONT><FONT FACE="Times"><I>
<BR>Source: wd-fpml-dtd-shared-3-0-2002-01-30.dtd<BR>
<BR>
</I></FONT></TD><TD VALIGN="TOP">
<BR>
<FONT FACE="Courier New,Courier">
			<A HREF="shared-componentDefinitions.asp#FpML_Payment">FpML_Payment</A>
<BR>
			<A HREF="shared-componentDefinitions.asp#FpML_ExerciseFee">FpML_ExerciseFee</A>
<BR>
			<A HREF="shared-componentDefinitions.asp#FpML_ExerciseFeeSchedule">FpML_ExerciseFeeSchedule</A>
<BR>
			<A HREF="fx-componentDefinitions.asp#FpML_FXOptionPremium">FpML_FXOptionPremium</A>
<BR>
			<A HREF="ird-componentDefinitions.asp#FpML_InterestRateStream">FpML_InterestRateStream</A>
<BR>
		</FONT></TD>
</TR>
<TR>
<TD VALIGN="TOP"><FONT FACE="Courier New,Courier">
<BR>
<A name="payment"></A><B>payment</B></FONT><FONT FACE="Times"> ; entity type: <A HREF="shared-componentDefinitions.asp#FpML_Payment">FpML_Payment</A></FONT><FONT FACE="Times">
<BR>
<BR>A known payment between two parties.<BR>
<BR>
			
		</FONT><FONT FACE="Times"><I>
<BR>Source: wd-fpml-dtd-ird-3-0-2002-01-30.dtd<BR>
<BR>
</I></FONT></TD><TD VALIGN="TOP">
<BR>
<FONT FACE="Courier New,Courier">
			<A HREF="ird-componentDefinitions.asp#FpML_BulletPayment">FpML_BulletPayment</A>
<BR>
		</FONT></TD>
</TR>
<TR>
<TD VALIGN="TOP"><FONT FACE="Courier New,Courier">
<BR>
<A name="paymentAmount"></A><B>paymentAmount</B></FONT><FONT FACE="Times"> ; entity type: <A HREF="shared-componentDefinitions.asp#FpML_Money">FpML_Money</A></FONT><FONT FACE="Times">
<BR>
<BR>The currency amount of the payment.<BR>
<BR>
			
		</FONT><FONT FACE="Times"><I>
<BR>Source: wd-fpml-dtd-shared-3-0-2002-01-30.dtd<BR>
<BR>
</I></FONT></TD><TD VALIGN="TOP">
<BR>
<FONT FACE="Courier New,Courier">
			<A HREF="shared-componentDefinitions.asp#FpML_Payment">FpML_Payment</A>
<BR>
		</FONT></TD>
</TR>
<TR>
<TD VALIGN="TOP"><FONT FACE="Courier New,Courier">
<BR>
<A name="paymentCalculationPeriod"></A><B>paymentCalculationPeriod</B></FONT><FONT FACE="Times"> ; entity type: <A HREF="ird-componentDefinitions.asp#FpML_PaymentCalculationPeriod">FpML_PaymentCalculationPeriod</A></FONT><FONT FACE="Times">
<BR>
<BR>The adjusted payment date and associated calculation period parameters required to calculate the actual or projected payment amount. A list of payment calculation period elements may be ordered in the document by ascending adjusted payment date. An FpML document containing an unordered list of payment calculation periods is still regarded as a conformant document.<BR>
<BR>
			
		</FONT><FONT FACE="Times"><I>
<BR>Source: wd-fpml-dtd-ird-3-0-2002-01-30.dtd<BR>
<BR>
</I></FONT></TD><TD VALIGN="TOP">
<BR>
<FONT FACE="Courier New,Courier">
			<A HREF="ird-componentDefinitions.asp#FpML_Cashflows">FpML_Cashflows</A>
<BR>
		</FONT></TD>
</TR>
<TR>
<TD VALIGN="TOP"><FONT FACE="Courier New,Courier">
<BR>
<A name="paymentDate"></A><B>paymentDate</B></FONT><FONT FACE="Times"> ; entity type: <A HREF="shared-componentDefinitions.asp#FpML_AdjustableDate">FpML_AdjustableDate</A></FONT><FONT FACE="Times">
<BR>
<BR>The payment date. This date is subject to adjustment in accordance with any applicable business day convention.<BR>
<BR>
			
			
		</FONT><FONT FACE="Times"><I>
<BR>Source: wd-fpml-dtd-shared-3-0-2002-01-30.dtd<BR>
<BR>
</I></FONT></TD><TD VALIGN="TOP">
<BR>
<FONT FACE="Courier New,Courier">
			<A HREF="shared-componentDefinitions.asp#FpML_Payment">FpML_Payment</A>
<BR>
			<A HREF="ird-componentDefinitions.asp#FpML_Fra">FpML_Fra</A>
<BR>
		</FONT></TD>
</TR>
<TR>
<TD VALIGN="TOP"><FONT FACE="Courier New,Courier">
<BR>
<A name="paymentDates"></A><B>paymentDates</B></FONT><FONT FACE="Times"> ; entity type: <A HREF="ird-componentDefinitions.asp#FpML_PaymentDates">FpML_PaymentDates</A></FONT><FONT FACE="Times">
<BR>
<BR>The payment dates schedule.<BR>
<BR>
			
		</FONT><FONT FACE="Times"><I>
<BR>Source: wd-fpml-dtd-ird-3-0-2002-01-30.dtd<BR>
<BR>
</I></FONT></TD><TD VALIGN="TOP">
<BR>
<FONT FACE="Courier New,Courier">
			<A HREF="ird-componentDefinitions.asp#FpML_InterestRateStream">FpML_InterestRateStream</A>
<BR>
		</FONT></TD>
</TR>
<TR>
<TD VALIGN="TOP"><FONT FACE="Courier New,Courier">
<BR>
<A name="paymentDatesAdjustments"></A><B>paymentDatesAdjustments</B></FONT><FONT FACE="Times"> ; entity type: <A HREF="shared-componentDefinitions.asp#FpML_BusinessDayAdjustments">FpML_BusinessDayAdjustments</A></FONT><FONT FACE="Times">
<BR>
<BR>The business day convention to apply to each payment date if it would otherwise fall on a day that is not a business day in the specified financial business centers.<BR>
<BR>
			
		</FONT><FONT FACE="Times"><I>
<BR>Source: wd-fpml-dtd-ird-3-0-2002-01-30.dtd<BR>
<BR>
</I></FONT></TD><TD VALIGN="TOP">
<BR>
<FONT FACE="Courier New,Courier">
			<A HREF="ird-componentDefinitions.asp#FpML_PaymentDates">FpML_PaymentDates</A>
<BR>
		</FONT></TD>
</TR>
<TR>
<TD VALIGN="TOP"><FONT FACE="Courier New,Courier">
<BR>
<A name="paymentDaysOffset"></A><B>paymentDaysOffset</B></FONT><FONT FACE="Times"> ; entity type: <A HREF="shared-componentDefinitions.asp#FpML_Offset">FpML_Offset</A></FONT><FONT FACE="Times">
<BR>
<BR>If early payment or delayed payment is required, specifies the number of days offset that the payment occurs relative to what would otherwise be the unadjusted payment date.  The offset can be specified in terms of either calendar or business days.  Even in the case of a calendar days offset, the resulting payment date, adjusted for the specified calendar days offset, will still be adjusted in accordance with the specified payment dates adjustments.  This element should only be included if early or delayed payment is applicable, i.e. if the periodMultiplier element value is not equal to zero.  An early payment would be indicated by a negative periodMultiplier element value and a delayed payment (or payment lag) would be indicated by a positive periodMultiplier element value.<BR>
<BR>
			
		</FONT><FONT FACE="Times"><I>
<BR>Source: wd-fpml-dtd-ird-3-0-2002-01-30.dtd<BR>
<BR>
</I></FONT></TD><TD VALIGN="TOP">
<BR>
<FONT FACE="Courier New,Courier">
			<A HREF="ird-componentDefinitions.asp#FpML_PaymentDates">FpML_PaymentDates</A>
<BR>
		</FONT></TD>
</TR>
<TR>
<TD VALIGN="TOP"><FONT FACE="Courier New,Courier">
<BR>
<A name="paymentFrequency"></A><B>paymentFrequency</B></FONT><FONT FACE="Times"> ; entity type: <A HREF="shared-componentDefinitions.asp#FpML_Interval">FpML_Interval</A></FONT><FONT FACE="Times">
<BR>
<BR>The frequency at which regular payment dates occur. If the payment frequency is equal to the frequency defined in the calculation period dates component then one calculation period contributes to each payment amount. If the payment frequency is less frequent than the frequency defined in the calculation period dates component then more than one calculation period will contribute to each payment amount. A payment frequency more frequent than the calculation period frequency or one that is not a multiple of the calculation period frequency is invalid.<BR>
<BR>
			
		</FONT><FONT FACE="Times"><I>
<BR>Source: wd-fpml-dtd-ird-3-0-2002-01-30.dtd<BR>
<BR>
</I></FONT></TD><TD VALIGN="TOP">
<BR>
<FONT FACE="Courier New,Courier">
			<A HREF="ird-componentDefinitions.asp#FpML_PaymentDates">FpML_PaymentDates</A>
<BR>
		</FONT></TD>
</TR>
<TR>
<TD VALIGN="TOP"><FONT FACE="Courier New,Courier">
<BR>
<A name="paymentType"></A><B>paymentType</B></FONT><FONT FACE="Times"> ; built-in datatype: <FONT FACE="Courier New,Courier">string</FONT>
  ; coding scheme: <FONT FACE="Courier New,Courier"><i><A href="schemeDefinitions.asp#paymentTypeScheme">paymentTypeScheme</A></FONT></FONT><FONT FACE="Times">
 <BR>
<BR>A classification of the type of fee or additional payment, e.g. brokerage, upfront fee etc. FpML does not define domain values for this element.<BR>
<BR>
			
		</FONT><FONT FACE="Times"><I>
<BR>Source: wd-fpml-dtd-shared-3-0-2002-01-30.dtd<BR>
<BR>
</I></FONT></TD><TD VALIGN="TOP">
<BR>
<FONT FACE="Courier New,Courier">
			<A HREF="shared-componentDefinitions.asp#FpML_Fee">FpML_Fee</A>
<BR>
		</FONT></TD>
</TR>
<TR>
<TD VALIGN="TOP"><FONT FACE="Courier New,Courier">
<BR>
<A name="payoutCurrency"></A><B>payoutCurrency</B></FONT><FONT FACE="Times"> ; built-in datatype: <FONT FACE="Courier New,Courier">string</FONT>
  ; coding scheme: <FONT FACE="Courier New,Courier"><i><A href="schemeDefinitions.asp#currencyScheme">currencyScheme</A></FONT></FONT><FONT FACE="Times">
 <BR>
<BR>The ISO code of the currency in which a payout (if any) is to be made when a trigger is hit on a digital or barrier option.<BR>
<BR>
			
		</FONT><FONT FACE="Times"><I>
<BR>Source: wd-fpml-dtd-fx-3-0-2002-01-30.dtd<BR>
<BR>
</I></FONT></TD><TD VALIGN="TOP">
<BR>
<FONT FACE="Courier New,Courier">
			<A HREF="fx-componentDefinitions.asp#FpML_FXAverageRateOption">FpML_FXAverageRateOption</A>
<BR>
		</FONT></TD>
</TR>
<TR>
<TD VALIGN="TOP"><FONT FACE="Courier New,Courier">
<BR>
<A name="payoutFormula"></A><B>payoutFormula</B></FONT><FONT FACE="Times"> ; built-in datatype: <FONT FACE="Courier New,Courier">string</FONT></FONT><FONT FACE="Times">
<BR>
<BR>The description of the mathematical computation for how the payout is computed.<BR>
<BR>
			
		</FONT><FONT FACE="Times"><I>
<BR>Source: wd-fpml-dtd-fx-3-0-2002-01-30.dtd<BR>
<BR>
</I></FONT></TD><TD VALIGN="TOP">
<BR>
<FONT FACE="Courier New,Courier">
			<A HREF="fx-componentDefinitions.asp#FpML_FXAverageRateOption">FpML_FXAverageRateOption</A>
<BR>
		</FONT></TD>
</TR>
<TR>
<TD VALIGN="TOP"><FONT FACE="Courier New,Courier">
<BR>
<A name="payoutStyle"></A><B>payoutStyle</B></FONT><FONT FACE="Times"> ; built-in datatype: <FONT FACE="Courier New,Courier">string</FONT>
  ; coding scheme: <FONT FACE="Courier New,Courier"><i><A href="schemeDefinitions.asp#payoutScheme">payoutScheme</A></FONT></FONT><FONT FACE="Times">
 <BR>
<BR>The trigger event and payout may be asynchonous. A payout may become due on the trigger event, or the payout may (by agreeement at initiation) be deferred (for example) to the maturity date.<BR>
<BR>
			
		</FONT><FONT FACE="Times"><I>
<BR>Source: wd-fpml-dtd-fx-3-0-2002-01-30.dtd<BR>
<BR>
</I></FONT></TD><TD VALIGN="TOP">
<BR>
<FONT FACE="Courier New,Courier">
			<A HREF="fx-componentDefinitions.asp#FpML_FXOptionPayout">FpML_FXOptionPayout</A>
<BR>
		</FONT></TD>
</TR>
<TR>
<TD VALIGN="TOP"><FONT FACE="Courier New,Courier">
<BR>
<A name="payRelativeTo"></A><B>payRelativeTo</B></FONT><FONT FACE="Times"> ; built-in datatype: <FONT FACE="Courier New,Courier">string</FONT>
  ; coding scheme: <FONT FACE="Courier New,Courier"><i><A href="schemeDefinitions.asp#payRelativeToScheme">payRelativeToScheme</A></FONT></FONT><FONT FACE="Times">
 <BR>
<BR>Specifies whether the payments occur relative to each adjusted calculation period start date, adjusted calculation period end date or each reset date. The reset date is applicable in the case of certain euro (former French Franc) floating rate indices. Calculation period start date means relative to the start of the first calculation period contributing to a given payment. Similarly, calculation period end date means the end of the last calculation period contributing to a given payment.<BR>
<BR>
			
		</FONT><FONT FACE="Times"><I>
<BR>Source: wd-fpml-dtd-ird-3-0-2002-01-30.dtd<BR>
<BR>
</I></FONT></TD><TD VALIGN="TOP">
<BR>
<FONT FACE="Courier New,Courier">
			<A HREF="ird-componentDefinitions.asp#FpML_PaymentDates">FpML_PaymentDates</A>
<BR>
		</FONT></TD>
</TR>
<TR>
<TD VALIGN="TOP"><FONT FACE="Courier New,Courier">
<BR>
<A name="period"></A><B>period</B></FONT><FONT FACE="Times"> ; built-in datatype: <FONT FACE="Courier New,Courier">string</FONT>
  ; coding scheme: <FONT FACE="Courier New,Courier"><i><A href="schemeDefinitions.asp#periodScheme">periodScheme</A></FONT></FONT><FONT FACE="Times">
 <BR>
<BR>A time period, e.g. a day, week, month, year or term of the stream. If the periodMultiplier value is 0 (zero) then period must contain the value D (day).<BR>
<BR>
			
		</FONT><FONT FACE="Times"><I>
<BR>Source: wd-fpml-dtd-shared-3-0-2002-01-30.dtd<BR>
<BR>
</I></FONT></TD><TD VALIGN="TOP">
<BR>
<FONT FACE="Courier New,Courier">
			<A HREF="shared-componentDefinitions.asp#FpML_Interval">FpML_Interval</A>
<BR>
		</FONT></TD>
</TR>
<TR>
<TD VALIGN="TOP"><FONT FACE="Courier New,Courier">
<BR>
<A name="periodMultiplier"></A><B>periodMultiplier</B></FONT><FONT FACE="Times"> ; built-in datatype: <FONT FACE="Courier New,Courier">integer</FONT></FONT><FONT FACE="Times">
<BR>
<BR>A time period multiplier, e.g. 1, 2 or 3 etc. A negative value can be used when specifying an offset relative to another date, e.g. -2 days. If the period value is T (Term) then periodMultiplier must contain the value 1.<BR>
<BR>
			
		</FONT><FONT FACE="Times"><I>
<BR>Source: wd-fpml-dtd-shared-3-0-2002-01-30.dtd<BR>
<BR>
</I></FONT></TD><TD VALIGN="TOP">
<BR>
<FONT FACE="Courier New,Courier">
			<A HREF="shared-componentDefinitions.asp#FpML_Interval">FpML_Interval</A>
<BR>
		</FONT></TD>
</TR>
<TR>
<TD VALIGN="TOP"><FONT FACE="Courier New,Courier">
<BR>
<A name="periodSkip"></A><B>periodSkip</B></FONT><FONT FACE="Times"> ; built-in datatype: <FONT FACE="Courier New,Courier">positiveInteger</FONT></FONT><FONT FACE="Times">
<BR>
<BR>The number of periods in the referenced date schedule that are between each date in the relative date schedule. Thus a skip of 2 would mean that dates are relative to every second date in the referenced schedule. If present this should have a value greater than 1.<BR>
<BR>
			
		</FONT><FONT FACE="Times"><I>
<BR>Source: wd-fpml-dtd-shared-3-0-2002-01-30.dtd<BR>
<BR>
</I></FONT></TD><TD VALIGN="TOP">
<BR>
<FONT FACE="Courier New,Courier">
			<A HREF="shared-componentDefinitions.asp#FpML_RelativeDates">FpML_RelativeDates</A>
<BR>
		</FONT></TD>
</TR>
<TR>
<TD VALIGN="TOP"><FONT FACE="Courier New,Courier">
<BR>
<A name="postalCode"></A><B>postalCode</B></FONT><FONT FACE="Times"> ; built-in datatype: <FONT FACE="Courier New,Courier">string</FONT></FONT><FONT FACE="Times">
<BR>
<BR>The code, required for computerised mail sorting systems, that is allocated to a physical address by a national postal authority.<BR>
<BR>
			
		</FONT><FONT FACE="Times"><I>
<BR>Source: wd-fpml-dtd-fx-3-0-2002-01-30.dtd<BR>
<BR>
</I></FONT></TD><TD VALIGN="TOP">
<BR>
<FONT FACE="Courier New,Courier">
			<A HREF="fx-componentDefinitions.asp#FpML_Address">FpML_Address</A>
<BR>
		</FONT></TD>
</TR>
<TR>
<TD VALIGN="TOP"><FONT FACE="Courier New,Courier">
<BR>
<A name="precision"></A><B>precision</B></FONT><FONT FACE="Times"> ; built-in datatype: <FONT FACE="Courier New,Courier">nonNegativeInteger</FONT></FONT><FONT FACE="Times">
<BR>
<BR>Specifies the rounding precision in terms of a number of decimal places. Note how a percentage rate rounding of 5 decimal places is expressed as a rounding precision of 7 in the FpML document since the percentage is expressed as a decimal, e.g. 9.876543% (or 0.09876543) being rounded to the nearest 5 decimal places is 9.87654% (or 0.0987654).<BR>
<BR>
			
			
		</FONT><FONT FACE="Times"><I>
<BR>Source: wd-fpml-dtd-shared-3-0-2002-01-30.dtd<BR>
<BR>
</I></FONT></TD><TD VALIGN="TOP">
<BR>
<FONT FACE="Courier New,Courier">
			<A HREF="shared-componentDefinitions.asp#FpML_Rounding">FpML_Rounding</A>
<BR>
			<A HREF="fx-componentDefinitions.asp#FpML_FXAverageRateOption">FpML_FXAverageRateOption</A>
<BR>
		</FONT></TD>
</TR>
<TR>
<TD VALIGN="TOP"><FONT FACE="Courier New,Courier">
<BR>
<A name="premium"></A><B>premium</B></FONT><FONT FACE="Times"> ; entity type: <A HREF="shared-componentDefinitions.asp#FpML_Payment">FpML_Payment</A></FONT><FONT FACE="Times">
<BR>
<BR>The option premium amount payable by buyer to seller on the specified payment date.<BR>
<BR>
			
		</FONT><FONT FACE="Times"><I>
<BR>Source: wd-fpml-dtd-ird-3-0-2002-01-30.dtd<BR>
<BR>
</I></FONT></TD><TD VALIGN="TOP">
<BR>
<FONT FACE="Courier New,Courier">
			<A HREF="ird-componentDefinitions.asp#FpML_Swaption">FpML_Swaption</A>
<BR>
		</FONT></TD>
</TR>
<TR>
<TD VALIGN="TOP"><FONT FACE="Courier New,Courier">
<BR>
<A name="premiumAmount"></A><B>premiumAmount</B></FONT><FONT FACE="Times"> ; entity type: <A HREF="shared-componentDefinitions.asp#FpML_Money">FpML_Money</A></FONT><FONT FACE="Times">
<BR>
<BR>The specific currency and amount of the option premium.<BR>
<BR>
			
		</FONT><FONT FACE="Times"><I>
<BR>Source: wd-fpml-dtd-fx-3-0-2002-01-30.dtd<BR>
<BR>
</I></FONT></TD><TD VALIGN="TOP">
<BR>
<FONT FACE="Courier New,Courier">
			<A HREF="fx-componentDefinitions.asp#FpML_FXOptionPremium">FpML_FXOptionPremium</A>
<BR>
		</FONT></TD>
</TR>
<TR>
<TD VALIGN="TOP"><FONT FACE="Courier New,Courier">
<BR>
<A name="premiumQuote"></A><B>premiumQuote</B></FONT><FONT FACE="Times"> ; entity type: <A HREF="fx-componentDefinitions.asp#FpML_PremiumQuote">FpML_PremiumQuote</A></FONT><FONT FACE="Times">
<BR>
<BR>This is the option premium as quoted. It is expected to be consistent with the premiumAmount and is for information only.<BR>
<BR>
			
		</FONT><FONT FACE="Times"><I>
<BR>Source: wd-fpml-dtd-fx-3-0-2002-01-30.dtd<BR>
<BR>
</I></FONT></TD><TD VALIGN="TOP">
<BR>
<FONT FACE="Courier New,Courier">
			<A HREF="fx-componentDefinitions.asp#FpML_FXOptionPremium">FpML_FXOptionPremium</A>
<BR>
		</FONT></TD>
</TR>
<TR>
<TD VALIGN="TOP"><FONT FACE="Courier New,Courier">
<BR>
<A name="premiumQuoteBasis"></A><B>premiumQuoteBasis</B></FONT><FONT FACE="Times"> ; built-in datatype: <FONT FACE="Courier New,Courier">string</FONT>
  ; coding scheme: <FONT FACE="Courier New,Courier"><i><A href="schemeDefinitions.asp#premiumQuoteBasisScheme">premiumQuoteBasisScheme</A></FONT></FONT><FONT FACE="Times">
 <BR>
<BR>The method by which the option premium was quoted.<BR>
<BR>
			
		</FONT><FONT FACE="Times"><I>
<BR>Source: wd-fpml-dtd-fx-3-0-2002-01-30.dtd<BR>
<BR>
</I></FONT></TD><TD VALIGN="TOP">
<BR>
<FONT FACE="Courier New,Courier">
			<A HREF="fx-componentDefinitions.asp#FpML_PremiumQuote">FpML_PremiumQuote</A>
<BR>
		</FONT></TD>
</TR>
<TR>
<TD VALIGN="TOP"><FONT FACE="Courier New,Courier">
<BR>
<A name="premiumSettlementDate"></A><B>premiumSettlementDate</B></FONT><FONT FACE="Times"> ; built-in datatype: <FONT FACE="Courier New,Courier">date</FONT></FONT><FONT FACE="Times">
<BR>
<BR>The agreed-upon date when the option premium will be settled.<BR>
<BR>
			
		</FONT><FONT FACE="Times"><I>
<BR>Source: wd-fpml-dtd-fx-3-0-2002-01-30.dtd<BR>
<BR>
</I></FONT></TD><TD VALIGN="TOP">
<BR>
<FONT FACE="Courier New,Courier">
			<A HREF="fx-componentDefinitions.asp#FpML_FXOptionPremium">FpML_FXOptionPremium</A>
<BR>
		</FONT></TD>
</TR>
<TR>
<TD VALIGN="TOP"><FONT FACE="Courier New,Courier">
<BR>
<A name="premiumValue"></A><B>premiumValue</B></FONT><FONT FACE="Times"> ; built-in datatype: <FONT FACE="Courier New,Courier">decimal</FONT></FONT><FONT FACE="Times">
<BR>
<BR>The value of the premium quote. In general this will be either a percentage or an explicit amount.<BR>
<BR>
			
		</FONT><FONT FACE="Times"><I>
<BR>Source: wd-fpml-dtd-fx-3-0-2002-01-30.dtd<BR>
<BR>
</I></FONT></TD><TD VALIGN="TOP">
<BR>
<FONT FACE="Courier New,Courier">
			<A HREF="fx-componentDefinitions.asp#FpML_PremiumQuote">FpML_PremiumQuote</A>
<BR>
		</FONT></TD>
</TR>
<TR>
<TD VALIGN="TOP"><FONT FACE="Courier New,Courier">
<BR>
<A name="primaryRateSource"></A><B>primaryRateSource</B></FONT><FONT FACE="Times"> ; entity type: <A HREF="shared-componentDefinitions.asp#FpML_InformationSource">FpML_InformationSource</A></FONT><FONT FACE="Times">
<BR>
<BR>The primary source for where the rate observation will occur.  Will typically be either a page or a reference bank published rate.<BR>
<BR>
			
			
		</FONT><FONT FACE="Times"><I>
<BR>Source: wd-fpml-dtd-fx-3-0-2002-01-30.dtd<BR>
<BR>
</I></FONT></TD><TD VALIGN="TOP">
<BR>
<FONT FACE="Courier New,Courier">
			<A HREF="fx-componentDefinitions.asp#FpML_FXFixing">FpML_FXFixing</A>
<BR>
			<A HREF="fx-componentDefinitions.asp#FpML_FXAverageRateOption">FpML_FXAverageRateOption</A>
<BR>
		</FONT></TD>
</TR>
<TR>
<TD VALIGN="TOP"><FONT FACE="Courier New,Courier">
<BR>
<A name="principalExchange"></A><B>principalExchange</B></FONT><FONT FACE="Times"> ; entity type: <A HREF="ird-componentDefinitions.asp#FpML_PrincipalExchange">FpML_PrincipalExchange</A></FONT><FONT FACE="Times">
<BR>
<BR>The initial, intermediate and final principal exchange amounts. Typically required on cross currency interest rate swaps where actual exchanges of principal occur. A list of principal exchange elements may be ordered in the document by ascending adjusted principal exchange date. An FpML document containing an unordered principal exchange list is still regarded as a conformant document.<BR>
<BR>
			
		</FONT><FONT FACE="Times"><I>
<BR>Source: wd-fpml-dtd-ird-3-0-2002-01-30.dtd<BR>
<BR>
</I></FONT></TD><TD VALIGN="TOP">
<BR>
<FONT FACE="Courier New,Courier">
			<A HREF="ird-componentDefinitions.asp#FpML_Cashflows">FpML_Cashflows</A>
<BR>
		</FONT></TD>
</TR>
<TR>
<TD VALIGN="TOP"><FONT FACE="Courier New,Courier">
<BR>
<A name="principalExchangeAmount"></A><B>principalExchangeAmount</B></FONT><FONT FACE="Times"> ; built-in datatype: <FONT FACE="Courier New,Courier">decimal</FONT></FONT><FONT FACE="Times">
<BR>
<BR>The principal exchange amount. This amount should be positive if the stream payer is paying the exchange amount and signed negative if they are receiving it.<BR>
<BR>
			
		</FONT><FONT FACE="Times"><I>
<BR>Source: wd-fpml-dtd-ird-3-0-2002-01-30.dtd<BR>
<BR>
</I></FONT></TD><TD VALIGN="TOP">
<BR>
<FONT FACE="Courier New,Courier">
			<A HREF="ird-componentDefinitions.asp#FpML_PrincipalExchange">FpML_PrincipalExchange</A>
<BR>
		</FONT></TD>
</TR>
<TR>
<TD VALIGN="TOP"><FONT FACE="Courier New,Courier">
<BR>
<A name="principalExchanges"></A><B>principalExchanges</B></FONT><FONT FACE="Times"> ; entity type: <A HREF="ird-componentDefinitions.asp#FpML_PrincipalExchanges">FpML_PrincipalExchanges</A></FONT><FONT FACE="Times">
<BR>
<BR>The true/false flags indicating whether initial, intermediate or final exchanges of principal should occur.<BR>
<BR>
			
		</FONT><FONT FACE="Times"><I>
<BR>Source: wd-fpml-dtd-ird-3-0-2002-01-30.dtd<BR>
<BR>
</I></FONT></TD><TD VALIGN="TOP">
<BR>
<FONT FACE="Courier New,Courier">
			<A HREF="ird-componentDefinitions.asp#FpML_InterestRateStream">FpML_InterestRateStream</A>
<BR>
		</FONT></TD>
</TR>
<TR>
<TD VALIGN="TOP"><FONT FACE="Courier New,Courier">
<BR>
<A name="productType"></A><B>productType</B></FONT><FONT FACE="Times"> ; built-in datatype: <FONT FACE="Courier New,Courier">string</FONT>
  ; coding scheme: <FONT FACE="Courier New,Courier"><i><A href="schemeDefinitions.asp#productTypeScheme">productTypeScheme</A></FONT></FONT><FONT FACE="Times">
 <BR>
<BR>A classification of the type of product. Fpml does not define a domain of values for this element.<BR>
<BR>
			
		</FONT><FONT FACE="Times"><I>
<BR>Source: wd-fpml-dtd-shared-3-0-2002-01-30.dtd<BR>
<BR>
</I></FONT></TD><TD VALIGN="TOP">
<BR>
<FONT FACE="Courier New,Courier">
			<A HREF="shared-componentDefinitions.asp#FpML_Product">FpML_Product</A>
<BR>
		</FONT></TD>
</TR>
<TR>
<TD VALIGN="TOP"><FONT FACE="Courier New,Courier">
<BR>
<A name="putCurrencyAmount"></A><B>putCurrencyAmount</B></FONT><FONT FACE="Times"> ; entity type: <A HREF="shared-componentDefinitions.asp#FpML_Money">FpML_Money</A></FONT><FONT FACE="Times">
<BR>
<BR>The currency amount that the option gives the right to sell.<BR>
<BR>
			
			
		</FONT><FONT FACE="Times"><I>
<BR>Source: wd-fpml-dtd-fx-3-0-2002-01-30.dtd<BR>
<BR>
</I></FONT></TD><TD VALIGN="TOP">
<BR>
<FONT FACE="Courier New,Courier">
			<A HREF="fx-componentDefinitions.asp#FpML_FXOptionLeg">FpML_FXOptionLeg</A>
<BR>
			<A HREF="fx-componentDefinitions.asp#FpML_FXAverageRateOption">FpML_FXAverageRateOption</A>
<BR>
		</FONT></TD>
</TR>
<TR>
<TD VALIGN="TOP"><FONT FACE="Courier New,Courier">
<BR>
<A name="quotationRateType"></A><B>quotationRateType</B></FONT><FONT FACE="Times"> ; built-in datatype: <FONT FACE="Courier New,Courier">string</FONT>
  ; coding scheme: <FONT FACE="Courier New,Courier"><i><A href="schemeDefinitions.asp#quotationRateTypeScheme">quotationRateTypeScheme</A></FONT></FONT><FONT FACE="Times">
 <BR>
<BR>Which rate quote is to be observed, either Bid, Mid, Offer or Exercising Party Pays.  The meaning of Exercising Party Pays is defined in the 2000 ISDA Definitions, Section 17.2. Certain Definitions Relating to Cash Settlement, paragraph (j)<BR>
<BR>
			
			
		</FONT><FONT FACE="Times"><I>
<BR>Source: wd-fpml-dtd-ird-3-0-2002-01-30.dtd<BR>
<BR>
</I></FONT></TD><TD VALIGN="TOP">
<BR>
<FONT FACE="Courier New,Courier">
			<A HREF="ird-componentDefinitions.asp#FpML_CashPriceMethod">FpML_CashPriceMethod</A>
<BR>
			<A HREF="ird-componentDefinitions.asp#FpML_YieldCurveMethod">FpML_YieldCurveMethod</A>
<BR>
		</FONT></TD>
</TR>
<TR>
<TD VALIGN="TOP"><FONT FACE="Courier New,Courier">
<BR>
<A name="quoteBasis"></A><B>quoteBasis</B></FONT><FONT FACE="Times"> ; built-in datatype: <FONT FACE="Courier New,Courier">string</FONT>
  ; coding scheme: <FONT FACE="Courier New,Courier"><i><A href="schemeDefinitions.asp#quoteBasisScheme">quoteBasisScheme</A></FONT></FONT><FONT FACE="Times">
 <BR>
<BR>The method by which the exchange rate is quoted.<BR>
<BR>
			
		</FONT><FONT FACE="Times"><I>
<BR>Source: wd-fpml-dtd-fx-3-0-2002-01-30.dtd<BR>
<BR>
</I></FONT></TD><TD VALIGN="TOP">
<BR>
<FONT FACE="Courier New,Courier">
			<A HREF="fx-componentDefinitions.asp#FpML_QuotedCurrencyPair">FpML_QuotedCurrencyPair</A>
<BR>
		</FONT></TD>
</TR>
<TR>
<TD VALIGN="TOP"><FONT FACE="Courier New,Courier">
<BR>
<A name="quotedAs"></A><B>quotedAs</B></FONT><FONT FACE="Times"> ; entity type: <A HREF="fx-componentDefinitions.asp#FpML_QuotedAs">FpML_QuotedAs</A></FONT><FONT FACE="Times">
<BR>
<BR>Describes how the option was quoted.<BR>
<BR>
			
		</FONT><FONT FACE="Times"><I>
<BR>Source: wd-fpml-dtd-fx-3-0-2002-01-30.dtd<BR>
<BR>
</I></FONT></TD><TD VALIGN="TOP">
<BR>
<FONT FACE="Courier New,Courier">
			<A HREF="fx-componentDefinitions.asp#FpML_FXOptionLeg">FpML_FXOptionLeg</A>
<BR>
		</FONT></TD>
</TR>
<TR>
<TD VALIGN="TOP"><FONT FACE="Courier New,Courier">
<BR>
<A name="quotedCurrencyPair"></A><B>quotedCurrencyPair</B></FONT><FONT FACE="Times"> ; entity type: <A HREF="fx-componentDefinitions.asp#FpML_QuotedCurrencyPair">FpML_QuotedCurrencyPair</A></FONT><FONT FACE="Times">
<BR>
<BR>Defines the two currencies for an FX trade and the quotation relationship between the two currencies.<BR>
<BR>
			
			
			
			
			
			
		</FONT><FONT FACE="Times"><I>
<BR>Source: wd-fpml-dtd-fx-3-0-2002-01-30.dtd<BR>
<BR>
</I></FONT></TD><TD VALIGN="TOP">
<BR>
<FONT FACE="Courier New,Courier">
			<A HREF="fx-componentDefinitions.asp#FpML_FXFixing">FpML_FXFixing</A>
<BR>
			<A HREF="fx-componentDefinitions.asp#FpML_FXDigitalOption">FpML_FXDigitalOption</A>
<BR>
			<A HREF="fx-componentDefinitions.asp#FpML_FXBarrier">FpML_FXBarrier</A>
<BR>
			<A HREF="fx-componentDefinitions.asp#FpML_FXAmericanTrigger">FpML_FXAmericanTrigger</A>
<BR>
			<A HREF="fx-componentDefinitions.asp#FpML_FXEuropeanTrigger">FpML_FXEuropeanTrigger</A>
<BR>
			<A HREF="fx-componentDefinitions.asp#FpML_FXRate">FpML_FXRate</A>
<BR>
		</FONT></TD>
</TR>
<TR>
<TD VALIGN="TOP"><FONT FACE="Courier New,Courier">
<BR>
<A name="quotedTenor"></A><B>quotedTenor</B></FONT><FONT FACE="Times"> ; entity type: <A HREF="shared-componentDefinitions.asp#FpML_Interval">FpML_Interval</A></FONT><FONT FACE="Times">
<BR>
<BR>Code denoting the tenor of the option leg.<BR>
<BR>
			
		</FONT><FONT FACE="Times"><I>
<BR>Source: wd-fpml-dtd-fx-3-0-2002-01-30.dtd<BR>
<BR>
</I></FONT></TD><TD VALIGN="TOP">
<BR>
<FONT FACE="Courier New,Courier">
			<A HREF="fx-componentDefinitions.asp#FpML_QuotedAs">FpML_QuotedAs</A>
<BR>
		</FONT></TD>
</TR>
<TR>
<TD VALIGN="TOP"><FONT FACE="Courier New,Courier">
<BR>
<A name="rate"></A><B>rate</B></FONT><FONT FACE="Times"> ; built-in datatype: <FONT FACE="Courier New,Courier">decimal</FONT></FONT><FONT FACE="Times">
<BR>
<BR>The rate of exchange between the two currencies of the leg of a deal.  Must be specified with a quote basis.<BR>
<BR>
			
			
			
		</FONT><FONT FACE="Times"><I>
<BR>Source: wd-fpml-dtd-fx-3-0-2002-01-30.dtd<BR>
<BR>
</I></FONT></TD><TD VALIGN="TOP">
<BR>
<FONT FACE="Courier New,Courier">
			<A HREF="fx-componentDefinitions.asp#FpML_FXStrikePrice">FpML_FXStrikePrice</A>
<BR>
			<A HREF="fx-componentDefinitions.asp#FpML_FXRate">FpML_FXRate</A>
<BR>
			<A HREF="fx-componentDefinitions.asp#FpML_SideRate">FpML_SideRate</A>
<BR>
		</FONT></TD>
</TR>
<TR>
<TD VALIGN="TOP"><FONT FACE="Courier New,Courier">
<BR>
<A name="rateCutOffDaysOffset"></A><B>rateCutOffDaysOffset</B></FONT><FONT FACE="Times"> ; entity type: <A HREF="shared-componentDefinitions.asp#FpML_Offset">FpML_Offset</A></FONT><FONT FACE="Times">
<BR>
<BR>Specifies the number of business days before the period end date when the rate cut-off date is assumed to apply. The financial business centers associated with determining the rate cut-off date are those specified in the reset dates adjustments. The rate cut-off number of days must be a negative integer (a value of zero would imply no rate cut off applies in which case the rateCutOffDaysOffset element should not be included). The relevant rate for each reset date in the period from, and including, a rate cut-off date to, but excluding, the next applicable period end date (or, in the case of the last calculation period, the termination date) will (solely for purposes of calculating the floating amount payable on the next applicable payment date) be deemed to be the relevant rate in effect on that rate cut-off date. For example, if rate cut-off days for a daily averaging deal is -2 business days, then the refix rate applied on (period end date - 2 days) will also be applied as the reset on (period end date - 1 day), i.e. the actual number of reset dates remains the same but from the rate cut-off date until the period end date, the same refix rate is applied. Note that in the case of several calculation periods contributing to a single payment, the rate cut-off is assumed only to apply to the final calculation period contributing to that payment. The day type associated with the offset must imply a business days offset.<BR>
<BR>
			
		</FONT><FONT FACE="Times"><I>
<BR>Source: wd-fpml-dtd-ird-3-0-2002-01-30.dtd<BR>
<BR>
</I></FONT></TD><TD VALIGN="TOP">
<BR>
<FONT FACE="Courier New,Courier">
			<A HREF="ird-componentDefinitions.asp#FpML_ResetDates">FpML_ResetDates</A>
<BR>
		</FONT></TD>
</TR>
<TR>
<TD VALIGN="TOP"><FONT FACE="Courier New,Courier">
<BR>
<A name="rateObservation"></A><B>rateObservation</B></FONT><FONT FACE="Times"> ; entity type: <A HREF="shared-componentDefinitions.asp#FpML_RateObservation">FpML_RateObservation</A></FONT><FONT FACE="Times">
<BR>
<BR>The details of a particular rate observation, including the fixing date and observed rate. A list of rate observation elements may be ordered in the document by ascending adjusted fixing date. An FpML document containing an unordered list of rate observations is still regarded as a conformant document.<BR>
<BR>
			
		</FONT><FONT FACE="Times"><I>
<BR>Source: wd-fpml-dtd-ird-3-0-2002-01-30.dtd<BR>
<BR>
</I></FONT></TD><TD VALIGN="TOP">
<BR>
<FONT FACE="Courier New,Courier">
			<A HREF="ird-componentDefinitions.asp#FpML_FloatingRateDefinition">FpML_FloatingRateDefinition</A>
<BR>
		</FONT></TD>
</TR>
<TR>
<TD VALIGN="TOP"><FONT FACE="Courier New,Courier">
<BR>
<A name="rateReference"></A><B>rateReference</B></FONT><FONT FACE="Times"> ; empty element</FONT><FONT FACE="Times">
<BR>
<BR>A pointer style reference to a floating rate component defined as part of a stub calculation period amount component. It is only required when it is necessary to distinguish two rate observations for the same fixing date which could occur when linear interpolation of two different rates occurs for a stub calculation period.<BR>
<BR>
			
		</FONT><FONT FACE="Times"><I>
<BR>Source: wd-fpml-dtd-shared-3-0-2002-01-30.dtd<BR>
<BR>
</I></FONT></TD><TD VALIGN="TOP">
<BR>
<FONT FACE="Courier New,Courier">
			<A HREF="shared-componentDefinitions.asp#FpML_RateObservation">FpML_RateObservation</A>
<BR>
		</FONT></TD>
</TR>
<TR>
<TD VALIGN="TOP"><FONT FACE="Courier New,Courier">
<BR>
<A name="rateSource"></A><B>rateSource</B></FONT><FONT FACE="Times"> ; built-in datatype: <FONT FACE="Courier New,Courier">string</FONT>
  ; coding scheme: <FONT FACE="Courier New,Courier"><i><A href="schemeDefinitions.asp#informationProviderScheme">informationProviderScheme</A></FONT></FONT><FONT FACE="Times">
 <BR>
<BR>An information source for obtaining a market rate.  For example Bloomberg, Reuters, Telerate etc.<BR>
<BR>
			
		</FONT><FONT FACE="Times"><I>
<BR>Source: wd-fpml-dtd-shared-3-0-2002-01-30.dtd<BR>
<BR>
</I></FONT></TD><TD VALIGN="TOP">
<BR>
<FONT FACE="Courier New,Courier">
			<A HREF="shared-componentDefinitions.asp#FpML_InformationSource">FpML_InformationSource</A>
<BR>
		</FONT></TD>
</TR>
<TR>
<TD VALIGN="TOP"><FONT FACE="Courier New,Courier">
<BR>
<A name="rateSourcePage"></A><B>rateSourcePage</B></FONT><FONT FACE="Times"> ; built-in datatype: <FONT FACE="Courier New,Courier">string</FONT>
  ; coding scheme: <FONT FACE="Courier New,Courier"><i><A href="schemeDefinitions.asp#rateSourcePageScheme">rateSourcePageScheme</A></FONT></FONT><FONT FACE="Times">
 <BR>
<BR>A specific page for the rate source for obtaining a market rate.<BR>
<BR>
			
		</FONT><FONT FACE="Times"><I>
<BR>Source: wd-fpml-dtd-shared-3-0-2002-01-30.dtd<BR>
<BR>
</I></FONT></TD><TD VALIGN="TOP">
<BR>
<FONT FACE="Courier New,Courier">
			<A HREF="shared-componentDefinitions.asp#FpML_InformationSource">FpML_InformationSource</A>
<BR>
		</FONT></TD>
</TR>
<TR>
<TD VALIGN="TOP"><FONT FACE="Courier New,Courier">
<BR>
<A name="rateSourcePageHeading"></A><B>rateSourcePageHeading</B></FONT><FONT FACE="Times"> ; built-in datatype: <FONT FACE="Courier New,Courier">string</FONT></FONT><FONT FACE="Times">
<BR>
<BR>The specific information source page for obtaining a market rate.  For example, 3750 (Telerate), LIBO (Reuters) etc.<BR>
<BR>
			
		</FONT><FONT FACE="Times"><I>
<BR>Source: wd-fpml-dtd-shared-3-0-2002-01-30.dtd<BR>
<BR>
</I></FONT></TD><TD VALIGN="TOP">
<BR>
<FONT FACE="Courier New,Courier">
			<A HREF="shared-componentDefinitions.asp#FpML_InformationSource">FpML_InformationSource</A>
<BR>
		</FONT></TD>
</TR>
<TR>
<TD VALIGN="TOP"><FONT FACE="Courier New,Courier">
<BR>
<A name="rateTreatment"></A><B>rateTreatment</B></FONT><FONT FACE="Times"> ; built-in datatype: <FONT FACE="Courier New,Courier">string</FONT>
  ; coding scheme: <FONT FACE="Courier New,Courier"><i><A href="schemeDefinitions.asp#rateTreatmentScheme">rateTreatmentScheme</A></FONT></FONT><FONT FACE="Times">
 <BR>
<BR>The specification of any rate conversion which needs to be applied to the observed rate before being used in any calculations. The two common conversions are for securities quoted on a bank discount basis which will need to be converted to either a Money Market Yield or Bond Equivalent Yield. See the Annex to the 2000 ISDA Definitions, Section 7.3. Certain General Definitions Relating to Floating Rate Options, paragraphs (g) and (h) for definitions of these terms.<BR>
<BR>
			
		</FONT><FONT FACE="Times"><I>
<BR>Source: wd-fpml-dtd-ird-3-0-2002-01-30.dtd<BR>
<BR>
</I></FONT></TD><TD VALIGN="TOP">
<BR>
<FONT FACE="Courier New,Courier">
			<A HREF="ird-componentDefinitions.asp#FpML_FloatingRate">FpML_FloatingRate</A>
<BR>
		</FONT></TD>
</TR>
<TR>
<TD VALIGN="TOP"><FONT FACE="Courier New,Courier">
<BR>
<A name="receiverPartyReference"></A><B>receiverPartyReference</B></FONT><FONT FACE="Times"> ; empty element</FONT><FONT FACE="Times">
<BR>
<BR>A pointer style reference to a party identifier defined elsewhere in the document.<BR>
<BR>
			
			
			
			
			
		</FONT><FONT FACE="Times"><I>
<BR>Source: wd-fpml-dtd-shared-3-0-2002-01-30.dtd<BR>
<BR>
</I></FONT></TD><TD VALIGN="TOP">
<BR>
<FONT FACE="Courier New,Courier">
			<A HREF="shared-componentDefinitions.asp#FpML_Payment">FpML_Payment</A>
<BR>
			<A HREF="shared-componentDefinitions.asp#FpML_ExerciseFee">FpML_ExerciseFee</A>
<BR>
			<A HREF="shared-componentDefinitions.asp#FpML_ExerciseFeeSchedule">FpML_ExerciseFeeSchedule</A>
<BR>
			<A HREF="fx-componentDefinitions.asp#FpML_FXOptionPremium">FpML_FXOptionPremium</A>
<BR>
			<A HREF="ird-componentDefinitions.asp#FpML_InterestRateStream">FpML_InterestRateStream</A>
<BR>
		</FONT></TD>
</TR>
<TR>
<TD VALIGN="TOP"><FONT FACE="Courier New,Courier">
<BR>
<A name="referenceBank"></A><B>referenceBank</B></FONT><FONT FACE="Times"> ; entity type: <A HREF="shared-componentDefinitions.asp#FpML_ReferenceBank">FpML_ReferenceBank</A></FONT><FONT FACE="Times">
<BR>
<BR>An institution (party) identified by means of a coding scheme and an optional name.<BR>
<BR>
			
		</FONT><FONT FACE="Times"><I>
<BR>Source: wd-fpml-dtd-shared-3-0-2002-01-30.dtd<BR>
<BR>
</I></FONT></TD><TD VALIGN="TOP">
<BR>
<FONT FACE="Courier New,Courier">
			<A HREF="ird-componentDefinitions.asp#FpML_CashSettlementReferenceBanks">FpML_CashSettlementReferenceBanks</A>
<BR>
		</FONT></TD>
</TR>
<TR>
<TD VALIGN="TOP"><FONT FACE="Courier New,Courier">
<BR>
<A name="referenceBankId"></A><B>referenceBankId</B></FONT><FONT FACE="Times"> ; built-in datatype: <FONT FACE="Courier New,Courier">string</FONT>
  ; coding scheme: <FONT FACE="Courier New,Courier"><i><A href="schemeDefinitions.asp#referenceBankIdScheme">referenceBankIdScheme</A></FONT></FONT><FONT FACE="Times">
 <BR>
<BR>An institution (party) identifier, e.g. a bank identifier code (BIC).<BR>
<BR>
			
		</FONT><FONT FACE="Times"><I>
<BR>Source: wd-fpml-dtd-shared-3-0-2002-01-30.dtd<BR>
<BR>
</I></FONT></TD><TD VALIGN="TOP">
<BR>
<FONT FACE="Courier New,Courier">
			<A HREF="shared-componentDefinitions.asp#FpML_ReferenceBank">FpML_ReferenceBank</A>
<BR>
		</FONT></TD>
</TR>
<TR>
<TD VALIGN="TOP"><FONT FACE="Courier New,Courier">
<BR>
<A name="referenceBankName"></A><B>referenceBankName</B></FONT><FONT FACE="Times"> ; built-in datatype: <FONT FACE="Courier New,Courier">string</FONT></FONT><FONT FACE="Times">
<BR>
<BR>The name of the institution (party).  A free format string.  FpML does not define usage rules for the element.<BR>
<BR>
			
		</FONT><FONT FACE="Times"><I>
<BR>Source: wd-fpml-dtd-shared-3-0-2002-01-30.dtd<BR>
<BR>
</I></FONT></TD><TD VALIGN="TOP">
<BR>
<FONT FACE="Courier New,Courier">
			<A HREF="shared-componentDefinitions.asp#FpML_ReferenceBank">FpML_ReferenceBank</A>
<BR>
		</FONT></TD>
</TR>
<TR>
<TD VALIGN="TOP"><FONT FACE="Courier New,Courier">
<BR>
<A name="relativeDate"></A><B>relativeDate</B></FONT><FONT FACE="Times"> ; entity type: <A HREF="shared-componentDefinitions.asp#FpML_RelativeDateOffset">FpML_RelativeDateOffset</A></FONT><FONT FACE="Times">
<BR>
<BR>A date specified as some offset to another date (the anchor date).<BR>
<BR>
			
			
		</FONT><FONT FACE="Times"><I>
<BR>Source: wd-fpml-dtd-shared-3-0-2002-01-30.dtd<BR>
<BR>
</I></FONT></TD><TD VALIGN="TOP">
<BR>
<FONT FACE="Courier New,Courier">
			<A HREF="shared-componentDefinitions.asp#FpML_AdjustableOrRelativeDate">FpML_AdjustableOrRelativeDate</A>
<BR>
			<A HREF="ird-componentDefinitions.asp#FpML_CashSettlementPaymentDate">FpML_CashSettlementPaymentDate</A>
<BR>
		</FONT></TD>
</TR>
<TR>
<TD VALIGN="TOP"><FONT FACE="Courier New,Courier">
<BR>
<A name="relativeDates"></A><B>relativeDates</B></FONT><FONT FACE="Times"> ; entity type: <A HREF="shared-componentDefinitions.asp#FpML_RelativeDates">FpML_RelativeDates</A></FONT><FONT FACE="Times">
<BR>
<BR>A series of dates specified as some offset to another series of dates. (the anchor dates).<BR>
<BR>
			
		</FONT><FONT FACE="Times"><I>
<BR>Source: wd-fpml-dtd-shared-3-0-2002-01-30.dtd<BR>
<BR>
</I></FONT></TD><TD VALIGN="TOP">
<BR>
<FONT FACE="Courier New,Courier">
			<A HREF="shared-componentDefinitions.asp#FpML_AdjustableOrRelativeDates">FpML_AdjustableOrRelativeDates</A>
<BR>
		</FONT></TD>
</TR>
<TR>
<TD VALIGN="TOP"><FONT FACE="Courier New,Courier">
<BR>
<A name="relevantUnderlyingDate"></A><B>relevantUnderlyingDate</B></FONT><FONT FACE="Times"> ; entity type: <A HREF="shared-componentDefinitions.asp#FpML_AdjustableOrRelativeDates">FpML_AdjustableOrRelativeDates</A></FONT><FONT FACE="Times">
<BR>
<BR>The date on the underlying set by the exercise of an option. What this date is depends on the option (eg in a swaption it is the effective date, in a extendible / cancelable provision is is the termination date).<BR>
<BR>
			
			
			
		</FONT><FONT FACE="Times"><I>
<BR>Source: wd-fpml-dtd-shared-3-0-2002-01-30.dtd<BR>
<BR>
</I></FONT></TD><TD VALIGN="TOP">
<BR>
<FONT FACE="Courier New,Courier">
			<A HREF="shared-componentDefinitions.asp#FpML_AmericanExercise">FpML_AmericanExercise</A>
<BR>
			<A HREF="shared-componentDefinitions.asp#FpML_BermudanExercise">FpML_BermudanExercise</A>
<BR>
			<A HREF="shared-componentDefinitions.asp#FpML_EuropeanExercise">FpML_EuropeanExercise</A>
<BR>
		</FONT></TD>
</TR>
<TR>
<TD VALIGN="TOP"><FONT FACE="Courier New,Courier">
<BR>
<A name="resetDates"></A><B>resetDates</B></FONT><FONT FACE="Times"> ; entity type: <A HREF="ird-componentDefinitions.asp#FpML_ResetDates">FpML_ResetDates</A></FONT><FONT FACE="Times">
<BR>
<BR>The reset dates schedule. The reset dates schedule only applies for a floating rate stream.<BR>
<BR>
			
		</FONT><FONT FACE="Times"><I>
<BR>Source: wd-fpml-dtd-ird-3-0-2002-01-30.dtd<BR>
<BR>
</I></FONT></TD><TD VALIGN="TOP">
<BR>
<FONT FACE="Courier New,Courier">
			<A HREF="ird-componentDefinitions.asp#FpML_InterestRateStream">FpML_InterestRateStream</A>
<BR>
		</FONT></TD>
</TR>
<TR>
<TD VALIGN="TOP"><FONT FACE="Courier New,Courier">
<BR>
<A name="resetDatesAdjustments"></A><B>resetDatesAdjustments</B></FONT><FONT FACE="Times"> ; entity type: <A HREF="shared-componentDefinitions.asp#FpML_BusinessDayAdjustments">FpML_BusinessDayAdjustments</A></FONT><FONT FACE="Times">
<BR>
<BR>The business day convention to apply to each reset date if it would otherwise fall on a day that is not a business day in the specified financial business centers.<BR>
<BR>
			
		</FONT><FONT FACE="Times"><I>
<BR>Source: wd-fpml-dtd-ird-3-0-2002-01-30.dtd<BR>
<BR>
</I></FONT></TD><TD VALIGN="TOP">
<BR>
<FONT FACE="Courier New,Courier">
			<A HREF="ird-componentDefinitions.asp#FpML_ResetDates">FpML_ResetDates</A>
<BR>
		</FONT></TD>
</TR>
<TR>
<TD VALIGN="TOP"><FONT FACE="Courier New,Courier">
<BR>
<A name="resetDatesReference"></A><B>resetDatesReference</B></FONT><FONT FACE="Times"> ; empty element</FONT><FONT FACE="Times">
<BR>
<BR>A pointer style reference to the associated reset dates component defined elsewhere in the document.<BR>
<BR>
			
		</FONT><FONT FACE="Times"><I>
<BR>Source: wd-fpml-dtd-ird-3-0-2002-01-30.dtd<BR>
<BR>
</I></FONT></TD><TD VALIGN="TOP">
<BR>
<FONT FACE="Courier New,Courier">
			<A HREF="ird-componentDefinitions.asp#FpML_PaymentDates">FpML_PaymentDates</A>
<BR>
		</FONT></TD>
</TR>
<TR>
<TD VALIGN="TOP"><FONT FACE="Courier New,Courier">
<BR>
<A name="resetFrequency"></A><B>resetFrequency</B></FONT><FONT FACE="Times"> ; entity type: <A HREF="ird-componentDefinitions.asp#FpML_ResetFrequency">FpML_ResetFrequency</A></FONT><FONT FACE="Times">
<BR>
<BR>The frequency at which reset dates occur. In the case of a weekly reset frequency, also specifies the day of the week that the reset occurs. If the reset frequency is greater than the calculation period frequency then this implies that more than one reset date is established for each calculation period and some form of rate averaging is applicable.<BR>
<BR>
			
		</FONT><FONT FACE="Times"><I>
<BR>Source: wd-fpml-dtd-ird-3-0-2002-01-30.dtd<BR>
<BR>
</I></FONT></TD><TD VALIGN="TOP">
<BR>
<FONT FACE="Courier New,Courier">
			<A HREF="ird-componentDefinitions.asp#FpML_ResetDates">FpML_ResetDates</A>
<BR>
		</FONT></TD>
</TR>
<TR>
<TD VALIGN="TOP"><FONT FACE="Courier New,Courier">
<BR>
<A name="resetRelativeTo"></A><B>resetRelativeTo</B></FONT><FONT FACE="Times"> ; built-in datatype: <FONT FACE="Courier New,Courier">string</FONT>
  ; coding scheme: <FONT FACE="Courier New,Courier"><i><A href="schemeDefinitions.asp#resetRelativeToScheme">resetRelativeToScheme</A></FONT></FONT><FONT FACE="Times">
 <BR>
<BR>Specifies whether the reset dates are determined with respect to each adjusted calculation period start date or adjusted calculation period end date. If the reset frequency is specified as daily this element must not be included.<BR>
<BR>
			
		</FONT><FONT FACE="Times"><I>
<BR>Source: wd-fpml-dtd-ird-3-0-2002-01-30.dtd<BR>
<BR>
</I></FONT></TD><TD VALIGN="TOP">
<BR>
<FONT FACE="Courier New,Courier">
			<A HREF="ird-componentDefinitions.asp#FpML_ResetDates">FpML_ResetDates</A>
<BR>
		</FONT></TD>
</TR>
<TR>
<TD VALIGN="TOP"><FONT FACE="Courier New,Courier">
<BR>
<A name="rollConvention"></A><B>rollConvention</B></FONT><FONT FACE="Times"> ; built-in datatype: <FONT FACE="Courier New,Courier">string</FONT>
  ; coding scheme: <FONT FACE="Courier New,Courier"><i><A href="schemeDefinitions.asp#rollConventionScheme">rollConventionScheme</A></FONT></FONT><FONT FACE="Times">
 <BR>
<BR>Used in conjunction with a frequency and the regular period start date of a calculation period, determines each calculation period end date within the regular part of a calculation period schedule.<BR>
<BR>
			
		</FONT><FONT FACE="Times"><I>
<BR>Source: wd-fpml-dtd-shared-3-0-2002-01-30.dtd<BR>
<BR>
</I></FONT></TD><TD VALIGN="TOP">
<BR>
<FONT FACE="Courier New,Courier">
			<A HREF="shared-componentDefinitions.asp#FpML_CalculationPeriodFrequency">FpML_CalculationPeriodFrequency</A>
<BR>
		</FONT></TD>
</TR>
<TR>
<TD VALIGN="TOP"><FONT FACE="Courier New,Courier">
<BR>
<A name="roundingDirection"></A><B>roundingDirection</B></FONT><FONT FACE="Times"> ; built-in datatype: <FONT FACE="Courier New,Courier">string</FONT>
  ; coding scheme: <FONT FACE="Courier New,Courier"><i><A href="schemeDefinitions.asp#roundingDirectionScheme">roundingDirectionScheme</A></FONT></FONT><FONT FACE="Times">
 <BR>
<BR>Specifies the rounding direction.<BR>
<BR>
			
		</FONT><FONT FACE="Times"><I>
<BR>Source: wd-fpml-dtd-shared-3-0-2002-01-30.dtd<BR>
<BR>
</I></FONT></TD><TD VALIGN="TOP">
<BR>
<FONT FACE="Courier New,Courier">
			<A HREF="shared-componentDefinitions.asp#FpML_Rounding">FpML_Rounding</A>
<BR>
		</FONT></TD>
</TR>
<TR>
<TD VALIGN="TOP"><FONT FACE="Courier New,Courier">
<BR>
<A name="routingAccountNumber"></A><B>routingAccountNumber</B></FONT><FONT FACE="Times"> ; built-in datatype: <FONT FACE="Courier New,Courier">string</FONT></FONT><FONT FACE="Times">
<BR>
<BR>An account number via which a payment can be routed.<BR>
<BR>
			
		</FONT><FONT FACE="Times"><I>
<BR>Source: wd-fpml-dtd-fx-3-0-2002-01-30.dtd<BR>
<BR>
</I></FONT></TD><TD VALIGN="TOP">
<BR>
<FONT FACE="Courier New,Courier">
			<A HREF="fx-componentDefinitions.asp#FpML_RoutingExplicitDetails">FpML_RoutingExplicitDetails</A>
<BR>
		</FONT></TD>
</TR>
<TR>
<TD VALIGN="TOP"><FONT FACE="Courier New,Courier">
<BR>
<A name="routingAddress"></A><B>routingAddress</B></FONT><FONT FACE="Times"> ; entity type: <A HREF="fx-componentDefinitions.asp#FpML_Address">FpML_Address</A></FONT><FONT FACE="Times">
<BR>
<BR>A physical postal address via which a payment can be routed.<BR>
<BR>
			
		</FONT><FONT FACE="Times"><I>
<BR>Source: wd-fpml-dtd-fx-3-0-2002-01-30.dtd<BR>
<BR>
</I></FONT></TD><TD VALIGN="TOP">
<BR>
<FONT FACE="Courier New,Courier">
			<A HREF="fx-componentDefinitions.asp#FpML_RoutingExplicitDetails">FpML_RoutingExplicitDetails</A>
<BR>
		</FONT></TD>
</TR>
<TR>
<TD VALIGN="TOP"><FONT FACE="Courier New,Courier">
<BR>
<A name="routingExplicitDetails"></A><B>routingExplicitDetails</B></FONT><FONT FACE="Times"> ; entity type: <A HREF="fx-componentDefinitions.asp#FpML_RoutingExplicitDetails">FpML_RoutingExplicitDetails</A></FONT><FONT FACE="Times">
<BR>
<BR>A set of details that is used to identify a party involved in the routing of a payment when the party does not have a code that identifies it within one of the recognized payment systems.<BR>
<BR>
			
		</FONT><FONT FACE="Times"><I>
<BR>Source: wd-fpml-dtd-fx-3-0-2002-01-30.dtd<BR>
<BR>
</I></FONT></TD><TD VALIGN="TOP">
<BR>
<FONT FACE="Courier New,Courier">
			<A HREF="fx-componentDefinitions.asp#FpML_Routing">FpML_Routing</A>
<BR>
		</FONT></TD>
</TR>
<TR>
<TD VALIGN="TOP"><FONT FACE="Courier New,Courier">
<BR>
<A name="routingId"></A><B>routingId</B></FONT><FONT FACE="Times"> ; built-in datatype: <FONT FACE="Courier New,Courier">string</FONT>
  ; coding scheme: <FONT FACE="Courier New,Courier"><i><A href="schemeDefinitions.asp#routingIdScheme">routingIdScheme</A></FONT></FONT><FONT FACE="Times">
 <BR>
<BR>A unique identifier for party that is a participant in a recognized payment system.<BR>
<BR>
			
		</FONT><FONT FACE="Times"><I>
<BR>Source: wd-fpml-dtd-fx-3-0-2002-01-30.dtd<BR>
<BR>
</I></FONT></TD><TD VALIGN="TOP">
<BR>
<FONT FACE="Courier New,Courier">
			<A HREF="fx-componentDefinitions.asp#FpML_RoutingIds">FpML_RoutingIds</A>
<BR>
		</FONT></TD>
</TR>
<TR>
<TD VALIGN="TOP"><FONT FACE="Courier New,Courier">
<BR>
<A name="routingIds"></A><B>routingIds</B></FONT><FONT FACE="Times"> ; entity type: <A HREF="fx-componentDefinitions.asp#FpML_RoutingIds">FpML_RoutingIds</A></FONT><FONT FACE="Times">
<BR>
<BR>A set of unique identifiers for a party, eachone identifying the party within a payment system. The assumption is that each party will not have more than one identifier within the same payment system.<BR>
<BR>
			
			
		</FONT><FONT FACE="Times"><I>
<BR>Source: wd-fpml-dtd-fx-3-0-2002-01-30.dtd<BR>
<BR>
</I></FONT></TD><TD VALIGN="TOP">
<BR>
<FONT FACE="Courier New,Courier">
			<A HREF="fx-componentDefinitions.asp#FpML_Routing">FpML_Routing</A>
<BR>
			<A HREF="fx-componentDefinitions.asp#FpML_RoutingIdsAndExplicitDetails">FpML_RoutingIdsAndExplicitDetails</A>
<BR>
		</FONT></TD>
</TR>
<TR>
<TD VALIGN="TOP"><FONT FACE="Courier New,Courier">
<BR>
<A name="routingIdsAndExplicitDetails"></A><B>routingIdsAndExplicitDetails</B></FONT><FONT FACE="Times"> ; entity type: <A HREF="fx-componentDefinitions.asp#FpML_RoutingIdsAndExplicitDetails">FpML_RoutingIdsAndExplicitDetails</A></FONT><FONT FACE="Times">
<BR>
<BR>A combination of coded payment system identifiers and details for physical addressing for a party involved in the routing of a payment.<BR>
<BR>
			
		</FONT><FONT FACE="Times"><I>
<BR>Source: wd-fpml-dtd-fx-3-0-2002-01-30.dtd<BR>
<BR>
</I></FONT></TD><TD VALIGN="TOP">
<BR>
<FONT FACE="Courier New,Courier">
			<A HREF="fx-componentDefinitions.asp#FpML_Routing">FpML_Routing</A>
<BR>
		</FONT></TD>
</TR>
<TR>
<TD VALIGN="TOP"><FONT FACE="Courier New,Courier">
<BR>
<A name="routingName"></A><B>routingName</B></FONT><FONT FACE="Times"> ; built-in datatype: <FONT FACE="Courier New,Courier">string</FONT></FONT><FONT FACE="Times">
<BR>
<BR>A real name that is used to identify a party involved in the routing of a payment.<BR>
<BR>
			
		</FONT><FONT FACE="Times"><I>
<BR>Source: wd-fpml-dtd-fx-3-0-2002-01-30.dtd<BR>
<BR>
</I></FONT></TD><TD VALIGN="TOP">
<BR>
<FONT FACE="Courier New,Courier">
			<A HREF="fx-componentDefinitions.asp#FpML_RoutingExplicitDetails">FpML_RoutingExplicitDetails</A>
<BR>
		</FONT></TD>
</TR>
<TR>
<TD VALIGN="TOP"><FONT FACE="Courier New,Courier">
<BR>
<A name="routingReferenceText"></A><B>routingReferenceText</B></FONT><FONT FACE="Times"> ; built-in datatype: <FONT FACE="Courier New,Courier">string</FONT></FONT><FONT FACE="Times">
<BR>
<BR>A piece of free-format text used to assist the identification of a party involved in the routing of a payment.<BR>
<BR>
			
		</FONT><FONT FACE="Times"><I>
<BR>Source: wd-fpml-dtd-fx-3-0-2002-01-30.dtd<BR>
<BR>
</I></FONT></TD><TD VALIGN="TOP">
<BR>
<FONT FACE="Courier New,Courier">
			<A HREF="fx-componentDefinitions.asp#FpML_RoutingExplicitDetails">FpML_RoutingExplicitDetails</A>
<BR>
		</FONT></TD>
</TR>
<TR>
<TD VALIGN="TOP"><FONT FACE="Courier New,Courier">
<BR>
<A name="scheduleBounds"></A><B>scheduleBounds</B></FONT><FONT FACE="Times"> ; entity type: <A HREF="shared-componentDefinitions.asp#FpML_DateRange">FpML_DateRange</A></FONT><FONT FACE="Times">
<BR>
<BR>The first and last dates of a schedule. This can be used to restrict the range of values in a reference series of dates.<BR>
<BR>
			
		</FONT><FONT FACE="Times"><I>
<BR>Source: wd-fpml-dtd-shared-3-0-2002-01-30.dtd<BR>
<BR>
</I></FONT></TD><TD VALIGN="TOP">
<BR>
<FONT FACE="Courier New,Courier">
			<A HREF="shared-componentDefinitions.asp#FpML_RelativeDates">FpML_RelativeDates</A>
<BR>
		</FONT></TD>
</TR>
<TR>
<TD VALIGN="TOP"><FONT FACE="Courier New,Courier">
<BR>
<A name="secondaryRateSource"></A><B>secondaryRateSource</B></FONT><FONT FACE="Times"> ; entity type: <A HREF="shared-componentDefinitions.asp#FpML_InformationSource">FpML_InformationSource</A></FONT><FONT FACE="Times">
<BR>
<BR>An alternative, or secondary, source for where the rate observation will occur.  Will typically be either a page or a reference bank published rate.<BR>
<BR>
			
			
		</FONT><FONT FACE="Times"><I>
<BR>Source: wd-fpml-dtd-fx-3-0-2002-01-30.dtd<BR>
<BR>
</I></FONT></TD><TD VALIGN="TOP">
<BR>
<FONT FACE="Courier New,Courier">
			<A HREF="fx-componentDefinitions.asp#FpML_FXFixing">FpML_FXFixing</A>
<BR>
			<A HREF="fx-componentDefinitions.asp#FpML_FXAverageRateOption">FpML_FXAverageRateOption</A>
<BR>
		</FONT></TD>
</TR>
<TR>
<TD VALIGN="TOP"><FONT FACE="Courier New,Courier">
<BR>
<A name="seller"></A><B>seller</B></FONT><FONT FACE="Times"> ; built-in datatype: <FONT FACE="Courier New,Courier">string</FONT>
  ; coding scheme: <FONT FACE="Courier New,Courier"><i><A href="schemeDefinitions.asp#payerReceiverScheme">payerReceiverScheme</A></FONT></FONT><FONT FACE="Times">
 <BR>
<BR>The party that has sold.<BR>
<BR>
			
			
		</FONT><FONT FACE="Times"><I>
<BR>Source: wd-fpml-dtd-shared-3-0-2002-01-30.dtd<BR>
<BR>
</I></FONT></TD><TD VALIGN="TOP">
<BR>
<FONT FACE="Courier New,Courier">
			<A HREF="shared-componentDefinitions.asp#FpML_Strike">FpML_Strike</A>
<BR>
			<A HREF="shared-componentDefinitions.asp#FpML_StrikeSchedule">FpML_StrikeSchedule</A>
<BR>
		</FONT></TD>
</TR>
<TR>
<TD VALIGN="TOP"><FONT FACE="Courier New,Courier">
<BR>
<A name="sellerPartyReference"></A><B>sellerPartyReference</B></FONT><FONT FACE="Times"> ; empty element</FONT><FONT FACE="Times">
<BR>
<BR>A pointer style reference to a party identifier defined elsewhere in the document. The party referenced is the seller of the instrument.<BR>
<BR>
			
			
			
			
			
			
			
			
		</FONT><FONT FACE="Times"><I>
<BR>Source: wd-fpml-dtd-shared-3-0-2002-01-30.dtd<BR>
<BR>
</I></FONT></TD><TD VALIGN="TOP">
<BR>
<FONT FACE="Courier New,Courier">
			<A HREF="fx-componentDefinitions.asp#FpML_FXOptionLeg">FpML_FXOptionLeg</A>
<BR>
			<A HREF="fx-componentDefinitions.asp#FpML_FXDigitalOption">FpML_FXDigitalOption</A>
<BR>
			<A HREF="fx-componentDefinitions.asp#FpML_FXAverageRateOption">FpML_FXAverageRateOption</A>
<BR>
			<A HREF="ird-componentDefinitions.asp#FpML_Fra">FpML_Fra</A>
<BR>
			<A HREF="ird-componentDefinitions.asp#FpML_CancelableProvision">FpML_CancelableProvision</A>
<BR>
			<A HREF="ird-componentDefinitions.asp#FpML_ExtendibleProvision">FpML_ExtendibleProvision</A>
<BR>
			<A HREF="ird-componentDefinitions.asp#FpML_SinglePartyOption">FpML_SinglePartyOption</A>
<BR>
			<A HREF="ird-componentDefinitions.asp#FpML_Swaption">FpML_Swaption</A>
<BR>
		</FONT></TD>
</TR>
<TR>
<TD VALIGN="TOP"><FONT FACE="Courier New,Courier">
<BR>
<A name="settlementCurrency"></A><B>settlementCurrency</B></FONT><FONT FACE="Times"> ; built-in datatype: <FONT FACE="Courier New,Courier">string</FONT>
  ; coding scheme: <FONT FACE="Courier New,Courier"><i><A href="schemeDefinitions.asp#currencyScheme">currencyScheme</A></FONT></FONT><FONT FACE="Times">
 <BR>
<BR>The currency in which a cash settlement for non-deliverable forward and non-deliverable options.<BR>
<BR>
			
		</FONT><FONT FACE="Times"><I>
<BR>Source: wd-fpml-dtd-fx-3-0-2002-01-30.dtd<BR>
<BR>
</I></FONT></TD><TD VALIGN="TOP">
<BR>
<FONT FACE="Courier New,Courier">
			<A HREF="fx-componentDefinitions.asp#FpML_FXCashSettlement">FpML_FXCashSettlement</A>
<BR>
		</FONT></TD>
</TR>
<TR>
<TD VALIGN="TOP"><FONT FACE="Courier New,Courier">
<BR>
<A name="settlementInformation"></A><B>settlementInformation</B></FONT><FONT FACE="Times"> ; entity type: <A HREF="fx-componentDefinitions.asp#FpML_SettlementInformation">FpML_SettlementInformation</A></FONT><FONT FACE="Times">
<BR>
<BR>The information required to settle a currency payment that results from a trade.<BR>
<BR>
			
			
			
		</FONT><FONT FACE="Times"><I>
<BR>Source: wd-fpml-dtd-fx-3-0-2002-01-30.dtd<BR>
<BR>
</I></FONT></TD><TD VALIGN="TOP">
<BR>
<FONT FACE="Courier New,Courier">
			<A HREF="fx-componentDefinitions.asp#FpML_CurrencyFlow">FpML_CurrencyFlow</A>
<BR>
			<A HREF="fx-componentDefinitions.asp#FpML_FXOptionPremium">FpML_FXOptionPremium</A>
<BR>
			<A HREF="fx-componentDefinitions.asp#FpML_FXOptionPayout">FpML_FXOptionPayout</A>
<BR>
		</FONT></TD>
</TR>
<TR>
<TD VALIGN="TOP"><FONT FACE="Courier New,Courier">
<BR>
<A name="settlementInstruction"></A><B>settlementInstruction</B></FONT><FONT FACE="Times"> ; entity type: <A HREF="fx-componentDefinitions.asp#FpML_SettlementInstruction">FpML_SettlementInstruction</A></FONT><FONT FACE="Times">
<BR>
<BR>An explicit specification of how a currency payment is to be made, when the payment is not netted and the route is other than the recipient's standard settlement instruction.<BR>
<BR>
			
		</FONT><FONT FACE="Times"><I>
<BR>Source: wd-fpml-dtd-fx-3-0-2002-01-30.dtd<BR>
<BR>
</I></FONT></TD><TD VALIGN="TOP">
<BR>
<FONT FACE="Courier New,Courier">
			<A HREF="fx-componentDefinitions.asp#FpML_SettlementInformation">FpML_SettlementInformation</A>
<BR>
		</FONT></TD>
</TR>
<TR>
<TD VALIGN="TOP"><FONT FACE="Courier New,Courier">
<BR>
<A name="settlementMethod"></A><B>settlementMethod</B></FONT><FONT FACE="Times"> ; built-in datatype: <FONT FACE="Courier New,Courier">string</FONT>
  ; coding scheme: <FONT FACE="Courier New,Courier"><i><A href="schemeDefinitions.asp#settlementMethodScheme">settlementMethodScheme</A></FONT></FONT><FONT FACE="Times">
 <BR>
<BR>The mechanism by which settlement is to be made. The scheme of domain values will include standard mechanisms such as CLS, Fedwire, Chips ABA, Chips UID, SWIFT, CHAPS and DDA.<BR>
<BR>
			
		</FONT><FONT FACE="Times"><I>
<BR>Source: wd-fpml-dtd-fx-3-0-2002-01-30.dtd<BR>
<BR>
</I></FONT></TD><TD VALIGN="TOP">
<BR>
<FONT FACE="Courier New,Courier">
			<A HREF="fx-componentDefinitions.asp#FpML_SettlementInstruction">FpML_SettlementInstruction</A>
<BR>
		</FONT></TD>
</TR>
<TR>
<TD VALIGN="TOP"><FONT FACE="Courier New,Courier">
<BR>
<A name="settlementRateSource"></A><B>settlementRateSource</B></FONT><FONT FACE="Times"> ; entity type: <A HREF="ird-componentDefinitions.asp#FpML_SettlementRateSource">FpML_SettlementRateSource</A></FONT><FONT FACE="Times">
<BR>
<BR>The method for obtaining a settlement rate.  This may be from some information source (e.g. Reuters) or from a set of reference banks.<BR>
<BR>
			
		</FONT><FONT FACE="Times"><I>
<BR>Source: wd-fpml-dtd-ird-3-0-2002-01-30.dtd<BR>
<BR>
</I></FONT></TD><TD VALIGN="TOP">
<BR>
<FONT FACE="Courier New,Courier">
			<A HREF="ird-componentDefinitions.asp#FpML_YieldCurveMethod">FpML_YieldCurveMethod</A>
<BR>
		</FONT></TD>
</TR>
<TR>
<TD VALIGN="TOP"><FONT FACE="Courier New,Courier">
<BR>
<A name="sideRateBasis"></A><B>sideRateBasis</B></FONT><FONT FACE="Times"> ; built-in datatype: <FONT FACE="Courier New,Courier">string</FONT>
  ; coding scheme: <FONT FACE="Courier New,Courier"><i><A href="schemeDefinitions.asp#sideRateBasisScheme">sideRateBasisScheme</A></FONT></FONT><FONT FACE="Times">
 <BR>
<BR>The method by which the exchange rate against base currency is quoted.<BR>
<BR>
			
		</FONT><FONT FACE="Times"><I>
<BR>Source: wd-fpml-dtd-fx-3-0-2002-01-30.dtd<BR>
<BR>
</I></FONT></TD><TD VALIGN="TOP">
<BR>
<FONT FACE="Courier New,Courier">
			<A HREF="fx-componentDefinitions.asp#FpML_SideRate">FpML_SideRate</A>
<BR>
		</FONT></TD>
</TR>
<TR>
<TD VALIGN="TOP"><FONT FACE="Courier New,Courier">
<BR>
<A name="sideRates"></A><B>sideRates</B></FONT><FONT FACE="Times"> ; entity type: <A HREF="fx-componentDefinitions.asp#FpML_SideRates">FpML_SideRates</A></FONT><FONT FACE="Times">
<BR>
<BR>An optional element that allow for definition of rates against base currency for non-base currency FX contracts.<BR>
<BR>
			
		</FONT><FONT FACE="Times"><I>
<BR>Source: wd-fpml-dtd-fx-3-0-2002-01-30.dtd<BR>
<BR>
</I></FONT></TD><TD VALIGN="TOP">
<BR>
<FONT FACE="Courier New,Courier">
			<A HREF="fx-componentDefinitions.asp#FpML_FXRate">FpML_FXRate</A>
<BR>
		</FONT></TD>
</TR>
<TR>
<TD VALIGN="TOP"><FONT FACE="Courier New,Courier">
<BR>
<A name="singlePartyOption"></A><B>singlePartyOption</B></FONT><FONT FACE="Times"> ; entity type: <A HREF="ird-componentDefinitions.asp#FpML_SinglePartyOption">FpML_SinglePartyOption</A></FONT><FONT FACE="Times">
<BR>
<BR>If optional early termination is not available to both parties then this component specifies the buyer and seller of the option.<BR>
<BR>
			
		</FONT><FONT FACE="Times"><I>
<BR>Source: wd-fpml-dtd-ird-3-0-2002-01-30.dtd<BR>
<BR>
</I></FONT></TD><TD VALIGN="TOP">
<BR>
<FONT FACE="Courier New,Courier">
			<A HREF="ird-componentDefinitions.asp#FpML_OptionalEarlyTermination">FpML_OptionalEarlyTermination</A>
<BR>
		</FONT></TD>
</TR>
<TR>
<TD VALIGN="TOP"><FONT FACE="Courier New,Courier">
<BR>
<A name="splitSettlement"></A><B>splitSettlement</B></FONT><FONT FACE="Times"> ; entity type: <A HREF="fx-componentDefinitions.asp#FpML_SplitSettlement">FpML_SplitSettlement</A></FONT><FONT FACE="Times">
<BR>
<BR>The set of individual payments that are to be made when a currency payment settling a trade needs to be split between a number of ultimate beneficiaries. Each split payment may need to have its own routing information.<BR>
<BR>
			
		</FONT><FONT FACE="Times"><I>
<BR>Source: wd-fpml-dtd-fx-3-0-2002-01-30.dtd<BR>
<BR>
</I></FONT></TD><TD VALIGN="TOP">
<BR>
<FONT FACE="Courier New,Courier">
			<A HREF="fx-componentDefinitions.asp#FpML_SettlementInstruction">FpML_SettlementInstruction</A>
<BR>
		</FONT></TD>
</TR>
<TR>
<TD VALIGN="TOP"><FONT FACE="Courier New,Courier">
<BR>
<A name="splitSettlementAmount"></A><B>splitSettlementAmount</B></FONT><FONT FACE="Times"> ; entity type: <A HREF="shared-componentDefinitions.asp#FpML_Money">FpML_Money</A></FONT><FONT FACE="Times">
<BR>
<BR>One of the monetary amounts in a split settlement payment.<BR>
<BR>
			
		</FONT><FONT FACE="Times"><I>
<BR>Source: wd-fpml-dtd-fx-3-0-2002-01-30.dtd<BR>
<BR>
</I></FONT></TD><TD VALIGN="TOP">
<BR>
<FONT FACE="Courier New,Courier">
			<A HREF="fx-componentDefinitions.asp#FpML_SplitSettlement">FpML_SplitSettlement</A>
<BR>
		</FONT></TD>
</TR>
<TR>
<TD VALIGN="TOP"><FONT FACE="Courier New,Courier">
<BR>
<A name="spotRate"></A><B>spotRate</B></FONT><FONT FACE="Times"> ; built-in datatype: <FONT FACE="Courier New,Courier">string</FONT></FONT><FONT FACE="Times">
<BR>
<BR>An optional element used for FX forwards and certain types of FX OTC options.  For deals consumated in the FX Forwards Market, this represents the current market rate for a particular currency pair.  For barrier and digital/binary options, it can be useful to include the spot rate at the time the option was executed to make it easier to know whether the option needs to move "up" or "down" to be triggered.<BR>
<BR>
			
			
			
			
			
		</FONT><FONT FACE="Times"><I>
<BR>Source: wd-fpml-dtd-fx-3-0-2002-01-30.dtd<BR>
<BR>
</I></FONT></TD><TD VALIGN="TOP">
<BR>
<FONT FACE="Courier New,Courier">
			<A HREF="fx-componentDefinitions.asp#FpML_FXBarrierOption">FpML_FXBarrierOption</A>
<BR>
			<A HREF="fx-componentDefinitions.asp#FpML_FXDigitalOption">FpML_FXDigitalOption</A>
<BR>
			<A HREF="fx-componentDefinitions.asp#FpML_FXAverageRateOption">FpML_FXAverageRateOption</A>
<BR>
			<A HREF="fx-componentDefinitions.asp#FpML_FXRate">FpML_FXRate</A>
<BR>
			<A HREF="fx-componentDefinitions.asp#FpML_SideRate">FpML_SideRate</A>
<BR>
		</FONT></TD>
</TR>
<TR>
<TD VALIGN="TOP"><FONT FACE="Courier New,Courier">
<BR>
<A name="spread"></A><B>spread</B></FONT><FONT FACE="Times"> ; built-in datatype: <FONT FACE="Courier New,Courier">decimal</FONT></FONT><FONT FACE="Times">
<BR>
<BR>The ISDA Spread, if any, which applies for the calculation period. The spread is a per annum rate, expressed as a decimal. For purposes of determining a calculation period amount, if positive the spread will be added to the floating rate and if negative the spread will be subtracted from the floating rate. A positive 10 basis point (0.1%) spread would be represented as 0.001.<BR>
<BR>
			
		</FONT><FONT FACE="Times"><I>
<BR>Source: wd-fpml-dtd-ird-3-0-2002-01-30.dtd<BR>
<BR>
</I></FONT></TD><TD VALIGN="TOP">
<BR>
<FONT FACE="Courier New,Courier">
			<A HREF="ird-componentDefinitions.asp#FpML_FloatingRateDefinition">FpML_FloatingRateDefinition</A>
<BR>
		</FONT></TD>
</TR>
<TR>
<TD VALIGN="TOP"><FONT FACE="Courier New,Courier">
<BR>
<A name="spreadSchedule"></A><B>spreadSchedule</B></FONT><FONT FACE="Times"> ; entity type: <A HREF="shared-componentDefinitions.asp#FpML_Schedule">FpML_Schedule</A></FONT><FONT FACE="Times">
<BR>
<BR>The ISDA Spread or a Spread schedule expressed as explicit spreads and dates. In the case of a schedule, the step dates may be subject to adjustment in accordance with any adjustments specified in calculationPeriodDatesAdjustments. The spread is a per annum rate, expressed as a decimal. For purposes of determining a calculation period amount, if positive the spread will be added to the floating rate and if negative the spread will be subtracted from the floating rate. A positive 10 basis point (0.1%) spread would be represented as 0.001.<BR>
<BR>
			
		</FONT><FONT FACE="Times"><I>
<BR>Source: wd-fpml-dtd-ird-3-0-2002-01-30.dtd<BR>
<BR>
</I></FONT></TD><TD VALIGN="TOP">
<BR>
<FONT FACE="Courier New,Courier">
			<A HREF="ird-componentDefinitions.asp#FpML_FloatingRate">FpML_FloatingRate</A>
<BR>
		</FONT></TD>
</TR>
<TR>
<TD VALIGN="TOP"><FONT FACE="Courier New,Courier">
<BR>
<A name="standardSettlementStyle"></A><B>standardSettlementStyle</B></FONT><FONT FACE="Times"> ; built-in datatype: <FONT FACE="Courier New,Courier">string</FONT>
  ; coding scheme: <FONT FACE="Courier New,Courier"><i><A href="schemeDefinitions.asp#standardSettlementStyleScheme">standardSettlementStyleScheme</A></FONT></FONT><FONT FACE="Times">
 <BR>
<BR>An optional element used to describe how a trade will settle.  This defines a scheme and is used for identifying trades that are identified as settling standard and/or flagged for settlement netting.<BR>
<BR>
			
		</FONT><FONT FACE="Times"><I>
<BR>Source: wd-fpml-dtd-fx-3-0-2002-01-30.dtd<BR>
<BR>
</I></FONT></TD><TD VALIGN="TOP">
<BR>
<FONT FACE="Courier New,Courier">
			<A HREF="fx-componentDefinitions.asp#FpML_SettlementInformation">FpML_SettlementInformation</A>
<BR>
		</FONT></TD>
</TR>
<TR>
<TD VALIGN="TOP"><FONT FACE="Courier New,Courier">
<BR>
<A name="state"></A><B>state</B></FONT><FONT FACE="Times"> ; built-in datatype: <FONT FACE="Courier New,Courier">string</FONT></FONT><FONT FACE="Times">
<BR>
<BR>A country subdivision used in postal addresses in some countries. For example, US states, Canadian provinces, Swiss cantons.<BR>
<BR>
			
		</FONT><FONT FACE="Times"><I>
<BR>Source: wd-fpml-dtd-fx-3-0-2002-01-30.dtd<BR>
<BR>
</I></FONT></TD><TD VALIGN="TOP">
<BR>
<FONT FACE="Courier New,Courier">
			<A HREF="fx-componentDefinitions.asp#FpML_Address">FpML_Address</A>
<BR>
		</FONT></TD>
</TR>
<TR>
<TD VALIGN="TOP"><FONT FACE="Courier New,Courier">
<BR>
<A name="step"></A><B>step</B></FONT><FONT FACE="Times"> ; entity type: <A HREF="shared-componentDefinitions.asp#FpML_Step">FpML_Step</A></FONT><FONT FACE="Times">
<BR>
<BR>The schedule of step date and value pairs. On each step date the associated step value becomes effective A list of steps may be ordered in the document by ascending step date.  An FpML document containing an unordered list of steps is still regarded as a conformant document.<BR>
<BR>
			
		</FONT><FONT FACE="Times"><I>
<BR>Source: wd-fpml-dtd-shared-3-0-2002-01-30.dtd<BR>
<BR>
</I></FONT></TD><TD VALIGN="TOP">
<BR>
<FONT FACE="Courier New,Courier">
			<A HREF="shared-componentDefinitions.asp#FpML_Schedule">FpML_Schedule</A>
<BR>
		</FONT></TD>
</TR>
<TR>
<TD VALIGN="TOP"><FONT FACE="Courier New,Courier">
<BR>
<A name="stepDate"></A><B>stepDate</B></FONT><FONT FACE="Times"> ; built-in datatype: <FONT FACE="Courier New,Courier">date</FONT></FONT><FONT FACE="Times">
<BR>
<BR>The date on which the associated stepValue becomes effective. This day may be subject to adjustment in accordance with a business day convention.<BR>
<BR>
			
		</FONT><FONT FACE="Times"><I>
<BR>Source: wd-fpml-dtd-shared-3-0-2002-01-30.dtd<BR>
<BR>
</I></FONT></TD><TD VALIGN="TOP">
<BR>
<FONT FACE="Courier New,Courier">
			<A HREF="shared-componentDefinitions.asp#FpML_Step">FpML_Step</A>
<BR>
		</FONT></TD>
</TR>
<TR>
<TD VALIGN="TOP"><FONT FACE="Courier New,Courier">
<BR>
<A name="stepFrequency"></A><B>stepFrequency</B></FONT><FONT FACE="Times"> ; entity type: <A HREF="shared-componentDefinitions.asp#FpML_Interval">FpML_Interval</A></FONT><FONT FACE="Times">
<BR>
<BR>The frequency at which the step changes occur. This frequency must be a multiple of the stream calculation period frequency.<BR>
<BR>
			
		</FONT><FONT FACE="Times"><I>
<BR>Source: wd-fpml-dtd-ird-3-0-2002-01-30.dtd<BR>
<BR>
</I></FONT></TD><TD VALIGN="TOP">
<BR>
<FONT FACE="Courier New,Courier">
			<A HREF="ird-componentDefinitions.asp#FpML_NotionalStepRule">FpML_NotionalStepRule</A>
<BR>
		</FONT></TD>
</TR>
<TR>
<TD VALIGN="TOP"><FONT FACE="Courier New,Courier">
<BR>
<A name="stepRelativeTo"></A><B>stepRelativeTo</B></FONT><FONT FACE="Times"> ; built-in datatype: <FONT FACE="Courier New,Courier">string</FONT>
  ; coding scheme: <FONT FACE="Courier New,Courier"><i><A href="schemeDefinitions.asp#stepRelativeToScheme">stepRelativeToScheme</A></FONT></FONT><FONT FACE="Times">
 <BR>
<BR>Specifies whether the notionalStepRate should be applied to the initial notional or the previous notional in order to calculate the notional step change amount.<BR>
<BR>
			
		</FONT><FONT FACE="Times"><I>
<BR>Source: wd-fpml-dtd-ird-3-0-2002-01-30.dtd<BR>
<BR>
</I></FONT></TD><TD VALIGN="TOP">
<BR>
<FONT FACE="Courier New,Courier">
			<A HREF="ird-componentDefinitions.asp#FpML_NotionalStepRule">FpML_NotionalStepRule</A>
<BR>
		</FONT></TD>
</TR>
<TR>
<TD VALIGN="TOP"><FONT FACE="Courier New,Courier">
<BR>
<A name="stepValue"></A><B>stepValue</B></FONT><FONT FACE="Times"> ; built-in datatype: <FONT FACE="Courier New,Courier">decimal</FONT></FONT><FONT FACE="Times">
<BR>
<BR>The rate or amount which becomes effective on the associated stepDate. A rate of 5% would be represented as 0.05.<BR>
<BR>
			
		</FONT><FONT FACE="Times"><I>
<BR>Source: wd-fpml-dtd-shared-3-0-2002-01-30.dtd<BR>
<BR>
</I></FONT></TD><TD VALIGN="TOP">
<BR>
<FONT FACE="Courier New,Courier">
			<A HREF="shared-componentDefinitions.asp#FpML_Step">FpML_Step</A>
<BR>
		</FONT></TD>
</TR>
<TR>
<TD VALIGN="TOP"><FONT FACE="Courier New,Courier">
<BR>
<A name="strategy"></A><B>strategy</B></FONT><FONT FACE="Times"> ; entity type: <A HREF="main-componentDefinitions.asp#FpML_Strategy">FpML_Strategy</A></FONT><FONT FACE="Times">
<BR>
<BR>A trade containing multiple products.  It is envisaged that this will be used to represent structured products.<BR>
<BR>
			
		</FONT><FONT FACE="Times"><I>
<BR>Source: wd-fpml-dtd-main-3-0-2002-01-30.dtd<BR>
<BR>
</I></FONT></TD><TD VALIGN="TOP">
<BR>
<FONT FACE="Courier New,Courier">
			<A HREF="main-componentDefinitions.asp#FpML_ProductSelection">FpML_ProductSelection</A>
<BR>
		</FONT></TD>
</TR>
<TR>
<TD VALIGN="TOP"><FONT FACE="Courier New,Courier">
<BR>
<A name="streetAddress"></A><B>streetAddress</B></FONT><FONT FACE="Times"> ; entity type: <A HREF="fx-componentDefinitions.asp#FpML_StreetAddress">FpML_StreetAddress</A></FONT><FONT FACE="Times">
<BR>
<BR>The set of street and building number information that identifies a postal address within a city.<BR>
<BR>
			
		</FONT><FONT FACE="Times"><I>
<BR>Source: wd-fpml-dtd-fx-3-0-2002-01-30.dtd<BR>
<BR>
</I></FONT></TD><TD VALIGN="TOP">
<BR>
<FONT FACE="Courier New,Courier">
			<A HREF="fx-componentDefinitions.asp#FpML_Address">FpML_Address</A>
<BR>
		</FONT></TD>
</TR>
<TR>
<TD VALIGN="TOP"><FONT FACE="Courier New,Courier">
<BR>
<A name="streetLine"></A><B>streetLine</B></FONT><FONT FACE="Times"> ; built-in datatype: <FONT FACE="Courier New,Courier">string</FONT></FONT><FONT FACE="Times">
<BR>
<BR>An individual line of street and building number information, forming part of a postal address.<BR>
<BR>
			
		</FONT><FONT FACE="Times"><I>
<BR>Source: wd-fpml-dtd-fx-3-0-2002-01-30.dtd<BR>
<BR>
</I></FONT></TD><TD VALIGN="TOP">
<BR>
<FONT FACE="Courier New,Courier">
			<A HREF="fx-componentDefinitions.asp#FpML_StreetAddress">FpML_StreetAddress</A>
<BR>
		</FONT></TD>
</TR>
<TR>
<TD VALIGN="TOP"><FONT FACE="Courier New,Courier">
<BR>
<A name="strikeQuoteBasis"></A><B>strikeQuoteBasis</B></FONT><FONT FACE="Times"> ; built-in datatype: <FONT FACE="Courier New,Courier">string</FONT>
  ; coding scheme: <FONT FACE="Courier New,Courier"><i><A href="schemeDefinitions.asp#strikeQuoteBasisScheme">strikeQuoteBasisScheme</A></FONT></FONT><FONT FACE="Times">
 <BR>
<BR>The method by which the strike rate is quoted.<BR>
<BR>
			
		</FONT><FONT FACE="Times"><I>
<BR>Source: wd-fpml-dtd-fx-3-0-2002-01-30.dtd<BR>
<BR>
</I></FONT></TD><TD VALIGN="TOP">
<BR>
<FONT FACE="Courier New,Courier">
			<A HREF="fx-componentDefinitions.asp#FpML_FXStrikePrice">FpML_FXStrikePrice</A>
<BR>
		</FONT></TD>
</TR>
<TR>
<TD VALIGN="TOP"><FONT FACE="Courier New,Courier">
<BR>
<A name="strikeRate"></A><B>strikeRate</B></FONT><FONT FACE="Times"> ; built-in datatype: <FONT FACE="Courier New,Courier">decimal</FONT></FONT><FONT FACE="Times">
<BR>
<BR>The rate for a cap or floor.<BR>
<BR>
			
		</FONT><FONT FACE="Times"><I>
<BR>Source: wd-fpml-dtd-shared-3-0-2002-01-30.dtd<BR>
<BR>
</I></FONT></TD><TD VALIGN="TOP">
<BR>
<FONT FACE="Courier New,Courier">
			<A HREF="shared-componentDefinitions.asp#FpML_Strike">FpML_Strike</A>
<BR>
		</FONT></TD>
</TR>
<TR>
<TD VALIGN="TOP"><FONT FACE="Courier New,Courier">
<BR>
<A name="stubAmount"></A><B>stubAmount</B></FONT><FONT FACE="Times"> ; entity type: <A HREF="shared-componentDefinitions.asp#FpML_Money">FpML_Money</A></FONT><FONT FACE="Times">
<BR>
<BR>An actual amount to apply for the initial or final stub period may have been agreed between the two parties. If an actual stub amount has been agreed then it would be included in this component.<BR>
<BR>
			
		</FONT><FONT FACE="Times"><I>
<BR>Source: wd-fpml-dtd-ird-3-0-2002-01-30.dtd<BR>
<BR>
</I></FONT></TD><TD VALIGN="TOP">
<BR>
<FONT FACE="Courier New,Courier">
			<A HREF="ird-componentDefinitions.asp#FpML_Stub">FpML_Stub</A>
<BR>
		</FONT></TD>
</TR>
<TR>
<TD VALIGN="TOP"><FONT FACE="Courier New,Courier">
<BR>
<A name="stubCalculationPeriodAmount"></A><B>stubCalculationPeriodAmount</B></FONT><FONT FACE="Times"> ; entity type: <A HREF="ird-componentDefinitions.asp#FpML_StubCalculationPeriodAmount">FpML_StubCalculationPeriodAmount</A></FONT><FONT FACE="Times">
<BR>
<BR>The stub calculation period amount parameters. This element must only be included if there is an initial or final stub calculation period. Even then, it must only be included if either the stub references a different floating rate tenor to the regular calculation periods, or if the stub is calculated as a linear interpolation of two different floating rate tenors, or if a specific stub rate or stub amount has been negotiated.<BR>
<BR>
			
		</FONT><FONT FACE="Times"><I>
<BR>Source: wd-fpml-dtd-ird-3-0-2002-01-30.dtd<BR>
<BR>
</I></FONT></TD><TD VALIGN="TOP">
<BR>
<FONT FACE="Courier New,Courier">
			<A HREF="ird-componentDefinitions.asp#FpML_InterestRateStream">FpML_InterestRateStream</A>
<BR>
		</FONT></TD>
</TR>
<TR>
<TD VALIGN="TOP"><FONT FACE="Courier New,Courier">
<BR>
<A name="stubRate"></A><B>stubRate</B></FONT><FONT FACE="Times"> ; built-in datatype: <FONT FACE="Courier New,Courier">decimal</FONT></FONT><FONT FACE="Times">
<BR>
<BR>An actual rate to apply for the initial or final stub period may have been agreed between the principal parties (in a similar way to how an initial rate may have been agreed for the first regular period). If an actual stub rate has been agreed then it would be included in this component. It will be a per annum rate, expressed as a decimal. A stub rate of 5% would be represented as 0.05.<BR>
<BR>
			
		</FONT><FONT FACE="Times"><I>
<BR>Source: wd-fpml-dtd-ird-3-0-2002-01-30.dtd<BR>
<BR>
</I></FONT></TD><TD VALIGN="TOP">
<BR>
<FONT FACE="Courier New,Courier">
			<A HREF="ird-componentDefinitions.asp#FpML_Stub">FpML_Stub</A>
<BR>
		</FONT></TD>
</TR>
<TR>
<TD VALIGN="TOP"><FONT FACE="Courier New,Courier">
<BR>
<A name="swap"></A><B>swap</B></FONT><FONT FACE="Times"> ; entity type: <A HREF="ird-componentDefinitions.asp#FpML_Swap">FpML_Swap</A></FONT><FONT FACE="Times">
<BR>
<BR>A swap product definition.<BR>
<BR>
			
			
		</FONT><FONT FACE="Times"><I>
<BR>Source: wd-fpml-dtd-ird-3-0-2002-01-30.dtd<BR>
<BR>
</I></FONT></TD><TD VALIGN="TOP">
<BR>
<FONT FACE="Courier New,Courier">
			<A HREF="ird-componentDefinitions.asp#FpML_Swaption">FpML_Swaption</A>
<BR>
			<A HREF="main-componentDefinitions.asp#FpML_ProductSelection">FpML_ProductSelection</A>
<BR>
		</FONT></TD>
</TR>
<TR>
<TD VALIGN="TOP"><FONT FACE="Courier New,Courier">
<BR>
<A name="swapStream"></A><B>swapStream</B></FONT><FONT FACE="Times"> ; entity type: <A HREF="ird-componentDefinitions.asp#FpML_InterestRateStream">FpML_InterestRateStream</A></FONT><FONT FACE="Times">
<BR>
<BR>The swap streams.<BR>
<BR>
			
		</FONT><FONT FACE="Times"><I>
<BR>Source: wd-fpml-dtd-ird-3-0-2002-01-30.dtd<BR>
<BR>
</I></FONT></TD><TD VALIGN="TOP">
<BR>
<FONT FACE="Courier New,Courier">
			<A HREF="ird-componentDefinitions.asp#FpML_Swap">FpML_Swap</A>
<BR>
		</FONT></TD>
</TR>
<TR>
<TD VALIGN="TOP"><FONT FACE="Courier New,Courier">
<BR>
<A name="swaption"></A><B>swaption</B></FONT><FONT FACE="Times"> ; entity type: <A HREF="ird-componentDefinitions.asp#FpML_Swaption">FpML_Swaption</A></FONT><FONT FACE="Times">
<BR>
<BR>A swaption product definition.<BR>
<BR>
			
		</FONT><FONT FACE="Times"><I>
<BR>Source: wd-fpml-dtd-ird-3-0-2002-01-30.dtd<BR>
<BR>
</I></FONT></TD><TD VALIGN="TOP">
<BR>
<FONT FACE="Courier New,Courier">
			<A HREF="main-componentDefinitions.asp#FpML_ProductSelection">FpML_ProductSelection</A>
<BR>
		</FONT></TD>
</TR>
<TR>
<TD VALIGN="TOP"><FONT FACE="Courier New,Courier">
<BR>
<A name="swaptionAdjustedDates"></A><B>swaptionAdjustedDates</B></FONT><FONT FACE="Times"> ; entity type: <A HREF="ird-componentDefinitions.asp#FpML_SwaptionAdjustedDates">FpML_SwaptionAdjustedDates</A></FONT><FONT FACE="Times">
<BR>
<BR>The adjusted dates associated with swaption exercise. These dates have been adjusted for any applicable business day convention.<BR>
<BR>
			
		</FONT><FONT FACE="Times"><I>
<BR>Source: wd-fpml-dtd-ird-3-0-2002-01-30.dtd<BR>
<BR>
</I></FONT></TD><TD VALIGN="TOP">
<BR>
<FONT FACE="Courier New,Courier">
			<A HREF="ird-componentDefinitions.asp#FpML_Swaption">FpML_Swaption</A>
<BR>
		</FONT></TD>
</TR>
<TR>
<TD VALIGN="TOP"><FONT FACE="Courier New,Courier">
<BR>
<A name="swaptionStraddle"></A><B>swaptionStraddle</B></FONT><FONT FACE="Times"> ; built-in datatype: <FONT FACE="Courier New,Courier">boolean</FONT></FONT><FONT FACE="Times">
<BR>
<BR>Whether the option is a swaption or a swaption straddle<BR>
<BR>
			
		</FONT><FONT FACE="Times"><I>
<BR>Source: wd-fpml-dtd-ird-3-0-2002-01-30.dtd<BR>
<BR>
</I></FONT></TD><TD VALIGN="TOP">
<BR>
<FONT FACE="Courier New,Courier">
			<A HREF="ird-componentDefinitions.asp#FpML_Swaption">FpML_Swaption</A>
<BR>
		</FONT></TD>
</TR>
<TR>
<TD VALIGN="TOP"><FONT FACE="Courier New,Courier">
<BR>
<A name="terminationDate"></A><B>terminationDate</B></FONT><FONT FACE="Times"> ; entity type: <A HREF="shared-componentDefinitions.asp#FpML_AdjustableDate">FpML_AdjustableDate</A></FONT><FONT FACE="Times">
<BR>
<BR>The last day of the term of the trade. This day may be subject to adjustment in accordance with a business day convention.<BR>
<BR>
			
		</FONT><FONT FACE="Times"><I>
<BR>Source: wd-fpml-dtd-ird-3-0-2002-01-30.dtd<BR>
<BR>
</I></FONT></TD><TD VALIGN="TOP">
<BR>
<FONT FACE="Courier New,Courier">
			<A HREF="ird-componentDefinitions.asp#FpML_CalculationPeriodDates">FpML_CalculationPeriodDates</A>
<BR>
		</FONT></TD>
</TR>
<TR>
<TD VALIGN="TOP"><FONT FACE="Courier New,Courier">
<BR>
<A name="thresholdRate"></A><B>thresholdRate</B></FONT><FONT FACE="Times"> ; built-in datatype: <FONT FACE="Courier New,Courier">decimal</FONT></FONT><FONT FACE="Times">
<BR>
<BR>A threshold rate.  A threshold of 0.10% would be represented as 0.001.<BR>
<BR>
			
		</FONT><FONT FACE="Times"><I>
<BR>Source: wd-fpml-dtd-shared-3-0-2002-01-30.dtd<BR>
<BR>
</I></FONT></TD><TD VALIGN="TOP">
<BR>
<FONT FACE="Courier New,Courier">
			<A HREF="shared-componentDefinitions.asp#FpML_AutomaticExercise">FpML_AutomaticExercise</A>
<BR>
		</FONT></TD>
</TR>
<TR>
<TD VALIGN="TOP"><FONT FACE="Courier New,Courier">
<BR>
<A name="touchCondition"></A><B>touchCondition</B></FONT><FONT FACE="Times"> ; built-in datatype: <FONT FACE="Courier New,Courier">string</FONT>
  ; coding scheme: <FONT FACE="Courier New,Courier"><i><A href="schemeDefinitions.asp#touchConditionScheme">touchConditionScheme</A></FONT></FONT><FONT FACE="Times">
 <BR>
<BR>The binary condition that applies to an American-style trigger. There can only be two domain values for this element: "touch" or "no touch".<BR>
<BR>
			
		</FONT><FONT FACE="Times"><I>
<BR>Source: wd-fpml-dtd-fx-3-0-2002-01-30.dtd<BR>
<BR>
</I></FONT></TD><TD VALIGN="TOP">
<BR>
<FONT FACE="Courier New,Courier">
			<A HREF="fx-componentDefinitions.asp#FpML_FXAmericanTrigger">FpML_FXAmericanTrigger</A>
<BR>
		</FONT></TD>
</TR>
<TR>
<TD VALIGN="TOP"><FONT FACE="Courier New,Courier">
<BR>
<A name="trade"></A><B>trade</B></FONT><FONT FACE="Times"> ; entity type: <A HREF="main-componentDefinitions.asp#FpML_Trade">FpML_Trade</A></FONT><FONT FACE="Times">
<BR>
<BR>The FpML trade definition.<BR>
<BR>
			
		</FONT><FONT FACE="Times"><I>
<BR>Source: wd-fpml-dtd-main-3-0-2002-01-30.dtd<BR>
<BR>
</I></FONT></TD><TD VALIGN="TOP">
<BR>
<FONT FACE="Courier New,Courier">
			<A HREF=".asp#FpML">FpML</A>
<BR>
		</FONT></TD>
</TR>
<TR>
<TD VALIGN="TOP"><FONT FACE="Courier New,Courier">
<BR>
<A name="tradeDate"></A><B>tradeDate</B></FONT><FONT FACE="Times"> ; built-in datatype: <FONT FACE="Courier New,Courier">date</FONT></FONT><FONT FACE="Times">
<BR>
<BR>The trade date.<BR>
<BR>
			
		</FONT><FONT FACE="Times"><I>
<BR>Source: wd-fpml-dtd-main-3-0-2002-01-30.dtd<BR>
<BR>
</I></FONT></TD><TD VALIGN="TOP">
<BR>
<FONT FACE="Courier New,Courier">
			<A HREF="main-componentDefinitions.asp#FpML_TradeHeader">FpML_TradeHeader</A>
<BR>
		</FONT></TD>
</TR>
<TR>
<TD VALIGN="TOP"><FONT FACE="Courier New,Courier">
<BR>
<A name="tradeHeader"></A><B>tradeHeader</B></FONT><FONT FACE="Times"> ; entity type: <A HREF="main-componentDefinitions.asp#FpML_TradeHeader">FpML_TradeHeader</A></FONT><FONT FACE="Times">
<BR>
<BR>The information on the trade which is not product specific, e.g. trade date.<BR>
<BR>
			
		</FONT><FONT FACE="Times"><I>
<BR>Source: wd-fpml-dtd-main-3-0-2002-01-30.dtd<BR>
<BR>
</I></FONT></TD><TD VALIGN="TOP">
<BR>
<FONT FACE="Courier New,Courier">
			<A HREF="main-componentDefinitions.asp#FpML_Trade">FpML_Trade</A>
<BR>
		</FONT></TD>
</TR>
<TR>
<TD VALIGN="TOP"><FONT FACE="Courier New,Courier">
<BR>
<A name="tradeId"></A><B>tradeId</B></FONT><FONT FACE="Times"> ; built-in datatype: <FONT FACE="Courier New,Courier">string</FONT>
  ; coding scheme: <FONT FACE="Courier New,Courier"><i><A href="schemeDefinitions.asp#tradeIdScheme">tradeIdScheme</A></FONT></FONT><FONT FACE="Times">
 <BR>
<BR>A trade reference identifier allocated by a party. FpML does not define the domain values associated with this element. Note that the domain values for this element are not strictly an enumerated list.<BR>
<BR>
			
		</FONT><FONT FACE="Times"><I>
<BR>Source: wd-fpml-dtd-main-3-0-2002-01-30.dtd<BR>
<BR>
</I></FONT></TD><TD VALIGN="TOP">
<BR>
<FONT FACE="Courier New,Courier">
			<A HREF="main-componentDefinitions.asp#FpML_PartyTradeIdentifier">FpML_PartyTradeIdentifier</A>
<BR>
		</FONT></TD>
</TR>
<TR>
<TD VALIGN="TOP"><FONT FACE="Courier New,Courier">
<BR>
<A name="treatedRate"></A><B>treatedRate</B></FONT><FONT FACE="Times"> ; built-in datatype: <FONT FACE="Courier New,Courier">decimal</FONT></FONT><FONT FACE="Times">
<BR>
<BR>The observed rate after any required rate treatment is applied. A treated rate of 5% would be represented as 0.05.<BR>
<BR>
			
		</FONT><FONT FACE="Times"><I>
<BR>Source: wd-fpml-dtd-shared-3-0-2002-01-30.dtd<BR>
<BR>
</I></FONT></TD><TD VALIGN="TOP">
<BR>
<FONT FACE="Courier New,Courier">
			<A HREF="shared-componentDefinitions.asp#FpML_RateObservation">FpML_RateObservation</A>
<BR>
		</FONT></TD>
</TR>
<TR>
<TD VALIGN="TOP"><FONT FACE="Courier New,Courier">
<BR>
<A name="triggerCondition"></A><B>triggerCondition</B></FONT><FONT FACE="Times"> ; built-in datatype: <FONT FACE="Courier New,Courier">string</FONT>
  ; coding scheme: <FONT FACE="Courier New,Courier"><i><A href="schemeDefinitions.asp#triggerConditionScheme">triggerConditionScheme</A></FONT></FONT><FONT FACE="Times">
 <BR>
<BR>The binary condition that applies to a European-style trigger, determining where the spot rate must be relative to the triggerRate for the option to be exercisable. There can only be two domain values for this element: "aboveTrigger" or "belowTrigger".<BR>
<BR>
			
		</FONT><FONT FACE="Times"><I>
<BR>Source: wd-fpml-dtd-fx-3-0-2002-01-30.dtd<BR>
<BR>
</I></FONT></TD><TD VALIGN="TOP">
<BR>
<FONT FACE="Courier New,Courier">
			<A HREF="fx-componentDefinitions.asp#FpML_FXEuropeanTrigger">FpML_FXEuropeanTrigger</A>
<BR>
		</FONT></TD>
</TR>
<TR>
<TD VALIGN="TOP"><FONT FACE="Courier New,Courier">
<BR>
<A name="triggerPayout"></A><B>triggerPayout</B></FONT><FONT FACE="Times"> ; entity type: <A HREF="fx-componentDefinitions.asp#FpML_FXOptionPayout">FpML_FXOptionPayout</A></FONT><FONT FACE="Times">
<BR>
<BR>The amount of currency which becomes payable if and when a trigger event occurs.<BR>
<BR>
			
			
		</FONT><FONT FACE="Times"><I>
<BR>Source: wd-fpml-dtd-fx-3-0-2002-01-30.dtd<BR>
<BR>
</I></FONT></TD><TD VALIGN="TOP">
<BR>
<FONT FACE="Courier New,Courier">
			<A HREF="fx-componentDefinitions.asp#FpML_FXBarrierOption">FpML_FXBarrierOption</A>
<BR>
			<A HREF="fx-componentDefinitions.asp#FpML_FXDigitalOption">FpML_FXDigitalOption</A>
<BR>
		</FONT></TD>
</TR>
<TR>
<TD VALIGN="TOP"><FONT FACE="Courier New,Courier">
<BR>
<A name="triggerRate"></A><B>triggerRate</B></FONT><FONT FACE="Times"> ; built-in datatype: <FONT FACE="Courier New,Courier">string</FONT></FONT><FONT FACE="Times">
<BR>
<BR>The market rate is observed relative to the trigger rate, and if it is found to be on the predefined side of (above or below) the trigger rate, a trigger event is deemed to have occurred.<BR>
<BR>
			
			
			
		</FONT><FONT FACE="Times"><I>
<BR>Source: wd-fpml-dtd-fx-3-0-2002-01-30.dtd<BR>
<BR>
</I></FONT></TD><TD VALIGN="TOP">
<BR>
<FONT FACE="Courier New,Courier">
			<A HREF="fx-componentDefinitions.asp#FpML_FXBarrier">FpML_FXBarrier</A>
<BR>
			<A HREF="fx-componentDefinitions.asp#FpML_FXAmericanTrigger">FpML_FXAmericanTrigger</A>
<BR>
			<A HREF="fx-componentDefinitions.asp#FpML_FXEuropeanTrigger">FpML_FXEuropeanTrigger</A>
<BR>
		</FONT></TD>
</TR>
<TR>
<TD VALIGN="TOP"><FONT FACE="Courier New,Courier">
<BR>
<A name="unadjustedDate"></A><B>unadjustedDate</B></FONT><FONT FACE="Times"> ; built-in datatype: <FONT FACE="Courier New,Courier">date</FONT></FONT><FONT FACE="Times">
<BR>
<BR>A date subject to adjustment.<BR>
<BR>
			
			
		</FONT><FONT FACE="Times"><I>
<BR>Source: wd-fpml-dtd-shared-3-0-2002-01-30.dtd<BR>
<BR>
</I></FONT></TD><TD VALIGN="TOP">
<BR>
<FONT FACE="Courier New,Courier">
			<A HREF="shared-componentDefinitions.asp#FpML_AdjustableDate">FpML_AdjustableDate</A>
<BR>
			<A HREF="shared-componentDefinitions.asp#FpML_AdjustableDates">FpML_AdjustableDates</A>
<BR>
		</FONT></TD>
</TR>
<TR>
<TD VALIGN="TOP"><FONT FACE="Courier New,Courier">
<BR>
<A name="unadjustedFirstDate"></A><B>unadjustedFirstDate</B></FONT><FONT FACE="Times"> ; built-in datatype: <FONT FACE="Courier New,Courier">date</FONT></FONT><FONT FACE="Times">
<BR>
<BR>The first date of a date range.<BR>
<BR>
			
		</FONT><FONT FACE="Times"><I>
<BR>Source: wd-fpml-dtd-shared-3-0-2002-01-30.dtd<BR>
<BR>
</I></FONT></TD><TD VALIGN="TOP">
<BR>
<FONT FACE="Courier New,Courier">
			<A HREF="shared-componentDefinitions.asp#FpML_DateRange">FpML_DateRange</A>
<BR>
		</FONT></TD>
</TR>
<TR>
<TD VALIGN="TOP"><FONT FACE="Courier New,Courier">
<BR>
<A name="unadjustedLastDate"></A><B>unadjustedLastDate</B></FONT><FONT FACE="Times"> ; built-in datatype: <FONT FACE="Courier New,Courier">date</FONT></FONT><FONT FACE="Times">
<BR>
<BR>The last date of a date range.<BR>
<BR>
			
		</FONT><FONT FACE="Times"><I>
<BR>Source: wd-fpml-dtd-shared-3-0-2002-01-30.dtd<BR>
<BR>
</I></FONT></TD><TD VALIGN="TOP">
<BR>
<FONT FACE="Courier New,Courier">
			<A HREF="shared-componentDefinitions.asp#FpML_DateRange">FpML_DateRange</A>
<BR>
		</FONT></TD>
</TR>
<TR>
<TD VALIGN="TOP"><FONT FACE="Courier New,Courier">
<BR>
<A name="valueDate"></A><B>valueDate</B></FONT><FONT FACE="Times"> ; built-in datatype: <FONT FACE="Courier New,Courier">date</FONT></FONT><FONT FACE="Times">
<BR>
<BR>The date on which both currencies traded will settle.<BR>
<BR>
			
			
			
			
		</FONT><FONT FACE="Times"><I>
<BR>Source: wd-fpml-dtd-fx-3-0-2002-01-30.dtd<BR>
<BR>
</I></FONT></TD><TD VALIGN="TOP">
<BR>
<FONT FACE="Courier New,Courier">
			<A HREF="fx-componentDefinitions.asp#FpML_FXLeg">FpML_FXLeg</A>
<BR>
			<A HREF="fx-componentDefinitions.asp#FpML_FXOptionLeg">FpML_FXOptionLeg</A>
<BR>
			<A HREF="fx-componentDefinitions.asp#FpML_FXDigitalOption">FpML_FXDigitalOption</A>
<BR>
			<A HREF="fx-componentDefinitions.asp#FpML_FXAverageRateOption">FpML_FXAverageRateOption</A>
<BR>
		</FONT></TD>
</TR>
<TR>
<TD VALIGN="TOP"><FONT FACE="Courier New,Courier">
<BR>
<A name="varyingNotionalCurrency"></A><B>varyingNotionalCurrency</B></FONT><FONT FACE="Times"> ; built-in datatype: <FONT FACE="Courier New,Courier">string</FONT>
  ; coding scheme: <FONT FACE="Courier New,Courier"><i><A href="schemeDefinitions.asp#currencyScheme">currencyScheme</A></FONT></FONT><FONT FACE="Times">
 <BR>
<BR>The currency of the varying notional amount, i.e. the notional amount being determined periodically based on observation of a spot currency exchange rate.<BR>
<BR>
			
		</FONT><FONT FACE="Times"><I>
<BR>Source: wd-fpml-dtd-ird-3-0-2002-01-30.dtd<BR>
<BR>
</I></FONT></TD><TD VALIGN="TOP">
<BR>
<FONT FACE="Courier New,Courier">
			<A HREF="ird-componentDefinitions.asp#FpML_FxLinkedNotionalSchedule">FpML_FxLinkedNotionalSchedule</A>
<BR>
		</FONT></TD>
</TR>
<TR>
<TD VALIGN="TOP"><FONT FACE="Courier New,Courier">
<BR>
<A name="varyingNotionalFixingDates"></A><B>varyingNotionalFixingDates</B></FONT><FONT FACE="Times"> ; entity type: <A HREF="shared-componentDefinitions.asp#FpML_RelativeDateOffset">FpML_RelativeDateOffset</A></FONT><FONT FACE="Times">
<BR>
<BR>The dates on which spot currency exchange rates are observed for purposes of determining the varying notional currency amount that will apply to a calculation period.<BR>
<BR>
			
		</FONT><FONT FACE="Times"><I>
<BR>Source: wd-fpml-dtd-ird-3-0-2002-01-30.dtd<BR>
<BR>
</I></FONT></TD><TD VALIGN="TOP">
<BR>
<FONT FACE="Courier New,Courier">
			<A HREF="ird-componentDefinitions.asp#FpML_FxLinkedNotionalSchedule">FpML_FxLinkedNotionalSchedule</A>
<BR>
		</FONT></TD>
</TR>
<TR>
<TD VALIGN="TOP"><FONT FACE="Courier New,Courier">
<BR>
<A name="varyingNotionalInterimExchangePaymentDates"></A><B>varyingNotionalInterimExchangePaymentDates</B></FONT><FONT FACE="Times"> ; entity type: <A HREF="shared-componentDefinitions.asp#FpML_RelativeDateOffset">FpML_RelativeDateOffset</A></FONT><FONT FACE="Times">
<BR>
<BR>The dates on which interim exchanges of notional are paid.  Interim exchanges will arise as a result of changes in the spot currency exchange amount or changes in the constant notional schedule (e.g. amortization).<BR>
<BR>
			
		</FONT><FONT FACE="Times"><I>
<BR>Source: wd-fpml-dtd-ird-3-0-2002-01-30.dtd<BR>
<BR>
</I></FONT></TD><TD VALIGN="TOP">
<BR>
<FONT FACE="Courier New,Courier">
			<A HREF="ird-componentDefinitions.asp#FpML_FxLinkedNotionalSchedule">FpML_FxLinkedNotionalSchedule</A>
<BR>
		</FONT></TD>
</TR>
<TR>
<TD VALIGN="TOP"><FONT FACE="Courier New,Courier">
<BR>
<A name="weeklyRollConvention"></A><B>weeklyRollConvention</B></FONT><FONT FACE="Times"> ; built-in datatype: <FONT FACE="Courier New,Courier">string</FONT>
  ; coding scheme: <FONT FACE="Courier New,Courier"><i><A href="schemeDefinitions.asp#weeklyRollConventionScheme">weeklyRollConventionScheme</A></FONT></FONT><FONT FACE="Times">
 <BR>
<BR>The day of the week on which a weekly reset date occurs. This element must be included if the reset frequency is defined as weekly and not otherwise.<BR>
<BR>
			
		</FONT><FONT FACE="Times"><I>
<BR>Source: wd-fpml-dtd-ird-3-0-2002-01-30.dtd<BR>
<BR>
</I></FONT></TD><TD VALIGN="TOP">
<BR>
<FONT FACE="Courier New,Courier">
			<A HREF="ird-componentDefinitions.asp#FpML_ResetFrequency">FpML_ResetFrequency</A>
<BR>
		</FONT></TD>
</TR>
<TR>
<TD VALIGN="TOP"><FONT FACE="Courier New,Courier">
<BR>
<A name="zeroCouponYieldAdjustedMethod"></A><B>zeroCouponYieldAdjustedMethod</B></FONT><FONT FACE="Times"> ; entity type: <A HREF="ird-componentDefinitions.asp#FpML_YieldCurveMethod">FpML_YieldCurveMethod</A></FONT><FONT FACE="Times">
<BR>
<BR>An ISDA defined cash settlement method used for the determination of the applicable cash settlement amount.  The method is defined in the 2000 ISDA Definitions, Section 17.3. Cash Settlement Methods, paragraph (d).<BR>
<BR>
			
		</FONT><FONT FACE="Times"><I>
<BR>Source: wd-fpml-dtd-ird-3-0-2002-01-30.dtd<BR>
<BR>
</I></FONT></TD><TD VALIGN="TOP">
<BR>
<FONT FACE="Courier New,Courier">
			<A HREF="ird-componentDefinitions.asp#FpML_CashSettlement">FpML_CashSettlement</A>
<BR>
		</FONT></TD>
</TR>
</TABLE>
</BODY>
</HTML>
