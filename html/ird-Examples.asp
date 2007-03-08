<%response.buffer=true%>
<html>
<head>
<TITLE>FpML Interest Rate Derivative Example XML</TITLE>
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
<H1 ALIGN="LEFT">FpML Interest Rate Derivative Example XML<br>Working Draft 30 January 2002</H1>
<H2 ALIGN="LEFT">Version:
			3.0<br>
</H2>
<H4 ALIGN="LEFT">This version:
			<i>http://www.fpml.org/spec/2002/wd-fpml-ird-examples-3-0-2002-01-30</i>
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
<H2>Table Of Contents</H2>
<UL>1 <A href="#Introduction">Introduction</A>
</UL>
<UL>2 <A href="#Example 1 - Fixed/Floating Single Currency Interest Rate Swap">Example 1 - Fixed/Floating Single Currency Interest Rate Swap</A>
</UL>
<UL>3 <A href="#Example 2 - Fixed/Floating Single Currency Interest Rate Swap with Initial Stub Period and Notional Amortization">Example 2 - Fixed/Floating Single Currency Interest Rate Swap with Initial Stub Period and Notional Amortization</A>
</UL>
<UL>4 <A href="#Example 3 - Fixed/Floating Single Currency Interest Rate Swap with Compounding, Payment Delay and Final Rate Rounding">Example 3 - Fixed/Floating Single Currency Interest Rate Swap with Compounding, Payment Delay and Final Rate Rounding</A>
</UL>
<UL>5 <A href="#Example 4 - Fixed/Floating Single Currency Interest Rate Swap with Arrears Reset, Step-Up Coupon and Upfront Fee">Example 4 - Fixed/Floating Single Currency Interest Rate Swap with Arrears Reset, Step-Up Coupon and Upfront Fee</A>
</UL>
<UL>6 <A href="#Example 5 - Fixed/Floating Single Currency Interest Rate Swap with Long Initial Stub and Short Final Stub">Example 5 - Fixed/Floating Single Currency Interest Rate Swap with Long Initial Stub and Short Final Stub</A>
</UL>
<UL>7 <A href="#Example 6 - Fixed/Floating Cross Currency Interest Rate Swap">Example 6 - Fixed/Floating Cross Currency Interest Rate Swap</A>
</UL>
<UL>8 <A href="#Example 7 - Fixed/Floating Overnight Interest Rate Swap (OIS)">Example 7 - Fixed/Floating Overnight Interest Rate Swap (OIS)</A>
</UL>
<UL>9 <A href="#Example 8 - Forward Rate Agreement">Example 8 - Forward Rate Agreement</A>
</UL>
<UL>10 <A href="#Example 9 - European Swaption, Physical Settlement, Explicit Underlying Effective Date">Example 9 - European Swaption, Physical Settlement, Explicit Underlying Effective Date</A>
</UL>
<UL>11 <A href="#Example 10 - European Swaption, Physical Settlement, Relative Underlying Effective Date">Example 10 - European Swaption, Physical Settlement, Relative Underlying Effective Date</A>
</UL>
<UL>12 <A href="#Example 11 - European Swaption, Physical Settlement, Partial Exercise, Automatic Exercise">Example 11 - European Swaption, Physical Settlement, Partial Exercise, Automatic Exercise</A>
</UL>
<UL>13 <A href="#Example 12 - European Swaption, Cash Settlement, Swaption Straddle">Example 12 - European Swaption, Cash Settlement, Swaption Straddle</A>
</UL>
<UL>14 <A href="#Example 13 - European Swaption, Cash Settled, cashflows included">Example 13 - European Swaption, Cash Settled, cashflows included</A>
</UL>
<UL>15 <A href="#Example 14 - Bermudan Swaption, Physical Settlement.">Example 14 - Bermudan Swaption, Physical Settlement.</A>
</UL>
<UL>16 <A href="#Example 15 - American Swaption, Physical Settlement.">Example 15 - American Swaption, Physical Settlement.</A>
</UL>
<UL>17 <A href="#Example 16 - Fixed/Floating Single Currency IRS With Mandatory Early Termination.">Example 16 - Fixed/Floating Single Currency IRS With Mandatory Early Termination.</A>
</UL>
<UL>18 <A href="#Example 17 - Fixed/Floating Single Currency IRS With European Style Optional Early Termination.">Example 17 - Fixed/Floating Single Currency IRS With European Style Optional Early Termination.</A>
</UL>
<UL>19 <A href="#Example 18 - Fixed/Floating Single Currency IRS With Bermudan Style Optional Early Termination, Cashflows + optionalEarlyTerminationAdjustedDates.">Example 18 - Fixed/Floating Single Currency IRS With Bermudan Style Optional Early Termination, Cashflows + optionalEarlyTerminationAdjustedDates.</A>
</UL>
<UL>20 <A href="#Example 19 - Fixed/Floating Single Currency IRS With American Style Optional Early Termination.">Example 19 - Fixed/Floating Single Currency IRS With American Style Optional Early Termination.</A>
</UL>
<UL>21 <A href="#Example 20 - Fixed/Floating Single Currency IRS With European Cancelable Provision.">Example 20 - Fixed/Floating Single Currency IRS With European Cancelable Provision.</A>
</UL>
<UL>22 <A href="#Example 21 - Fixed/Floating Single Currency IRS With European Extendible Provision.">Example 21 - Fixed/Floating Single Currency IRS With European Extendible Provision.</A>
</UL>
<UL>23 <A href="#Example 22 - Interest Rate Cap">Example 22 - Interest Rate Cap</A>
</UL>
<UL>24 <A href="#Example 23 - Interest Rate Floor">Example 23 - Interest Rate Floor</A>
</UL>
<UL>25 <A href="#Example 24 - Interest Rate Collar">Example 24 - Interest Rate Collar</A>
</UL>
<UL>26 <A href="#Example 25 - Fixed/Floating IRS Where The Floating Stream Notional Is Reset Based On Prevailing Spot Exchange Rate">Example 25 - Fixed/Floating IRS Where The Floating Stream Notional Is Reset Based On Prevailing Spot Exchange Rate</A>
</UL>
<UL>27 <A href="#Example 26 - Example 25 - Fixed/Floating IRS Where The Floating Stream Notional Is Reset Based On Prevailing Spot Exchange Rate - Cashflows.">Example 26 - Example 25 - Fixed/Floating IRS Where The Floating Stream Notional Is Reset Based On Prevailing Spot Exchange Rate - Cashflows.</A>
</UL>
<UL>28 <A href="#Example 27 - Inverse Floater">Example 27 - Inverse Floater</A>
</UL>
<UL>29 <A href="#Example 28 - BulletPayments">Example 28 - BulletPayments</A>
</UL>
<UL>
<H2>
<A name="Introduction">1 Introduction</A>
</H2>
			<P>This section contains twenty eight example FpML trades.  Each example illustrates how different product features are modeled in FpML.</P>
			<P>Example 5 shows the defaulted 'type' attributes as part of the sample document.  This illustrates the additional content model information available to a validating parser when processing an FpML document.</P>
			<P>The sample xml document are available for download from the fpml.org website.</P>
		</UL>
<UL>
<H2>
<A name="Example 1 - Fixed/Floating Single Currency Interest Rate Swap">2 Example 1 - Fixed/Floating Single Currency Interest Rate Swap</A>
</H2>
			<P>File: ird_example_1.xml</P>
			<P>On 12 December, 1994 Chase New York and Barclays Bank London enter into an ISDA swap agreement with each other.  The terms of the contract are:</P>
			<UL>
				<LI>Effective Date: 14 December, 1994</LI>
				<LI>Termination Date: 14 December, 1999</LI>
				<LI>Notional Amount: DEM 50,000,000</LI>
				<LI>Chase pays the floating rate every 6 months, based on 6-month DEM-LIBOR-BBA, on an ACT/360 basis</LI>
				<LI>Barclays pays the 6% fixed rate every year on a 30E/360 basis</LI>
				<LI> The swap is non compounding, non amortizing and there are no stub periods.  There is no averaging of rates.  The business day convention for adjusting the calculation dates is the same as that used for payment date adjustments.</LI>
			</UL>
			<P>Note the following:</P>
			<UL>
				<LI>This example is identical to the MT360 Example 1 message in the S.W.I.F.T. User Handbook (Page 361, Category 3 - Treasury Markets - Foreign Exchange, Money Markets and Derivatives - October 1998 Standards Release - August 1998 Edition)</LI>
				<LI>Optional cashflows are not included in this example</LI>
				<LI>The floatingRateIndexScheme refers to the 1991 ISDA Definitions.</LI>
			</UL>
		</UL>
<UL>
<H2>
<A name="Example 2 - Fixed/Floating Single Currency Interest Rate Swap with Initial Stub Period and Notional Amortization">3 Example 2 - Fixed/Floating Single Currency Interest Rate Swap with Initial Stub Period and Notional Amortization</A>
</H2>
			<P>File: ird_example_2.xml</P>
			<P>The swap contract is identical to Example 1 except that there is an initial stub period and the notional amortizes.</P>
			<P>The rate for the stub period is the linear interpolation between the 4-month and 5-month DEM-LIBOR-BBA rates.</P>
			<P>The stub period on the floating stream runs from 16 January, 1995 to 14 June, 1995, and on the fixed stream from 16 January, 1995 to 14 December, 1995.</P>
			<P>The notional amount is decreased by DEM 10,000,000 each year.</P>
			<P>Note the following:</P>
			<UL>
				<LI>This example is identical to the MT360 Example 2 message in the S.W.I.F.T. User Handbook (Page 364, Category 3 - Treasury Markets - Foreign Exchange, Money Markets and Derivatives - October 1998 Standards Release - August 1998 Edition)</LI>
				<LI>Optional cashflows are included.  An assumption that all weekdays are good business days has been made in calculating the adjusted dates in the cashflows</LI>
				<LI>The floatingRateIndexScheme refers to the 1991 ISDA Definitions.</LI>
			</UL>
		</UL>
<UL>
<H2>
<A name="Example 3 - Fixed/Floating Single Currency Interest Rate Swap with Compounding, Payment Delay and Final Rate Rounding">4 Example 3 - Fixed/Floating Single Currency Interest Rate Swap with Compounding, Payment Delay and Final Rate Rounding</A>
</H2>
			<P>File: ird_example_3.xml</P>
			<P>On 25 April, 2000 Morgan Stanley Dean Witter and JPMorgan enter into an ISDA swap agreement with each other.  The terms of the contract are:</P>
			<UL>
				<LI>Effective Date: 27 April, 2000</LI>
				<LI>Termination Date: 27 April, 2002</LI>
				<LI>Notional Amount: USD 100,000,000</LI>
				<LI>JPMorgan pays the 5.85% fixed rate semi-annually on a 30/360 basis.</LI>
				<LI>Morgan Stanley Dean Witter pays the floating rate semi-annually, based on 3-month USD-LIBOR-BBA reset and compounded flat quarterly, on an ACT/360 basis.  The compounded rate to be used for calculating each floating payment amount will be rounded to the nearest 5 decimal places.  Note how a percentage rate rounding of 5 decimal places is expressed as a rounding precision of 7 in the FpML document since the percentage is expressed as a decimal, e.g. 9.876543% (or 0.09876543) being rounded to the nearest 5 decimal places is 9.87654% (or 0.0987654)</LI>
				<LI>The business day convention for adjusting the calculation dates is the same as that used for payment date adjustments.  There is a payment delay of 5 business days.</LI>
			</UL>
			<P>Note the following:</P>
			<UL>
				<LI>Optional cashflows are included.  An assumption that all weekdays are good business days has been made in calculating the adjusted dates in the cashflows</LI>
				<LI>The floatingRateIndexScheme refers to the 1998 Supplement to the 1991 ISDA Definitions.</LI>
			</UL>
		</UL>
<UL>
<H2>
<A name="Example 4 - Fixed/Floating Single Currency Interest Rate Swap with Arrears Reset, Step-Up Coupon and Upfront Fee">5 Example 4 - Fixed/Floating Single Currency Interest Rate Swap with Arrears Reset, Step-Up Coupon and Upfront Fee</A>
</H2>
		<P>File: ird_example_4.xml</P>
		<P>On 25 April, 2000 Morgan Stanley Dean Witter and JPMorgan enter into an ISDA swap agreement with each other.  The terms of the contract are:</P>
		<UL>
			<LI>Effective Date: 27 April, 2000</LI>
			<LI>Termination Date: 27 April, 2002</LI>
			<LI>Notional amount: USD 100,000,000</LI>
			<LI>JPMorgan pays a 6.0% fixed rate semi-annually on a 30/360 basis for the first year and a fixed rate of 6.5% for the final year</LI>
			<LI>Morgan Stanley Dean Witter pays the floating rate quarterly, based on 3-month USD-LIBOR-BBA reset in arrears, on an ACT/360 basis</LI>
			<LI>There is no adjustment to period end dates on the fixed stream, i.e. the business day convention used for adjusting the payment dates does not apply for adjusting the calculation dates</LI>
			<LI>There is an upfront fee of USD 15,000 payable by Morgan Stanley Dean Witter to JPMorgan on the Effective Date.</LI>
		</UL>
		<P>Note the following:</P>
			<UL>
				<LI>Optional cashflows are not included in this example</LI>
				<LI>The floatingRateIndexScheme refers to the 1998 Supplement to the 1991 ISDA Definitions.</LI>
			</UL>
	</UL>
<UL>
<H2>
<A name="Example 5 - Fixed/Floating Single Currency Interest Rate Swap with Long Initial Stub and Short Final Stub">6 Example 5 - Fixed/Floating Single Currency Interest Rate Swap with Long Initial Stub and Short Final Stub</A>
</H2>
		<P>File: ird_example_5.xml</P>
		<P>On 3 April, 2000 Chase and UBS Warburg enter into an ISDA swap agreement with each other.  The terms of the contract are:</P>
		<UL>
			<LI>Effective Date: 5 April, 2000</LI>
			<LI>Termination Date: 5 January, 2005</LI>
			<LI>Notional Amount: EUR 75,000,000</LI>
			<LI>Chase pays the floating rate every 6 months, based on 6-month EUR-EURIBOR-Telerate plus 10 basis points spread, on an ACT/360 basis</LI>
			<LI>UBS Warburg pays the 5.25% fixed rate every year on a 30/360 basis</LI>
			<LI>There is a long initial stub period of 7 months.  The first period runs from 5 March, 2000 to 5 October, 2000 and an initial stub rate of 5.125% has been agreed for this period on the floating stream</LI>
			<LI>There is a short final stub period of 3 months.  The final period runs from 5 October, 2004 to 5 January, 2005 and the 3-month EUR-EURIBOR-Telerate rate will be used for this period on the floating stream</LI>
			<LI>The business day convention for adjusting the calculation dates is the same as that used for payment date adjustments.</LI>
		</UL>
		<P>Note the following:</P>
			<UL>
				<LI>The optional cashflows are not shown in this example</LI>
				<LI>This example shows the defaulted 'type' attributes to illustrate the additional content model information available to a validating parser.  Whilst it is not invalid to include this information in the XML document instance, it is not recommended to do so, as any inconsistencies between the type information specified in the document and that in the DTD will result in a well formed but invalid FpML document</LI>
				<LI>The floatingRateIndexScheme refers to the 1998 ISDA Euro Definitions.</LI>
			</UL>
	</UL>
<UL>
<H2>
<A name="Example 6 - Fixed/Floating Cross Currency Interest Rate Swap">7 Example 6 - Fixed/Floating Cross Currency Interest Rate Swap</A>
</H2>
		<P>File: ird_example_6.xml</P>
		<P>On 12 December, 1994 Chase New York and Barclays Bank London enter into an ISDA cross-currency swap agreement with each other.  The terms of the contract are:</P>
			<UL>
				<LI>Effective Date: 14 December, 1994</LI>
				<LI>Termination Date: 14 December, 1999</LI>
				<LI>Chase pays the floating rate every 6 months, based on 6-month USD-LIBOR-BBA, on USD 10,000,000 and an ACT/360 basis</LI>
				<LI>Barclays pays the 6% fixed rate every year on JPY 1,000,000,000 and a 30E/360 basis</LI>
				<LI>The swap is non compounding, non amortizing and there are no stub periods.  There is no averaging of rates.  The business day convention for adjusting the calculation dates is the same as that used for payment date adjustments.</LI>
			</UL>
		<P>Note the following:</P>
			<UL>
				<LI>This example is identical to the MT361 Example 1 message in the S.W.I.F.T. User Handbook (Page 477, Category 3 - Treasury Markets - Foreign Exchange, Money Markets and Derivatives - October 1998 Standards Release - August 1998 Edition)</LI>
				<LI>Optional cashflows are included.  An assumption that all weekdays are good business days has been made in calculating the adjusted dates in the cashflows</LI>
				<LI>The floatingRateIndexScheme refers to the 1991 ISDA Definitions.</LI>
			</UL>
	</UL>
<UL>
<H2>
<A name="Example 7 - Fixed/Floating Overnight Interest Rate Swap (OIS)">8 Example 7 - Fixed/Floating Overnight Interest Rate Swap (OIS)</A>
</H2>
		<P>File: ird_example_7.xml</P>
		<P>On 25 January, 2001 Citibank and Mizuho Capital enter into an ISDA swap agreement with each other.  The terms of the contract are:</P>
			<UL>
				<LI>Effective Date: 29 January, 2001</LI>
				<LI>Termination Date: 29 April, 2001</LI>
				<LI>Notional Amount: EUR 100,000,000</LI>
				<LI>Citibank makes a single floating rate payment at maturity based on the self-compounding floating rate index EUR-EONIA-OIS-COMPOUND, on an ACT/360 basis.  The payment is delayed by one TARGET settlement day</LI>
				<LI>Mizuho Capital makes a single fixed rate payment at maturity based on a fixed rate of 5.1%, on an ACT/360 basis.  The payment is delayed by one TARGET settlement day.</LI>
			</UL>
		<P>Note the following:</P>
			<UL>
				<LI>Optional cashflows are not included in this example</LI>
				<LI>The floatingRateIndexScheme refers to the 2000 ISDA Definitions</LI>
				<LI>The calculationPeriodFrequency, paymentFrequency and resetFrequency are all specified as 'Term' since payments on the fixed and floating streams occur only at maturity and there is a single calculation period.  The rollConvention is specified as 'None'</LI>
				<LI>The floating rate reset date is the last day of the calculation period.  The ISDA definition of the OIS floating rate index provides for the compounding of the overnight deposit rates to occur in the process of arriving at the floating rate.  There is no need to specify compounding of the rate separately, i.e. calculationPeriodFrequency and paymentFrequency are the same and no compoundingMethod is specified</LI>
				<LI>The fixing date is equal to the reset date</LI>
				<LI>There is no indexTenor (designated maturity) specified for the OIS floating rate index</LI>
				<LI>The calculation agent is Citibank.</LI>
			</UL>
	</UL>
<UL>
<H2>
<A name="Example 8 - Forward Rate Agreement">9 Example 8 - Forward Rate Agreement</A>
</H2>
		<P>File: ird_example_8.xml</P>
		<P>On 14 May, 1991 ABN AMRO Bank and Midland Bank enter a Forward Rate Agreement in which ABN AMRO is the seller of the notional contract amount and Midland the buyer.  The terms of the contract are:</P>
			<UL>
				<LI>Effective Date: 17 July, 1991</LI>
				<LI>Termination Date: 17 January, 1992</LI>
				<LI>Notional Amount: CHF 25,000,000</LI>
				<LI>Fixed Rate: 4.0%</LI>
				<LI>Day Count Fraction: Actual/360</LI>
			</UL>
		<P>Note the following:</P>
			<UL>
				<LI>This example is identical to the MT340 Example message in the S.W.I.F.T. User Handbook (Page 243, Category 3 - Treasury Markets - Foreign Exchange, Money Markets and Derivatives - October 1998 Standards Release - August 1998 Edition).</LI>
				<LI>The floatingRateIndexScheme refers to the 1991 ISDA Definitions.</LI>
			</UL>
	</UL>
<UL>
<H2>
<A name="Example 9 - European Swaption, Physical Settlement, Explicit Underlying Effective Date">10 Example 9 - European Swaption, Physical Settlement, Explicit Underlying Effective Date</A>
</H2>
		<P>File: ird_example_9.xml</P>
		<P>On 30 August, 2000 Party buys from PartyB an option to exercise into an underlying ISDA swap.  The terms of the contract are:</P>
			<UL>
				<LI>PartyA pays to partyB a premium of EUR 100000, on 30 August, 2000.</LI>
				<LI>The Option Expires on 28th August, 2001.</LI>
				<LI>The Option should be exercised no earlier than 09:00 hours Brussels time, and no later than 11:00 hours Brussels time</LI>
				<LI>Follow-up confirmation of the exercise decision is required.</LI>
				<LI>Effective Date of the Underlying Swap: 30 August, 2001</LI>
				<LI>Termination Date of the Underlying Swap: 30 August, 2006</LI>
				<LI>Notional on the Underlying Swap Amount: EUR 100,000,000</LI>
				<LI>Should the option be exercised, PartyA makes semi-annual floating rate payments based on the floating rate index EUR-EURIBOR-Telerate, on an ACT/360 basis.</LI>
				<LI>Should the option be exercised, PartyB makes annual fixed rate payments based on a fixed rate of 5.0%, on an 30/360 basis.</LI>
			</UL>
		<P>Note the following:</P>
			<UL>
				<LI>The Calculation agent is partyB</LI>
				<LI>The notification party is partyB, i.e. it is to partyB that notice of exercise must be given.</LI>
				<LI>The Swap is not specified with cashflows.</LI>
				<LI>The options settles physically.</LI>
				<LI>The effective date of the underlying swap is explicitly set as 30 August, 2001 by virtue of the fact that there is no relevantUnderlyingDate element set.</LI>
			</UL>
	</UL>
<UL>
<H2>
<A name="Example 10 - European Swaption, Physical Settlement, Relative Underlying Effective Date">11 Example 10 - European Swaption, Physical Settlement, Relative Underlying Effective Date</A>
</H2>
		<P>File: ird_example_10.xml</P>
		<P>On 30 August, 2000 Party buys from PartyB an option to exercise into an underlying ISDA swap.  The terms of the contract are:</P>
			<UL>
				<LI>PartyA pays to partyB a premium of EUR 100000, on 30 August, 2000.</LI>
				<LI>The Option Expires on 28th August, 2001.</LI>
				<LI>The Option should be exercised no earlier than 09:00 hours Brussels time, and no later than 11:00 hours Brussels time</LI>
				<LI>Follow-up confirmation of the exercise decision is required.</LI>
				<LI>Effective Date of the Underlying Swap is defined as being 2 days after the Exercise Date.</LI>
				<LI>Termination Date of the Underlying Swap: 30 August, 2006</LI>
				<LI>Notional on the Underlying Swap Amount: EUR 100,000,000</LI>
				<LI>Should the option be exercised, PartyA makes semi-annual floating rate payments based on the floating rate index EUR-EURIBOR-Telerate, on an ACT/360 basis.</LI>
				<LI>Should the option be exercised, PartyB makes annual fixed rate payments based on a fixed rate of 5.0%, on an 30/360 basis.</LI>
			</UL>
	</UL>
<UL>
<H2>
<A name="Example 11 - European Swaption, Physical Settlement, Partial Exercise, Automatic Exercise">12 Example 11 - European Swaption, Physical Settlement, Partial Exercise, Automatic Exercise</A>
</H2>
		<P>File: example11.xml</P>
		<P>On 30 August, 2000 Party buys from PartyB an option to exercise into an underlying ISDA swap.  The terms of the contract are:</P>
			<UL>
				<LI>PartyA pays to partyB a premium of EUR 100000, on 30 August, 2000.</LI>
				<LI>The Option Expires on 28th August, 2001.</LI>
				<LI>The option is exercised automatically where the threshold rate for exercise is set as 2 basis points.</LI>
				<LI>There is allowance for partial exercise, where the minimum notional amount is EUR 50,000,000 increasing in multiples of EUR 10,000,000.</LI>
				<LI>Effective Date of the Underlying Swap: 30 August 2001.</LI>
				<LI>Termination Date of the Underlying Swap: 30 August, 2006</LI>
				<LI>Notional on the Underlying Swap Amount: EUR 100,000,000</LI>
				<LI>Should the option be exercised, PartyA makes semi-annual floating rate payments based on the floating rate index EUR-EURIBOR-Telerate, on an ACT/360 basis.</LI>
				<LI>Should the option be exercised, PartyB makes annual fixed rate payments based on a fixed rate of 5.0%, on an 30/360 basis.</LI>
			</UL>
	</UL>
<UL>
<H2>
<A name="Example 12 - European Swaption, Cash Settlement, Swaption Straddle">13 Example 12 - European Swaption, Cash Settlement, Swaption Straddle</A>
</H2>
		<P>File: ird_example_12.xml</P>
		<P>On 30 August, 2000 Party buys from PartyB an option to exercise into an underlying ISDA swap.  The terms of the contract are:</P>
			<UL>
				<LI>PartyA pays to partyB a premium of EUR 100000, on 30 August, 2000.</LI>
				<LI>The Option Expires on 28th August, 2001.</LI>
				<LI>The Option should be exercised no earlier than 09:00 hours Brussels time, and no later than 11:00 hours Brussels time</LI>
				<LI>The exercise, settlement is made in cash with valuation being performed using the yield curve unadjusted method (rate source - ISDA, rate type - Mid).</LI>
				<LI>Follow-up confirmation of the exercise decision is required.</LI>
				<LI>Effective Date of the Underlying Swap: 30 August, 2001</LI>
				<LI>Termination Date of the Underlying Swap: 30 August, 2006</LI>
				<LI>Notional on the Underlying Swap Amount: EUR 100,000,000</LI>
				<LI>The Option held is a straddle, therefore, on exercise, PartyA will either</LI>
				<LI>Make semi-annual floating rate payments based on the floating rate index EUR-EURIBOR-Telerate, on an ACT/360 basis, and receive annual fixed rate payments based on a fixed rate of 5.0%, on an 30/360 basis.</LI>
				<LI>or</LI>
				<LI>Make annual fixed rate payments based on a fixed rate of 5.0%, on an 30/360 basis and receive semi-annual floating rate payments based on the floating rate index EUR-EURIBOR-Telerate, on an ACT/360 basis.</LI>
			</UL>
	</UL>
<UL>
<H2>
<A name="Example 13 - European Swaption, Cash Settled, cashflows included">14 Example 13 - European Swaption, Cash Settled, cashflows included</A>
</H2>
		<P>File: ird_example_13.xml</P>
		<P>On 30 August, 2000 Party buys from PartyB an option to exercise into an underlying ISDA swap.  The terms of the contract are:</P>
			<UL>
				<LI>PartyA pays to partyB a premium of EUR 100000, on 30 August, 2000.</LI>
				<LI>The Option Expires on 28th August, 2001.</LI>
				<LI>The Option should be exercised no earlier than 09:00 hours Brussels time, and no later than 11:00 hours Brussels time</LI>
				<LI>The exercise, settlement is made in cash with valuation being performed using the yield curve unadjusted method (rate source - ISDA, rate type - Mid).</LI>
				<LI>Follow-up confirmation of the exercise decision is required.</LI>
				<LI>Effective Date of the Underlying Swap: 30 August, 2001</LI>
				<LI>Termination Date of the Underlying Swap: 30 August, 2006</LI>
				<LI>Notional on the Underlying Swap Amount: EUR 100,000,000</LI>
				<LI>Should the option be exercised, PartyA makes semi-annual floating rate payments based on the floating rate index EUR-EURIBOR-Telerate, on an ACT/360 basis.</LI>
				<LI>Should the option be exercised, PartyB makes annual fixed rate payments based on a fixed rate of 5.0%, on an 30/360 basis.</LI>
			</UL>
		<P>Note the following:</P>
			<UL>
				<LI>The Calculation agent is partyB</LI>
				<LI>The swaption is specified with its adjusted exercise date.</LI>
				<LI>The Swap is specified with cashflows included</LI>
			</UL>
		</UL>
<UL>
<H2>
<A name="Example 14 - Bermudan Swaption, Physical Settlement.">15 Example 14 - Bermudan Swaption, Physical Settlement.</A>
</H2>
		<P>File: ird_example_14.xml</P>
		<P>On 30 August, 2000 Party buys from PartyB an option to exercise into an underlying ISDA swap.  The terms of the contract are:</P>
			<UL>
				<LI>PartyA pays to partyB a premium of EUR 100000, on 30 August, 2000.</LI>
				<LI>The Option can be exercised the following dates: 28 December, 2000, 28 April, 2000 or 28 August, 2000</LI>
				<LI>The Option should be exercised on these dates no earlier than 09:00 hours Brussels time, and no later than 11:00 hours Brussels time</LI>
				<LI>Follow-up confirmation of the exercise decision is required.</LI>
				<LI>Effective Date of the Underlying Swap: 30 August, 2001</LI>
				<LI>Termination Date of the Underlying Swap: 30 August, 2006</LI>
				<LI>Notional on the Underlying Swap Amount: EUR 100,000,000</LI>
				<LI>Should the option be exercised, PartyA makes semi-annual floating rate payments based on the floating rate index EUR-EURIBOR-Telerate, on an ACT/360 basis.</LI>
				<LI>Should the option be exercised, PartyB makes annual fixed rate payments based on a fixed rate of 5.0%, on an 30/360 basis.</LI>
			</UL>
		<P>Note the following:</P>
			<UL>
				<LI>The Calculation agent is partyB</LI>
				<LI>The options settles physically.</LI>
			</UL>
	</UL>
<UL>
<H2>
<A name="Example 15 - American Swaption, Physical Settlement.">16 Example 15 - American Swaption, Physical Settlement.</A>
</H2>
		<P>File: ird_example_15.xml</P>
		<P>On 30 August, 2000 Party buys from PartyB an option to exercise into an underlying ISDA swap.  The terms of the contract are:</P>
			<UL>
				<LI>PartyA pays to partyB a premium of EUR 100000, on 30 August, 2000.</LI>
				<LI>The Option can be exercised on any date from 30 August 2000 to 30 August 2002.</LI>
				<LI>The Option should be exercised on these dates no earlier than 09:00 hours Brussels time, and no later than 11:00 hours Brussels time</LI>
				<LI>Follow-up confirmation of the exercise decision is required.</LI>
				<LI>Effective Date of the Underlying Swap will be 2 days after the exercise date.</LI>
				<LI>Termination Date of the Underlying Swap: 30 August, 2006</LI>
				<LI>Notional on the Underlying Swap Amount: EUR 100,000,000</LI>
				<LI>Should the option be exercised, PartyA makes semi-annual floating rate payments based on the floating rate index EUR-EURIBOR-Telerate, on an ACT/360 basis.</LI>
				<LI>Should the option be exercised, PartyB makes annual fixed rate payments based on a fixed rate of 5.0%, on an 30/360 basis.</LI>
			</UL>
		<P>Note the following:</P>
			<UL>
				<LI>The Calculation agent is partyB</LI>
				<LI>The options settles physically.</LI>
			</UL>
	</UL>
<UL>
<H2>
<A name="Example 16 - Fixed/Floating Single Currency IRS With Mandatory Early Termination.">17 Example 16 - Fixed/Floating Single Currency IRS With Mandatory Early Termination.</A>
</H2>
		<P>File: ird_example_16.xml</P>
		<P>On 30 August, 2000 PartyA and PartyB agree to enter into an ISDA swap with early termination provision.  The terms of the contract are:</P>
			<UL>
				<LI>Effective Date of the Swap: 30 August 2001.</LI>
				<LI>Termination Date of the Underlying Swap: 30 August, 2006</LI>
				<LI>Notional on the Underlying Swap Amount: EUR 100,000,000</LI>
				<LI>PartyA makes semi-annual floating rate payments based on the floating rate index EUR-EURIBOR-Telerate, on an ACT/360 basis.</LI>
				<LI>PartyB makes annual fixed rate payments based on a fixed rate of 5.0%, on an 30/360 basis.</LI>
				<LI>The will terminate on the 30 August 2001.</LI>
				<LI>Cash settlement will be made on this date with valuation taking place 2 days prior to settlement at 11:00 hours (Brussels time).</LI>
				<LI>The Swap will be valued at this lime using the cash-price method</LI>
			</UL>
		<P>Note the following:</P>
			<UL>
				<LI>The partyA and partyB are joint calculation agents</LI>
			</UL>
	</UL>
<UL>
<H2>
<A name="Example 17 - Fixed/Floating Single Currency IRS With European Style Optional Early Termination.">18 Example 17 - Fixed/Floating Single Currency IRS With European Style Optional Early Termination.</A>
</H2>
		<P>File: ird_example_17.xml</P>
		<P>On 30 August, 2000 PartyA and PartyB agree to enter into an ISDA swap with early termination provision.  The terms of the contract are:</P>
			<UL>
				<LI>Effective Date of the Swap: 30 August 2001.</LI>
				<LI>Termination Date of the Underlying Swap: 30 August, 2006</LI>
				<LI>Notional on the Underlying Swap Amount: EUR 100,000,000</LI>
				<LI>PartyA makes semi-annual floating rate payments based on the floating rate index EUR-EURIBOR-Telerate, on an ACT/360 basis.</LI>
				<LI>PartyB makes annual fixed rate payments based on a fixed rate of 5.0%, on an 30/360 basis.</LI>
				<LI>The partyA has a chance to terminate the swap early - cash-settling on 30 August 2001. Notification of this needs to be given 5 days prior to this date after 9:00 hours (Brussels time) and not after (11:00 hours Brussels time)</LI>
				<LI>Cash settlement will be made on this date with valuation taking place 2 days prior to settlement at 11:00 hours (Brussels time).</LI>
				<LI>The Swap will be valued at this time using the cash-price method</LI>
			</UL>
	</UL>
<UL>
<H2>
<A name="Example 18 - Fixed/Floating Single Currency IRS With Bermudan Style Optional Early Termination, Cashflows + optionalEarlyTerminationAdjustedDates.">19 Example 18 - Fixed/Floating Single Currency IRS With Bermudan Style Optional Early Termination, Cashflows + optionalEarlyTerminationAdjustedDates.</A>
</H2>
		<P>File: ird_example_18.xml</P>
		<P>On 30 August, 2000 PartyA and PartyB agree to enter into an ISDA swap with early termination provision.  The terms of the contract are:</P>
			<UL>
				<LI>Effective Date of the Swap: 30 August 2001.</LI>
				<LI>Termination Date of the Underlying Swap: 30 August, 2006</LI>
				<LI>Notional on the Underlying Swap Amount: EUR 100,000,000</LI>
				<LI>PartyA makes semi-annual floating rate payments based on the floating rate index EUR-EURIBOR-Telerate, on an ACT/360 basis.</LI>
				<LI>PartyB makes annual fixed rate payments based on a fixed rate of 5.0%, on an 30/360 basis.</LI>
				<LI>The partyA has a chance to terminate the swap early - cash-settling either 30 August 2003, or 30 August 2004.  Notification of this needs to be given 5 days prior to this date after 9:00 hours (Brussels time) and not after (11:00 hours Brussels time)</LI>
				<LI>Cash settlement will be made on this date with valuation taking place 2 days prior to settlement at 11:00 hours (Brussels time).</LI>
				<LI>The Swap will be valued at this time using the cash-price method</LI>
			</UL>
		<P>Note the following:</P>
			<UL>
				<LI>The swap is defined with cashflows.</LI>
			</UL>
	</UL>
<UL>
<H2>
<A name="Example 19 - Fixed/Floating Single Currency IRS With American Style Optional Early Termination.">20 Example 19 - Fixed/Floating Single Currency IRS With American Style Optional Early Termination.</A>
</H2>
		<P>File: ird_example_19.xml</P>
		<P>On 30 August, 2000 PartyA and PartyB agree to enter into an ISDA swap with early termination provision.  The terms of the contract are:</P>
			<UL>
				<LI>Effective Date of the Swap: 30 August 2001.</LI>
				<LI>Termination Date of the Underlying Swap: 30 August, 2011</LI>
				<LI>Notional on the Underlying Swap Amount: EUR 100,000,000</LI>
				<LI>PartyA makes semi-annual floating rate payments based on the floating rate index EUR-EURIBOR-Telerate, on an ACT/360 basis.</LI>
				<LI>PartyB makes annual fixed rate payments based on a fixed rate of 5.0%, on an 30/360 basis.</LI>
				<LI>The partyA has a chance to terminate the swap early - cash-settling any time between 30 August 2001 and 30 August 2006.  Notification of this needs to be given 5 days prior to this date after 9:00 hours (Brussels time) and not after (11:00 hours Brussels time)</LI>
				<LI>Cash settlement will be made on this date with valuation taking place 2 days prior to settlement at 11:00 hours (Brussels time).</LI>
				<LI>The Swap will be valued at this time using the cash-price method</LI>
			</UL>
	</UL>
<UL>
<H2>
<A name="Example 20 - Fixed/Floating Single Currency IRS With European Cancelable Provision.">21 Example 20 - Fixed/Floating Single Currency IRS With European Cancelable Provision.</A>
</H2>
		<P>File: ird_example_20.xml</P>
		<P>On 30 August, 2000 PartyA and PartyB agree to enter into an ISDA swap with Cancelable provision.  The terms of the contract are:</P>
			<UL>
				<LI>Effective Date of the Swap: 30 August 2001.</LI>
				<LI>Termination Date of the Underlying Swap: 30 August, 2011</LI>
				<LI>Notional on the Underlying Swap Amount: EUR 100,000,000</LI>
				<LI>PartyB makes semi-annual floating rate payments based on the floating rate index EUR-EURIBOR-Telerate, on an ACT/360 basis.</LI>
				<LI>PartyA makes annual fixed rate payments based on a fixed rate of 5.0%, on an 30/360 basis.</LI>
				<LI>The partyB has a chance to cancel the swap after five years (30 August 2006) giving notification 15 days prior to this date after 9:00 hours (Brussels time) and not after (11:00 hours Brussels time)</LI>
			</UL>
	</UL>
<UL>
<H2>
<A name="Example 21 - Fixed/Floating Single Currency IRS With European Extendible Provision.">22 Example 21 - Fixed/Floating Single Currency IRS With European Extendible Provision.</A>
</H2>
		<P>File: ird_example_21.xml</P>
		<P>On 30 August, 2000 PartyA and PartyB agree to enter into an ISDA swap with Extendible provision.  The terms of the contract are:</P>
			<UL>
				<LI>Effective Date of the Swap: 30 August 2001.</LI>
				<LI>Termination Date of the Underlying Swap: 30 August, 2006</LI>
				<LI>Notional on the Underlying Swap Amount: EUR 100,000,000</LI>
				<LI>PartyB makes semi-annual floating rate payments based on the floating rate index EUR-EURIBOR-Telerate, on an ACT/360 basis.</LI>
				<LI>PartyA makes annual fixed rate payments based on a fixed rate of 5.0%, on an 30/360 basis.</LI>
				<LI>The partyA has a chance to extend the swap after five years (30 August 2006) giving notification 15 days prior to this date after 9:00 hours (Brussels time) and not after (11:00 hours Brussels time).  If extended, the swap will continue until 30 August 2011</LI>
			</UL>
	</UL>
<UL>
<H2>
<A name="Example 22 - Interest Rate Cap">23 Example 22 - Interest Rate Cap</A>
</H2>
		<P>File: ird_example_22.xml</P>
		<P>On 30 August, 2000 PartyA sells to PartyB an interest rate cap.  The terms of the contract are:</P>
			<UL>
				<LI>Effective Date of the Swap: 30 August 2001.</LI>
				<LI>Termination Date of the Underlying Swap: 30 August, 2006</LI>
				<LI>Notional on the Underlying Swap Amount: EUR 100,000,000</LI>
				<LI>PartyA sells partyB a stepped cap (initial rate of 6%) on semi-annual floating rate payments based on the floating rate index EUR-EURIBOR-Telerate, on an ACT/360 basis (partyB being the payer of the floating rate).</LI>
			</UL>
		<P>Note the following:</P>
			<UL>
				<LI>The cap rate schedule defines annual 'step up' intervals hence keeping the same strike for 2 successive caplets.</LI>
			</UL>
	</UL>
<UL>
<H2>
<A name="Example 23 - Interest Rate Floor">24 Example 23 - Interest Rate Floor</A>
</H2>
		<P>File: ird_example_23.xml</P>
		<P>On 30 August, 2000 PartyA sells to PartyB an interest rate floor.  The terms of the contract are:</P>
			<UL>
				<LI>Effective Date of the Swap: 30 August 2001.</LI>
				<LI>Termination Date of the Underlying Swap: 30 August, 2006</LI>
				<LI>Notional on the Underlying Swap Amount: EUR 100,000,000</LI>
				<LI>PartyA sells partyB a stepped floor (initial rate of 4%) on semi-annual floating rate payments based on the floating rate index EUR-EURIBOR-Telerate, on an ACT/360 basis (partyB being the receiver of the floating rate).</LI>
			</UL>
		<P>Note the following:</P>
			<UL>
				<LI>The floor rate schedule defines annual 'step up' intervals hence keeping the same strike for 2 successive floorlets.</LI>
			</UL>
	</UL>
<UL>
<H2>
<A name="Example 24 - Interest Rate Collar">25 Example 24 - Interest Rate Collar</A>
</H2>
		<P>File: ird_example_24.xml</P>
		<P>On 30 August, 2000 PartyA sells to PartyB an interest rate floor.  The terms of the contract are:</P>
			<UL>
				<LI>Effective Date of the Swap: 30 August 2001.</LI>
				<LI>Termination Date of the Underlying Swap: 30 August, 2006</LI>
				<LI>Notional on the Underlying Swap Amount: EUR 100,000,000</LI>
				<LI>PartyA sells partyB a stepped collar (initially between 4% and 6%) on semi-annual floating rate payments based on the floating rate index EUR-EURIBOR-Telerate, on an ACT/360 basis (partyB being the payer of the floating rate).</LI>
			</UL>
		<P>Note the following:</P>
			<UL>
				<LI>The cap and floor rate schedule defines annual 'step up' intervals hence keeping the same strike for 2 successive caplets and floorlets respectively.</LI>
			</UL>
	</UL>
<UL>
<H2>
<A name="Example 25 - Fixed/Floating IRS Where The Floating Stream Notional Is Reset Based On Prevailing Spot Exchange Rate">26 Example 25 - Fixed/Floating IRS Where The Floating Stream Notional Is Reset Based On Prevailing Spot Exchange Rate</A>
</H2>
		<P>File: ird_example_25.xml</P>
		<P>On 9 January, 2001 PartyA and PartyB agree to enter into an FX Reseting interest rate swap.  The terms of the contract are:</P>
			<UL>
				<LI>Effective Date of the Swap: 11 January 2006.</LI>
				<LI>Termination Date of the Underlying Swap: 11 January, 2011</LI>
				<LI>PartyB makes semi-annual fixed rate payments based on a fixed rate of 1.0%, on an ACT/360-Fixed basis.</LI>
				<LI>Notional on the fixed leg of the Swap: JPY 100,000,000</LI>
				<LI>PartyA makes quarterly floating rate payments based on the floating rate index USD-LIBOR-BBA, on an ACT/360 basis.</LI>
				<LI>Notional on the floating leg of the swap has a Ccy of USD and is FX Linked to the fixed leg JPY notional.  The conversion rate for each cashflow is that observed on payment day at 17:00 hours from the Bank of Japan information source.</LI>
			</UL>
	</UL>
<UL>
<H2>
<A name="Example 26 - Example 25 - Fixed/Floating IRS Where The Floating Stream Notional Is Reset Based On Prevailing Spot Exchange Rate - Cashflows.">27 Example 26 - Example 25 - Fixed/Floating IRS Where The Floating Stream Notional Is Reset Based On Prevailing Spot Exchange Rate - Cashflows.</A>
</H2>
		<P>File: ird_example_26.xml</P>
		<P>On 9 January, 2001 PartyA and PartyB agree to enter into a forward starting FX Reseting interest rate swap. The terms of the contract are:</P>
			<UL>
				<LI>Effective Date of the Swap: 11 January, 2006.</LI>
				<LI>Termination Date of the Underlying Swap: 11 January, 2001</LI>
				<LI>PartyB makes semi-annual fixed rate payments based on a fixed rate of 1.0%, on an ACT/360-Fixed basis.</LI>
				<LI>Notional on the fixed leg of the Swap: JPY 100,000,000</LI>
				<LI>PartyA makes quarterly floating rate payments based on the floating rate index USD-LIBOR-BBA, on an ACT/360 basis.</LI>
				<LI>Notional on the floating leg of the swap has a Ccy of USD and is FX Linked to the fixed leg JPY notional.  The conversion rate for each cashflow is that observed on payment day at 17:00 hours from the Bank of Japan information source.</LI>
			</UL>
		<P>Things to note:</P>
			<UL>
				<LI>The Swap stream is defined with cashflows</LI>
			</UL>
	</UL>
<UL>
<H2>
<A name="Example 27 - Inverse Floater">28 Example 27 - Inverse Floater</A>
</H2>
		<P>File: ird_example_27.xml</P>
		<P>On 30 August, 2000 PartyA and PartyB agree to enter into an ISDA.  The terms of the contract are:</P>
			<UL>
				<LI>Effective Date of the Swap: 30 August 2001.</LI>
				<LI>Termination Date of the Underlying Swap: 30 August, 2006</LI>
				<LI>Notional on the Underlying Swap Amount: USD 100,000,000</LI>
				<LI>PartyA makes quarterly payments with floating rate payments derived as (8.5% - floating rate index EUR-EURIBOR-Telerate), on an ACT/360 basis.</LI>
				<LI>PartyB makes semi-annual fixed rate payments based on a fixed rate of 4.5%, on an 30/360 basis.</LI>
			</UL>
		<P>Things to note:</P>
			<UL>
				<LI>The use of the floatingRateMultiplierSchedule to invert the floating USD rate.</LI>
			</UL>
	</UL>
<UL>
<H2>
<A name="Example 28 - BulletPayments">29 Example 28 - BulletPayments</A>
</H2>
		<P>File: ird_example_28.xml</P>
		<P>On 29 April, 2000 PartyA agrees the payment of a single cashlow to PartyB.  The terms of the contract are:</P>
			<UL>
				<LI>The payment has an unadjusted payment date of 27 July 2001.</LI>
				<LI>The amount to be paid is USD 15,000.</LI>
				<LI>Payment dates are adjusted to London and NY business centers for both payments</LI>
			</UL>
	</UL>
</BODY>
</HTML>
