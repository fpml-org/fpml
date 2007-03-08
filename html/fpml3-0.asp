<%response.buffer=true%>
<html>
<head>
<TITLE>Specifications - FpML Financial Products Markup Language</TITLE>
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
<H1 ALIGN="LEFT">FpML Financial product Markup Language<br>Working Draft 30 January 2002</H1>
<H2 ALIGN="LEFT">Version:
			3.0<br>
</H2>
<H4 ALIGN="LEFT">This version:
			<i>http://www.fpml.org/spec/2002/wd-fpml-3-0-2002-01-30</i>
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
<UL>1 <A href="#STATUS OF THIS DOCUMENT:">STATUS OF THIS DOCUMENT:</A>
</UL>
<UL>2 <A href="#OTHER DOCUMENTATION">OTHER DOCUMENTATION</A>
</UL>
<UL>3 <A href="#WORKING GROUP MEMBERS AND ACKNOWLEDGEMENTS:">WORKING GROUP MEMBERS AND ACKNOWLEDGEMENTS:</A>
<UL>3.1 <A href="#FX Working Group">FX Working Group</A>
</UL>
<UL>3.2 <A href="#IRD Products Working Group">IRD Products Working Group</A>
<UL>3.2.1 <A href="#Working Group Guests">Working Group Guests</A>
</UL>
</UL>
</UL>
<UL>4 <A href="#INTRODUCTION">INTRODUCTION</A>
</UL>
<UL>5 <A href="#SCOPE">SCOPE</A>
<UL>5.1 <A href="#IRD Scope">IRD Scope</A>
</UL>
<UL>5.2 <A href="#FX Scope">FX Scope</A>
</UL>
<UL>5.3 <A href="#Architecture Framework">Architecture Framework</A>
</UL>
</UL>
<UL>6 <A href="#PRODUCT ARCHITECTURE OVERVIEW">PRODUCT ARCHITECTURE OVERVIEW</A>
<UL>6.1 <A href="#Introduction">Introduction</A>
</UL>
<UL>6.2 <A href="#Component Framework">Component Framework</A>
</UL>
<UL>6.3 <A href="#Overview of Core Trade Components">Overview of Core Trade Components</A>
<UL>6.3.1 <A href="#The Trade Component">The Trade Component</A>
<UL>6.3.1.1 <A href="#tradeHeader">tradeHeader</A>
</UL>
<UL>6.3.1.2 <A href="#product">product</A>
</UL>
<UL>6.3.1.3 <A href="#party">party</A>
</UL>
<UL>6.3.1.4 <A href="#otherPartyPayment">otherPartyPayment</A>
</UL>
</UL>
<UL>6.3.2 <A href="#The Product Component">The Product Component</A>
</UL>
<UL>6.3.3 <A href="#The Strategy Component">The Strategy Component</A>
</UL>
</UL>
<UL>6.4 <A href="#Coding Schemes">Coding Schemes</A>
</UL>
</UL>
<UL>7 <A href="#CHARACTER ENCODING AND CHARACTER REPERTOIRE">CHARACTER ENCODING AND CHARACTER REPERTOIRE</A>
<UL>7.1 <A href="#Character Encoding">Character Encoding</A>
</UL>
<UL>7.2 <A href="#Character Repertoire">Character Repertoire</A>
</UL>
</UL>
<UL>8 <A href="#INTEREST RATE DERIVATIVE PRODUCT ARCHITECTURE">INTEREST RATE DERIVATIVE PRODUCT ARCHITECTURE</A>
<UL>8.1 <A href="#Interest Rate Swap">Interest Rate Swap</A>
</UL>
<UL>8.2 <A href="#Forward Rate Agreement">Forward Rate Agreement</A>
</UL>
<UL>8.3 <A href="#Option Components">Option Components</A>
<UL>8.3.1 <A href="#European Exercise">European Exercise</A>
</UL>
<UL>8.3.2 <A href="#American Exercise">American Exercise</A>
</UL>
<UL>8.3.3 <A href="#Bermudan Exercise">Bermudan Exercise</A>
</UL>
<UL>8.3.4 <A href="#Early Termination Provision">Early Termination Provision</A>
</UL>
<UL>8.3.5 <A href="#Cancelable Provision">Cancelable Provision</A>
</UL>
<UL>8.3.6 <A href="#Extendible Provision">Extendible Provision</A>
</UL>
<UL>8.3.7 <A href="#Swaption">Swaption</A>
</UL>
<UL>8.3.8 <A href="#Cap / Floor">Cap / Floor</A>
</UL>
</UL>
<UL>8.4 <A href="#Cash Settlement">Cash Settlement</A>
</UL>
</UL>
<UL>9 <A href="#FX PRODUCT ARCHITECTURE">FX PRODUCT ARCHITECTURE</A>
<UL>9.1 <A href="#Foreign Exchange Spot and Forward">Foreign Exchange Spot and Forward</A>
</UL>
<UL>9.2 <A href="#Foreign Exchange Swap">Foreign Exchange Swap</A>
</UL>
<UL>9.3 <A href="#Foreign Exchange Simple Option">Foreign Exchange Simple Option</A>
</UL>
<UL>9.4 <A href="#Foreign Exchange Barrier Option">Foreign Exchange Barrier Option</A>
</UL>
<UL>9.5 <A href="#Foreign Exchange Binary and Digital Options">Foreign Exchange Binary and Digital Options</A>
</UL>
<UL>9.6 <A href="#Foreign Exchange Average Rate Option">Foreign Exchange Average Rate Option</A>
</UL>
<UL>9.7 <A href="#Trade Strategies">Trade Strategies</A>
</UL>
</UL>
<UL>
<H2>
<A name="STATUS OF THIS DOCUMENT:">1 STATUS OF THIS DOCUMENT:</A>
</H2>
		<P>This is the FpML Version 3.0 Working Draft for review by the public and by FpML members and working groups.  It is a draft document and may be updated, replaced or obsoleted by other documents at any time.  It is inappropriate to use FpML Working Drafts as reference material or to cite them as other than "work in progress". There will be a subsequent release of this working draft to include Equity Derivative Products.  This is work in progress and does not imply endorsement by the FpML.</P>
		<P>The Interest Rate Derivatives (IRD) and FX Products Working Groups encourage reviewing organizations to provide feedback as early as possible.  Comments on this document should be sent via e-mail to fpml-issues@yahoogroups.com.  An archive of the comments is available at </P>
		<P>Public discussion of FpML takes place on the FpML Discussion List at:</P>
		<P>
<A HREF="http://groups.yahoo.com/group/fpml-discuss">http://groups.yahoo.com/group/fpml-discuss</A>
</P>
		<P>A list of current FpML Recommendations and other technical documents can be found at </P>
		<P>
<A HREF="http://www.fpml.org/spec">http://www.fpml.org/spec</A>
</P>
		<P>While implementation experience reports are welcomed, the IRD and FX Products Working Groups will not allow early implementation to constrain its ability to make changes to this specification prior to final release.</P>
		<P>This document has been produced as part of the FpML Version 3.0 activity and is part of the Standards Approval Process.</P>
	</UL>
<UL>
<H2>
<A name="OTHER DOCUMENTATION">2 OTHER DOCUMENTATION</A>
</H2>
		<P>
<A HREF="dataDictionary.asp">Data Dictionary</A>
</P>
		<P>
<A HREF="schemeDefinitions.asp">Scheme Definitions</A>
</P>
		<P>
<A HREF="main-componentDefinitions.asp">Main Component Definitions</A>
</P>
		<P>
<A HREF="shared-componentDefinitions.asp">Shared Component Definitions</A>
</P>
		<P>
<A HREF="ird-componentDefinitions.asp">Interest Rate Component Definitions</A>
</P>
		<P>
<A HREF="fx-componentDefinitions.asp">FX Component Definitions</A>
</P>
		<P>
<A HREF="fx-Examples.asp">FX Example Documents</A>
</P>
		<P>
<A HREF="ird-Examples.asp">IRD Example Documents</A>
</P>
	</UL>
<UL>
<H2>
<A name="WORKING GROUP MEMBERS AND ACKNOWLEDGEMENTS:">3 WORKING GROUP MEMBERS AND ACKNOWLEDGEMENTS:</A>
</H2>
		<P>This document was produced by the following working groups:</P>
		
		
	<UL>
<H3>
<A name="FX Working Group">3.1 FX Working Group</A>
</H3>
			<UL>
				<LI>Rick Schumacher (Wall Street Systems), chair</LI>
				<LI>Lee Buck (Morgan Stanley)</LI>
				<LI>Fred Burge (JP Morgan Chase)</LI>
				<LI>Marcello Davanzo (KPMG)</LI>
				<LI>Alexander Ernst (RiskTrak Financial)</LI>
				<LI>Gary Goldberg (FXPress)</LI>
				<LI>Rahul Gupta (FXAll)</LI>
				<LI>Lee Haines (Reuters)</LI>
				<LI>Richard Hall (Evolution)</LI>
				<LI>Antoine Hurstel (BNP Paribas)</LI>
				<LI>Bruce Kenney (Mizuho Capital Markets)</LI>
				<LI>Dan Kolner (UBS Warburg)</LI>
				<LI>Anna Lukasiak (Goldman Sachs)</LI>
				<LI>Tim Madeley (Cognotec)</LI>
				<LI>Francoise Massin (SWIFT)</LI>
				<LI>Donna McCollum (SunGard Trading Systems)</LI>
				<LI>Ned Micelli (Reuters)</LI>
				<LI>Justin Oglethorpe (Citigroup)</LI>
				<LI>Hugues Planzol (BNP Paribas)</LI>
				<LI>Frank Smith (Atriax)</LI>
				<LI>Gavin Smith (RCP Consultants)</LI>
				<LI>Bill Specht (Currenex)</LI>
				<LI>Tony Spraggs (Reuters)</LI>
				<LI>Viral Tolat (Integral)</LI>
				<LI>Jayesh Vira (SunGard Trading Systems)</LI>
			</UL>
		</UL>
<UL>
<H3>
<A name="IRD Products Working Group">3.2 IRD Products Working Group</A>
</H3>
			<UL>
				<LI>Steven Lord (UBS Warburg), chair</LI>
				<LI>Guy Gurden (SwapsWire), previous chair</LI>
				<LI>Andrew Addison (Merrill Lynch)</LI>
				<LI>Ariane Athalie (BNP Paribas)</LI>
				<LI>Owen Bugge (Blackbird)</LI>
				<LI>Marisol Collazo (Mizuho Capital Markets)</LI>
				<LI>Marie-Paule Dumont (S.W.I.F.T.)</LI>
				<LI>Alexander Ernst (RiskTrak Financial)</LI>
				<LI>Tom Fahy (Goldman Sachs)</LI>
				<LI>Doug Gallager (Reval.com)</LI>
				<LI>Mark Golding (JPMorgan)</LI>
				<LI>David Gorans (BNP Paribas)</LI>
				<LI>Paul Hoskins (Barclays Capital)</LI>
				<LI>Saleem Huda (Algorithmics)</LI>
				<LI>Vlad Iordanov (FinTrack Systems)</LI>
				<LI>Keri Jackson (Cygnifi)</LI>
				<LI>Sathy Kovvali (Citigroup)</LI>
				<LI>Philippe Negri (SunGard Trading And Risk Systems)</LI>
				<LI>Michael North (Reuters)</LI>
				<LI>Henry Teng (UBS Warburg)</LI>
				<LI>Ian Thomas(Credit Suisse First Boston)</LI>
				<LI>Patrick Treanor (Wall Street Systems)</LI>
				<LI>Olga Urrutia (S.W.I.F.T.)</LI>
				<LI>James Williams (Deutsche Bank)</LI>
				<LI>Barry Witkow (Treasury Connect)</LI>
				<LI>Chuck Witter (Bank of America)</LI>
			</UL>
			
		<UL>
<H4>
<A name="Working Group Guests">3.2.1 Working Group Guests</A>
</H4>
				<UL>
					<LI>Nicholas Davies (Cygnifi)</LI>
				</UL>
			</UL>
</UL>
</UL>
<UL>
<H2>
<A name="INTRODUCTION">4 INTRODUCTION</A>
</H2>
		<P>The Financial Products Markup Language (FpML) is a protocol enabling e-commerce activities in the field of financial derivatives.  The development of the standard, controlled by FpML, will ultimately allow the electronic integration of a range of services, from electronic trading and confirmations to portfolio specification for risk analysis.  All types of over-the-counter (OTC) derivatives will, over time, be incorporated into the standard. FpML 3.0 covers FX and Interest Rate Derivatives.</P>
		<P>FpML is an application of XML, an internet standard language for describing data shared between computer applications.</P>
	</UL>
<UL>
<H2>
<A name="SCOPE">5 SCOPE</A>
</H2>
		<P>The scope of FpML 3.0 includes the FpML 2.0 work done by the IRD Products Working Group together with work done on FX and Equity Derivatives products. The Equity derivatives work will be incorporated into a later release of FpML 3.0 Working Draft.</P>
		
		
		
	<UL>
<H3>
<A name="IRD Scope">5.1 IRD Scope</A>
</H3>
			<P>The scope of the IRD Products Working Group, with respect to extending the FpML 1.0 product definitions, is to complete definitions for the following new products and features:</P>
			<UL>
				<LI>Interest Rate Cap</LI>
				<LI>Interest Rate Floor</LI>
				<LI>Interest Rate Swaption (European, Bermudan and American Styles; Cash and Physical Settlement)	</LI>
				<LI>Extendible and Cancelable Interest Rate Swap Provisions</LI>
				<LI>Mandatory and Optional Early Termination Provisions for Interest Rate 	Swaps</LI>
				<LI>FX Resetable Cross-Currency Swap</LI>
			</UL>
			<P>Current capabilities of the FpML Version 1.0 specification to support Basis Swaps will also be reviewed.</P>
			<P>Outside the scope of the Working Group are the following:</P>
			<UL>
				<LI>Definition of business processes that might result in the trade content defined here being transmitted between parties. The definition of these processes and resulting messages is expected to be covered by the work of other FpML Working Groups.</LI>
				<LI>Definition of reference data related to the counterparty such as settlement instructions, location and contact details. It was agreed that this static data did not belong in each instance of an FpML document and would most likely be stored in central or distributed repositories and referenced from within the document. Specification or design of such repositories is also beyond the scope of the Working Group. Since identification of parties is an essential requirement of a trade content definition, the FpML Consortium has decided, to continue in this release, to identify parties using the ISO standard bank identifier code (BIC). S.W.I.F.T. is the designated registration authority for the assignment of BIC codes. Although this is the recommended identification scheme for parties wishing to use FpML for inter-firm communication , the FpML architecture supports the use and identification of alternative coding schemes through the Schemes mechanism.</LI>
			</UL>
		</UL>
<UL>
<H3>
<A name="FX Scope">5.2 FX Scope</A>
</H3>
			<P>The FX Products Working Group will extend the current FpML standard and will deliver a specification for the following FX products:</P>
			<UL>
				<LI>FX Spot</LI>
				<LI>FX Forward (including non-deliverable forwards, or NDFs)</LI>
				<LI>FX Swap</LI>
				<LI>FX OTC Options (at a minimum, European and American options)</LI>
				<LI>Option Strategies (multiple simple options)</LI>
			</UL>
			<P>The Working Group will evaluate the Citigroup / UBS Warburg proposals and other proposals that are deemed appropriate in order to formulate the deliverable specification.  In addition to the specification itself, tasks of the Working Group will include:</P>
			<UL>
				<LI>In conjunction with the IRD and Equity Derivatives Product Working Groups, define a packaging of the DTDs to allow multiple asset classes to coexist with the specification;</LI>
				<LI>Ensure that the resulting DTDs and coding schemes are published to the FpML web site once approved.</LI>
			</UL>
			<P>The Working Group will assess the current climate within the Foreign Exchange market to determine whether the definition of trade content is acceptable.  There are various opinions being expressed that may lead to working closely with the Business Messaging and Architecture (BMA) Working Group to determine if more of the "life cycle" of a trade must be addressed (i.e., trade negotiation, trade settlement).</P>
			<P>The Working Group will prepare and conduct a survey amongst member firms (plus potentially other institutions) to determine the types and volumes of various styles of "exotic" FX OTC options as well as other types of FX instruments (e.g., fixing order, time options).  The results of the survey will be presented to the FpML Board to enable them to determine the priority for further FpML FX product coverage.  An external firm may be engaged to help with the logistics of conducting the survey and to address confidentiality concerns surrounding the data.</P>
			<P>The group deliverables will be in the form of DTDs, sample XML and associated documentation.	</P>
		</UL>
<UL>
<H3>
<A name="Architecture Framework">5.3 Architecture Framework</A>
</H3>
			<P>The Products Working Groups have developed FpML 3.0 within the FpML Architecture Version 1.0 framework defined by the Architecture Working Group.  Their recommendations covered:</P>
			<UL>
				<LI>XML tools for editing and parsing</LI>
				<LI>XML namespace usage within FpML</LI>
				<LI>FpML versioning methodology</LI>
				<LI>FpML content model - a new style for representing the FpML Document Type Definition (DTD)</LI>
				<LI>FpML referencing methodology, including guidelines for referencing coding schemes.</LI>
			</UL>
		</UL>
</UL>
<UL>
<H2>
<A name="PRODUCT ARCHITECTURE OVERVIEW">6 PRODUCT ARCHITECTURE OVERVIEW</A>
</H2>
		
		
		
		
	<UL>
<H3>
<A name="Introduction">6.1 Introduction</A>
</H3>
			<P>FpML incorporates a significant level of structure, rather than being a 'flat' representation of data.  This structuring is achieved through the grouping of related elements describing particular features of a trade into components.  Components can both contain, and be contained by, other components.</P>
			<P>An alternative approach would have been to collect all the required elements in a single large component representing a product or trade.  A flat structure of this kind would capture all the relevant information concisely but would also constrain the model in two important respects, namely, ease of implementation and extensibility.</P>
			<P>Grouping related elements into components makes it easier to validate that the model is correct, that it is complete and that it doesn't contain redundancy.  This is true, both from the perspective of readability to the human eye, and also from the perspective of processing services.  Processing services that do not need all the information in a trade definition can isolate components and be sure that the complete set of elements required, and only the elements required, is available for the particular process in hand.</P>
			<P>Components additionally serve as the building blocks for a flexible and extensible model.  Generally speaking, the complexity of financial products is a result of combining a few simple ideas in a variety of different ways.  The component structure supports a trade content definition that is flexible enough to represent the wide variation of features found in traded financial instruments.</P>
			<P>It should be noted that the application of the guiding principles of extensibility and ease of use has resulted in a different approach with regard to the forward rate agreement.  Because this product is straightforward, commoditized and unlikely to develop further, the advantage to be gained from the extensive use of components is outweighed by the concision of a single component.</P>
		</UL>
<UL>
<H3>
<A name="Component Framework">6.2 Component Framework</A>
</H3>
			<P>The optimum level of granularity is important to FpML.  FpML separates the elements which collectively describe a feature of a product or trade into a separate component with each component serving a particular semantic purpose.  Every grouping of elements in FpML is regarded as a component and each component is regarded as a container for the elements that describe that component.  In the majority of cases each component will contain a mixture of other components and primitive elements, e.g. a date or string, that collectively describe the features of the component.  Components are typically represented in the FpML Document Type Definition (DTD) as XML entities.</P>
 			<P>Generally speaking, the lower level a component is, the more re-usable it will be.  FpML makes use of a number of primitive entity components that describe the basic building blocks of financial products, for example, FpML_Money, FpML_AdjustableDate, FpML_BusinessCenters, FpML_Interval, FpML_BusinessDayAdjustments etc.  These primitive components are re-used in different business contexts.</P>
			<P>Primitive components are contained in higher level components that describe the features of particular products.  For this reason these higher level components will tend not to be re-usable to the same extent. Examples within the definition of swapStream are the components required to construct schedules of dates such as calculationPeriodDates, resetDates and paymentDates.  However, it should not be inferred from this that any fundamental distinction is drawn between components in usage or structure. </P>
		</UL>
<UL>
<H3>
<A name="Overview of Core Trade Components">6.3 Overview of Core Trade Components</A>
</H3>
			
			
			
		<UL>
<H4>
<A name="The Trade Component">6.3.1 The Trade Component</A>
</H4>
				<P>The trade is the top-level component within the root element FpML.  A trade is an agreement between two parties to enter into a financial contract and the trade component in FpML contains the economic information necessary to execute and confirm that trade.  A trade contains four components: tradeHeader, product (an abstract concept), party (two or more instances) and otherPartyPayment (zero or more instances). </P>
				<IMG SRC="images\intro_FpML.gif">
				
				
				
				
			<UL>
<H5>
<A name="tradeHeader">6.3.1.1 tradeHeader</A>
</H5>
					<P>The information within tradeHeader will be common across all types of trade regardless of product.  In FpML 2.0 this contains the trade date, party trade identifiers and any calculation agent references.</P>
					<IMG SRC="images\intro_TradeHeader.gif">
				</UL>
<UL>
<H5>
<A name="product">6.3.1.2 product</A>
</H5>
					<P>Product is an abstract concept in FpML and an actual product element is not used. Instead, one of the FpML products (bulletPayment, capFloor, fra, swap, swaption or strategy) will appear directly under trade. </P>
				</UL>
<UL>
<H5>
<A name="party">6.3.1.3 party</A>
</H5>
					<P>The party component holds information about a party involved in the trade.  The parties involved will be the principals to the trade and potentially additional third parties such as a broker.  For this release, this component is restricted to party identification.</P>
					<P>It should be noted that an FpML document is not 'written' from the perspective of one particular party, i.e. it is symmetrical with respect to the principal parties.  The particular role that a party plays in the trade, e.g. buyer, seller, stream payer/receiver, fee payer/receiver, is modeled via the use of references from the component where the role is identified to the party component.</P>
					<IMG SRC="images\intro_Party.gif">
				</UL>
<UL>
<H5>
<A name="otherPartyPayment">6.3.1.4 otherPartyPayment</A>
</H5>
					<P>This component contains additional payments such as brokerage paid to third parties which are not part of the economics of a trade itself.</P>
					<IMG SRC="images\intro_OtherPartyPayment.gif">
				</UL>
</UL>
<UL>
<H4>
<A name="The Product Component">6.3.2 The Product Component</A>
</H4>
				<P>The product component specifies the financial instrument being traded.  This component captures the economic details of the trade.  Because of the complexity of the OTC Interest Rate Derivatives domain that FpML 2.0 covers, composing these products from various building blocks is a key aspect of the design approach.</P>
				<P>FpML 1.0 focused on the instrument definitions for interest rate swaps (including cross currency swaps) and forward rate agreements.  For that initial release, a trade was restricted to containing only a single product definition. In FpML 2.0 product strategy has been introduced which allows more than one product within a trade.  In FpML 2.0 the instrument definition has been extended to include options.</P>
			</UL>
<UL>
<H4>
<A name="The Strategy Component">6.3.3 The Strategy Component</A>
</H4>
				<P>This component allows the structuring of trade by combining any number fo products within a strategy. This component makes use of a composition pattern since strategy itself is a product. This means that strategies can themselves contain strategies.</P>
				<IMG SRC="images\intro_Strategy.gif">
			</UL>
</UL>
<UL>
<H3>
<A name="Coding Schemes">6.4 Coding Schemes</A>
</H3>
			<P>A necessary feature of a portable data standard is both an agreed set of elements and an agreed set of permissible values (the value domain) for those elements.  An FpML document exchanged between two parties would not be mutually understandable if either or both of the parties used internal or proprietary coding schemes to populate elements.</P>
			<P>Reference data can originate from various sources and the range of permitted values may be more or less extensive.  The dayCountFraction is an example of an element with a limited set of permissible values with well-defined meanings.  The range of permitted values comes from several sources including ISDA and AFB definitions.  However, the currency element is an example of where the list of permitted values is more extensive and the coding scheme reference is to a well-known standard, in this case ISO 4217.</P>
			<P>In FpML 1.0 the recommended domain for party identification is a valid bank identifier code (BIC).  The BIC is an ISO standard, ISO 9362.  S.W.I.F.T. is the designated registration authority for the assignment of BIC codes.</P>
			<P>One possible means of identifying value domains would have been to include the domain of permitted values within the DTD.  This solution has been rejected for two reasons.  Firstly, in many cases the scope of permitted values is extensive, most obviously with party identifiers, and this would make the standard unnecessarily bulky.  Secondly, although there are varying degrees of stability, all value domains are subject to change and including them in the DTD would have necessitated a new version of FpML each time a value domain changed.</P>
			<P>For these reasons, FpML uses Schemes to identify the permitted values for an element.  In each case, the reference Scheme will be identified by a URI.  The URI will either identify a well-known external standard such as ISO 4217, or where no well-established standard exists, an FpML standard.  FpML 1.0 includes provision for a default Scheme and the facility to override the default Scheme at an element level.  In both cases, no values are included for the URI in the DTD in order to avoid coding either particular Schemes, or particular versions of Schemes, into FpML.  For the same reason, the URI quoted in an FpML document for a Scheme that is FpML controlled will include a date and version in order to identify the particular version referenced.</P>
			<P>It should be noted that the Scheme approach adopted by FpML does not allow validation of the values within the DTD.  It will be the responsibility of the applications that implement FpML to validate that the contents of an element conform to the specified Scheme.</P>
			<P>For further details on the architectural framework behind Schemes, refer to the FpML Architecture Version 1.0 document.</P>
		</UL>
</UL>
<UL>
<H2>
<A name="CHARACTER ENCODING AND CHARACTER REPERTOIRE">7 CHARACTER ENCODING AND CHARACTER REPERTOIRE</A>
</H2>
		
		
	<UL>
<H3>
<A name="Character Encoding">7.1 Character Encoding</A>
</H3>
			<P>Producers of FpML documents intended for interchange with other parties must encode such documents using either UTF-8 or UTF-16.  Consumers of FpML documents must be able to process documents encoded using UTF-8, as well as documents encoded using UTF-16.  For more information, see </P>
		</UL>
<UL>
<H3>
<A name="Character Repertoire">7.2 Character Repertoire</A>
</H3>
			<P>FpML element content, as well as values of the FpML id and href attributes, may use any valid XML characters.  For more information, see</P>
		</UL>
</UL>
<UL>
<H2>
<A name="INTEREST RATE DERIVATIVE PRODUCT ARCHITECTURE">8 INTEREST RATE DERIVATIVE PRODUCT ARCHITECTURE</A>
</H2>
		
			
		
		
	<UL>
<H3>
<A name="Interest Rate Swap">8.1 Interest Rate Swap</A>
</H3>
			<P>A swap component contains one or more instances of the swapStream component, zero or more instances of the additionalPayment component together with an optional cancelableProvision component,an optional extendibleProvision component and an optional earlyTerminationProvision component.  A swapStream contains the elements required to define an individual swap leg.</P>
			<P>Within an FpML swap there is no concept of a swap header. Details of payment flows are defined within swapStreams which each contain their own independent  parameters. There can also be additionalPayment elements that contain fees. The additionalPayment component is identical to the otherPartyPayment component shown above.</P>
			<P>FpML 2.0 adds option related features. These include cancelable, extendible swaps and early termination provisions. Combining these together with swaptions into a single component was considered but rejected in favour of identifying the different option types with their own components. This provided more clarity and allowed for easier combination of the different options into a single trade. As such a swap can contain a cancelableProvision, extendibleProvision and an earlyTerminationProvision. All these components are very similar (and similar to the swaption component), re-use is achieved by using shared entities within each of the components.</P>
			<IMG SRC="images\intro_Swap.gif">
			<P>FpML supports two representations of a swap stream; a parametric representation, and a cashflows representation.  The parametric representation is designed to capture all the economic information required regarding dates, amounts and rates to allow trade execution and confirmation.  The parametric representation is mandatory.  The cashflows representation specifies an optional additional description of the same stream. The main purpose of this is to allow the inclusion of adjusted dates within an FpML representation of a trade. It can also be used to represent adhoc trades not achievable by easy manipulation of the parameters of a stream (i.e. by changing the adjusted dates). This would lead to the cashflows not matching those generated by the parameters (see more discussion later) and would also render the representation of the trade unsuitable for a confirmation. The spirit of FpML is that such manipulation of cashflows would be achieved by splitting a single stream into a number of streams though it is recognized that this may be impractical in some systems.</P>
			<P>The cashflows representation is not self contained as it relies on certain information contained within the stream's parametric definition.  The elements required from the parametric definition to complete the cashflows representation are:</P>
			<P>The following elements and their sub-elements within the calculationPeriodAmount element:</P>
			<UL>
				<LI>floatingRateIndex</LI>
				<LI>indexTenor</LI>
				<LI>rateTreatment</LI>
				<LI>finalRateRounding</LI>
				<LI>averagingMethod</LI>
				<LI>negativeInterestRateTreatment</LI>
				<LI>dayCountFraction</LI>
				<LI>discounting</LI>
				<LI>compoundingMethod.</LI>
			</UL>
			<P>The following elements and their sub-elements within the stubCalculationPeriodAmount element:</P>
			<UL>
				<LI>floatingRateIndex</LI>
				<LI>indexTenor.</LI>
			</UL>
			<P>The inclusion of the cashflows representation is intended to support Application integration.  For example, a financial institution may have one application that captures trade parameters and constructs the trade schedules and then publishes the result for use by other applications.  In this case it may be either undesirable, or impossible, for each of the subscribing applications to store and calculate schedules.</P>
			<P>The flexibility of the cashflows representation also allows payment and calculation schedules which can not be fully represented by the parametric description.  If this situation arises, the mandatory parametric data should still be included in the document and the flag cashflowsMatchParameters should contain the value false to indicate that it is not possible to generate the cashflows from this parametric data. The setting of this flag to true means that the cashflows can be regenerated at any time without loss of information.</P>
			<P>Parties wishing to take advantage of the facility for specifying cashflows which are inconsistent with the parametric representation will need to specify additional rules for how the parametric representation should be processed.  This applies to both the creation of the parametric data as well as its interpretation.</P>
			<P>The cashflows representation specifies adjusted dates, that is, dates that have already been adjusted for the relevant business day convention using the relevant set of business day calendars (lists of valid business days for each business center).  The FpML standard does not specify the source of these business day calendars.  This may lead applications to generate differing cashflow representations from the same parametric representation if they use different business day calendars.  The use of adjusted dates also produces schedules that are only valid at a particular instance of time.  Additional holidays for a business center may subsequently be introduced that would result in changes to the adjusted dates, which would not be reflected in the cashflows representation.</P>
			<P>Analogous to cashflows being used to represent adjusted dates, with the addition of options it was important to be able to represented the adjusted dates associated with an option. Thus, where appropriate, a component includes an optional element to represent a schedule of adjusted dates for the option. Such a schedule would include details of adjusted dates such as adjusted exercise dates and cash settlement dates.</P>
			<P>In general, an interest rate swap will be a swap with a fixed leg and a floating leg, two floating legs, or two fixed legs.  However, certain types of trades may contain more than two legs.  FpML does not restrict the number of legs that may be defined.  From a modeling perspective, FpML does not distinguish between a swap leg referencing a fixed rate and a swap leg referencing a floating rate, the difference being indicated by the existence, for example, of the resetDates component in a floating rate leg.</P>
			<P>The structure of a swapStream is shown diagrammatically below:</P>
			<IMG SRC="images\intro_SwapStream.gif">
			<P>The components within a swapStream cannot be randomly combined and cannot be thought of as existing in their own right; they only make sense in the given context and in relationship to other components within the swapStream container.</P>
			<P>In FpML, the schedule of dates within a swapStream is based around the calculationPeriodDates component.  The definition of a calculation period in FpML differs in some respects from the International Swaps and Derivatives Association (ISDA) definition of Calculation Period.  In the case of a trade involving compounding, ISDA introduces the concept of a Compounding Period, with several Compounding Periods contributing to a single Calculation Period.  The FpML calculation period is equivalent to the ISDA definition of Compounding Period when compounding is applicable, i.e. the calculation period frequency will correspond to the compounding frequency.  An FpML calculation period is directly comparable to the ISDA defined Calculation Period when only one calculation period contributes to a payment.</P>
			<P>The other date components within swapStream are related to the calculationPeriodDates component.  The paymentDates and resetDates components contain the information necessary to construct a schedule of payment and reset dates relative to the calculation period dates.</P>
			<P>FpML uses the ISDA Floating Rate Option to specify the floating rate being observed. This scheme was used rather than attempting to parameterize into elements because although most floating rate indices are defined fully by a standard set of parameters (namely index, currency and fixing source) there are sometimes other details including fixing offsets and formulas. This approach allows for more flexibility in adding new floating rate indices without having to introduce new elements, although this comes at the expense of a self contained definition within the standard.</P>
			<P>The information relating to amounts and rates is collected in the calculationPeriodAmount and stubCalculationPeriodAmount components. FpML 2.0 has introduced fxLinkedNotionalSchedule as an alternative to notionalSchedule for defining notionals. This allows for the definition of FX Resetable trades by allowing for the notional of a stream to be linked to notionals from another stream by way of the spot fx rate.</P>
			<P>Certain swapStream components are designated as being optional (although it would be more accurate to say that they are conditional).  Thus a fixed rate stream never includes a resetDates component, but this is required for a floating rate stream.  Similarly, the stubCalculationPeriodAmount component will be required if the swap leg has either an initial or final stub, or indeed both, but should otherwise not be specified.  The principalExchanges component is required in the case of cross currency swaps or other types of swap involving exchanges of principal amounts.</P>
			<P>The payerPartyReference and receiverPartyReference elements indicate which party is paying and which receiving the stream payments.  This is done by referencing the appropriate party within the party component.</P>
			<P>The detailed structures within the swapStream are shown diagrammatically below:</P>
			<IMG SRC="images\intro_CalculationPeriodDate.gif">
			<IMG SRC="images\intro_PaymentDates.gif">
			<IMG SRC="images\intro_ResetDates.gif">
			<IMG SRC="images\intro_CalculationPeriodAmount.gif">
			<IMG SRC="images\intro_NotionalSchedule.gif">
			<IMG SRC="images\intro_FXLinkedNotionalSchedule.gif">
			<IMG SRC="images\intro_FloatingRateCalculation.gif">
			<IMG SRC="images\intro_stubCalculationPeriodAmount.gif">
			<IMG SRC="images\intro_FloatingRate.gif">
			<IMG SRC="images\intro_PrincipalExchanges.gif">
			<IMG SRC="images\intro_Cashflows.gif">
			<IMG SRC="images\intro_CalculationPeriod.gif">
			<IMG SRC="images\intro_RateObservation.gif">				</UL>
<UL>
<H3>
<A name="Forward Rate Agreement">8.2 Forward Rate Agreement</A>
</H3>
			<P>As noted above, the definition of a forward rate agreement trade is contained within a single component.  A forward rate agreement is a simple and commoditized product.  This means there is no variation in the product traded and it is not expected to become more complex in the future.</P>
			<P>The structure of the fra component is shown diagrammatically below:</P>
			<IMG SRC="images\intro_FRA.gif">
		</UL>
<UL>
<H3>
<A name="Option Components">8.3 Option Components</A>
</H3>
			<P>FpML 2.0 has introduced interest rate options. The components introduced are:</P>
			<UL>
				<LI>Early Termination Provision (Optional or Mandatory) for a swap</LI>
				<LI>Cancelable Provision for a swap</LI>
				<LI>Extendible Provision for a swap</LI>
				<LI>Swaption</LI>
				<LI>Cap / Floor</LI>
			</UL>
			<P>The ISDA 2000 Definitions have been followed closely in defining the various option dates and element names. Thus components for European, Bermudan and American exercise have been defined which are re-used in each of the first four components above. These components share an element called relevantUnderlyingDate whose meaning is dependent on the option component it is contained in:</P>
			<UL>
				<LI>OptionalEarlyTermination - It represents the new terminationDate of the underlying swapStreams if the trade is terminated early.</LI>
				<LI>CancelableProvision - It represents the new terminationDate of the underlying swapStreams if the trade is cancelled.</LI>
				<LI>ExtendibleProvision - It represents the new terminationDate of the underlying swapStreams if the trade is extended.</LI>
				<LI>Swaption - It represents the effectiveDate of the underlying swapStreams if the swaption is exercised.</LI>
			</UL>
			
			
			
			
			
			
			
			
		<UL>
<H4>
<A name="European Exercise">8.3.1 European Exercise</A>
</H4>
				<P>This is a style of option to which the right or rights granted are exercisable on a single date referred to as the expiration date. This date can be specified either as an adjustableDate or as a relativeDate though the latter is only expected to be used in the case of cash settled cancellations where the expiration date may be defined as an offset to the cash settlement payment date.</P>
				<P>The relevantUnderlyingDate is optional, in its absence the effectiveDate of the underlying is the effectiveDate defined in the swapStreams. This can only be excluded for european swaptions.</P>
				<IMG SRC="images\intro_EuropeanExercise.gif">
			</UL>
<UL>
<H4>
<A name="American Exercise">8.3.2 American Exercise</A>
</H4>
				<P>This is a style of option to which the right or rights granted are exercisable during the exercise period which consists of a period of days. The underlying should specify its effective date based on the earliest possible exercise. When exercise implies a stub period this will be taken to be a short stub at the start, i.e. the underlying swap defines a series of flows, exercise merely brings the flows into existence from the relevantUnderlyingDate.</P>
				<IMG SRC="images\intro_AmericanExercise.gif">
			</UL>
<UL>
<H4>
<A name="Bermudan Exercise">8.3.3 Bermudan Exercise</A>
</H4>
				<P>This is a style of option to which the right or rights granted are exercisable during an exercise period which consists of a number of specified dates. These dates can be defined as a list together with adjustments or by reference to an existing schedule elsewhere in the trade (e.g. resetDates). In the latter case bounds can be placed on the referenced schedule to define a subset of the whole schedule.</P>
				<IMG SRC="images\intro_BermudanExercise.gif">
			</UL>
<UL>
<H4>
<A name="Early Termination Provision">8.3.4 Early Termination Provision</A>
</H4>
				<P>The right for one or both parties to terminate the trade and settle the remaining term of the swap for fair value. In the case of a mandatory early termination the termination is mandatory. </P>
				<IMG SRC="images\intro_earlyTerminationProvision.gif">
			</UL>
<UL>
<H4>
<A name="Cancelable Provision">8.3.5 Cancelable Provision</A>
</H4>
				<P>With a cancelableProvision the seller grants the buyer the right to terminate all swapStreams, typically in exchange for an upfront premium. Unlike optionalEarlyTermination, the cancellation of the swap does not require the parties to exchange a cash settlement amount on exercise representing the fair value of the remaining life of the swap although an exercise fee can be specified in the exerciseFeeSchedule.</P>
				<IMG SRC="images\intro_CancelableProvision.gif">
			</UL>
<UL>
<H4>
<A name="Extendible Provision">8.3.6 Extendible Provision</A>
</H4>
				<P>With an extendibleProvision the seller grants the buyer the right to extend all swapStreams, typically in exchange for an upfront premium. This provision is very similar to a cancelableProvision and in fact the two share the same market risk profile. FpML makes a clear distinction between the two since the operational risk associated with mis-recording the type of applicable provision can be high. For example, a 10 year swap with the right to cancel after 5 years has exactly the same risk profile as a 5 year swap with the right to extend for 5 years after 5 years. However, failing to give notice of exercise after 5 years will in one case (extendibleProvision) result in the swap terminating after 5 years and in the other case (cancelableProvision) result in the swap terminating after 10 years, i.e. action after 5 years is required in one case to lengthen the term of the swap in the other to shorten it.</P>
				<IMG SRC="images\intro_ExtendibleProvision.gif">
			</UL>
<UL>
<H4>
<A name="Swaption">8.3.7 Swaption</A>
</H4>
				<P>The option to enter into a swap is defined as it's own product and contains the underlying swap as a swap element. A swaption straddle is defined by setting the swaptionStraddle element to true: this implies that the swaption buyer has the right, on exercise, to decide whether to pay or receive fixed on the underlying swap. If the underlying does not contain a single fixed stream and a single floating stream then the straddle is invalid and thus this flag should be set to false..</P>
				<IMG SRC="images\intro_Swaption.gif">
			</UL>
<UL>
<H4>
<A name="Cap / Floor">8.3.8 Cap / Floor</A>
</H4>
				<P>Caps and Floors are defined as one or more capFloorStreams and zero or more additionalPayments. The capFloorStream re-uses the FpML_InterestRateStream entity and thus its content is identical to a swapStream.</P>
				<IMG SRC="images\intro_CapFloor.gif">
				<P>Though a capFloorStream allows the definition of fixed streams or known amount streams these are not the intended use of this component and there use would be considered an invalid FpML trade.</P>
				<P>The floatingRateCalculation component has been amended to allow the specification of cap/floor structures within a single stream (e.g. straddles, corridors). The changes are:</P>
				<UL>
					<LI>The occurrence rules for the components capRateSchedule and floorRateSchedule have been changed from 'zero or one' to 'zero or more'.</LI>
					<LI>An optional buyer and seller reference have been added to these schedules</LI>
				</UL>
				<P>These additions allow for multiple cap and floor rates to be added to the stream and to define precisely which party bought and sold them. To maintain backward compatibility with FpML1.0 the buyer and seller are optional. When absent the following rules apply:</P>
				<UL>
					<LI>CapRateSchedule: BUYER = Stream payer SELLER = Stream receiver</LI>
					<LI>floorRateSchedule: BUYER = Stream receiver SELLER = Stream payer</LI>
				</UL>
			</UL>
</UL>
<UL>
<H3>
<A name="Cash Settlement">8.4 Cash Settlement</A>
</H3>
			<P>The cash settlement component is used by mandatoryEarlyTermination, optionEarlyTermination and swaption. The language used within the component corresponds to the ISDA language for the various cash settlement methods. Of the five methods included, three share one underlying component and the other two share another component. Thus there is re-use whilst maintaining ease of identification of the type. Also, this approach allows for easy integration of other methods should they arise.</P>
			<IMG SRC="images\intro_CashSettlement.gif">
		</UL>
</UL>
<UL>
<H2>
<A name="FX PRODUCT ARCHITECTURE">9 FX PRODUCT ARCHITECTURE</A>
</H2>
		
		
		
		
		
		
		
	<UL>
<H3>
<A name="Foreign Exchange Spot and Forward">9.1 Foreign Exchange Spot and Forward</A>
</H3>
			<P>Foreign exchange single-legged instruments include spot and forwards.  fxSingleLeg contains two instances of the exchangedCurrency component (the first currency and the second currency), either a single value date component for the trade or an optional value date per exchanged currency, a single instance of the exchangedRate component, and an optional nonDeliverableForward component.</P>
			<IMG SRC="images\intro_fxSingleLeg.gif">
			<P>The simple FX transaction contains two currencies which are exchanged between parties.  The characteristics of each currency exchange:  the currency, the amount, and optionally settlement instructions, are described in the exchangedCurrency structure.  An optional payment date is allowed per currency, if there is a requirement to provide for date adjustments for each currency based upon business day conventions to accommodate unscheduled holidays.</P>
			<IMG SRC="images\intro_exchangedCurrency.gif">
			<P>The rate of exchange is required for a foreign exchange trade.  The rate of exchange includes a reusable entity (FpML_QuotedCurrencyPair) that describes the underlying composition of the rate:  the currencies and the method in which the rate is quoted.  The actual trade rate is required, but other rate information such as spot rate and forward points are also accommodated.  For non-base currency trades, side rates (or rates to base) are provided for.</P>
			<IMG SRC="images\intro_exchangeRate.gif">
			<P>Non-deliverable forwards are catered for within the conventional FX single leg structure by including an optional non-deliverable information structure.  This contains identifies the agreed-upon settlement currency and describes the fixing date and time, as well as the settlement rate source that the fixing will be based upon.   The non-deliverable structure is shown below.</P>
			<IMG SRC="images\intro_nonDeliverableForward.gif">
			<P>Significant effort has been spent in the development of FX to incorporate the appropriate information required for trade confirmation and settlement.  An optional settlementInformation structure has been included for each exchanged currency.  This can be used in a variety of ways:  not at all, flagging a trade for standard settlement, flagging a trade for settlement netting, or specifying the detailed settlement instructions for that particular currency flow.</P>
			<IMG SRC="images\intro_settlementInformation.gif">
			<P>If the specific settlement instruction is included, then this is broken out into correspondent, intermediary, and beneficary information.  This includes the identificaiton of the routing mechaism (e.g., SWIFT, Fedwire, etc.) that the trade will settle via and the id and account that the trade will settle via.  Routing can be handled either via purely a routing id (e.g., SWIFT code), routing details (a customer name, address, and account number), or a combination of routing id and details.  The following diagrams show the correspondent, intermediary, and beneficiary structures.</P>
			<IMG SRC="images\intro_correspondentInformation.gif">
			<IMG SRC="images\intro_intermediaryInformation.gif">
			<IMG SRC="images\intro_beneficiary.gif">
			<IMG SRC="images\intro_beneficiaryBank.gif">
			<P>Split settlement is also accommodated.  Split settlement will mean that there will be multiple beneficiaries associated with a single trade, where the payment amounts are broken down between beneficiaries.  The following diagram shows how this has been modeled:</P>
			<IMG SRC="images\intro_splitSettlement.gif">
		</UL>
<UL>
<H3>
<A name="Foreign Exchange Swap">9.2 Foreign Exchange Swap</A>
</H3>
			<P>Foreign exchange swaps are a very simple extension of FpML_FXLeg, whereby the FX swap is simply multiple legs.  A standard FX swap contains two legs, whereby the second leg has a value date that is greater than the value date on the first leg.  There are a variety of different types of FX swaps in the marketplace:  standard (round-amount) swaps, overnight swaps, unequal-sided swaps, forward-forward swaps.  Therefore, all of the features that are available within a standard spot or forward trade (described previously) can be utilized in describing an FX swap as well.</P>
			<IMG SRC="images\intro_fxSwap.gif">
		</UL>
<UL>
<H3>
<A name="Foreign Exchange Simple Option">9.3 Foreign Exchange Simple Option</A>
</H3>
			<P>Foreign exchange simple options include standard European and American options.  These are commonly referred to as "vanilla," or non-exotic, options.  fxSimpleOption identifes the put currency and amount and call currency and amount, as well as the exercise style and premium information.  The premium is structured similar to an exchanged currency for a conventional FX trade, where optional settlement information for the premium can be attached.  In addition, there is an optional quotedAs structure that contains information about how the option was originally quoted, which can be useful.  Below are the structures for a conventional FX OTC option.</P>
			<IMG SRC="images\intro_fxSimpleOption.gif">
			<IMG SRC="images\intro_fxOptionPremium.gif">
			<P>Non-deliverable options are also supported by including the FpML_CashSettlement, which is the identical structure used within non-deliverable forwards.</P>
			<IMG SRC="images\intro_cashSettlementTerms.gif">
		</UL>
<UL>
<H3>
<A name="Foreign Exchange Barrier Option">9.4 Foreign Exchange Barrier Option</A>
</H3>
			<P>A conventional option except that it is changed in a predetermined way when the underlying trades at predetermined barrier levels.  A knock-in option pays nothing at expiry unless at some point in its life the underlying reaches a pre-set barrier and brings the option to life as a standard call or put.  A knock-out option is a conventional option until the price of the underlying reaches a pre-set barrier price, in which case it is extinguished and ceases to exist.  Barrier options have both a strike price and a barrier price.</P>
			<P>An optionalbarrierTypeScheme is used to allow for differentiation between knockin, knockout, reverse knockin, and reverse knockout options.  One or more barriers are supported.  The reference spot rate, while optional, is recommended, as it determines whether the option need to go up or down (or is "out-of-the-money" or "in-the-money") in order to hit the barrier.  Additionally, the payout is utilized to accommodate rebates when a barrier is hit.  Below are the structures for an FX OTC barrier option.</P>
			<IMG SRC="images\intro_fxBarrierOption.gif">
		</UL>
<UL>
<H3>
<A name="Foreign Exchange Binary and Digital Options">9.5 Foreign Exchange Binary and Digital Options</A>
</H3>
			<P>The terms binary and digital are not clearly defined in the FX markets and can occasionally be synonomous.  This is used to define an option that has a discontinuous payout profile.  It typically pays out a fixed amount if the underlying satisfies a predetermined trigger condition or else pays nothing.  Unlike the standard option, the amounts quoted are the payout amounts as opposed to a notional underlying amount.</P>
			<P>Digital options typically are defined as being European, meaning the observation occurs only if the spot rate trades above (or below) the trigger level on expiry date.  The two examples that have been included in the specification are the digital and the range digital.</P>
			<P>Binary options, on the other hand, are more like American options, meaning that the payout occures if the spot rate trades through the trigger level at any time up to and including the expiry date.  The four examples that have been included in the specification are the one-touch, no-touch, double one-touch, and double no-touch binary options.  Below are the structures for FX OTC binary and digital options.</P>
			<IMG SRC="images\intro_fxDigitalOption.gif">
			<IMG SRC="images\intro_fxEuropeanTrigger.gif">
			<IMG SRC="images\intro_fxAmericanTrigger.gif">
		</UL>
<UL>
<H3>
<A name="Foreign Exchange Average Rate Option">9.6 Foreign Exchange Average Rate Option</A>
</H3>
			<P>Foreign exchange average rate options (sometimes referred to as Asian options) are options whose payout is based upon the average of the price of the underlying, typically (but not necessarily) over the life of the option.  Average rate options are popular because they are usually cheaper than conventional options because the averaging process over time reduces volatility.</P>
			<P>fxAverageRateOption allows for either a parametric representation of the averaging schedule (e.g., daily, 2nd Friday, etc.), utilizing the same rolling convention schemes as utilized within the interest rate derivatives area.  Alternatively, each specific averaging period can be identified, along with a specific weighting factor for that period.  In addition, average rate options on occasion, when struck, already have agreed-upon rate observations in the past; the structure accommodates this as well.</P>
		<IMG SRC="images\intro_fxAverageRateOption.gif">
		<IMG SRC="images\intro_averageRateObservationSchedule.gif">
		<IMG SRC="images\intro_averageRateObservationDate.gif">
		<IMG SRC="images\intro_observedRates.gif">
		</UL>
<UL>
<H3>
<A name="Trade Strategies">9.7 Trade Strategies</A>
</H3>
			<P>One or more financial instruments, of any sort that are supported by the FpML specification, can be combined to form what is called a strategy.  This can include various a package of the same or different asset classes in a single trade.  Typical examples of this would include option packages (e.g., straddles, strangles) or a delta hedge (FX OTC option with spot risk hedged by FX spot deal).  Additionally, other asset classes can be combined in a strategy (e.g., interest rate swap with FX, etc.).</P>
		</UL>
</UL>
</BODY>
</HTML>
