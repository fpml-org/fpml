<%response.buffer=true%>
<html>
<head>
<TITLE>FpML FX Example XML</TITLE>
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
<H1 ALIGN="LEFT">FpML FX Example XML<br>Working Draft 30 January 2002</H1>
<H2 ALIGN="LEFT">Version:
			3.0<br>
</H2>
<H4 ALIGN="LEFT">This version:
			<i>http://www.fpml.org/spec/2002/wd-fpml-fx-examples-3-0-2002-01-30</i>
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
<H2>Table Of Contents</H2>
<UL>1 <A href="#Introduction">Introduction</A>
</UL>
<UL>2 <A href="#Example 1 - FX Spot">Example 1 - FX Spot</A>
</UL>
<UL>3 <A href="#Example 2 - FX Spot 'Cross' (non-base currency) with Side Rates">Example 2 - FX Spot 'Cross' (non-base currency) with Side Rates</A>
</UL>
<UL>4 <A href="#Example 3 - FX Forward">Example 3 - FX Forward</A>
</UL>
<UL>5 <A href="#Example 4 - FX Forward with specific Settlement Instructions">Example 4 - FX Forward with specific Settlement Instructions</A>
</UL>
<UL>6 <A href="#Example 5 - FX Forward identified as using standard settlement instructions">Example 5 - FX Forward identified as using standard settlement instructions</A>
</UL>
<UL>7 <A href="#Example 6 - FX Forward with split settlement">Example 6 - FX Forward with split settlement</A>
</UL>
<UL>8 <A href="#Example 7 - Non-deliverable FX Forward">Example 7 - Non-deliverable FX Forward</A>
</UL>
<UL>9 <A href="#Example 8 - FX Swap">Example 8 - FX Swap</A>
</UL>
<UL>10 <A href="#Example 9 - FX OTC Option - European exercise">Example 9 - FX OTC Option - European exercise</A>
</UL>
<UL>11 <A href="#Example 10 - FX OTC Option - American exercise">Example 10 - FX OTC Option - American exercise</A>
</UL>
<UL>12 <A href="#Example 11 - Non-deliverable FX OTC Option">Example 11 - Non-deliverable FX OTC Option</A>
</UL>
<UL>13 <A href="#Example 12 - FX OTC Barrier Option">Example 12 - FX OTC Barrier Option</A>
</UL>
<UL>14 <A href="#Example 13 - FX OTC Double Barrier Option">Example 13 - FX OTC Double Barrier Option</A>
</UL>
<UL>15 <A href="#Example 14 - FX OTC Digital/Binary Option -- Euro Binary">Example 14 - FX OTC Digital/Binary Option -- Euro Binary</A>
</UL>
<UL>16 <A href="#Example 15 - FX OTC Digital/Binary Option -- Euro Range Digital">Example 15 - FX OTC Digital/Binary Option -- Euro Range Digital</A>
</UL>
<UL>17 <A href="#Example 16 - FX OTC Digital/Binary Option -- One-Touch">Example 16 - FX OTC Digital/Binary Option -- One-Touch</A>
</UL>
<UL>18 <A href="#Example 17 - FX OTC Digital/Binary Option -- No-Touch">Example 17 - FX OTC Digital/Binary Option -- No-Touch</A>
</UL>
<UL>19 <A href="#Example 18 - FX OTC Digital/Binary Option -- Double One-Touch">Example 18 - FX OTC Digital/Binary Option -- Double One-Touch</A>
</UL>
<UL>20 <A href="#Example 19 - FX OTC Digital/Binary Option -- Double No-Touch">Example 19 - FX OTC Digital/Binary Option -- Double No-Touch</A>
</UL>
<UL>21 <A href="#Example 20 - FX OTC Average Rate Option with Parametric Schedule">Example 20 - FX OTC Average Rate Option with Parametric Schedule</A>
</UL>
<UL>22 <A href="#Example 21 - FX OTC Average Rate Option with Specific Date Schedule">Example 21 - FX OTC Average Rate Option with Specific Date Schedule</A>
</UL>
<UL>23 <A href="#Example 22 - Straddle (sample usage of Strategy)">Example 22 - Straddle (sample usage of Strategy)</A>
</UL>
<UL>24 <A href="#Example 23 - Delta Hedge (sample usage of Strategy)">Example 23 - Delta Hedge (sample usage of Strategy)</A>
</UL>
<UL>
<H2>
<A name="Introduction">1 Introduction</A>
</H2>
		<P>This section contains twenty three example FpML trades related to FX and FX OTC options.  Each example illustrates how different product features are modeled in FpML.</P>
		<P>The sample xml documents are available for download from the fpml.org website.</P>
	</UL>
<UL>
<H2>
<A name="Example 1 - FX Spot">2 Example 1 - FX Spot</A>
</H2>
		<P>File: fx_example_1.xml</P>
		<P>On 23 October, 2001, Citibank New York and Barclay's London agree to a foreign exchange trade.  The terms of the contract are:</P>
		<UL>
			<LI>Trade date: 23 October, 2001</LI>
			<LI>Value date: 25 October, 2001</LI>
			<LI>Barclays pays 10,000,000 GBP to Citibank</LI>
			<LI>Citibank pays 14,800,000 USD to Barclays</LI>
			<LI>Exchange rate equals 1.48 (USD per GBP).</LI>
		</UL>
	</UL>
<UL>
<H2>
<A name="Example 2 - FX Spot 'Cross' (non-base currency) with Side Rates">3 Example 2 - FX Spot 'Cross' (non-base currency) with Side Rates</A>
</H2>
		<P>File: fx_example_2.xml</P>
		<P>On 23 October, 2001, Chase New York and CSFB New York agree to a foreign exchange trade.  The terms of the contract are similar to Example 1, but in this case, the currencies exchanged are EUR and GBP.  Both of these institutions are USD-based, so rates against the base currency (USD) have been captured as well.  The terms of the contract are:</P>
		<UL>
			<LI>Trade date: 23 October, 2001</LI>
			<LI>Value date: 25 October, 2001</LI>
			<LI>CSFB pays 100,000,000 EUR to Chase</LI>
			<LI>Chase pays 6,300,680 USD to CSFB</LI>
			<LI>Exchange rate equals 0.630068 (GBP per EUR).</LI>
			<LI>GBPUSD rate equals 1.48, and EURUSD rate equals 0.9325.</LI>
		</UL>
	</UL>
<UL>
<H2>
<A name="Example 3 - FX Forward">4 Example 3 - FX Forward</A>
</H2>
		<P>File: fx_example_3.xml</P>
		<P>On 19 November, 2001, ABN Amro and DeutscheBank agree to a one-month forward foreign exchange contract.  The terms of the contract are:</P>
		<UL>
			<LI>Trade date: 19 November, 2001</LI>
			<LI>Value date: 21 December, 2001</LI>
			<LI>DB pays 10,000,000 EUR to ABN</LI>
			<LI>ABN pays 9,175,000 USD to DB</LI>
			<LI>Exchange rate equals 0.9175 (USD per EUR).</LI>
			<LI>Spot rate equals 0.9130, forward points equals 0.0045.</LI>
		</UL>
	</UL>
<UL>
<H2>
<A name="Example 4 - FX Forward with specific Settlement Instructions">5 Example 4 - FX Forward with specific Settlement Instructions</A>
</H2>
		<P>File: fx_example_4.xml</P>
		<P>On 12 November, 2001, UBS Zurich and Citibank New York agree to a foreign exchange contract.  The terms of the contract are:</P>
		<UL>
			<LI>Trade date: 12 November, 2001</LI>
			<LI>Value date: 21 December, 2001</LI>
			<LI>UBS pays 10,000,000 GBP to Citi</LI>
			<LI>Citi pays 14,643,000 USD to UBS</LI>
			<LI>Exchange rate equals 1.4643 (USD per GBP).</LI>
		</UL>
		<P>Settlement is highlighted in this example.  In this case, UBS pays the GBP from their account at UBS London to Citi's GBP account at Citi London, with the ultimate beneficiary being Citi New York.</P>
		<P>For the USD, Citi pays the USD to ultimate beneficiary UBS Zurich, but in this case, UBS Zurich holds its USD at Citibank, and therefore UBS' account as Citibank is credited.</P>
	</UL>
<UL>
<H2>
<A name="Example 5 - FX Forward identified as using standard settlement instructions">6 Example 5 - FX Forward identified as using standard settlement instructions</A>
</H2>
		<P>File: fx_example_5.xml</P>
		<P>This is identical to Example 3, but the standard settlement scheme is used to highlight that this trade will be paid using standard, pre-agreed settlement instructions.</P>
	</UL>
<UL>
<H2>
<A name="Example 6 - FX Forward with split settlement">7 Example 6 - FX Forward with split settlement</A>
</H2>
		<P>File: fx_example_6.xml</P>
		<P>On 12 November, 2001, DeutscheBank Frankfurt and ABN Amro Amsterdam agree to a forward foreign exchange contract.  The terms of the contract are:</P>
		<UL>
			<LI>Trade date: 12 November, 2001</LI>
			<LI>Value date: 14 February, 2002</LI>
			<LI>Deutsche pays 13,000,000 USD to ABN</LI>
			<LI>ABN pays 14,393,600 EUR to Deutsche</LI>
			<LI>Exchange rate equals 1.1072 (EUR per USD).</LI>
		</UL>
		<P>In this example, the exchange rate has been quoted as an "inverted" rate.</P>
		<P>Split settlement is highlighted in this example in the payment of the USD.  Here, the following has been specified:</P>
		<UL>
			<LI>3,000,000 USD is to be paid to ABNAUS33</LI>
			<LI>4,000,000 USD is to be paid to ABNAUS4C</LI>
			<LI>6,000,000 USD is to be paid to ABNAUS6F</LI>
		</UL>
		<P>The ultimate beneficiary is ABNANL2A for all USD payments, but 3 different accounts have been specified for settlement.</P>
		<P>For the EUR, ABN pays all EUR to Deutsche, but specifies settlement of the EUR via a debit of ABN's account in EUR with Deutsche.</P>
	</UL>
<UL>
<H2>
<A name="Example 7 - Non-deliverable FX Forward">8 Example 7 - Non-deliverable FX Forward</A>
</H2>
		<P>File: fx_example_7.xml</P>
		<P>On 09 January, 2002, Chase New York and CSFB New York agree to a FX non-deliverable forward contract.  The terms of the contract are:</P>
		<UL>
			<LI>Trade date: 9 January, 2002</LI>
			<LI>Fixing date and time: 9 February, 2002, 14:30 Mumbai time</LI>
			<LI>Rate source: RBIB</LI>
			<LI>Settlement currency: USD</LI>
			<LI>Value date: 13 February, 2002</LI>
			<LI>CSFB has agreed to notionally purchase 434M INR for 10M USD with Chase.</LI>
			<LI>Since the contract is non-deliverable, the computed settlement will occur on the fixing date based upon the differential between the agreed-upon trade rate and the observed spot rate on the fixing date.</LI>
			<LI>Exchange rate equals 43.40 INR per USD.</LI>
		</UL>
		<P>
</P>
	</UL>
<UL>
<H2>
<A name="Example 8 - FX Swap">9 Example 8 - FX Swap</A>
</H2>
		<P>File: fx_example_8.xml</P>
		<P>On 23 January, 2002, Chase New York and Deutsche Frankfurt agree to an FX swap contract.  The terms of the contract are:</P>
		<UL>
			<LI>Trade date: 23 January, 2002</LI>
			<LI>Value date (near leg): 25 January, 2002</LI>
			<LI>Value date (far leg): 25 February, 2002</LI>
			<LI>On January 25, Deutsche pays 10,000,000 GBP to Chase</LI>
			<LI>On January 25, Chase pays 14,800,000 USD to Deutsche</LI>
			<LI>On February 25, Chase pays 10,000,000 GBP to Deutsche</LI>
			<LI>On February 25, Detusche pays 15,000,000 USD to Chase</LI>
			<LI>Exchange rates equal 1.48 on near leg, 1.5 on far leg.</LI>
		</UL>
	</UL>
<UL>
<H2>
<A name="Example 9 - FX OTC Option - European exercise">10 Example 9 - FX OTC Option - European exercise</A>
</H2>
		<P>File: fx_example_9.xml</P>
		<P>On 4 December, 2001, Chase agrees to purchase a standard FX OTC option from ABN Amro.  The terms of the contract are:</P>
		<UL>
			<LI>Trade date: 4 December, 2001</LI>
			<LI>Expiry date: 4 June, 2002</LI>
			<LI>Option buyer: Chase</LI>
			<LI>Option seller: ABN Amro</LI>
			<LI>Exercise style: European</LI>
			<LI>Quote: 75m 6-month AUD Put on 36.9m USD @ strike of 0.4920</LI>
			<LI>Option premium: 36,900 USD</LI>
			<LI>Business center: New York</LI>
			<LI>Cut Name: New York</LI>
		</UL>
	</UL>
<UL>
<H2>
<A name="Example 10 - FX OTC Option - American exercise">11 Example 10 - FX OTC Option - American exercise</A>
</H2>
		<P>File: fx_example_10.xml</P>
		<P>On 4 December, 2001, Chase agrees to purchase a standard FX OTC option from ABN Amro.  The terms of the contract are:</P>
		<UL>
			<LI>Trade date: 4 December, 2001</LI>
			<LI>Expiry date: 4 June, 2002</LI>
			<LI>Option buyer: Chase</LI>
			<LI>Option seller: ABN Amro</LI>
			<LI>Exercise style: American</LI>
			<LI>Quote: 75m 6-month AUD Put on 36.9m USD @ strike of 0.4920</LI>
			<LI>Option premium: 36,900 USD</LI>
			<LI>Business center: New York</LI>
			<LI>Cut Name: New York</LI>
		</UL>
		<P>
</P>
	</UL>
<UL>
<H2>
<A name="Example 11 - Non-deliverable FX OTC Option">12 Example 11 - Non-deliverable FX OTC Option</A>
</H2>
		<P>File: fx_example_11.xml</P>
		<P>On 15 January, 2001, Chase agrees to purchase a non-deliverable FX OTC USD / VEB option from ABN Amro.  The terms of the contract are:</P>
		<UL>
			<LI>Trade date: 15 January, 2001</LI>
			<LI>Expiry date: 9 April, 2001</LI>
			<LI>Expiry time: 10:00 New York time</LI>
			<LI>Value date: 11 April, 2001</LI>
			<LI>Option buyer: Chase</LI>
			<LI>Option seller: ABN Amro</LI>
			<LI>Exercise style: European</LI>
			<LI>Call currency: USD</LI>
			<LI>Call amount: 15,000,000</LI>
			<LI>Put currency: VEB</LI>
			<LI>Put amount: 17,250,000</LI>
			<LI>Strike price: 1.15</LI>
			<LI>Option premium: 372,750 USD</LI>
			<LI>Premium payment: 17 January, 2001</LI>
			<LI>Business center: New York</LI>
			<LI>Settlement currency: USD</LI>
			<LI>Primary rate source: VEB BCV28</LI>
			<LI>Secondary rate source: VEB 01</LI>
		</UL>
	</UL>
<UL>
<H2>
<A name="Example 12 - FX OTC Barrier Option">13 Example 12 - FX OTC Barrier Option</A>
</H2>
		<P>File: fx_example_12.xml</P>
		<P>On 16 August, 2001, DB agrees to purchase a EUR call against USD put barrier option with a knock-in</P>
		<UL>
			<LI>Trade date: 16 August, 2001</LI>
			<LI>Expiry date: 6 February, 2002</LI>
			<LI>Expiry time: 10:00 New York time</LI>
			<LI>Value date: 8 February, 2002</LI>
			<LI>Option buyer: DB</LI>
			<LI>Option seller: Chase</LI>
			<LI>Exercise style: European</LI>
			<LI>Call currency: EUR</LI>
			<LI>Call amount: 5,000,000</LI>
			<LI>Put currency: USD</LI>
			<LI>Put amount: 4,500,000</LI>
			<LI>Strike price: 0.9</LI>
			<LI>Knockin: 0.8975</LI>
			<LI>Reference spot: 0.8935</LI>
			<LI>Option premium: 45,000 USD</LI>
			<LI>Premium payment: 20 August, 2002</LI>
			<LI>Business center: New York</LI>
		</UL>
	</UL>
<UL>
<H2>
<A name="Example 13 - FX OTC Double Barrier Option">14 Example 13 - FX OTC Double Barrier Option</A>
</H2>
		<P>File: fx_example_13.xml</P>
		<P>On 3 January, 2001, DB agrees to purchase a 2-month double knockout FX OTC JPY put / USD call option from Chase  The terms of the contract are:</P>
		<UL>
			<LI>Trade date: 3 January, 2002</LI>
			<LI>Expiry date: 4 March, 2002</LI>
			<LI>Expiry time: 10:00 New York time</LI>
			<LI>Value date: 6 March, 2002</LI>
			<LI>Option buyer: DB</LI>
			<LI>Option seller: Chase</LI>
			<LI>Exercise style: European</LI>
			<LI>Call currency: USD</LI>
			<LI>Call amount: 23,798,191.34</LI>
			<LI>Put currency: JPY</LI>
			<LI>Put amount: 2,500,000,000</LI>
			<LI>Strike price: 105.05</LI>
			<LI>Knockout: 102</LI>
			<LI>Knockout: 115</LI>
			<LI>Option premium: 192,765.35 USD</LI>
			<LI>Premium payment: 7 January, 2002</LI>
			<LI>Business center: New York</LI>
		</UL>
	</UL>
<UL>
<H2>
<A name="Example 14 - FX OTC Digital/Binary Option -- Euro Binary">15 Example 14 - FX OTC Digital/Binary Option -- Euro Binary</A>
</H2>
		<P>File: fx_example_14.xml</P>
		<P>On 12 November, 2001, UBS agrees to purchase a two-week GBP/USD European binary option and pays a premium.  At expiry, if the spot rate is above the trigger rate, UBS receives a payout.</P>
	</UL>
<UL>
<H2>
<A name="Example 15 - FX OTC Digital/Binary Option -- Euro Range Digital">16 Example 15 - FX OTC Digital/Binary Option -- Euro Range Digital</A>
</H2>
		<P>File: fx_example_15.xml</P>
		<P>On 12 November, 2001, UBS agrees to purchase a two-week GBP/USD European range binary option and pays a premium.  At expiry, if below the higher trigger rate and above the lower trigger rate, UBS receives a payout.</P>
	</UL>
<UL>
<H2>
<A name="Example 16 - FX OTC Digital/Binary Option -- One-Touch">17 Example 16 - FX OTC Digital/Binary Option -- One-Touch</A>
</H2>
		<P>File: fx_example_16.xml</P>
		<P>On 12 November, 2001, UBS agrees to purchase a two-week GBP/USD one-touch option and pays a premium.  At any time before expiry, if the spot rate is above the trigger rate, UBS receives a payout, but this payout is deferred until the value date of the option.</P>
	</UL>
<UL>
<H2>
<A name="Example 17 - FX OTC Digital/Binary Option -- No-Touch">18 Example 17 - FX OTC Digital/Binary Option -- No-Touch</A>
</H2>
		<P>File: fx_example_17.xml</P>
		<P>On 12 November, 2001, UBS agrees to purchase a two-week GBP/USD no-touch option and pays a premium.  If the spot rate remains below the trigger rate at all times until expiry, UBS receives a payout.</P>
	</UL>
<UL>
<H2>
<A name="Example 18 - FX OTC Digital/Binary Option -- Double One-Touch">19 Example 18 - FX OTC Digital/Binary Option -- Double One-Touch</A>
</H2>
		<P>File: fx_example_18.xml</P>
		<P>On 12 November, 2001, UBS agrees to purchase a two-week GBP/USD double one-touch option and pays a premium.  UBS receives a payout at maturity if the spot rate has crossed either trigger rate at some time during the lifetime of the option.</P>
	</UL>
<UL>
<H2>
<A name="Example 19 - FX OTC Digital/Binary Option -- Double No-Touch">20 Example 19 - FX OTC Digital/Binary Option -- Double No-Touch</A>
</H2>
		<P>File: fx_example_19.xml</P>
		<P>On 12 November, 2001, UBS agrees to purchase a two-week GBP/USD double no-touch option and pays a premium.  If the spot rate remains below the upper trigger rate and above the lower trigger rate at all times until expiry, UBS receives a payout.</P>
	</UL>
<UL>
<H2>
<A name="Example 20 - FX OTC Average Rate Option with Parametric Schedule">21 Example 20 - FX OTC Average Rate Option with Parametric Schedule</A>
</H2>
		<P>File: fx_example_20.xml</P>
		<P>On 16 August, 2001, DB agrees to purchase an average rate option from Chase and pays a premium.  The terms of the contract are:</P>
		<UL>
			<LI>Trade date: 16 August, 2001</LI>
			<LI>Expiry date:</LI>
			<LI>Option buyer: DB</LI>
			<LI>Option seller: Chase</LI>
			<LI>Put: 5,750,000 MXN</LI>
			<LI>Call: 585,539.71 USD</LI>
			<LI>Rate source: BNBX</LI>
			<LI>Observation start date: 1 November, 2001</LI>
			<LI>Observation end date: 30 November, 2001</LI>
			<LI>Observation frequency: Daily, all business days for each currency</LI>
			<LI>
</LI>
		</UL>
	</UL>
<UL>
<H2>
<A name="Example 21 - FX OTC Average Rate Option with Specific Date Schedule">22 Example 21 - FX OTC Average Rate Option with Specific Date Schedule</A>
</H2>
		<P>File: fx_example_21.xml</P>
		<P>This example is identical to Example 20.  Instead of using a parametric frequency (e.g., daily), each specific observation date has been specified.  All weighting factors are 1.0, since all rates would be weighted evenly when the average rate is computed upon expiry.</P>
	</UL>
<UL>
<H2>
<A name="Example 22 - Straddle (sample usage of Strategy)">23 Example 22 - Straddle (sample usage of Strategy)</A>
</H2>
		<P>File: fx_example_22.xml</P>
		<P>On 20 November 2001, Chase agrees to purchase a straddle from ABN Amro.  A straddle consists of buying a call and a put for the same currency pair, at the same strike price.</P>
		<P>This contains two instances of the fxSimpleOption structure within strategy.  Note that this is used when a single trade reference number is desired.</P>
	</UL>
<UL>
<H2>
<A name="Example 23 - Delta Hedge (sample usage of Strategy)">24 Example 23 - Delta Hedge (sample usage of Strategy)</A>
</H2>
		<P>File: fx_example_23.xml</P>
		<P>On 4 December, 2001, Chase agrees to purchase an FX OTC European option from ABN Amro.  At the same time, they agree to hedge their FX spot risk by doing a FX spot transaction.  This is all part of a single trade strategy.</P>
	</UL>
</BODY>
</HTML>
