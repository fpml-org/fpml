<%response.buffer=true%>
<html>
<head>
<TITLE>FpML Shared Component Definitions</TITLE>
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
<H1 ALIGN="LEFT">FpML Shared Component Definitions<br>Working Draft 30 January 2002</H1>
<H2 ALIGN="LEFT">Version:
			3.0<br>
</H2>
<H4 ALIGN="LEFT">This version:
			<i>http://www.fpml.org/spec/2002/wd-fpml-shared-componentDefinitions-3-0-2002-01-30</i>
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
<B>DTD:</B>wd-fpml-dtd-shared-3-0-2002-01-30.dtd<H2>Entity Definitions</H2>
<H3>
<A NAME="FpML_AdjustableDate"></A><FONT FACE="Courier New,Courier">FpML_AdjustableDate</FONT>
</H3>
<FONT FACE="Arial,Times Roman" SIZE="-1">
<BR>
<B><I>Description:</I></B>
<BR>
<BR>
<P>An entity for defining a date that shall be subject to adjustment if it would otherwise fall on a day that is not a business day in the specified business centers, together with the convention for adjusting the date.</P>
</FONT><FONT FACE="Arial,Times Roman" SIZE="-1">
<P>
<BR>
<B><I>Figure:</I></B>
</P>
<P>
<BR>
<IMG SRC="images\FpML_AdjustableDate.gif"></P>
</FONT><FONT FACE="Arial,Times Roman" SIZE="-1">
<P>
<BR>
<B><I>Contents:</I></B>
</P>
</FONT><FONT FACE="Courier New,Courier" SIZE="-1">
			<BR>
<B>unadjustedDate</B>
  (exactly one occurrence; of type <i>date</i>)
  <UL>
<UL>
<BR>
</UL>
<LI>
<P>A date subject to adjustment.</P>
</LI>
</UL>
			<BR>
<B>dateAdjustments</B>
  (exactly one occurrence; contains the sub-element(s) defined by exactly one occurrence of the entity <A HREF="shared-componentDefinitions.asp#FpML_BusinessDayAdjustments">FpML_BusinessDayAdjustments</A>)
  <UL>
<UL>
<BR>
</UL>
<LI>
<P>The business day convention and financial business centers used for adjusting the date if it would otherwise fall on a day that is not a business day in the specified business centers.</P>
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
<A href="dataDictionary.asp#adjustableDate">adjustableDate</A>
<BR>
<A href="dataDictionary.asp#effectiveDate">effectiveDate</A>
<BR>
<A href="dataDictionary.asp#firstPeriodStartDate">firstPeriodStartDate</A>
<BR>
<A href="dataDictionary.asp#mandatoryEarlyTerminationDate">mandatoryEarlyTerminationDate</A>
<BR>
<A href="dataDictionary.asp#paymentDate">paymentDate</A>
<BR>
<A href="dataDictionary.asp#terminationDate">terminationDate</A>
</P>
</FONT><FONT FACE="Arial,Times Roman" SIZE="-1">
<P>
<BR>
<B><I>DTD Fragment:</I></B>
</P>
</FONT><FONT FACE="Courier New,Courier" SIZE="-1">
<P>
<BR>&lt;!ENTITY % FpML_AdjustableDate "unadjustedDate , dateAdjustments"&gt;</P>
<BR>
</FONT>
<HR ALIGN="CENTER">
<H3>
<A NAME="FpML_AdjustableDates"></A><FONT FACE="Courier New,Courier">FpML_AdjustableDates</FONT>
</H3>
<FONT FACE="Arial,Times Roman" SIZE="-1">
<BR>
<B><I>Description:</I></B>
<BR>
<BR>
<P>An entity for defining a series of dates that shall be subject to adjustment if they would otherwise fall on a day that is not a business day in the specified business centers, together with the convention for adjusting the dates.</P>
</FONT><FONT FACE="Arial,Times Roman" SIZE="-1">
<P>
<BR>
<B><I>Figure:</I></B>
</P>
<P>
<BR>
<IMG SRC="images\FpML_AdjustableDates.gif"></P>
</FONT><FONT FACE="Arial,Times Roman" SIZE="-1">
<P>
<BR>
<B><I>Contents:</I></B>
</P>
</FONT><FONT FACE="Courier New,Courier" SIZE="-1">
			<BR>
<B>unadjustedDate</B>
  (one or more occurrences; of type <i>date</i>)
  <UL>
<UL>
<BR>
</UL>
<LI>
<P>A date subject to adjustment.</P>
</LI>
</UL>
			<BR>
<B>dateAdjustments</B>
  (exactly one occurrence; contains the sub-element(s) defined by exactly one occurrence of the entity <A HREF="shared-componentDefinitions.asp#FpML_BusinessDayAdjustments">FpML_BusinessDayAdjustments</A>)
  <UL>
<UL>
<BR>
</UL>
<LI>
<P>The business day convention and financial business centers used for adjusting the date if it would otherwise fall on a day that is not a business day in the specified business centers.</P>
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
<A href="dataDictionary.asp#adjustableDates">adjustableDates</A>
</P>
</FONT><FONT FACE="Arial,Times Roman" SIZE="-1">
<P>
<BR>
<B><I>DTD Fragment:</I></B>
</P>
</FONT><FONT FACE="Courier New,Courier" SIZE="-1">
<P>
<BR>&lt;!ENTITY % FpML_AdjustableDates "unadjustedDate+ , dateAdjustments"&gt;</P>
<BR>
</FONT>
<HR ALIGN="CENTER">
<H3>
<A NAME="FpML_AdjustableOrRelativeDate"></A><FONT FACE="Courier New,Courier">FpML_AdjustableOrRelativeDate</FONT>
</H3>
<FONT FACE="Arial,Times Roman" SIZE="-1">
<BR>
<B><I>Description:</I></B>
<BR>
<BR>
<P>An entity for the choice between defining a date as an explicit date together with applicable adjustments or as relative to some other (anchor) date.</P>
</FONT><FONT FACE="Arial,Times Roman" SIZE="-1">
<P>
<BR>
<B><I>Figure:</I></B>
</P>
<P>
<BR>
<IMG SRC="images\FpML_AdjustableOrRelativeDate.gif"></P>
</FONT><FONT FACE="Arial,Times Roman" SIZE="-1">
<P>
<BR>
<B><I>Contents:</I></B>
</P>
</FONT><FONT FACE="Courier New,Courier" SIZE="-1">
			<BR>Either<UL>
<BR>
<B>adjustableDate</B>
  (exactly one occurrence; contains the sub-element(s) defined by exactly one occurrence of the entity <A HREF="shared-componentDefinitions.asp#FpML_AdjustableDate">FpML_AdjustableDate</A>)
  <UL>
<UL>
<BR>
</UL>
<LI>
<P>A date that shall be subject to adjustment if it would otherwise fall on a day that is not a business day in the specified business centers, together with the convention for adjusting the date.</P>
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
		</FONT><FONT FACE="Arial,Times Roman" SIZE="-1">
<P>
<BR>
<B><I>Used by:</I></B>
</P>
</FONT><FONT FACE="Courier New,Courier" SIZE="-1">
<P>
<BR>
<A href="dataDictionary.asp#commencementDate">commencementDate</A>
<BR>
<A href="dataDictionary.asp#expirationDate">expirationDate</A>
</P>
</FONT><FONT FACE="Arial,Times Roman" SIZE="-1">
<P>
<BR>
<B><I>DTD Fragment:</I></B>
</P>
</FONT><FONT FACE="Courier New,Courier" SIZE="-1">
<P>
<BR>&lt;!ENTITY % FpML_AdjustableOrRelativeDate "adjustableDate | relativeDate"&gt;</P>
<BR>
</FONT>
<HR ALIGN="CENTER">
<H3>
<A NAME="FpML_AdjustableOrRelativeDates"></A><FONT FACE="Courier New,Courier">FpML_AdjustableOrRelativeDates</FONT>
</H3>
<FONT FACE="Arial,Times Roman" SIZE="-1">
<BR>
<B><I>Description:</I></B>
<BR>
<BR>
<P>An entity for the choice between defining a series of dates as an explicit list of dates together with applicable adjustments or as relative to some other series of (anchor) dates.</P>
</FONT><FONT FACE="Arial,Times Roman" SIZE="-1">
<P>
<BR>
<B><I>Figure:</I></B>
</P>
<P>
<BR>
<IMG SRC="images\FpML_AdjustableOrRelativeDates.gif"></P>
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
<B>relativeDates</B>
  (exactly one occurrence; contains the sub-element(s) defined by exactly one occurrence of the entity <A HREF="shared-componentDefinitions.asp#FpML_RelativeDates">FpML_RelativeDates</A>)
  <UL>
<UL>
<BR>
</UL>
<LI>
<P>A series of dates specified as some offset to another series of dates. (the anchor dates).</P>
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
<A href="dataDictionary.asp#bermudanExerciseDates">bermudanExerciseDates</A>
<BR>
<A href="dataDictionary.asp#relevantUnderlyingDate">relevantUnderlyingDate</A>
</P>
</FONT><FONT FACE="Arial,Times Roman" SIZE="-1">
<P>
<BR>
<B><I>DTD Fragment:</I></B>
</P>
</FONT><FONT FACE="Courier New,Courier" SIZE="-1">
<P>
<BR>&lt;!ENTITY % FpML_AdjustableOrRelativeDates "adjustableDates | relativeDates"&gt;</P>
<BR>
</FONT>
<HR ALIGN="CENTER">
<H3>
<A NAME="FpML_AmericanExercise"></A><FONT FACE="Courier New,Courier">FpML_AmericanExercise</FONT>
</H3>
<FONT FACE="Arial,Times Roman" SIZE="-1">
<BR>
<B><I>Description:</I></B>
<BR>
<BR>
<P>An entity for defining the exercise period for an American style option together with any rules governing the notional amount of the underlying which can be exercised on any given exercise date and any associated exercise fees.</P>
</FONT><FONT FACE="Arial,Times Roman" SIZE="-1">
<P>
<BR>
<B><I>Figure:</I></B>
</P>
<P>
<BR>
<IMG SRC="images\FpML_AmericanExercise.gif"></P>
</FONT><FONT FACE="Arial,Times Roman" SIZE="-1">
<P>
<BR>
<B><I>Contents:</I></B>
</P>
</FONT><FONT FACE="Courier New,Courier" SIZE="-1">
			<BR>
<B>commencementDate</B>
  (exactly one occurrence; contains the sub-element(s) defined by exactly one occurrence of the entity <A HREF="shared-componentDefinitions.asp#FpML_AdjustableOrRelativeDate">FpML_AdjustableOrRelativeDate</A>)
  <UL>
<UL>
<BR>
</UL>
<LI>
<P>The first day of the exercise period for an American style option.</P>
</LI>
</UL>
			<BR>
<B>expirationDate</B>
  (exactly one occurrence; contains the sub-element(s) defined by exactly one occurrence of the entity <A HREF="shared-componentDefinitions.asp#FpML_AdjustableOrRelativeDate">FpML_AdjustableOrRelativeDate</A>)
  <UL>
<UL>
<BR>
</UL>
<LI>
<P>The last day within an exercise period for an American style option. For a European style option it is the only day within the exercise period.</P>
</LI>
</UL>
			<BR>
<B>relevantUnderlyingDate</B>
  (exactly one occurrence; contains the sub-element(s) defined by exactly one occurrence of the entity <A HREF="shared-componentDefinitions.asp#FpML_AdjustableOrRelativeDates">FpML_AdjustableOrRelativeDates</A>)
  <UL>
<UL>
<BR>
</UL>
<LI>
<P>The date on the underlying set by the exercise of an option. What this date is depends on the option (eg in a swaption it is the effective date, in a extendible / cancelable provision is is the termination date).</P>
</LI>
</UL>
			<BR>
<B>earliestExerciseTime</B>
  (exactly one occurrence; contains the sub-element(s) defined by exactly one occurrence of the entity <A HREF="shared-componentDefinitions.asp#FpML_BusinessCenterTime">FpML_BusinessCenterTime</A>)
  <UL>
<UL>
<BR>
</UL>
<LI>
<P>The earliest time at which notice of exercise can be given by the buyer to the seller (or seller's agent) i) on the expiration date, in the case of a European style option, (ii) on each bermuda option exercise date and the expiration date, in the case of a Bermudan style option and (iii) all days that are exercise business days from and including the commencement date to, and including, the expiration date, in the case of an American style option.</P>
</LI>
</UL>
			<BR>
<B>latestExerciseTime</B>
  (zero or one occurrence; contains the sub-element(s) defined by exactly one occurrence of the entity <A HREF="shared-componentDefinitions.asp#FpML_BusinessCenterTime">FpML_BusinessCenterTime</A>)
  <UL>
<UL>
<BR>
</UL>
<LI>
<P>For a Bermudan or American style options, the latest time on an exercise business day (excluding the expiration date) within the exercise period that notice of exercise can be given by buyer to the seller or seller's agent.  Notice of exercise given after this time will be deemed to have been given on the next exercise business day.</P>
</LI>
</UL>
			<BR>
<B>expirationTime</B>
  (exactly one occurrence; contains the sub-element(s) defined by exactly one occurrence of the entity <A HREF="shared-componentDefinitions.asp#FpML_BusinessCenterTime">FpML_BusinessCenterTime</A>)
  <UL>
<UL>
<BR>
</UL>
<LI>
<P>The latest time for expiration on expirationDate.</P>
</LI>
</UL>
			<BR>
<B>multipleExercise</B>
  (zero or one occurrence; contains the sub-element(s) defined by exactly one occurrence of the entity <A HREF="shared-componentDefinitions.asp#FpML_MultipleExercise">FpML_MultipleExercise</A>)
  <UL>
<UL>
<BR>
</UL>
<LI>
<P>As defined in the 2000 ISDA Definitions, Section 12.4. Multiple Exercise, the buyer of the option has the right to exercise all or less than all the unexercised notional amount of the underlying swap on one or more days in the exercise period, but on any such day may not exercise less than the minimum notional amount or more than the maximum notional amount, and if an integral multiple amount is specified, the notional amount exercised must be equal to, or be an integral multiple of, the integral multiple amount.</P>
</LI>
</UL>
			<BR>
<B>exerciseFeeSchedule</B>
  (zero or one occurrence; contains the sub-element(s) defined by exactly one occurrence of the entity <A HREF="shared-componentDefinitions.asp#FpML_ExerciseFeeSchedule">FpML_ExerciseFeeSchedule</A>)
  <UL>
<UL>
<BR>
</UL>
<LI>
<P>The fees associated with an exercise date.  The fees are conditional on the exercise occurring.  The fees can be specified as actual currency amounts or as percentages of the notional amount being exercised. </P>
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
<A href="dataDictionary.asp#americanExercise">americanExercise</A>
</P>
</FONT><FONT FACE="Arial,Times Roman" SIZE="-1">
<P>
<BR>
<B><I>DTD Fragment:</I></B>
</P>
</FONT><FONT FACE="Courier New,Courier" SIZE="-1">
<P>
<BR>&lt;!ENTITY % FpML_AmericanExercise "commencementDate , expirationDate , relevantUnderlyingDate , earliestExerciseTime , latestExerciseTime? , expirationTime , multipleExercise? , exerciseFeeSchedule?"&gt;</P>
<BR>
</FONT>
<HR ALIGN="CENTER">
<H3>
<A NAME="FpML_AmountSchedule"></A><FONT FACE="Courier New,Courier">FpML_AmountSchedule</FONT>
</H3>
<FONT FACE="Arial,Times Roman" SIZE="-1">
<BR>
<B><I>Description:</I></B>
<BR>
<BR>
<P>An entity for defining a currency amount or a currency amount schedule.  This entity inherits from a base entity, FpML_Schedule.</P>
</FONT><FONT FACE="Arial,Times Roman" SIZE="-1">
<P>
<BR>
<B><I>Figure:</I></B>
</P>
<P>
<BR>
<IMG SRC="images\FpML_AmountSchedule.gif"></P>
</FONT><FONT FACE="Arial,Times Roman" SIZE="-1">
<P>
<BR>
<B><I>Contents:</I></B>
</P>
</FONT><FONT FACE="Courier New,Courier" SIZE="-1">
			<BR>
<B>inherited element(s)</B> (this entity inherits the element(s) defined by
  exactly one occurrence of the entity <A HREF="#FpML_Schedule">FpML_Schedule</A>)
  <UL>
<UL>
<BR>
</UL>
<LI>
<P>An entity for defining a schedule of rate or amounts in terms of an initial value and then a series of step date and value pairs. On each step date the rate or amount changes to the new step value. The series of step date and value pairs are optional. If not specified, this implies that the initial value remains unchanged over time.</P>
</LI>
</UL>
			<BR>
<B>currency</B>
  (exactly one occurrence; of type <i>string</i>, an enumerated domain value defined by <i><A href="schemeDefinitions.asp#currencyScheme">currencyScheme</A></i>)
   <UL>
<UL>
<BR>
</UL>
<LI>
<P>The currency in which an amount is denominated.</P>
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
<A href="dataDictionary.asp#knownAmountSchedule">knownAmountSchedule</A>
<BR>
<A href="dataDictionary.asp#notionalStepSchedule">notionalStepSchedule</A>
</P>
</FONT><FONT FACE="Arial,Times Roman" SIZE="-1">
<P>
<BR>
<B><I>DTD Fragment:</I></B>
</P>
</FONT><FONT FACE="Courier New,Courier" SIZE="-1">
<P>
<BR>&lt;!ENTITY % FpML_AmountSchedule "(%FpML_Schedule; , currency)"&gt;</P>
<BR>
</FONT>
<HR ALIGN="CENTER">
<H3>
<A NAME="FpML_AutomaticExercise"></A><FONT FACE="Courier New,Courier">FpML_AutomaticExercise</FONT>
</H3>
<FONT FACE="Arial,Times Roman" SIZE="-1">
<BR>
<B><I>Description:</I></B>
<BR>
<BR>
<P>An entity to define automatic exercise of a swaption. With automatic exercise the option is deemed to have exercised if it is in the money by more than the threshold amount on the exercise date.</P>
</FONT><FONT FACE="Arial,Times Roman" SIZE="-1">
<P>
<BR>
<B><I>Figure:</I></B>
</P>
<P>
<BR>
<IMG SRC="images\FpML_AutomaticExercise.gif"></P>
</FONT><FONT FACE="Arial,Times Roman" SIZE="-1">
<P>
<BR>
<B><I>Contents:</I></B>
</P>
</FONT><FONT FACE="Courier New,Courier" SIZE="-1">
			<BR>
<B>thresholdRate</B>
  (exactly one occurrence; of type <i>decimal</i>)
  <UL>
<UL>
<BR>
</UL>
<LI>
<P>A threshold rate.  A threshold of 0.10% would be represented as 0.001.</P>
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
<A href="dataDictionary.asp#automaticExercise">automaticExercise</A>
</P>
</FONT><FONT FACE="Arial,Times Roman" SIZE="-1">
<P>
<BR>
<B><I>DTD Fragment:</I></B>
</P>
</FONT><FONT FACE="Courier New,Courier" SIZE="-1">
<P>
<BR>&lt;!ENTITY % FpML_AutomaticExercise "thresholdRate"&gt;</P>
<BR>
</FONT>
<HR ALIGN="CENTER">
<H3>
<A NAME="FpML_BermudanExercise"></A><FONT FACE="Courier New,Courier">FpML_BermudanExercise</FONT>
</H3>
<FONT FACE="Arial,Times Roman" SIZE="-1">
<BR>
<B><I>Description:</I></B>
<BR>
<BR>
<P>An entity to define the bermudan option exercise dates and the expiration date together with any rules governing the notional amount of the underlying which can be exercised on any given exercise date and any associated exercise fees.</P>
</FONT><FONT FACE="Arial,Times Roman" SIZE="-1">
<P>
<BR>
<B><I>Figure:</I></B>
</P>
<P>
<BR>
<IMG SRC="images\FpML_BermudanExercise.gif"></P>
</FONT><FONT FACE="Arial,Times Roman" SIZE="-1">
<P>
<BR>
<B><I>Contents:</I></B>
</P>
</FONT><FONT FACE="Courier New,Courier" SIZE="-1">
			<BR>
<B>bermudanExerciseDates</B>
  (exactly one occurrence; contains the sub-element(s) defined by exactly one occurrence of the entity <A HREF="shared-componentDefinitions.asp#FpML_AdjustableOrRelativeDates">FpML_AdjustableOrRelativeDates</A>)
  <UL>
<UL>
<BR>
</UL>
<LI>
<P>The dates that define the bermudan option exercise dates and the expiration date.  The last specified exercise date is assumed to be the expiration date.  The dates can either be specified as a series of explicit dates and associated adjustments or as a series of dates defined relative to another schedule of dates, for example, the calculation period start dates.  Where a relative series of dates are defined the first and last possible exercise dates can be separately specified.</P>
</LI>
</UL>
			<BR>
<B>relevantUnderlyingDate</B>
  (exactly one occurrence; contains the sub-element(s) defined by exactly one occurrence of the entity <A HREF="shared-componentDefinitions.asp#FpML_AdjustableOrRelativeDates">FpML_AdjustableOrRelativeDates</A>)
  <UL>
<UL>
<BR>
</UL>
<LI>
<P>The date on the underlying set by the exercise of an option. What this date is depends on the option (eg in a swaption it is the effective date, in a extendible / cancelable provision is is the termination date).</P>
</LI>
</UL>
			<BR>
<B>earliestExerciseTime</B>
  (exactly one occurrence; contains the sub-element(s) defined by exactly one occurrence of the entity <A HREF="shared-componentDefinitions.asp#FpML_BusinessCenterTime">FpML_BusinessCenterTime</A>)
  <UL>
<UL>
<BR>
</UL>
<LI>
<P>The earliest time at which notice of exercise can be given by the buyer to the seller (or seller's agent) i) on the expiration date, in the case of a European style option, (ii) on each bermuda option exercise date and the expiration date, in the case of a Bermudan style option and (iii) all days that are exercise business days from and including the commencement date to, and including, the expiration date, in the case of an American style option.</P>
</LI>
</UL>
			<BR>
<B>latestExerciseTime</B>
  (zero or one occurrence; contains the sub-element(s) defined by exactly one occurrence of the entity <A HREF="shared-componentDefinitions.asp#FpML_BusinessCenterTime">FpML_BusinessCenterTime</A>)
  <UL>
<UL>
<BR>
</UL>
<LI>
<P>For a Bermudan or American style options, the latest time on an exercise business day (excluding the expiration date) within the exercise period that notice of exercise can be given by buyer to the seller or seller's agent.  Notice of exercise given after this time will be deemed to have been given on the next exercise business day.</P>
</LI>
</UL>
			<BR>
<B>expirationTime</B>
  (exactly one occurrence; contains the sub-element(s) defined by exactly one occurrence of the entity <A HREF="shared-componentDefinitions.asp#FpML_BusinessCenterTime">FpML_BusinessCenterTime</A>)
  <UL>
<UL>
<BR>
</UL>
<LI>
<P>The latest time for expiration on expirationDate.</P>
</LI>
</UL>
			<BR>
<B>multipleExercise</B>
  (zero or one occurrence; contains the sub-element(s) defined by exactly one occurrence of the entity <A HREF="shared-componentDefinitions.asp#FpML_MultipleExercise">FpML_MultipleExercise</A>)
  <UL>
<UL>
<BR>
</UL>
<LI>
<P>As defined in the 2000 ISDA Definitions, Section 12.4. Multiple Exercise, the buyer of the option has the right to exercise all or less than all the unexercised notional amount of the underlying swap on one or more days in the exercise period, but on any such day may not exercise less than the minimum notional amount or more than the maximum notional amount, and if an integral multiple amount is specified, the notional amount exercised must be equal to, or be an integral multiple of, the integral multiple amount.</P>
</LI>
</UL>
			<BR>
<B>exerciseFeeSchedule</B>
  (zero or one occurrence; contains the sub-element(s) defined by exactly one occurrence of the entity <A HREF="shared-componentDefinitions.asp#FpML_ExerciseFeeSchedule">FpML_ExerciseFeeSchedule</A>)
  <UL>
<UL>
<BR>
</UL>
<LI>
<P>The fees associated with an exercise date.  The fees are conditional on the exercise occurring.  The fees can be specified as actual currency amounts or as percentages of the notional amount being exercised. </P>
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
<A href="dataDictionary.asp#bermudanExercise">bermudanExercise</A>
</P>
</FONT><FONT FACE="Arial,Times Roman" SIZE="-1">
<P>
<BR>
<B><I>DTD Fragment:</I></B>
</P>
</FONT><FONT FACE="Courier New,Courier" SIZE="-1">
<P>
<BR>&lt;!ENTITY % FpML_BermudanExercise "bermudanExerciseDates , relevantUnderlyingDate , earliestExerciseTime , latestExerciseTime? , expirationTime , multipleExercise? , exerciseFeeSchedule?"&gt;</P>
<BR>
</FONT>
<HR ALIGN="CENTER">
<H3>
<A NAME="FpML_BusinessCenters"></A><FONT FACE="Courier New,Courier">FpML_BusinessCenters</FONT>
</H3>
<FONT FACE="Arial,Times Roman" SIZE="-1">
<BR>
<B><I>Description:</I></B>
<BR>
<BR>
<P>An entity for defining financial business centers used in determining whether a day is a business day or not.</P>
</FONT><FONT FACE="Arial,Times Roman" SIZE="-1">
<P>
<BR>
<B><I>Figure:</I></B>
</P>
<P>
<BR>
<IMG SRC="images\FpML_BusinessCenters.gif"></P>
</FONT><FONT FACE="Arial,Times Roman" SIZE="-1">
<P>
<BR>
<B><I>Contents:</I></B>
</P>
</FONT><FONT FACE="Courier New,Courier" SIZE="-1">
			<BR>
<B>businessCenter</B>
  (one or more occurrences; of type <i>string</i>, an enumerated domain value defined by <i><A href="schemeDefinitions.asp#businessCenterScheme">businessCenterScheme</A></i>)
   <UL>
<UL>
<BR>
</UL>
<LI>
<P>A code identifying a financial business center location.   A list of business centers may be ordered in the document alphabetically based on business center code. An FpML document containing an unordered business center list is still regarded as a conformant document.</P>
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
<A href="dataDictionary.asp#businessCenters">businessCenters</A>
</P>
</FONT><FONT FACE="Arial,Times Roman" SIZE="-1">
<P>
<BR>
<B><I>DTD Fragment:</I></B>
</P>
</FONT><FONT FACE="Courier New,Courier" SIZE="-1">
<P>
<BR>&lt;!ENTITY % FpML_BusinessCenters "businessCenter+"&gt;</P>
<BR>
</FONT>
<HR ALIGN="CENTER">
<H3>
<A NAME="FpML_BusinessCenterTime"></A><FONT FACE="Courier New,Courier">FpML_BusinessCenterTime</FONT>
</H3>
<FONT FACE="Arial,Times Roman" SIZE="-1">
<BR>
<B><I>Description:</I></B>
<BR>
<BR>
<P>An entity for defining a time with respect to a business center location. For example, 11:00 am London time.</P>
</FONT><FONT FACE="Arial,Times Roman" SIZE="-1">
<P>
<BR>
<B><I>Figure:</I></B>
</P>
<P>
<BR>
<IMG SRC="images\FpML_BusinessCenterTime.gif"></P>
</FONT><FONT FACE="Arial,Times Roman" SIZE="-1">
<P>
<BR>
<B><I>Contents:</I></B>
</P>
</FONT><FONT FACE="Courier New,Courier" SIZE="-1">
			<BR>
<B>hourMinuteTime</B>
  (exactly one occurrence; of type <i>time</i>)
  <UL>
<UL>
<BR>
</UL>
<LI>
<P>A time specified in hh:mm:ss format where the second component must be '00', e.g. 11am would be represented as 11:00:00.</P>
</LI>
</UL>
			<BR>
<B>businessCenter</B>
  (exactly one occurrence; of type <i>string</i>, an enumerated domain value defined by <i><A href="schemeDefinitions.asp#businessCenterScheme">businessCenterScheme</A></i>)
   <UL>
<UL>
<BR>
</UL>
<LI>
<P>A code identifying a financial business center location.   A list of business centers may be ordered in the document alphabetically based on business center code. An FpML document containing an unordered business center list is still regarded as a conformant document.</P>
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
<A href="fx-componentDefinitions.asp#FpML_ExpiryDateTime">FpML_ExpiryDateTime</A>
<BR>
<A href="dataDictionary.asp#cashSettlementValuationTime">cashSettlementValuationTime</A>
<BR>
<A href="dataDictionary.asp#earliestExerciseTime">earliestExerciseTime</A>
<BR>
<A href="dataDictionary.asp#expirationTime">expirationTime</A>
<BR>
<A href="dataDictionary.asp#fixingTime">fixingTime</A>
<BR>
<A href="dataDictionary.asp#latestExerciseTime">latestExerciseTime</A>
</P>
</FONT><FONT FACE="Arial,Times Roman" SIZE="-1">
<P>
<BR>
<B><I>DTD Fragment:</I></B>
</P>
</FONT><FONT FACE="Courier New,Courier" SIZE="-1">
<P>
<BR>&lt;!ENTITY % FpML_BusinessCenterTime "hourMinuteTime , businessCenter"&gt;</P>
<BR>
</FONT>
<HR ALIGN="CENTER">
<H3>
<A NAME="FpML_BusinessDateRange"></A><FONT FACE="Courier New,Courier">FpML_BusinessDateRange</FONT>
</H3>
<FONT FACE="Arial,Times Roman" SIZE="-1">
<BR>
<B><I>Description:</I></B>
<BR>
<BR>
<P>An entity for defining a range of contiguous business days by defining an unadjusted first date, an unadjusted last date and a business day convention and business centers for adjusting the first and last dates if they would otherwise fall on a non business day in the specified business centers.  The days between the first and last date must also be good business days in the specified business centers to be counted in the range. This entity inherits from the base entity, FpML_DateRange.</P>
</FONT><FONT FACE="Arial,Times Roman" SIZE="-1">
<P>
<BR>
<B><I>Figure:</I></B>
</P>
<P>
<BR>
<IMG SRC="images\FpML_BusinessDateRange.gif"></P>
</FONT><FONT FACE="Arial,Times Roman" SIZE="-1">
<P>
<BR>
<B><I>Contents:</I></B>
</P>
</FONT><FONT FACE="Courier New,Courier" SIZE="-1">
			<BR>
<B>inherited element(s)</B> (this entity inherits the element(s) defined by
  exactly one occurrence of the entity <A HREF="#FpML_DateRange">FpML_DateRange</A>)
  <UL>
<UL>
<BR>
</UL>
<LI>
<P>A entity for defining a contiguous series of calendar dats. The date range is defined as all the dates between and including the first and the last date. The first date must fall before the last date.</P>
</LI>
</UL>
			<BR>
<B>businessDayConvention</B>
  (exactly one occurrence; of type <i>string</i>, an enumerated domain value defined by <i><A href="schemeDefinitions.asp#businessDayConventionScheme">businessDayConventionScheme</A></i>)
   <UL>
<UL>
<BR>
</UL>
<LI>
<P>The convention for adjusting a date if it would otherwise fall on a day that is not a business day.</P>
</LI>
</UL>
			<BR>Zero or one occurrence of either<UL>
<BR>
<B>businessCentersReference</B>
  (exactly one occurrence; an <i>empty</i> element containing an <i>href</i> attribute)
  <UL>
<UL>
<BR>
</UL>
<LI>
<P>A pointer style reference to a set of financial business centers defined elsewhere in the document.  This set of business centers is used to determine whether a particular day is a business day or not.</P>
</LI>
</UL>
</UL>
<BR>Or<UL>
<BR>
<B>businessCenters</B>
  (zero or one occurrence; contains the sub-element(s) defined by exactly one occurrence of the entity <A HREF="shared-componentDefinitions.asp#FpML_BusinessCenters">FpML_BusinessCenters</A>)
  <UL>
<UL>
<BR>
</UL>
<LI>
<P>A container for a set of financial business centers. This set of business centers is used to determine whether a day is a business day or not.</P>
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
<A href="dataDictionary.asp#businessDateRange">businessDateRange</A>
</P>
</FONT><FONT FACE="Arial,Times Roman" SIZE="-1">
<P>
<BR>
<B><I>DTD Fragment:</I></B>
</P>
</FONT><FONT FACE="Courier New,Courier" SIZE="-1">
<P>
<BR>&lt;!ENTITY % FpML_BusinessDateRange "(%FpML_DateRange; , businessDayConvention , (businessCentersReference | businessCenters)?)"&gt;</P>
<BR>
</FONT>
<HR ALIGN="CENTER">
<H3>
<A NAME="FpML_BusinessDayAdjustments"></A><FONT FACE="Courier New,Courier">FpML_BusinessDayAdjustments</FONT>
</H3>
<FONT FACE="Arial,Times Roman" SIZE="-1">
<BR>
<B><I>Description:</I></B>
<BR>
<BR>
<P>An entity for defining the business day convention and financial business centers used for adjusting any relevant date if it would otherwise fall on a day that is not a business day in the specified business centers.</P>
</FONT><FONT FACE="Arial,Times Roman" SIZE="-1">
<P>
<BR>
<B><I>Figure:</I></B>
</P>
<P>
<BR>
<IMG SRC="images\FpML_BusinessDayAdjustments.gif"></P>
</FONT><FONT FACE="Arial,Times Roman" SIZE="-1">
<P>
<BR>
<B><I>Contents:</I></B>
</P>
</FONT><FONT FACE="Courier New,Courier" SIZE="-1">
			<BR>
<B>businessDayConvention</B>
  (exactly one occurrence; of type <i>string</i>, an enumerated domain value defined by <i><A href="schemeDefinitions.asp#businessDayConventionScheme">businessDayConventionScheme</A></i>)
   <UL>
<UL>
<BR>
</UL>
<LI>
<P>The convention for adjusting a date if it would otherwise fall on a day that is not a business day.
				If the business day convention value is NONE then neither the businessCentersReference or businessCenters element should be included
			</P>
</LI>
</UL>
			<BR>Zero or one occurrence of either<UL>
<BR>
<B>businessCentersReference</B>
  (exactly one occurrence; an <i>empty</i> element containing an <i>href</i> attribute)
  <UL>
<UL>
<BR>
</UL>
<LI>
<P>A pointer style reference to a set of financial business centers defined elsewhere in the document.  This set of business centers is used to determine whether a particular day is a business day or not.</P>
</LI>
</UL>
</UL>
<BR>Or<UL>
<BR>
<B>businessCenters</B>
  (zero or one occurrence; contains the sub-element(s) defined by exactly one occurrence of the entity <A HREF="shared-componentDefinitions.asp#FpML_BusinessCenters">FpML_BusinessCenters</A>)
  <UL>
<UL>
<BR>
</UL>
<LI>
<P>A container for a set of financial business centers. This set of business centers is used to determine whether a day is a business day or not.</P>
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
<A href="dataDictionary.asp#calculationPeriodDatesAdjustments">calculationPeriodDatesAdjustments</A>
<BR>
<A href="dataDictionary.asp#dateAdjustments">dateAdjustments</A>
<BR>
<A href="dataDictionary.asp#paymentDatesAdjustments">paymentDatesAdjustments</A>
<BR>
<A href="dataDictionary.asp#resetDatesAdjustments">resetDatesAdjustments</A>
</P>
</FONT><FONT FACE="Arial,Times Roman" SIZE="-1">
<P>
<BR>
<B><I>DTD Fragment:</I></B>
</P>
</FONT><FONT FACE="Courier New,Courier" SIZE="-1">
<P>
<BR>&lt;!ENTITY % FpML_BusinessDayAdjustments "businessDayConvention , (businessCentersReference | businessCenters)?"&gt;</P>
<BR>
</FONT>
<HR ALIGN="CENTER">
<H3>
<A NAME="FpML_CalculationAgent"></A><FONT FACE="Courier New,Courier">FpML_CalculationAgent</FONT>
</H3>
<FONT FACE="Arial,Times Roman" SIZE="-1">
<BR>
<B><I>Description:</I></B>
<BR>
<BR>
<P>An entity for defining the ISDA Calculation Agent responsible for performing duties associated with the optional early termination on a swap transaction.</P>
</FONT><FONT FACE="Arial,Times Roman" SIZE="-1">
<P>
<BR>
<B><I>Figure:</I></B>
</P>
<P>
<BR>
<IMG SRC="images\FpML_CalculationAgent.gif"></P>
</FONT><FONT FACE="Arial,Times Roman" SIZE="-1">
<P>
<BR>
<B><I>Contents:</I></B>
</P>
</FONT><FONT FACE="Courier New,Courier" SIZE="-1">
			<BR>Either<UL>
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
</UL>
<BR>Or<UL>
<BR>
<B>calculationAgentParty</B>
  (exactly one occurrence; of type <i>string</i>, an enumerated domain value defined by <i><A href="schemeDefinitions.asp#calculationAgentPartyScheme">calculationAgentPartyScheme</A></i>)
   <UL>
<UL>
<BR>
</UL>
<LI>
<P>The ISDA Calculation Agent where the actual party responsible for performing the duties associated with an optional early termination provision will be determined at exercise. For example, the Calculation Agent may be defined as being the Non-exercising Party.</P>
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
<A href="dataDictionary.asp#calculationAgent">calculationAgent</A>
</P>
</FONT><FONT FACE="Arial,Times Roman" SIZE="-1">
<P>
<BR>
<B><I>DTD Fragment:</I></B>
</P>
</FONT><FONT FACE="Courier New,Courier" SIZE="-1">
<P>
<BR>&lt;!ENTITY % FpML_CalculationAgent "calculationAgentPartyReference+ | calculationAgentParty"&gt;</P>
<BR>
</FONT>
<HR ALIGN="CENTER">
<H3>
<A NAME="FpML_CalculationPeriodFrequency"></A><FONT FACE="Courier New,Courier">FpML_CalculationPeriodFrequency</FONT>
</H3>
<FONT FACE="Arial,Times Roman" SIZE="-1">
<BR>
<B><I>Description:</I></B>
<BR>
<BR>
<P>An entity for defining the frequency at which calculation period end dates occur within the regular part of the calculation period schedule and their roll date convention. This entity inherits from a base entity, FpML_Interval.</P>
</FONT><FONT FACE="Arial,Times Roman" SIZE="-1">
<P>
<BR>
<B><I>Figure:</I></B>
</P>
<P>
<BR>
<IMG SRC="images\FpML_CalculationPeriodFrequency.gif"></P>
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
<B>rollConvention</B>
  (exactly one occurrence; of type <i>string</i>, an enumerated domain value defined by <i><A href="schemeDefinitions.asp#rollConventionScheme">rollConventionScheme</A></i>)
   <UL>
<UL>
<BR>
</UL>
<LI>
<P>Used in conjunction with a frequency and the regular period start date of a calculation period, determines each calculation period end date within the regular part of a calculation period schedule.</P>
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
<A href="dataDictionary.asp#calculationPeriodFrequency">calculationPeriodFrequency</A>
</P>
</FONT><FONT FACE="Arial,Times Roman" SIZE="-1">
<P>
<BR>
<B><I>DTD Fragment:</I></B>
</P>
</FONT><FONT FACE="Courier New,Courier" SIZE="-1">
<P>
<BR>&lt;!ENTITY % FpML_CalculationPeriodFrequency "(%FpML_Interval; , rollConvention)"&gt;</P>
<BR>
</FONT>
<HR ALIGN="CENTER">
<H3>
<A NAME="FpML_DateRange"></A><FONT FACE="Courier New,Courier">FpML_DateRange</FONT>
</H3>
<FONT FACE="Arial,Times Roman" SIZE="-1">
<BR>
<B><I>Description:</I></B>
<BR>
<BR>
<P>A entity for defining a contiguous series of calendar dats. The date range is defined as all the dates between and including the first and the last date. The first date must fall before the last date.</P>
</FONT><FONT FACE="Arial,Times Roman" SIZE="-1">
<P>
<BR>
<B><I>Figure:</I></B>
</P>
<P>
<BR>
<IMG SRC="images\FpML_DateRange.gif"></P>
</FONT><FONT FACE="Arial,Times Roman" SIZE="-1">
<P>
<BR>
<B><I>Contents:</I></B>
</P>
</FONT><FONT FACE="Courier New,Courier" SIZE="-1">
			<BR>
<B>unadjustedFirstDate</B>
  (exactly one occurrence; of type <i>date</i>)
  <UL>
<UL>
<BR>
</UL>
<LI>
<P>The first date of a date range.</P>
</LI>
</UL>
			<BR>
<B>unadjustedLastDate</B>
  (exactly one occurrence; of type <i>date</i>)
  <UL>
<UL>
<BR>
</UL>
<LI>
<P>The last date of a date range.</P>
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
<A href="shared-componentDefinitions.asp#FpML_BusinessDateRange">FpML_BusinessDateRange</A>
<BR>
<A href="dataDictionary.asp#scheduleBounds">scheduleBounds</A>
</P>
</FONT><FONT FACE="Arial,Times Roman" SIZE="-1">
<P>
<BR>
<B><I>DTD Fragment:</I></B>
</P>
</FONT><FONT FACE="Courier New,Courier" SIZE="-1">
<P>
<BR>&lt;!ENTITY % FpML_DateRange "unadjustedFirstDate , unadjustedLastDate"&gt;</P>
<BR>
</FONT>
<HR ALIGN="CENTER">
<H3>
<A NAME="FpML_EuropeanExercise"></A><FONT FACE="Courier New,Courier">FpML_EuropeanExercise</FONT>
</H3>
<FONT FACE="Arial,Times Roman" SIZE="-1">
<BR>
<B><I>Description:</I></B>
<BR>
<BR>
<P>An entity to define the exercise period for a European style option together with any rules governing the notional amount of the underlying which can be exercised on any given exercise date and any associated exercise fees.</P>
</FONT><FONT FACE="Arial,Times Roman" SIZE="-1">
<P>
<BR>
<B><I>Figure:</I></B>
</P>
<P>
<BR>
<IMG SRC="images\FpML_EuropeanExercise.gif"></P>
</FONT><FONT FACE="Arial,Times Roman" SIZE="-1">
<P>
<BR>
<B><I>Contents:</I></B>
</P>
</FONT><FONT FACE="Courier New,Courier" SIZE="-1">
			<BR>
<B>expirationDate</B>
  (exactly one occurrence; contains the sub-element(s) defined by exactly one occurrence of the entity <A HREF="shared-componentDefinitions.asp#FpML_AdjustableOrRelativeDate">FpML_AdjustableOrRelativeDate</A>)
  <UL>
<UL>
<BR>
</UL>
<LI>
<P>The last day within an exercise period for an American style option. For a European style option it is the only day within the exercise period.</P>
</LI>
</UL>
			<BR>
<B>relevantUnderlyingDate</B>
  (zero or one occurrence; contains the sub-element(s) defined by exactly one occurrence of the entity <A HREF="shared-componentDefinitions.asp#FpML_AdjustableOrRelativeDates">FpML_AdjustableOrRelativeDates</A>)
  <UL>
<UL>
<BR>
</UL>
<LI>
<P>The date on the underlying set by the exercise of an option. What this date is depends on the option (eg in a swaption it is the effective date, in a extendible / cancelable provision is is the termination date).</P>
</LI>
</UL>
			<BR>
<B>earliestExerciseTime</B>
  (exactly one occurrence; contains the sub-element(s) defined by exactly one occurrence of the entity <A HREF="shared-componentDefinitions.asp#FpML_BusinessCenterTime">FpML_BusinessCenterTime</A>)
  <UL>
<UL>
<BR>
</UL>
<LI>
<P>The earliest time at which notice of exercise can be given by the buyer to the seller (or seller's agent) i) on the expiration date, in the case of a European style option, (ii) on each bermuda option exercise date and the expiration date, in the case of a Bermudan style option and (iii) all days that are exercise business days from and including the commencement date to, and including, the expiration date, in the case of an American style option.</P>
</LI>
</UL>
			<BR>
<B>expirationTime</B>
  (exactly one occurrence; contains the sub-element(s) defined by exactly one occurrence of the entity <A HREF="shared-componentDefinitions.asp#FpML_BusinessCenterTime">FpML_BusinessCenterTime</A>)
  <UL>
<UL>
<BR>
</UL>
<LI>
<P>The latest time for expiration on expirationDate.</P>
</LI>
</UL>
			<BR>
<B>partialExercise</B>
  (zero or one occurrence; contains the sub-element(s) defined by exactly one occurrence of the entity <A HREF="shared-componentDefinitions.asp#FpML_PartialExercise">FpML_PartialExercise</A>)
  <UL>
<UL>
<BR>
</UL>
<LI>
<P>As defined in the 2000 ISDA Definitions, Section 12.3. Partial Exercise, the buyer of the option has the right to exercise all or less than all the notional amount of the underlying swap on the expiration date, but may not exercise less than the minimum notional amount, and if an integral multiple amount is specified, the notional amount exercised must be equal to, or be an integral multiple of, the integral multiple amount.  </P>
</LI>
</UL>
			<BR>
<B>exerciseFee</B>
  (zero or one occurrence; contains the sub-element(s) defined by exactly one occurrence of the entity <A HREF="shared-componentDefinitions.asp#FpML_ExerciseFee">FpML_ExerciseFee</A>)
  <UL>
<UL>
<BR>
</UL>
<LI>
<P>A fee to be paid on exercise. This could be represented as an amount or a rate and notional reference on which to apply the rate.</P>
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
<A href="dataDictionary.asp#europeanExercise">europeanExercise</A>
</P>
</FONT><FONT FACE="Arial,Times Roman" SIZE="-1">
<P>
<BR>
<B><I>DTD Fragment:</I></B>
</P>
</FONT><FONT FACE="Courier New,Courier" SIZE="-1">
<P>
<BR>&lt;!ENTITY % FpML_EuropeanExercise "expirationDate , relevantUnderlyingDate? , earliestExerciseTime , expirationTime , partialExercise? , exerciseFee?"&gt;</P>
<BR>
</FONT>
<HR ALIGN="CENTER">
<H3>
<A NAME="FpML_ExerciseFee"></A><FONT FACE="Courier New,Courier">FpML_ExerciseFee</FONT>
</H3>
<FONT FACE="Arial,Times Roman" SIZE="-1">
<BR>
<B><I>Description:</I></B>
<BR>
<BR>
<P>An entity to define a fee to be payable on exercise of an option. This fee may be defined as an amount or a percentage of the notional exercised.</P>
</FONT><FONT FACE="Arial,Times Roman" SIZE="-1">
<P>
<BR>
<B><I>Figure:</I></B>
</P>
<P>
<BR>
<IMG SRC="images\FpML_ExerciseFee.gif"></P>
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
<B>notionalReference</B>
  (exactly one occurrence; an <i>empty</i> element containing an <i>href</i> attribute)
  <UL>
<UL>
<BR>
</UL>
<LI>
<P>A pointer style reference to the associated notional schedule defined elsewhere in the document.</P>
</LI>
</UL>
			<BR>Either<UL>
<BR>
<B>feeAmount</B>
  (exactly one occurrence; of type <i>decimal</i>)
  <UL>
<UL>
<BR>
</UL>
<LI>
<P>The amount of fee to be paid on exercise. The currency of this fee is the currency of the referenced notional</P>
</LI>
</UL>
</UL>
<BR>Or<UL>
<BR>
<B>feeRate</B>
  (exactly one occurrence; of type <i>decimal</i>)
  <UL>
<UL>
<BR>
</UL>
<LI>
<P>A fee represented as a percentage of some referenced notional</P>
</LI>
</UL>
</UL>
			<BR>
<B>feePaymentDate</B>
  (exactly one occurrence; contains the sub-element(s) defined by exactly one occurrence of the entity <A HREF="shared-componentDefinitions.asp#FpML_RelativeDateOffset">FpML_RelativeDateOffset</A>)
  <UL>
<UL>
<BR>
</UL>
<LI>
<P>The date on which exercise fees will be paid.  It can be specified as a relative date.</P>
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
<A href="dataDictionary.asp#exerciseFee">exerciseFee</A>
</P>
</FONT><FONT FACE="Arial,Times Roman" SIZE="-1">
<P>
<BR>
<B><I>DTD Fragment:</I></B>
</P>
</FONT><FONT FACE="Courier New,Courier" SIZE="-1">
<P>
<BR>&lt;!ENTITY % FpML_ExerciseFee "payerPartyReference , receiverPartyReference , notionalReference , (feeAmount | feeRate) , feePaymentDate"&gt;</P>
<BR>
</FONT>
<HR ALIGN="CENTER">
<H3>
<A NAME="FpML_ExerciseFeeSchedule"></A><FONT FACE="Courier New,Courier">FpML_ExerciseFeeSchedule</FONT>
</H3>
<FONT FACE="Arial,Times Roman" SIZE="-1">
<BR>
<B><I>Description:</I></B>
<BR>
<BR>
<P>An entity to define a fee or schedule of fees to be payable on exercise of an option. This fee may be defined as an amount or a percentage of the notional exercised.</P>
</FONT><FONT FACE="Arial,Times Roman" SIZE="-1">
<P>
<BR>
<B><I>Figure:</I></B>
</P>
<P>
<BR>
<IMG SRC="images\FpML_ExerciseFeeSchedule.gif"></P>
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
<B>notionalReference</B>
  (exactly one occurrence; an <i>empty</i> element containing an <i>href</i> attribute)
  <UL>
<UL>
<BR>
</UL>
<LI>
<P>A pointer style reference to the associated notional schedule defined elsewhere in the document.</P>
</LI>
</UL>
			<BR>Either<UL>
<BR>
<B>feeAmountSchedule</B>
  (exactly one occurrence; contains the sub-element(s) defined by exactly one occurrence of the entity <A HREF="shared-componentDefinitions.asp#FpML_AmountSchedule">FpML_AmountSchedule</A>)
  <UL>
<UL>
<BR>
</UL>
<LI>
<P>A schedule of fee amounts to be paid on exercise. The currency of this fee is the currency of the referenced notional</P>
</LI>
</UL>
</UL>
<BR>Or<UL>
<BR>
<B>feeRateSchedule</B>
  (exactly one occurrence; contains the sub-element(s) defined by exactly one occurrence of the entity <A HREF="shared-componentDefinitions.asp#FpML_Schedule">FpML_Schedule</A>)
  <UL>
<UL>
<BR>
</UL>
<LI>
<P>A schedule of rates used to calculate an exercise fee based on the referenced notional.</P>
</LI>
</UL>
</UL>
			<BR>
<B>feePaymentDate</B>
  (exactly one occurrence; contains the sub-element(s) defined by exactly one occurrence of the entity <A HREF="shared-componentDefinitions.asp#FpML_RelativeDateOffset">FpML_RelativeDateOffset</A>)
  <UL>
<UL>
<BR>
</UL>
<LI>
<P>The date on which exercise fees will be paid.  It can be specified as a relative date.</P>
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
<A href="dataDictionary.asp#exerciseFeeSchedule">exerciseFeeSchedule</A>
</P>
</FONT><FONT FACE="Arial,Times Roman" SIZE="-1">
<P>
<BR>
<B><I>DTD Fragment:</I></B>
</P>
</FONT><FONT FACE="Courier New,Courier" SIZE="-1">
<P>
<BR>&lt;!ENTITY % FpML_ExerciseFeeSchedule "payerPartyReference , receiverPartyReference , notionalReference , (feeAmountSchedule | feeRateSchedule) , feePaymentDate"&gt;</P>
<BR>
</FONT>
<HR ALIGN="CENTER">
<H3>
<A NAME="FpML_ExerciseNotice"></A><FONT FACE="Courier New,Courier">FpML_ExerciseNotice</FONT>
</H3>
<FONT FACE="Arial,Times Roman" SIZE="-1">
<BR>
<B><I>Description:</I></B>
<BR>
<BR>
<P>An entity to define to whom and where notice of exercise should be given. The partyReference refers to one of the principal parties of the trade. If present the exerciseNoticePartyReference refers to a party, other than the principal party, to whom notice should be given.</P>
</FONT><FONT FACE="Arial,Times Roman" SIZE="-1">
<P>
<BR>
<B><I>Figure:</I></B>
</P>
<P>
<BR>
<IMG SRC="images\FpML_ExerciseNotice.gif"></P>
</FONT><FONT FACE="Arial,Times Roman" SIZE="-1">
<P>
<BR>
<B><I>Contents:</I></B>
</P>
</FONT><FONT FACE="Courier New,Courier" SIZE="-1">
			<BR>
<B>partyReference</B>
  (exactly one occurrence; an <i>empty</i> element containing an <i>href</i> attribute)
  <UL>
<UL>
<BR>
</UL>
<LI>
<P>A pointer style reference to a party identifier defined elsewhere in the document. The party referenced has allocated the trade identifier.</P>
</LI>
</UL>
			<BR>
<B>exerciseNoticePartyReference</B>
  (zero or one occurrence; an <i>empty</i> element containing an <i>href</i> attribute)
  <UL>
<UL>
<BR>
</UL>
<LI>
<P>A pointer style reference to a party identifier defined elsewhere in the document.  The party referenced is the party to which notice of exercise should be given by the buyer.</P>
</LI>
</UL>
			<BR>
<B>businessCenter</B>
  (exactly one occurrence; of type <i>string</i>, an enumerated domain value defined by <i><A href="schemeDefinitions.asp#businessCenterScheme">businessCenterScheme</A></i>)
   <UL>
<UL>
<BR>
</UL>
<LI>
<P>A code identifying a financial business center location.   A list of business centers may be ordered in the document alphabetically based on business center code. An FpML document containing an unordered business center list is still regarded as a conformant document.</P>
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
<A href="dataDictionary.asp#exerciseNotice">exerciseNotice</A>
</P>
</FONT><FONT FACE="Arial,Times Roman" SIZE="-1">
<P>
<BR>
<B><I>DTD Fragment:</I></B>
</P>
</FONT><FONT FACE="Courier New,Courier" SIZE="-1">
<P>
<BR>&lt;!ENTITY % FpML_ExerciseNotice "partyReference , exerciseNoticePartyReference? , businessCenter"&gt;</P>
<BR>
</FONT>
<HR ALIGN="CENTER">
<H3>
<A NAME="FpML_ExerciseProcedure"></A><FONT FACE="Courier New,Courier">FpML_ExerciseProcedure</FONT>
</H3>
<FONT FACE="Arial,Times Roman" SIZE="-1">
<BR>
<B><I>Description:</I></B>
<BR>
<BR>
<P>An entity to describe how notice of exercise should be given. This can either be manual or automatic.</P>
</FONT><FONT FACE="Arial,Times Roman" SIZE="-1">
<P>
<BR>
<B><I>Figure:</I></B>
</P>
<P>
<BR>
<IMG SRC="images\FpML_ExerciseProcedure.gif"></P>
</FONT><FONT FACE="Arial,Times Roman" SIZE="-1">
<P>
<BR>
<B><I>Contents:</I></B>
</P>
</FONT><FONT FACE="Courier New,Courier" SIZE="-1">
			<BR>Either<UL>
<BR>
<B>manualExercise</B>
  (exactly one occurrence; contains the sub-element(s) defined by exactly one occurrence of the entity <A HREF="shared-componentDefinitions.asp#FpML_ManualExercise">FpML_ManualExercise</A>)
  <UL>
<UL>
<BR>
</UL>
<LI>
<P>Specifies that the notice of exercise must be given by the buyer to the seller or seller's agent.</P>
</LI>
</UL>
</UL>
<BR>Or<UL>
<BR>
<B>automaticExercise</B>
  (exactly one occurrence; contains the sub-element(s) defined by exactly one occurrence of the entity <A HREF="shared-componentDefinitions.asp#FpML_AutomaticExercise">FpML_AutomaticExercise</A>)
  <UL>
<UL>
<BR>
</UL>
<LI>
<P>If automatic exercise is specified then the notional amount of the underlying swap, not previously exercised under the swaption, will be automatically exercised at the expiration time on the expiration date if at such time the buyer is in-the-money, provided that the difference between the settlement rate and the fixed rate under the relevant underlying swap is not less than the specified thresholdRate. The term In-the-money is assumed to have the meaning defined in the 2000 ISDA Definitions, Section 17.4. In-the-money.</P>
</LI>
</UL>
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
		</FONT><FONT FACE="Arial,Times Roman" SIZE="-1">
<P>
<BR>
<B><I>Used by:</I></B>
</P>
</FONT><FONT FACE="Courier New,Courier" SIZE="-1">
<P>
<BR>
<A href="dataDictionary.asp#exerciseProcedure">exerciseProcedure</A>
</P>
</FONT><FONT FACE="Arial,Times Roman" SIZE="-1">
<P>
<BR>
<B><I>DTD Fragment:</I></B>
</P>
</FONT><FONT FACE="Courier New,Courier" SIZE="-1">
<P>
<BR>&lt;!ENTITY % FpML_ExerciseProcedure "(manualExercise | automaticExercise) , followUpConfirmation"&gt;</P>
<BR>
</FONT>
<HR ALIGN="CENTER">
<H3>
<A NAME="FpML_Fee"></A><FONT FACE="Courier New,Courier">FpML_Fee</FONT>
</H3>
<FONT FACE="Arial,Times Roman" SIZE="-1">
<BR>
<B><I>Description:</I></B>
<BR>
<BR>
<P>An entity for defining additional payments associated with a trade which are not defined as part of the stream payments. It may be used to define additional payments between the principal parties involved in the trade or other third parties such as a broker. This entity inherits from a base entity, FpML_Payment.</P>
</FONT><FONT FACE="Arial,Times Roman" SIZE="-1">
<P>
<BR>
<B><I>Figure:</I></B>
</P>
<P>
<BR>
<IMG SRC="images\FpML_Fee.gif"></P>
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
<B>paymentType</B>
  (zero or one occurrence; of type <i>string</i>, an enumerated domain value defined by <i><A href="schemeDefinitions.asp#paymentTypeScheme">paymentTypeScheme</A></i>)
   <UL>
<UL>
<BR>
</UL>
<LI>
<P>A classification of the type of fee or additional payment, e.g. brokerage, upfront fee etc. FpML does not define domain values for this element.</P>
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
<A href="dataDictionary.asp#additionalPayment">additionalPayment</A>
<BR>
<A href="dataDictionary.asp#otherPartyPayment">otherPartyPayment</A>
</P>
</FONT><FONT FACE="Arial,Times Roman" SIZE="-1">
<P>
<BR>
<B><I>DTD Fragment:</I></B>
</P>
</FONT><FONT FACE="Courier New,Courier" SIZE="-1">
<P>
<BR>&lt;!ENTITY % FpML_Fee "%FpML_Payment; , paymentType?"&gt;</P>
<BR>
</FONT>
<HR ALIGN="CENTER">
<H3>
<A NAME="FpML_FxSpotRateSource"></A><FONT FACE="Courier New,Courier">FpML_FxSpotRateSource</FONT>
</H3>
<FONT FACE="Arial,Times Roman" SIZE="-1">
<BR>
<B><I>Description:</I></B>
<BR>
<BR>
<P>An entity to define the source and time for an fx rate.</P>
</FONT><FONT FACE="Arial,Times Roman" SIZE="-1">
<P>
<BR>
<B><I>Figure:</I></B>
</P>
<P>
<BR>
<IMG SRC="images\FpML_FxSpotRateSource.gif"></P>
</FONT><FONT FACE="Arial,Times Roman" SIZE="-1">
<P>
<BR>
<B><I>Contents:</I></B>
</P>
</FONT><FONT FACE="Courier New,Courier" SIZE="-1">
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
<A href="dataDictionary.asp#fxSpotRateSource">fxSpotRateSource</A>
</P>
</FONT><FONT FACE="Arial,Times Roman" SIZE="-1">
<P>
<BR>
<B><I>DTD Fragment:</I></B>
</P>
</FONT><FONT FACE="Courier New,Courier" SIZE="-1">
<P>
<BR>&lt;!ENTITY % FpML_FxSpotRateSource "informationSource , fixingTime"&gt;</P>
<BR>
</FONT>
<HR ALIGN="CENTER">
<H3>
<A NAME="FpML_InformationSource"></A><FONT FACE="Courier New,Courier">FpML_InformationSource</FONT>
</H3>
<FONT FACE="Arial,Times Roman" SIZE="-1">
<BR>
<B><I>Description:</I></B>
<BR>
<BR>
<P>An entity to define the source for a piece of information (eg a rate refix or a fx fixing).</P>
</FONT><FONT FACE="Arial,Times Roman" SIZE="-1">
<P>
<BR>
<B><I>Figure:</I></B>
</P>
<P>
<BR>
<IMG SRC="images\FpML_InformationSource.gif"></P>
</FONT><FONT FACE="Arial,Times Roman" SIZE="-1">
<P>
<BR>
<B><I>Contents:</I></B>
</P>
</FONT><FONT FACE="Courier New,Courier" SIZE="-1">
			<BR>
<B>rateSource</B>
  (exactly one occurrence; of type <i>string</i>, an enumerated domain value defined by <i><A href="schemeDefinitions.asp#informationProviderScheme">informationProviderScheme</A></i>)
   <UL>
<UL>
<BR>
</UL>
<LI>
<P>An information source for obtaining a market rate.  For example Bloomberg, Reuters, Telerate etc.</P>
</LI>
</UL>
			<BR>
<B>rateSourcePage</B>
  (zero or one occurrence; of type <i>string</i>, an enumerated domain value defined by <i><A href="schemeDefinitions.asp#rateSourcePageScheme">rateSourcePageScheme</A></i>)
   <UL>
<UL>
<BR>
</UL>
<LI>
<P>A specific page for the rate source for obtaining a market rate.</P>
</LI>
</UL>
			<BR>
<B>rateSourcePageHeading</B>
  (zero or one occurrence; of type <i>string</i>)
  <UL>
<UL>
<BR>
</UL>
<LI>
<P>The specific information source page for obtaining a market rate.  For example, 3750 (Telerate), LIBO (Reuters) etc.</P>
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
<A href="dataDictionary.asp#informationSource">informationSource</A>
<BR>
<A href="dataDictionary.asp#primaryRateSource">primaryRateSource</A>
<BR>
<A href="dataDictionary.asp#secondaryRateSource">secondaryRateSource</A>
</P>
</FONT><FONT FACE="Arial,Times Roman" SIZE="-1">
<P>
<BR>
<B><I>DTD Fragment:</I></B>
</P>
</FONT><FONT FACE="Courier New,Courier" SIZE="-1">
<P>
<BR>&lt;!ENTITY % FpML_InformationSource "rateSource , rateSourcePage? , rateSourcePageHeading?"&gt;</P>
<BR>
</FONT>
<HR ALIGN="CENTER">
<H3>
<A NAME="FpML_Interval"></A><FONT FACE="Courier New,Courier">FpML_Interval</FONT>
</H3>
<FONT FACE="Arial,Times Roman" SIZE="-1">
<BR>
<B><I>Description:</I></B>
<BR>
<BR>
<P>An entity for defining a time interval or offset, e.g. one day, three months. Used for specifying frequencies at which events occur, the tenor of a floating rate or an offset relative to another date.</P>
</FONT><FONT FACE="Arial,Times Roman" SIZE="-1">
<P>
<BR>
<B><I>Figure:</I></B>
</P>
<P>
<BR>
<IMG SRC="images\FpML_Interval.gif"></P>
</FONT><FONT FACE="Arial,Times Roman" SIZE="-1">
<P>
<BR>
<B><I>Contents:</I></B>
</P>
</FONT><FONT FACE="Courier New,Courier" SIZE="-1">
			<BR>
<B>periodMultiplier</B>
  (exactly one occurrence; of type <i>integer</i>)
  <UL>
<UL>
<BR>
</UL>
<LI>
<P>A time period multiplier, e.g. 1, 2 or 3 etc. A negative value can be used when specifying an offset relative to another date, e.g. -2 days. If the period value is T (Term) then periodMultiplier must contain the value 1.</P>
</LI>
</UL>
			<BR>
<B>period</B>
  (exactly one occurrence; of type <i>string</i>, an enumerated domain value defined by <i><A href="schemeDefinitions.asp#periodScheme">periodScheme</A></i>)
   <UL>
<UL>
<BR>
</UL>
<LI>
<P>A time period, e.g. a day, week, month, year or term of the stream. If the periodMultiplier value is 0 (zero) then period must contain the value D (day).</P>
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
<A href="shared-componentDefinitions.asp#FpML_CalculationPeriodFrequency">FpML_CalculationPeriodFrequency</A>
<BR>
<A href="shared-componentDefinitions.asp#FpML_Offset">FpML_Offset</A>
<BR>
<A href="ird-componentDefinitions.asp#FpML_ResetFrequency">FpML_ResetFrequency</A>
<BR>
<A href="dataDictionary.asp#indexTenor">indexTenor</A>
<BR>
<A href="dataDictionary.asp#paymentFrequency">paymentFrequency</A>
<BR>
<A href="dataDictionary.asp#quotedTenor">quotedTenor</A>
<BR>
<A href="dataDictionary.asp#stepFrequency">stepFrequency</A>
</P>
</FONT><FONT FACE="Arial,Times Roman" SIZE="-1">
<P>
<BR>
<B><I>DTD Fragment:</I></B>
</P>
</FONT><FONT FACE="Courier New,Courier" SIZE="-1">
<P>
<BR>&lt;!ENTITY % FpML_Interval "periodMultiplier , period"&gt;</P>
<BR>
</FONT>
<HR ALIGN="CENTER">
<H3>
<A NAME="FpML_ManualExercise"></A><FONT FACE="Courier New,Courier">FpML_ManualExercise</FONT>
</H3>
<FONT FACE="Arial,Times Roman" SIZE="-1">
<BR>
<B><I>Description:</I></B>
<BR>
<BR>
<P>An entity to define manual exercise. ie that option buyer counterparty must give notice to the option seller of exercise.</P>
</FONT><FONT FACE="Arial,Times Roman" SIZE="-1">
<P>
<BR>
<B><I>Figure:</I></B>
</P>
<P>
<BR>
<IMG SRC="images\FpML_ManualExercise.gif"></P>
</FONT><FONT FACE="Arial,Times Roman" SIZE="-1">
<P>
<BR>
<B><I>Contents:</I></B>
</P>
</FONT><FONT FACE="Courier New,Courier" SIZE="-1">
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
<B>fallbackExercise</B>
  (zero or one occurrence; of type <i>boolean</i>)
  <UL>
<UL>
<BR>
</UL>
<LI>
<P>If fallback exercise is specified then the notional amount of the underlying swap, not previously exercised under the swaption, will be automatically exercised at the expiration time on the expiration date if at such time the buyer is in-the-money, provided that the difference between the settlement rate and the fixed rate under the relevant underlying swap is not less than one tenth of a percentage point (0.10% or 0.001). The term In-the-money is assumed to have the meaning defined in the 2000 ISDA Definitions, Section 17.4. In-the-money.</P>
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
<A href="dataDictionary.asp#manualExercise">manualExercise</A>
</P>
</FONT><FONT FACE="Arial,Times Roman" SIZE="-1">
<P>
<BR>
<B><I>DTD Fragment:</I></B>
</P>
</FONT><FONT FACE="Courier New,Courier" SIZE="-1">
<P>
<BR>&lt;!ENTITY % FpML_ManualExercise "exerciseNotice? , fallbackExercise?"&gt;</P>
<BR>
</FONT>
<HR ALIGN="CENTER">
<H3>
<A NAME="FpML_Money"></A><FONT FACE="Courier New,Courier">FpML_Money</FONT>
</H3>
<FONT FACE="Arial,Times Roman" SIZE="-1">
<BR>
<B><I>Description:</I></B>
<BR>
<BR>
<P>An entity for defining a currency amount.</P>
</FONT><FONT FACE="Arial,Times Roman" SIZE="-1">
<P>
<BR>
<B><I>Figure:</I></B>
</P>
<P>
<BR>
<IMG SRC="images\FpML_Money.gif"></P>
</FONT><FONT FACE="Arial,Times Roman" SIZE="-1">
<P>
<BR>
<B><I>Contents:</I></B>
</P>
</FONT><FONT FACE="Courier New,Courier" SIZE="-1">
			<BR>
<B>currency</B>
  (exactly one occurrence; of type <i>string</i>, an enumerated domain value defined by <i><A href="schemeDefinitions.asp#currencyScheme">currencyScheme</A></i>)
   <UL>
<UL>
<BR>
</UL>
<LI>
<P>The currency in which an amount is denominated.</P>
</LI>
</UL>
			<BR>
<B>amount</B>
  (exactly one occurrence; of type <i>decimal</i>)
  <UL>
<UL>
<BR>
</UL>
<LI>
<P>The monetary quantity in currency units.</P>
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
<A href="fx-componentDefinitions.asp#FpML_FXOptionPayout">FpML_FXOptionPayout</A>
<BR>
<A href="dataDictionary.asp#callCurrencyAmount">callCurrencyAmount</A>
<BR>
<A href="dataDictionary.asp#notional">notional</A>
<BR>
<A href="dataDictionary.asp#paymentAmount">paymentAmount</A>
<BR>
<A href="dataDictionary.asp#premiumAmount">premiumAmount</A>
<BR>
<A href="dataDictionary.asp#putCurrencyAmount">putCurrencyAmount</A>
<BR>
<A href="dataDictionary.asp#splitSettlementAmount">splitSettlementAmount</A>
<BR>
<A href="dataDictionary.asp#stubAmount">stubAmount</A>
</P>
</FONT><FONT FACE="Arial,Times Roman" SIZE="-1">
<P>
<BR>
<B><I>DTD Fragment:</I></B>
</P>
</FONT><FONT FACE="Courier New,Courier" SIZE="-1">
<P>
<BR>&lt;!ENTITY % FpML_Money "currency , amount"&gt;</P>
<BR>
</FONT>
<HR ALIGN="CENTER">
<H3>
<A NAME="FpML_MultipleExercise"></A><FONT FACE="Courier New,Courier">FpML_MultipleExercise</FONT>
</H3>
<FONT FACE="Arial,Times Roman" SIZE="-1">
<BR>
<B><I>Description:</I></B>
<BR>
<BR>
<P>An entity to define multiple exercise. As defined in the 2000 ISDA Definitions, Section 12.4. Multiple Exercise, the buyer of the option has the right to exercise all or less than all the unexercised notional amount of the underlying swap on one or more days in the exercise period, but on any such day may not exercise less than the minimum notional amount or more than the maximum notional amount, and if an integral multiple amount is specified, the notional amount exercised must be equal to, or be an integral multiple of, the integral multiple amount.</P>
</FONT><FONT FACE="Arial,Times Roman" SIZE="-1">
<P>
<BR>
<B><I>Figure:</I></B>
</P>
<P>
<BR>
<IMG SRC="images\FpML_MultipleExercise.gif"></P>
</FONT><FONT FACE="Arial,Times Roman" SIZE="-1">
<P>
<BR>
<B><I>Contents:</I></B>
</P>
</FONT><FONT FACE="Courier New,Courier" SIZE="-1">
			<BR>
<B>inherited element(s)</B> (this entity inherits the element(s) defined by
  exactly one occurrence of the entity <A HREF="#FpML_PartialExercise">FpML_PartialExercise</A>)
  <UL>
<UL>
<BR>
</UL>
<LI>
<P>An entity to define partial exercise. As defined in the 2000 ISDA Definitions, Section 12.3 Partial Exercise, the buyer of the option may exercise all or less than all the notional amount of the underlying swap but may not be less than the minimum notional amount (if specified) and must be an integral multiple of the integral multiple amount if specified.</P>
</LI>
</UL>
			<BR>
<B>maximumNotionalAmount</B>
  (zero or one occurrence; of type <i>decimal</i>)
  <UL>
<UL>
<BR>
</UL>
<LI>
<P>The maximum notional amount that can be exercised on a given exercise date.</P>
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
<A href="dataDictionary.asp#multipleExercise">multipleExercise</A>
</P>
</FONT><FONT FACE="Arial,Times Roman" SIZE="-1">
<P>
<BR>
<B><I>DTD Fragment:</I></B>
</P>
</FONT><FONT FACE="Courier New,Courier" SIZE="-1">
<P>
<BR>&lt;!ENTITY % FpML_MultipleExercise "%FpML_PartialExercise; , maximumNotionalAmount?"&gt;</P>
<BR>
</FONT>
<HR ALIGN="CENTER">
<H3>
<A NAME="FpML_Offset"></A><FONT FACE="Courier New,Courier">FpML_Offset</FONT>
</H3>
<FONT FACE="Arial,Times Roman" SIZE="-1">
<BR>
<B><I>Description:</I></B>
<BR>
<BR>
<P>An entity for defining an offset used in calculating a new date relative to a reference date. Currently, the only offsets defined are expected to be expressed as either calendar or business day offsets. This entity inherits from a base entity, FpML_Interval.</P>
</FONT><FONT FACE="Arial,Times Roman" SIZE="-1">
<P>
<BR>
<B><I>Figure:</I></B>
</P>
<P>
<BR>
<IMG SRC="images\FpML_Offset.gif"></P>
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
<B>dayType</B>
  (zero or one occurrence; of type <i>string</i>, an enumerated domain value defined by <i><A href="schemeDefinitions.asp#dayTypeScheme">dayTypeScheme</A></i>)
   <UL>
<UL>
<BR>
</UL>
<LI>
<P>In the case of an offset specified as a number of days, this element defines whether consideration is given as to whether a day is a good business day or not. If a day type of business days is specified then non-business days are ignored when calculating the offset. The financial business centers to use for determination of business days are implied by the context in which this element is used. This element must only be included when the offset is specified as a number of days. If the offset is zero days then the dayType element should not be included.</P>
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
<A href="shared-componentDefinitions.asp#FpML_RelativeDateOffset">FpML_RelativeDateOffset</A>
<BR>
<A href="dataDictionary.asp#paymentDaysOffset">paymentDaysOffset</A>
<BR>
<A href="dataDictionary.asp#rateCutOffDaysOffset">rateCutOffDaysOffset</A>
</P>
</FONT><FONT FACE="Arial,Times Roman" SIZE="-1">
<P>
<BR>
<B><I>DTD Fragment:</I></B>
</P>
</FONT><FONT FACE="Courier New,Courier" SIZE="-1">
<P>
<BR>&lt;!ENTITY % FpML_Offset "(%FpML_Interval; , dayType?)"&gt;</P>
<BR>
</FONT>
<HR ALIGN="CENTER">
<H3>
<A NAME="FpML_PartialExercise"></A><FONT FACE="Courier New,Courier">FpML_PartialExercise</FONT>
</H3>
<FONT FACE="Arial,Times Roman" SIZE="-1">
<BR>
<B><I>Description:</I></B>
<BR>
<BR>
<P>An entity to define partial exercise. As defined in the 2000 ISDA Definitions, Section 12.3 Partial Exercise, the buyer of the option may exercise all or less than all the notional amount of the underlying swap but may not be less than the minimum notional amount (if specified) and must be an integral multiple of the integral multiple amount if specified.</P>
</FONT><FONT FACE="Arial,Times Roman" SIZE="-1">
<P>
<BR>
<B><I>Figure:</I></B>
</P>
<P>
<BR>
<IMG SRC="images\FpML_PartialExercise.gif"></P>
</FONT><FONT FACE="Arial,Times Roman" SIZE="-1">
<P>
<BR>
<B><I>Contents:</I></B>
</P>
</FONT><FONT FACE="Courier New,Courier" SIZE="-1">
			<BR>
<B>notionalReference</B>
  (one or more occurrences; an <i>empty</i> element containing an <i>href</i> attribute)
  <UL>
<UL>
<BR>
</UL>
<LI>
<P>A pointer style reference to the associated notional schedule defined elsewhere in the document.</P>
</LI>
</UL>
			<BR>
<B>integralMultipleAmount</B>
  (zero or one occurrence; of type <i>decimal</i>)
  <UL>
<UL>
<BR>
</UL>
<LI>
<P>A notional amount which restricts the amount of notional that can be exercised when partial exercise or multiple exercise is applicable.  The integral multiple amount defines a lower limit of notional that can be exercised and also defines a unit multiple of notional that can be exercised, i.e. only integer multiples of this amount can be exercised.</P>
</LI>
</UL>
			<BR>
<B>minimumNotionalAmount</B>
  (exactly one occurrence; of type <i>decimal</i>)
  <UL>
<UL>
<BR>
</UL>
<LI>
<P>The minimum notional amount that can be exercised on a given exercise date. See multipleExercise.</P>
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
<A href="shared-componentDefinitions.asp#FpML_MultipleExercise">FpML_MultipleExercise</A>
<BR>
<A href="dataDictionary.asp#partialExercise">partialExercise</A>
</P>
</FONT><FONT FACE="Arial,Times Roman" SIZE="-1">
<P>
<BR>
<B><I>DTD Fragment:</I></B>
</P>
</FONT><FONT FACE="Courier New,Courier" SIZE="-1">
<P>
<BR>&lt;!ENTITY % FpML_PartialExercise "notionalReference+ , integralMultipleAmount? , minimumNotionalAmount"&gt;</P>
<BR>
</FONT>
<HR ALIGN="CENTER">
<H3>
<A NAME="FpML_Payment"></A><FONT FACE="Courier New,Courier">FpML_Payment</FONT>
</H3>
<FONT FACE="Arial,Times Roman" SIZE="-1">
<BR>
<B><I>Description:</I></B>
<BR>
<BR>
<P>An entity for defining a payment between two parties.</P>
</FONT><FONT FACE="Arial,Times Roman" SIZE="-1">
<P>
<BR>
<B><I>Figure:</I></B>
</P>
<P>
<BR>
<IMG SRC="images\FpML_Payment.gif"></P>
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
<B>paymentAmount</B>
  (exactly one occurrence; contains the sub-element(s) defined by exactly one occurrence of the entity <A HREF="shared-componentDefinitions.asp#FpML_Money">FpML_Money</A>)
  <UL>
<UL>
<BR>
</UL>
<LI>
<P>The currency amount of the payment.</P>
</LI>
</UL>
			<BR>
<B>paymentDate</B>
  (zero or one occurrence; contains the sub-element(s) defined by exactly one occurrence of the entity <A HREF="shared-componentDefinitions.asp#FpML_AdjustableDate">FpML_AdjustableDate</A>)
  <UL>
<UL>
<BR>
</UL>
<LI>
<P>The payment date. This date is subject to adjustment in accordance with any applicable business day convention.</P>
</LI>
</UL>
			<BR>
<B>adjustedPaymentDate</B>
  (zero or one occurrence; of type <i>date</i>)
  <UL>
<UL>
<BR>
</UL>
<LI>
<P>The adjusted payment date. This date should already be adjusted for any applicable business day convention.</P>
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
<A href="fx-componentDefinitions.asp#FpML_CurrencyFlow">FpML_CurrencyFlow</A>
<BR>
<A href="shared-componentDefinitions.asp#FpML_Fee">FpML_Fee</A>
<BR>
<A href="dataDictionary.asp#payment">payment</A>
<BR>
<A href="dataDictionary.asp#premium">premium</A>
</P>
</FONT><FONT FACE="Arial,Times Roman" SIZE="-1">
<P>
<BR>
<B><I>DTD Fragment:</I></B>
</P>
</FONT><FONT FACE="Courier New,Courier" SIZE="-1">
<P>
<BR>&lt;!ENTITY % FpML_Payment "payerPartyReference , receiverPartyReference , paymentAmount , paymentDate? , adjustedPaymentDate?"&gt;</P>
<BR>
</FONT>
<HR ALIGN="CENTER">
<H3>
<A NAME="FpML_Product"></A><FONT FACE="Courier New,Courier">FpML_Product</FONT>
</H3>
<FONT FACE="Arial,Times Roman" SIZE="-1">
<BR>
<B><I>Description:</I></B>
<BR>
<BR>
<P>The base entity which all FpML products extend.</P>
</FONT><FONT FACE="Arial,Times Roman" SIZE="-1">
<P>
<BR>
<B><I>Figure:</I></B>
</P>
<P>
<BR>
<IMG SRC="images\FpML_Product.gif"></P>
</FONT><FONT FACE="Arial,Times Roman" SIZE="-1">
<P>
<BR>
<B><I>Contents:</I></B>
</P>
</FONT><FONT FACE="Courier New,Courier" SIZE="-1">
			<BR>
<B>productType</B>
  (zero or one occurrence; of type <i>string</i>, an enumerated domain value defined by <i><A href="schemeDefinitions.asp#productTypeScheme">productTypeScheme</A></i>)
   <UL>
<UL>
<BR>
</UL>
<LI>
<P>A classification of the type of product. Fpml does not define a domain of values for this element.</P>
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
<A href="ird-componentDefinitions.asp#FpML_BulletPayment">FpML_BulletPayment</A>
<BR>
<A href="ird-componentDefinitions.asp#FpML_CapFloor">FpML_CapFloor</A>
<BR>
<A href="ird-componentDefinitions.asp#FpML_Fra">FpML_Fra</A>
<BR>
<A href="fx-componentDefinitions.asp#FpML_FXAverageRateOption">FpML_FXAverageRateOption</A>
<BR>
<A href="fx-componentDefinitions.asp#FpML_FXDigitalOption">FpML_FXDigitalOption</A>
<BR>
<A href="fx-componentDefinitions.asp#FpML_FXLeg">FpML_FXLeg</A>
<BR>
<A href="fx-componentDefinitions.asp#FpML_FXOptionLeg">FpML_FXOptionLeg</A>
<BR>
<A href="fx-componentDefinitions.asp#FpML_FXSwap">FpML_FXSwap</A>
<BR>
<A href="main-componentDefinitions.asp#FpML_Strategy">FpML_Strategy</A>
<BR>
<A href="ird-componentDefinitions.asp#FpML_Swap">FpML_Swap</A>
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
<BR>&lt;!ENTITY % FpML_Product "productType?"&gt;</P>
<BR>
</FONT>
<HR ALIGN="CENTER">
<H3>
<A NAME="FpML_RateObservation"></A><FONT FACE="Courier New,Courier">FpML_RateObservation</FONT>
</H3>
<FONT FACE="Arial,Times Roman" SIZE="-1">
<BR>
<B><I>Description:</I></B>
<BR>
<BR>
<P>An entity for defining parameters associated with an individual rate observation or fixing. This entity forms part of the cashflows representation of a stream.</P>
</FONT><FONT FACE="Arial,Times Roman" SIZE="-1">
<P>
<BR>
<B><I>Figure:</I></B>
</P>
<P>
<BR>
<IMG SRC="images\FpML_RateObservation.gif"></P>
</FONT><FONT FACE="Arial,Times Roman" SIZE="-1">
<P>
<BR>
<B><I>Contents:</I></B>
</P>
</FONT><FONT FACE="Courier New,Courier" SIZE="-1">
			<BR>
<B>adjustedFixingDate</B>
  (exactly one occurrence; of type <i>date</i>)
  <UL>
<UL>
<BR>
</UL>
<LI>
<P>The adjusted fixing date, i.e. the actual date the rate is observed. This date should already be adjusted for any applicable business day convention.</P>
</LI>
</UL>
			<BR>
<B>observedRate</B>
  (zero or one occurrence; of type <i>decimal</i>)
  <UL>
<UL>
<BR>
</UL>
<LI>
<P>The actual observed rate before any required rate treatment is applied, e.g. before converting a rate quoted on a discount basis to an equivalent yield. An observed rate of 5% would be represented as 0.05.</P>
</LI>
</UL>
			<BR>
<B>treatedRate</B>
  (zero or one occurrence; of type <i>decimal</i>)
  <UL>
<UL>
<BR>
</UL>
<LI>
<P>The observed rate after any required rate treatment is applied. A treated rate of 5% would be represented as 0.05.</P>
</LI>
</UL>
			<BR>
<B>observationWeight</B>
  (exactly one occurrence; of type <i>positiveInteger</i>)
  <UL>
<UL>
<BR>
</UL>
<LI>
<P>The number of days weighting to be associated with the rate observation, i.e. the number of days such rate is in effect. This is applicable in the case of a weighted average method of calculation where more than one reset date is established for a single calculation period.</P>
</LI>
</UL>
			<BR>
<B>rateReference</B>
  (zero or one occurrence; an <i>empty</i> element containing an <i>href</i> attribute)
  <UL>
<UL>
<BR>
</UL>
<LI>
<P>A pointer style reference to a floating rate component defined as part of a stub calculation period amount component. It is only required when it is necessary to distinguish two rate observations for the same fixing date which could occur when linear interpolation of two different rates occurs for a stub calculation period.</P>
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
<A href="dataDictionary.asp#rateObservation">rateObservation</A>
</P>
</FONT><FONT FACE="Arial,Times Roman" SIZE="-1">
<P>
<BR>
<B><I>DTD Fragment:</I></B>
</P>
</FONT><FONT FACE="Courier New,Courier" SIZE="-1">
<P>
<BR>&lt;!ENTITY % FpML_RateObservation "adjustedFixingDate , observedRate? , treatedRate? , observationWeight , rateReference?"&gt;</P>
<BR>
</FONT>
<HR ALIGN="CENTER">
<H3>
<A NAME="FpML_ReferenceBank"></A><FONT FACE="Courier New,Courier">FpML_ReferenceBank</FONT>
</H3>
<FONT FACE="Arial,Times Roman" SIZE="-1">
<BR>
<B><I>Description:</I></B>
<BR>
<BR>
<P>An entity to describe institution (party) identified by means of a coding scheme and an optional name.</P>
</FONT><FONT FACE="Arial,Times Roman" SIZE="-1">
<P>
<BR>
<B><I>Figure:</I></B>
</P>
<P>
<BR>
<IMG SRC="images\FpML_ReferenceBank.gif"></P>
</FONT><FONT FACE="Arial,Times Roman" SIZE="-1">
<P>
<BR>
<B><I>Contents:</I></B>
</P>
</FONT><FONT FACE="Courier New,Courier" SIZE="-1">
			<BR>
<B>referenceBankId</B>
  (exactly one occurrence; of type <i>string</i>, an enumerated domain value defined by <i><A href="schemeDefinitions.asp#referenceBankIdScheme">referenceBankIdScheme</A></i>)
   <UL>
<UL>
<BR>
</UL>
<LI>
<P>An institution (party) identifier, e.g. a bank identifier code (BIC).</P>
</LI>
</UL>
			<BR>
<B>referenceBankName</B>
  (zero or one occurrence; of type <i>string</i>)
  <UL>
<UL>
<BR>
</UL>
<LI>
<P>The name of the institution (party).  A free format string.  FpML does not define usage rules for the element.</P>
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
<A href="dataDictionary.asp#referenceBank">referenceBank</A>
</P>
</FONT><FONT FACE="Arial,Times Roman" SIZE="-1">
<P>
<BR>
<B><I>DTD Fragment:</I></B>
</P>
</FONT><FONT FACE="Courier New,Courier" SIZE="-1">
<P>
<BR>&lt;!ENTITY % FpML_ReferenceBank "referenceBankId , referenceBankName?"&gt;</P>
<BR>
</FONT>
<HR ALIGN="CENTER">
<H3>
<A NAME="FpML_RelativeDateOffset"></A><FONT FACE="Courier New,Courier">FpML_RelativeDateOffset</FONT>
</H3>
<FONT FACE="Arial,Times Roman" SIZE="-1">
<BR>
<B><I>Description:</I></B>
<BR>
<BR>
<P>An entity for defining a date (referred to as the derived date) as a relative offset from another date (referred to as the anchor date). If the anchor date is itself an adjustable date then the offset is assumed to be calculated from the adjusted anchor date. A number of different scenarios can be supported, namely; 1) the derived date may simply be a number of calendar periods (days, weeks, months or years) preceding or following the anchor date; 2) the unadjusted derived date may be a number of calendar periods (days, weeks, months, years) preceding or following the anchor date with the resulting unadjusted derived date subject to adjustment in accordance with a specified business day convention, i.e. the derived date must fall on a good business day; 3) the derived date may be a number of business days preceding or following the anchor date. Note that the businessDayConvention element specifies any required adjustment to the unadjusted derived date. A negative or positive value in the periodMultiplier element indicates whether the unadjusted derived date precedes or follows the anchor date. The businessDayConvention element should contain a value of NONE if the dayType element contains a value of Business (since specifying a negative or positive business days offset would already guarantee that the derived date would fall on a good business day in the specified business centers).</P>
</FONT><FONT FACE="Arial,Times Roman" SIZE="-1">
<P>
<BR>
<B><I>Figure:</I></B>
</P>
<P>
<BR>
<IMG SRC="images\FpML_RelativeDateOffset.gif"></P>
</FONT><FONT FACE="Arial,Times Roman" SIZE="-1">
<P>
<BR>
<B><I>Contents:</I></B>
</P>
</FONT><FONT FACE="Courier New,Courier" SIZE="-1">
			<BR>
<B>inherited element(s)</B> (this entity inherits the element(s) defined by
  exactly one occurrence of the entity <A HREF="#FpML_Offset">FpML_Offset</A>)
  <UL>
<UL>
<BR>
</UL>
<LI>
<P>An entity for defining an offset used in calculating a new date relative to a reference date. Currently, the only offsets defined are expected to be expressed as either calendar or business day offsets. This entity inherits from a base entity, FpML_Interval.</P>
</LI>
</UL>
			<BR>
<B>businessDayConvention</B>
  (exactly one occurrence; of type <i>string</i>, an enumerated domain value defined by <i><A href="schemeDefinitions.asp#businessDayConventionScheme">businessDayConventionScheme</A></i>)
   <UL>
<UL>
<BR>
</UL>
<LI>
<P>The convention for adjusting a date if it would otherwise fall on a day that is not a business day.
				If the business day convention value is NONE then the businessCentersReference or businessCenters element should still be included if the dayType element contains a value of Business since the business centers defined are those used for determining good business days.
			</P>
</LI>
</UL>
			<BR>Zero or one occurrence of either<UL>
<BR>
<B>businessCentersReference</B>
  (exactly one occurrence; an <i>empty</i> element containing an <i>href</i> attribute)
  <UL>
<UL>
<BR>
</UL>
<LI>
<P>A pointer style reference to a set of financial business centers defined elsewhere in the document.  This set of business centers is used to determine whether a particular day is a business day or not.</P>
</LI>
</UL>
</UL>
<BR>Or<UL>
<BR>
<B>businessCenters</B>
  (zero or one occurrence; contains the sub-element(s) defined by exactly one occurrence of the entity <A HREF="shared-componentDefinitions.asp#FpML_BusinessCenters">FpML_BusinessCenters</A>)
  <UL>
<UL>
<BR>
</UL>
<LI>
<P>A container for a set of financial business centers. This set of business centers is used to determine whether a day is a business day or not.</P>
</LI>
</UL>
</UL>
			<BR>
<B>dateRelativeTo</B>
  (exactly one occurrence; of type <i>string</i>, an enumerated domain value defined by <i><A href="schemeDefinitions.asp#dateRelativeToScheme">dateRelativeToScheme</A></i>)
   <UL>
<UL>
<BR>
</UL>
<LI>
<P>Specifies the anchor date. This element also carries an href attribute.  The href attribute value will be a pointer style reference to the element or component elsewhere in the document where the anchor date is defined.</P>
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
<A href="shared-componentDefinitions.asp#FpML_RelativeDates">FpML_RelativeDates</A>
<BR>
<A href="dataDictionary.asp#cashSettlementValuationDate">cashSettlementValuationDate</A>
<BR>
<A href="dataDictionary.asp#feePaymentDate">feePaymentDate</A>
<BR>
<A href="dataDictionary.asp#fixingDateOffset">fixingDateOffset</A>
<BR>
<A href="dataDictionary.asp#fixingDates">fixingDates</A>
<BR>
<A href="dataDictionary.asp#relativeDate">relativeDate</A>
<BR>
<A href="dataDictionary.asp#varyingNotionalFixingDates">varyingNotionalFixingDates</A>
<BR>
<A href="dataDictionary.asp#varyingNotionalInterimExchangePaymentDates">varyingNotionalInterimExchangePaymentDates</A>
</P>
</FONT><FONT FACE="Arial,Times Roman" SIZE="-1">
<P>
<BR>
<B><I>DTD Fragment:</I></B>
</P>
</FONT><FONT FACE="Courier New,Courier" SIZE="-1">
<P>
<BR>&lt;!ENTITY % FpML_RelativeDateOffset "(%FpML_Offset; , businessDayConvention , (businessCentersReference | businessCenters)? , dateRelativeTo)"&gt;</P>
<BR>
</FONT>
<HR ALIGN="CENTER">
<H3>
<A NAME="FpML_RelativeDates"></A><FONT FACE="Courier New,Courier">FpML_RelativeDates</FONT>
</H3>
<FONT FACE="Arial,Times Roman" SIZE="-1">
<BR>
<B><I>Description:</I></B>
<BR>
<BR>
<P>An entity to define a set of dates defined as relative to another set of dates.</P>
</FONT><FONT FACE="Arial,Times Roman" SIZE="-1">
<P>
<BR>
<B><I>Figure:</I></B>
</P>
<P>
<BR>
<IMG SRC="images\FpML_RelativeDates.gif"></P>
</FONT><FONT FACE="Arial,Times Roman" SIZE="-1">
<P>
<BR>
<B><I>Contents:</I></B>
</P>
</FONT><FONT FACE="Courier New,Courier" SIZE="-1">
			<BR>
<B>inherited element(s)</B> (this entity inherits the element(s) defined by
  exactly one occurrence of the entity <A HREF="#FpML_RelativeDateOffset">FpML_RelativeDateOffset</A>)
  <UL>
<UL>
<BR>
</UL>
<LI>
<P>An entity for defining a date (referred to as the derived date) as a relative offset from another date (referred to as the anchor date). If the anchor date is itself an adjustable date then the offset is assumed to be calculated from the adjusted anchor date. A number of different scenarios can be supported, namely; 1) the derived date may simply be a number of calendar periods (days, weeks, months or years) preceding or following the anchor date; 2) the unadjusted derived date may be a number of calendar periods (days, weeks, months, years) preceding or following the anchor date with the resulting unadjusted derived date subject to adjustment in accordance with a specified business day convention, i.e. the derived date must fall on a good business day; 3) the derived date may be a number of business days preceding or following the anchor date. Note that the businessDayConvention element specifies any required adjustment to the unadjusted derived date. A negative or positive value in the periodMultiplier element indicates whether the unadjusted derived date precedes or follows the anchor date. The businessDayConvention element should contain a value of NONE if the dayType element contains a value of Business (since specifying a negative or positive business days offset would already guarantee that the derived date would fall on a good business day in the specified business centers).</P>
</LI>
</UL>
			<BR>
<B>periodSkip</B>
  (zero or one occurrence; of type <i>positiveInteger</i>)
  <UL>
<UL>
<BR>
</UL>
<LI>
<P>The number of periods in the referenced date schedule that are between each date in the relative date schedule. Thus a skip of 2 would mean that dates are relative to every second date in the referenced schedule. If present this should have a value greater than 1.</P>
</LI>
</UL>
			<BR>
<B>scheduleBounds</B>
  (zero or one occurrence; contains the sub-element(s) defined by exactly one occurrence of the entity <A HREF="shared-componentDefinitions.asp#FpML_DateRange">FpML_DateRange</A>)
  <UL>
<UL>
<BR>
</UL>
<LI>
<P>The first and last dates of a schedule. This can be used to restrict the range of values in a reference series of dates.</P>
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
<A href="dataDictionary.asp#relativeDates">relativeDates</A>
</P>
</FONT><FONT FACE="Arial,Times Roman" SIZE="-1">
<P>
<BR>
<B><I>DTD Fragment:</I></B>
</P>
</FONT><FONT FACE="Courier New,Courier" SIZE="-1">
<P>
<BR>&lt;!ENTITY % FpML_RelativeDates "(%FpML_RelativeDateOffset; , periodSkip? , scheduleBounds?)"&gt;</P>
<BR>
</FONT>
<HR ALIGN="CENTER">
<H3>
<A NAME="FpML_Rounding"></A><FONT FACE="Courier New,Courier">FpML_Rounding</FONT>
</H3>
<FONT FACE="Arial,Times Roman" SIZE="-1">
<BR>
<B><I>Description:</I></B>
<BR>
<BR>
<P>An entity for defining a rounding direction and precision to be used in the rounding of a rate.</P>
</FONT><FONT FACE="Arial,Times Roman" SIZE="-1">
<P>
<BR>
<B><I>Figure:</I></B>
</P>
<P>
<BR>
<IMG SRC="images\FpML_Rounding.gif"></P>
</FONT><FONT FACE="Arial,Times Roman" SIZE="-1">
<P>
<BR>
<B><I>Contents:</I></B>
</P>
</FONT><FONT FACE="Courier New,Courier" SIZE="-1">
			<BR>
<B>roundingDirection</B>
  (exactly one occurrence; of type <i>string</i>, an enumerated domain value defined by <i><A href="schemeDefinitions.asp#roundingDirectionScheme">roundingDirectionScheme</A></i>)
   <UL>
<UL>
<BR>
</UL>
<LI>
<P>Specifies the rounding direction.</P>
</LI>
</UL>
			<BR>
<B>precision</B>
  (exactly one occurrence; of type <i>nonNegativeInteger</i>)
  <UL>
<UL>
<BR>
</UL>
<LI>
<P>Specifies the rounding precision in terms of a number of decimal places. Note how a percentage rate rounding of 5 decimal places is expressed as a rounding precision of 7 in the FpML document since the percentage is expressed as a decimal, e.g. 9.876543% (or 0.09876543) being rounded to the nearest 5 decimal places is 9.87654% (or 0.0987654).</P>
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
<A href="dataDictionary.asp#finalRateRounding">finalRateRounding</A>
</P>
</FONT><FONT FACE="Arial,Times Roman" SIZE="-1">
<P>
<BR>
<B><I>DTD Fragment:</I></B>
</P>
</FONT><FONT FACE="Courier New,Courier" SIZE="-1">
<P>
<BR>&lt;!ENTITY % FpML_Rounding "roundingDirection , precision"&gt;</P>
<BR>
</FONT>
<HR ALIGN="CENTER">
<H3>
<A NAME="FpML_Schedule"></A><FONT FACE="Courier New,Courier">FpML_Schedule</FONT>
</H3>
<FONT FACE="Arial,Times Roman" SIZE="-1">
<BR>
<B><I>Description:</I></B>
<BR>
<BR>
<P>An entity for defining a schedule of rate or amounts in terms of an initial value and then a series of step date and value pairs. On each step date the rate or amount changes to the new step value. The series of step date and value pairs are optional. If not specified, this implies that the initial value remains unchanged over time.</P>
</FONT><FONT FACE="Arial,Times Roman" SIZE="-1">
<P>
<BR>
<B><I>Figure:</I></B>
</P>
<P>
<BR>
<IMG SRC="images\FpML_Schedule.gif"></P>
</FONT><FONT FACE="Arial,Times Roman" SIZE="-1">
<P>
<BR>
<B><I>Contents:</I></B>
</P>
</FONT><FONT FACE="Courier New,Courier" SIZE="-1">
			<BR>
<B>initialValue</B>
  (exactly one occurrence; of type <i>decimal</i>)
  <UL>
<UL>
<BR>
</UL>
<LI>
<P>The initial rate or amount, as the case may be. An initial rate of 5% would be represented as 0.05.</P>
</LI>
</UL>
			<BR>
<B>step</B>
  (zero or more occurrences; contains the sub-element(s) defined by exactly one occurrence of the entity <A HREF="shared-componentDefinitions.asp#FpML_Step">FpML_Step</A>)
  <UL>
<UL>
<BR>
</UL>
<LI>
<P>The schedule of step date and value pairs. On each step date the associated step value becomes effective A list of steps may be ordered in the document by ascending step date.  An FpML document containing an unordered list of steps is still regarded as a conformant document.</P>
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
<A href="shared-componentDefinitions.asp#FpML_AmountSchedule">FpML_AmountSchedule</A>
<BR>
<A href="shared-componentDefinitions.asp#FpML_StrikeSchedule">FpML_StrikeSchedule</A>
<BR>
<A href="dataDictionary.asp#feeAmountSchedule">feeAmountSchedule</A>
<BR>
<A href="dataDictionary.asp#feeRateSchedule">feeRateSchedule</A>
<BR>
<A href="dataDictionary.asp#fixedRateSchedule">fixedRateSchedule</A>
<BR>
<A href="dataDictionary.asp#floatingRateMultiplierSchedule">floatingRateMultiplierSchedule</A>
<BR>
<A href="dataDictionary.asp#spreadSchedule">spreadSchedule</A>
</P>
</FONT><FONT FACE="Arial,Times Roman" SIZE="-1">
<P>
<BR>
<B><I>DTD Fragment:</I></B>
</P>
</FONT><FONT FACE="Courier New,Courier" SIZE="-1">
<P>
<BR>&lt;!ENTITY % FpML_Schedule "initialValue , step*"&gt;</P>
<BR>
</FONT>
<HR ALIGN="CENTER">
<H3>
<A NAME="FpML_Step"></A><FONT FACE="Courier New,Courier">FpML_Step</FONT>
</H3>
<FONT FACE="Arial,Times Roman" SIZE="-1">
<BR>
<B><I>Description:</I></B>
<BR>
<BR>
<P>An entity for defining a step date and step value pair. These step definitions are used to define varying rate or amount schedules, e.g. a notional amortization or a step-up coupon schedule.</P>
</FONT><FONT FACE="Arial,Times Roman" SIZE="-1">
<P>
<BR>
<B><I>Figure:</I></B>
</P>
<P>
<BR>
<IMG SRC="images\FpML_Step.gif"></P>
</FONT><FONT FACE="Arial,Times Roman" SIZE="-1">
<P>
<BR>
<B><I>Contents:</I></B>
</P>
</FONT><FONT FACE="Courier New,Courier" SIZE="-1">
			<BR>
<B>stepDate</B>
  (exactly one occurrence; of type <i>date</i>)
  <UL>
<UL>
<BR>
</UL>
<LI>
<P>The date on which the associated stepValue becomes effective. This day may be subject to adjustment in accordance with a business day convention.</P>
</LI>
</UL>
			<BR>
<B>stepValue</B>
  (exactly one occurrence; of type <i>decimal</i>)
  <UL>
<UL>
<BR>
</UL>
<LI>
<P>The rate or amount which becomes effective on the associated stepDate. A rate of 5% would be represented as 0.05.</P>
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
<A href="dataDictionary.asp#step">step</A>
</P>
</FONT><FONT FACE="Arial,Times Roman" SIZE="-1">
<P>
<BR>
<B><I>DTD Fragment:</I></B>
</P>
</FONT><FONT FACE="Courier New,Courier" SIZE="-1">
<P>
<BR>&lt;!ENTITY % FpML_Step "stepDate , stepValue"&gt;</P>
<BR>
</FONT>
<HR ALIGN="CENTER">
<H3>
<A NAME="FpML_Strike"></A><FONT FACE="Courier New,Courier">FpML_Strike</FONT>
</H3>
<FONT FACE="Arial,Times Roman" SIZE="-1">
<BR>
<B><I>Description:</I></B>
<BR>
<BR>
<P>TBA</P>
</FONT><FONT FACE="Arial,Times Roman" SIZE="-1">
<P>
<BR>
<B><I>Figure:</I></B>
</P>
<P>
<BR>
<IMG SRC="images\FpML_Strike.gif"></P>
</FONT><FONT FACE="Arial,Times Roman" SIZE="-1">
<P>
<BR>
<B><I>Contents:</I></B>
</P>
</FONT><FONT FACE="Courier New,Courier" SIZE="-1">
			<BR>
<B>strikeRate</B>
  (exactly one occurrence; of type <i>decimal</i>)
  <UL>
<UL>
<BR>
</UL>
<LI>
<P>The rate for a cap or floor.</P>
</LI>
</UL>
			<BR>
<B>buyer</B>
  (zero or one occurrence; of type <i>string</i>, an enumerated domain value defined by <i><A href="schemeDefinitions.asp#payerReceiverScheme">payerReceiverScheme</A></i>)
   <UL>
<UL>
<BR>
</UL>
<LI>
<P>The buyer of the option</P>
</LI>
</UL>
			<BR>
<B>seller</B>
  (zero or one occurrence; of type <i>string</i>, an enumerated domain value defined by <i><A href="schemeDefinitions.asp#payerReceiverScheme">payerReceiverScheme</A></i>)
   <UL>
<UL>
<BR>
</UL>
<LI>
<P>The party that has sold.</P>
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
<A href="dataDictionary.asp#capRate">capRate</A>
<BR>
<A href="dataDictionary.asp#floorRate">floorRate</A>
</P>
</FONT><FONT FACE="Arial,Times Roman" SIZE="-1">
<P>
<BR>
<B><I>DTD Fragment:</I></B>
</P>
</FONT><FONT FACE="Courier New,Courier" SIZE="-1">
<P>
<BR>&lt;!ENTITY % FpML_Strike "strikeRate , buyer? , seller?"&gt;</P>
<BR>
</FONT>
<HR ALIGN="CENTER">
<H3>
<A NAME="FpML_StrikeSchedule"></A><FONT FACE="Courier New,Courier">FpML_StrikeSchedule</FONT>
</H3>
<FONT FACE="Arial,Times Roman" SIZE="-1">
<BR>
<B><I>Description:</I></B>
<BR>
<BR>
<P>TBA</P>
</FONT><FONT FACE="Arial,Times Roman" SIZE="-1">
<P>
<BR>
<B><I>Figure:</I></B>
</P>
<P>
<BR>
<IMG SRC="images\FpML_StrikeSchedule.gif"></P>
</FONT><FONT FACE="Arial,Times Roman" SIZE="-1">
<P>
<BR>
<B><I>Contents:</I></B>
</P>
</FONT><FONT FACE="Courier New,Courier" SIZE="-1">
			<BR>
<B>inherited element(s)</B> (this entity inherits the element(s) defined by
  exactly one occurrence of the entity <A HREF="#FpML_Schedule">FpML_Schedule</A>)
  <UL>
<UL>
<BR>
</UL>
<LI>
<P>An entity for defining a schedule of rate or amounts in terms of an initial value and then a series of step date and value pairs. On each step date the rate or amount changes to the new step value. The series of step date and value pairs are optional. If not specified, this implies that the initial value remains unchanged over time.</P>
</LI>
</UL>
			<BR>
<B>buyer</B>
  (zero or one occurrence; of type <i>string</i>, an enumerated domain value defined by <i><A href="schemeDefinitions.asp#payerReceiverScheme">payerReceiverScheme</A></i>)
   <UL>
<UL>
<BR>
</UL>
<LI>
<P>The buyer of the option</P>
</LI>
</UL>
			<BR>
<B>seller</B>
  (zero or one occurrence; of type <i>string</i>, an enumerated domain value defined by <i><A href="schemeDefinitions.asp#payerReceiverScheme">payerReceiverScheme</A></i>)
   <UL>
<UL>
<BR>
</UL>
<LI>
<P>The party that has sold.</P>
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
<A href="dataDictionary.asp#capRateSchedule">capRateSchedule</A>
<BR>
<A href="dataDictionary.asp#floorRateSchedule">floorRateSchedule</A>
</P>
</FONT><FONT FACE="Arial,Times Roman" SIZE="-1">
<P>
<BR>
<B><I>DTD Fragment:</I></B>
</P>
</FONT><FONT FACE="Courier New,Courier" SIZE="-1">
<P>
<BR>&lt;!ENTITY % FpML_StrikeSchedule "(%FpML_Schedule; , buyer? , seller?)"&gt;</P>
<BR>
</FONT>
<HR ALIGN="CENTER">
</BODY>
</HTML>
