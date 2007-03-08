<%response.buffer=true%>
<html>
<head>
<TITLE>SCHEMES</TITLE>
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
<H1 ALIGN="LEFT">FpML Scheme Definitions<br>Working Draft 30 January 2002</H1>
<H2 ALIGN="LEFT">Version:
			3.0<br>
</H2>
<H4 ALIGN="LEFT">This version:
			<i>http://www.fpml.org/spec/2001/wd-fpml-schemeDefinitions-3-0-2002-01-30</i>
</H4>
<H4 ALIGN="LEFT">Latest version:
			<A HREF="http://www.fpml.org/spec/fpml-3-0"><i>http://www.fpml.org/spec/fpml-3-0</i></A>
</H4>
<H4 ALIGN="LEFT">Previous version:
			<A HREF="http://www.fpml.org/spec/2001/wd-fpml-2-0-2001-08-23"><i>http://www.fpml.org/spec/2001/wd-fpml-2-0-2001-08-23</i></A>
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
<UL>1 <A href="#CHARACTER ENCODING AND CHARACTER REPERTOIRE">CHARACTER ENCODING AND CHARACTER REPERTOIRE</A>
<UL>1.1 <A href="#Character Encoding">Character Encoding</A>
</UL>
<UL>1.2 <A href="#Character Repertoire">Character Repertoire</A>
</UL>
</UL>
<UL>2 <A href="#DATATYPES AND CODING SCHEMES">DATATYPES AND CODING SCHEMES</A>
<UL>2.1 <A href="#Datatypes">Datatypes</A>
<UL>2.1.1 <A href="#date">date</A>
</UL>
<UL>2.1.2 <A href="#time">time</A>
</UL>
</UL>
</UL>
<UL>3 <A href="#CODING SCHEMES">CODING SCHEMES</A>
<UL>3.1 <A href="#Introduction">Introduction</A>
</UL>
</UL>
<UL>4 <A href="#SCHEME DEFINITIONS">SCHEME DEFINITIONS</A>
<UL>4.1 <A href="#averagingMethodScheme">averagingMethodScheme</A>
</UL>
<UL>4.2 <A href="#businessCenterScheme">businessCenterScheme</A>
</UL>
<UL>4.3 <A href="#businessDayConventionScheme">businessDayConventionScheme</A>
</UL>
<UL>4.4 <A href="#calculationAgentPartyScheme">calculationAgentPartyScheme</A>
</UL>
<UL>4.5 <A href="#calculationAgentScheme">calculationAgentScheme</A>
</UL>
<UL>4.6 <A href="#compoundingMethodScheme">compoundingMethodScheme</A>
</UL>
<UL>4.7 <A href="#countryScheme">countryScheme</A>
</UL>
<UL>4.8 <A href="#currencyScheme">currencyScheme</A>
</UL>
<UL>4.9 <A href="#cutNameScheme">cutNameScheme</A>
</UL>
<UL>4.10 <A href="#dateRelativeToScheme">dateRelativeToScheme</A>
</UL>
<UL>4.11 <A href="#dayCountFractionScheme">dayCountFractionScheme</A>
</UL>
<UL>4.12 <A href="#dayTypeScheme">dayTypeScheme</A>
</UL>
<UL>4.13 <A href="#discountingTypeScheme">discountingTypeScheme</A>
</UL>
<UL>4.14 <A href="#exerciseStyleScheme">exerciseStyleScheme</A>
</UL>
<UL>4.15 <A href="#floatingRateIndexScheme">floatingRateIndexScheme</A>
</UL>
<UL>4.16 <A href="#fxBarrierTypeScheme">fxBarrierTypeScheme</A>
</UL>
<UL>4.17 <A href="#informationProviderScheme">informationProviderScheme</A>
</UL>
<UL>4.18 <A href="#negativeInterestRateTreatmentScheme">negativeInterestRateTreatmentScheme</A>
</UL>
<UL>4.19 <A href="#payerReceiverScheme">payerReceiverScheme</A>
</UL>
<UL>4.20 <A href="#payoutScheme">payoutScheme</A>
</UL>
<UL>4.21 <A href="#payRelativeToScheme">payRelativeToScheme</A>
</UL>
<UL>4.22 <A href="#periodScheme">periodScheme</A>
</UL>
<UL>4.23 <A href="#premiumQuoteBasisScheme">premiumQuoteBasisScheme</A>
</UL>
<UL>4.24 <A href="#quotationRateTypeScheme">quotationRateTypeScheme</A>
</UL>
<UL>4.25 <A href="#quoteBasisScheme">quoteBasisScheme</A>
</UL>
<UL>4.26 <A href="#rateTreatmentScheme">rateTreatmentScheme</A>
</UL>
<UL>4.27 <A href="#resetRelativeToScheme">resetRelativeToScheme</A>
</UL>
<UL>4.28 <A href="#rollConventionScheme">rollConventionScheme</A>
</UL>
<UL>4.29 <A href="#roundingDirectionScheme">roundingDirectionScheme</A>
</UL>
<UL>4.30 <A href="#routingIdCodeScheme">routingIdCodeScheme</A>
</UL>
<UL>4.31 <A href="#settlementMethodScheme">settlementMethodScheme</A>
</UL>
<UL>4.32 <A href="#sideRateBasisScheme">sideRateBasisScheme</A>
</UL>
<UL>4.33 <A href="#standardSettlementStyleScheme">standardSettlementStyleScheme</A>
</UL>
<UL>4.34 <A href="#stepRelativeToScheme">stepRelativeToScheme</A>
</UL>
<UL>4.35 <A href="#strikeQuoteBasisScheme">strikeQuoteBasisScheme</A>
</UL>
<UL>4.36 <A href="#touchConditionScheme">touchConditionScheme</A>
</UL>
<UL>4.37 <A href="#triggerConditionScheme">triggerConditionScheme</A>
</UL>
<UL>4.38 <A href="#weeklyRollConventionScheme">weeklyRollConventionScheme</A>
</UL>
</UL>
<UL>
<H2>
<A name="CHARACTER ENCODING AND CHARACTER REPERTOIRE">1 CHARACTER ENCODING AND CHARACTER REPERTOIRE</A>
</H2>
		
		
	<UL>
<H3>
<A name="Character Encoding">1.1 Character Encoding</A>
</H3>
			<P>Producers of FpML documents intended for interchange with other parties must encode such documents using either UTF-8 or UTF-16.  Consumers of FpML documents must be able to process documents encoded using UTF-8, as well as documents encoded using UTF-16.</P>
			<P>For more information, see</P>
			<P>
<A HREF="http://www.w3.org/TR/REC-xml#charencoding">http://www.w3.org/TR/REC-xml#charencoding</A>
</P>
		</UL>
<UL>
<H3>
<A name="Character Repertoire">1.2 Character Repertoire</A>
</H3>
			<P>FpML element content, as well as values of the FpML id and href attributes, may use any valid XML characters.</P>
			<P>For more information, see</P>
			<P>
<A HREF="http://www.w3.org/TR/REC-xml#charsets">http://www.w3.org/TR/REC-xml#charsets</A>
</P>
		</UL>
</UL>
<UL>
<H2>
<A name="DATATYPES AND CODING SCHEMES">2 DATATYPES AND CODING SCHEMES</A>
</H2>
		
	<UL>
<H3>
<A name="Datatypes">2.1 Datatypes</A>
</H3>
			<P>FpML 2.0 uses a subset of the built-in datatypes (both primitive and derived datatypes) as defined in XML Schema Part 2: Datatypes, W3C Recommendation 02 May 2001. The built-in datatypes are described at:</P>
			<P>
<A HREF="http://www.w3.org/TR/2001/REC-xmlschema-2-20010502/ - built-in-datatypes">http://www.w3.org/TR/2001/REC-xmlschema-2-20010502/ - built-in-datatypes</A>
</P>
			<P>The built-in datatypes used in FpML 2.0 are the following:</P>
			<UL>
				<LI>boolean</LI>
				<LI>date</LI>
				<LI>decimal</LI>
				<LI>integer</LI>
				<LI>nonNegativeInteger</LI>
				<LI>positiveInteger</LI>
				<LI>string</LI>
				<LI>time.</LI>
			</UL>
			<P>The set of valid literals for each datatype are those defined in the XML Schema specification as being its lexical space.  Additional constraints are imposed by FpML 2.0 on the date and time built-in datatypes as described below.</P>
			
			
		<UL>
<H4>
<A name="date">2.1.1 date</A>
</H4>
				<P>All elements of type date in FpML must contain date values with the format CCYY-MM-DD where "CC" represents the century, "YY" the year, "MM" the month and "DD" the day. The CCYY field must have at least four digits, the MM and DD fields exactly two digits each; leading zeroes must be used if the field would otherwise have too few digits. A following time zone qualifier is not allowed and year values must be in the range 0001 to 9999.  For example, 25 May 2000 would be represented in FpML as 2000-05-25.</P>
			</UL>
<UL>
<H4>
<A name="time">2.1.2 time</A>
</H4>
				<P>All elements of type time in FpML must represent daily recurring instant of time values with the format hh:mm:ss where "hh", "mm" and "ss" represent hour, minute and second respectively. The hh, mm and ss fields must have exactly two digits each; leading zeroes must be used if the field would otherwise have too few digits. FpML imposes the further restriction that the second (ss) component must be '00' and a time zero qualifier is not allowed. For example, 00:00:00 (midnight), 01:00:00 (1:00am), 12:00:00 (midday), 23:30:00 (11:30pm).</P>
			</UL>
</UL>
</UL>
<UL>
<H2>
<A name="CODING SCHEMES">3 CODING SCHEMES</A>
</H2>
		
	<UL>
<H3>
<A name="Introduction">3.1 Introduction</A>
</H3>
			<P>A number of data elements defined in the FpML 2.0 DTD are restricted to holding one of a limited set of possible values, e.g. dayCountConvention, dayCountFraction, currency etc.  Such restricted sets of values are frequently referred to as domains.  XML 1.0 has some limited support for the concept of domains through the use of enumerated attributes.</P>
			<P>FpML has adopted the principle of not using attributes to hold business data.  As a consequence, XML enumerations are not used and an alternative strategy has been defined by the Architecture Working Group referred to as 'Schemes'.  Each Scheme is associated with a URI.  Coding Schemes can be categorized as one of the following:</P>
			<UL>
				<LI>An external coding Scheme, which has a well-known URI.  In this case the URI is assigned by an external body, and may or may not have its own versioning, date syntax and semantics.  The external body may be an open standards organization, or it may be a market participant</LI>
				<LI>An external coding Scheme, which does not have a well-known URI.  In this case FpML assigns a URI as a proxy to refer to the concept of the external Scheme, but this URI will not be versioned or dated</LI>
				<LI>An FpML-defined coding Scheme.  In this case the Scheme is fully under FpML control and the URI will change reflecting newer versions and revisions as the scheme evolves and changes.</LI>
			</UL>
			<P>In this section, the FpML-controlled Schemes and their associated URIs are defined, as well as URIs assigned by FpML to external coding schemes.  The URI construction follows the FpML Architecture Version 1.0 recommendation.</P>
			<P>Note that FpML does not define a coding Scheme or URI for the following Schemes:</P>
			<UL>
				<LI>Link Identifier (linkIdScheme)</LI>
				<LI>Payment Type (paymentTypeScheme)</LI>
				<LI>Product Type (productTypeScheme)</LI>
				<LI>Rate Source Page (rateSourcePageScheme)</LI>
				<LI>Trade Identifier (tradeIdScheme).</LI>
			</UL>
			<P>These are currently assumed to be specific to individual organizations or FpML based implementations.</P>
			<P>Although the initial set of Schemes are defined in this document we expect that new versions of Schemes will be released from time to time and published separately.  Key benefits of using Schemes are that they allow:</P>
			<UL>
				<LI>enumerations to be revised 	without requiring a re-issue of the FpML DTDs</LI>
				<LI>alternate Schemes to be used without requiring changes to the FpML DTDs.</LI>
			</UL>
		</UL>
</UL>
<UL>
<H2>4 <A name="SCHEME DEFINITIONS">SCHEME DEFINITIONS</A>
</H2>
<UL>
<H3>4.1 <A name="averagingMethodScheme">averagingMethodScheme</A>
</H3>
<H4>Definition:</H4>
<P>The method of calculation to be used when averaging rates. Per ISDA 2000 Definitions, Section 6.2. Certain Definitions Relating to Floating Amounts.</P>
<H4>URI:</H4>
<P>http//www.fpml.org/spec/2000/averaging-method-1-0</P>
<H4>Coding Scheme</H4>
<TABLE BORDER="1" CELLSPACING="1" CELLPADDING="4">
<TR>
<TH VALIGN="TOP">CODE</TH><TH VALIGN="TOP">SOURCE</TH><TH VALIGN="TOP">DESCRIPTION</TH>
</TR>
<TR>
<TD VALIGN="TOP">Unweighted</TD><TD VALIGN="TOP">ISDA</TD><TD VALIGN="TOP">The arithmetic mean of the relevant rates for each reset date.<br>
<br>
</TD>
</TR>
<TR>
<TD VALIGN="TOP">Weighted</TD><TD VALIGN="TOP">ISDA</TD><TD VALIGN="TOP">The arithmetic mean of the relevant rates in effect for each day in a calculation period calculated by multiplying each relevant rate by the number of days such relevant rate is in effect, determining the sum of such products and dividing such sum by the number of days in the calculation period.<br>
<br>
</TD>
</TR>
</TABLE>
<H3>4.2 <A name="businessCenterScheme">businessCenterScheme</A>
</H3>
<H4>Definition:</H4>
<P>A financial business center location</P>
<H4>URI:</H4>
<P>http://www.fpml.org/spec/2000/business-center-1-0</P>
<H4>Description:</H4>
			<P>In general, the codes are based on the ISO country code and the English name of the location.</P>
			<P>Additional location codes can be built according to the following rules.  The first two characters represent the ISO country code, the next two characters represent a) if the location name is one word, the first two letters of the location b) if the location name consists of at least two words, the first letter of the first word followed by the first letter of the second word .</P>
			<P>There are exceptions to this rule.  For example, the TARGET (Trans-European Automated Real-time Gross settlement Express Transfer system) business center for Euro settlement has a code of EUTA.</P>
			<P>This coding scheme is currently consistent with the S.W.I.F.T. Financial Centre scheme used in the MT340/MT360/MT361 message definitions, although FpML controls the Business Center Scheme and it should not be assumed that both schemes will remain synchronized.</P>
		<H4>Coding Scheme</H4>
<TABLE BORDER="1" CELLSPACING="1" CELLPADDING="4">
<TR>
<TH VALIGN="TOP">CODE</TH><TH VALIGN="TOP">SOURCE</TH><TH VALIGN="TOP">DESCRIPTION</TH>
</TR>
<TR>
<TD VALIGN="TOP">ARBA</TD><TD VALIGN="TOP">FpML</TD><TD VALIGN="TOP">Buenos Aires<br>
<br>
</TD>
</TR>
<TR>
<TD VALIGN="TOP">ATVI</TD><TD VALIGN="TOP">FpML</TD><TD VALIGN="TOP">Vienna<br>
<br>
</TD>
</TR>
<TR>
<TD VALIGN="TOP">AUME</TD><TD VALIGN="TOP">FpML</TD><TD VALIGN="TOP">Melbourne<br>
<br>
</TD>
</TR>
<TR>
<TD VALIGN="TOP">AUSY</TD><TD VALIGN="TOP">FpML</TD><TD VALIGN="TOP">Sydney<br>
<br>
</TD>
</TR>
<TR>
<TD VALIGN="TOP">BEBR</TD><TD VALIGN="TOP">FpML</TD><TD VALIGN="TOP">Brussels<br>
<br>
</TD>
</TR>
<TR>
<TD VALIGN="TOP">BRSP</TD><TD VALIGN="TOP">FpML</TD><TD VALIGN="TOP">Sao Paulo<br>
<br>
</TD>
</TR>
<TR>
<TD VALIGN="TOP">CAMO</TD><TD VALIGN="TOP">FpML</TD><TD VALIGN="TOP">Montreal<br>
<br>
</TD>
</TR>
<TR>
<TD VALIGN="TOP">CATO</TD><TD VALIGN="TOP">FpML</TD><TD VALIGN="TOP">Toronto<br>
<br>
</TD>
</TR>
<TR>
<TD VALIGN="TOP">CHGE</TD><TD VALIGN="TOP">FpML</TD><TD VALIGN="TOP">Geneva<br>
<br>
</TD>
</TR>
<TR>
<TD VALIGN="TOP">CHZU</TD><TD VALIGN="TOP">FpML</TD><TD VALIGN="TOP">Zurich<br>
<br>
</TD>
</TR>
<TR>
<TD VALIGN="TOP">CLSA</TD><TD VALIGN="TOP">FpML</TD><TD VALIGN="TOP">Santiago<br>
<br>
</TD>
</TR>
<TR>
<TD VALIGN="TOP">CNBE</TD><TD VALIGN="TOP">FpML</TD><TD VALIGN="TOP">Beijing<br>
<br>
</TD>
</TR>
<TR>
<TD VALIGN="TOP">CZPR</TD><TD VALIGN="TOP">FpML</TD><TD VALIGN="TOP">Prague<br>
<br>
</TD>
</TR>
<TR>
<TD VALIGN="TOP">DEFR</TD><TD VALIGN="TOP">FpML</TD><TD VALIGN="TOP">Frankfurt<br>
<br>
</TD>
</TR>
<TR>
<TD VALIGN="TOP">DKCO</TD><TD VALIGN="TOP">FpML</TD><TD VALIGN="TOP">Copenhagen<br>
<br>
</TD>
</TR>
<TR>
<TD VALIGN="TOP">EETA</TD><TD VALIGN="TOP">FpML</TD><TD VALIGN="TOP">Tallinn<br>
<br>
</TD>
</TR>
<TR>
<TD VALIGN="TOP">ESMA</TD><TD VALIGN="TOP">FpML</TD><TD VALIGN="TOP">Madrid<br>
<br>
</TD>
</TR>
<TR>
<TD VALIGN="TOP">EUTA</TD><TD VALIGN="TOP">FpML</TD><TD VALIGN="TOP">TARGET (euro 'Business Center')<br>
<br>
</TD>
</TR>
<TR>
<TD VALIGN="TOP">FIHE</TD><TD VALIGN="TOP">FpML</TD><TD VALIGN="TOP">Helsinki<br>
<br>
</TD>
</TR>
<TR>
<TD VALIGN="TOP">FRPA</TD><TD VALIGN="TOP">FpML</TD><TD VALIGN="TOP">Paris<br>
<br>
</TD>
</TR>
<TR>
<TD VALIGN="TOP">GBLO</TD><TD VALIGN="TOP">FpML</TD><TD VALIGN="TOP">London<br>
<br>
</TD>
</TR>
<TR>
<TD VALIGN="TOP">GRAT</TD><TD VALIGN="TOP">FpML</TD><TD VALIGN="TOP">Athens<br>
<br>
</TD>
</TR>
<TR>
<TD VALIGN="TOP">HKHK</TD><TD VALIGN="TOP">FpML</TD><TD VALIGN="TOP">Hong Kong<br>
<br>
</TD>
</TR>
<TR>
<TD VALIGN="TOP">IDJA</TD><TD VALIGN="TOP">FpML</TD><TD VALIGN="TOP">Jakarta<br>
<br>
</TD>
</TR>
<TR>
<TD VALIGN="TOP">ILTA</TD><TD VALIGN="TOP">FpML</TD><TD VALIGN="TOP">Tel Aviv<br>
<br>
</TD>
</TR>
<TR>
<TD VALIGN="TOP">ITMI</TD><TD VALIGN="TOP">FpML</TD><TD VALIGN="TOP">Milan<br>
<br>
</TD>
</TR>
<TR>
<TD VALIGN="TOP">ITRO</TD><TD VALIGN="TOP">FpML</TD><TD VALIGN="TOP">Rome<br>
<br>
</TD>
</TR>
<TR>
<TD VALIGN="TOP">JPTO</TD><TD VALIGN="TOP">FpML</TD><TD VALIGN="TOP">Tokyo<br>
<br>
</TD>
</TR>
<TR>
<TD VALIGN="TOP">KRSE</TD><TD VALIGN="TOP">FpML</TD><TD VALIGN="TOP">Seoul<br>
<br>
</TD>
</TR>
<TR>
<TD VALIGN="TOP">LBBE</TD><TD VALIGN="TOP">FpML</TD><TD VALIGN="TOP">Beirut<br>
<br>
</TD>
</TR>
<TR>
<TD VALIGN="TOP">LULU</TD><TD VALIGN="TOP">FpML</TD><TD VALIGN="TOP">Luxembourg<br>
<br>
</TD>
</TR>
<TR>
<TD VALIGN="TOP">MXMC</TD><TD VALIGN="TOP">FpML</TD><TD VALIGN="TOP">Mexico City<br>
<br>
</TD>
</TR>
<TR>
<TD VALIGN="TOP">MYKL</TD><TD VALIGN="TOP">FpML</TD><TD VALIGN="TOP">Kuala Lumpur<br>
<br>
</TD>
</TR>
<TR>
<TD VALIGN="TOP">NLAM</TD><TD VALIGN="TOP">FpML</TD><TD VALIGN="TOP">Amsterdam<br>
<br>
</TD>
</TR>
<TR>
<TD VALIGN="TOP">NOOS</TD><TD VALIGN="TOP">FpML</TD><TD VALIGN="TOP">Oslo<br>
<br>
</TD>
</TR>
<TR>
<TD VALIGN="TOP">NZAU</TD><TD VALIGN="TOP">FpML</TD><TD VALIGN="TOP">Auckland<br>
<br>
</TD>
</TR>
<TR>
<TD VALIGN="TOP">NZWE</TD><TD VALIGN="TOP">FpML</TD><TD VALIGN="TOP">Wellington<br>
<br>
</TD>
</TR>
<TR>
<TD VALIGN="TOP">PAPC</TD><TD VALIGN="TOP">FpML</TD><TD VALIGN="TOP">Panama City<br>
<br>
</TD>
</TR>
<TR>
<TD VALIGN="TOP">PHMA</TD><TD VALIGN="TOP">FpML</TD><TD VALIGN="TOP">Manila<br>
<br>
</TD>
</TR>
<TR>
<TD VALIGN="TOP">PLWA</TD><TD VALIGN="TOP">FpML</TD><TD VALIGN="TOP">Warsaw<br>
<br>
</TD>
</TR>
<TR>
<TD VALIGN="TOP">RUMO</TD><TD VALIGN="TOP">FpML</TD><TD VALIGN="TOP">Moscow<br>
<br>
</TD>
</TR>
<TR>
<TD VALIGN="TOP">SARI</TD><TD VALIGN="TOP">FpML</TD><TD VALIGN="TOP">Riyadh<br>
<br>
</TD>
</TR>
<TR>
<TD VALIGN="TOP">SEST</TD><TD VALIGN="TOP">FpML</TD><TD VALIGN="TOP">Stockholm<br>
<br>
</TD>
</TR>
<TR>
<TD VALIGN="TOP">SGSI</TD><TD VALIGN="TOP">FpML</TD><TD VALIGN="TOP">Warsaw<br>
<br>
</TD>
</TR>
<TR>
<TD VALIGN="TOP">SKBR</TD><TD VALIGN="TOP">FpML</TD><TD VALIGN="TOP">Bratislava<br>
<br>
</TD>
</TR>
<TR>
<TD VALIGN="TOP">THBA</TD><TD VALIGN="TOP">FpML</TD><TD VALIGN="TOP">Bangkok<br>
<br>
</TD>
</TR>
<TR>
<TD VALIGN="TOP">TRAN</TD><TD VALIGN="TOP">FpML</TD><TD VALIGN="TOP">Ankara<br>
<br>
</TD>
</TR>
<TR>
<TD VALIGN="TOP">TWTA</TD><TD VALIGN="TOP">FpML</TD><TD VALIGN="TOP">Taipei<br>
<br>
</TD>
</TR>
<TR>
<TD VALIGN="TOP">USCH</TD><TD VALIGN="TOP">FpML</TD><TD VALIGN="TOP">Chicago<br>
<br>
</TD>
</TR>
<TR>
<TD VALIGN="TOP">USLA</TD><TD VALIGN="TOP">FpML</TD><TD VALIGN="TOP">Los Angeles<br>
<br>
</TD>
</TR>
<TR>
<TD VALIGN="TOP">USNY</TD><TD VALIGN="TOP">FpML</TD><TD VALIGN="TOP">New York<br>
<br>
</TD>
</TR>
<TR>
<TD VALIGN="TOP">ZAJO</TD><TD VALIGN="TOP">FpML</TD><TD VALIGN="TOP">Johannesburg<br>
<br>
</TD>
</TR>
</TABLE>
<H3>4.3 <A name="businessDayConventionScheme">businessDayConventionScheme</A>
</H3>
<H4>Definition:</H4>
<P>The convention for adjusting any relevant date if it would otherwise fall on a day that is not a valid business day. Note that FRN is included herer as a type of business day convention although it does not strictly fall within ISDA's definition of a Business Day Convention and does not conform to the simple definition given above.</P>
<H4>URI:</H4>
<P>http://www.fpml.org/spec/2000/business-day-convention-1-0</P>
<H4>Coding Scheme</H4>
<TABLE BORDER="1" CELLSPACING="1" CELLPADDING="4">
<TR>
<TH VALIGN="TOP">CODE</TH><TH VALIGN="TOP">SOURCE</TH><TH VALIGN="TOP">DESCRIPTION</TH>
</TR>
<TR>
<TD VALIGN="TOP">FOLLOWING</TD><TD VALIGN="TOP">ISDA</TD><TD VALIGN="TOP">The non-business date will be adjusted to the first following day that is a business day<br>
<br>
</TD>
</TR>
<TR>
<TD VALIGN="TOP">FRN</TD><TD VALIGN="TOP">ISDA</TD><TD VALIGN="TOP">Per 2000 ISDA Definitions, Section 4.11. FRN Convention; Eurodollar Convention, i.e.<br>
<br>"FRN Convention" or "Eurodollar Convention" means, in respect of either Payment Dates or Period End Dates for a Swap Transaction and a party, that the Payment Dates or Period End Dates of that party will be each day during the term of the Swap Transaction that numerically corresponds to the preceding applicable Payment Date or Period End Date, as the case may be, of that party in the calendar month that is the specified number of months after the month in which the preceding applicable Payment Date or Period End Date occurred (or, in the case of the first applicable Payment Date or Period End Date, the day that numerically corresponds to the Effective Date in the calendar month that is the specified number of months after the month in which the Effective Date occurred), except that (a) if there is not any such numerically corresponding day in a calendar month in which a Payment Date or Period End Date, as the case may be, of that party should occur, then the Payment Date or Period End Date will be the last day that is a Business Day in that month, (b) if a Payment Date or Period End Date, as the case may be, of the party would otherwise fall on a day that is not a Business Day, then the Payment Date or Period End Date will be the first following day that is a Business Day unless that day falls in the next calendar month, in which case the Payment Date or Period End Date will be the first preceding day that is a Business Day, and (c) if the preceding applicable Payment Date or Period End Date, as the case may be, of that party occurred on the last day in a calendar month that was a Business Day, then all subsequent applicable Payment Dates or Period End Dates, as the case may be, of that party prior to the Termination Date will be the last day that is a Business Day in the month that is the specified number of months after the month in which the preceding applicable Payment Date or Period End Date occurred.<br>
<br>
</TD>
</TR>
<TR>
<TD VALIGN="TOP">MODFOLLOWING</TD><TD VALIGN="TOP">ISDA</TD><TD VALIGN="TOP">The non-business date will be adjusted to the first following day that is a business day unless that day falls in the next calendar month, in which case that date will be the first preceding day that is a business day.<br>
<br>
</TD>
</TR>
<TR>
<TD VALIGN="TOP">MODPRECEDING</TD><TD VALIGN="TOP">FpML</TD><TD VALIGN="TOP">The non-business date will be adjusted to the first preceding day that is a business day unless that day falls in the previous calendar month, in which case that date will be the first following day that us a business day.<br>
<br>
</TD>
</TR>
<TR>
<TD VALIGN="TOP">NONE</TD><TD VALIGN="TOP">n/a</TD><TD VALIGN="TOP">The date will not be adjusted if it falls on a day that is not a business day.<br>
<br>
</TD>
</TR>
<TR>
<TD VALIGN="TOP">PRECEDING</TD><TD VALIGN="TOP">ISDA</TD><TD VALIGN="TOP">The non-business day will be adjusted to the first preceding day that is a business day.<br>
<br>
</TD>
</TR>
</TABLE>
<H3>4.4 <A name="calculationAgentPartyScheme">calculationAgentPartyScheme</A>
</H3>
<H4>Definition:</H4>
<P>The specification of how a calculation agent will be determined.</P>
<H4>URI:</H4>
<P>http://www.fpml.org/spec/2001/calculation-agent-party-1-0</P>
<H4>Coding Scheme</H4>
<TABLE BORDER="1" CELLSPACING="1" CELLPADDING="4">
<TR>
<TH VALIGN="TOP">CODE</TH><TH VALIGN="TOP">SOURCE</TH><TH VALIGN="TOP">DESCRIPTION</TH>
</TR>
<TR>
<TD VALIGN="TOP">ExercisingParty</TD><TD VALIGN="TOP">ISDA</TD><TD VALIGN="TOP">The party that gives notice of exercise. Per 2000 ISDA Definitions, Section 11.1. Parties, paragraph (d).<br>
<br>
</TD>
</TR>
<TR>
<TD VALIGN="TOP">NonExercisingParty</TD><TD VALIGN="TOP">ISDA</TD><TD VALIGN="TOP">The party that is given notice of exercise. Per 2000 ISDA Definitions, Section 11.1. Parties, paragraph (e).<br>
<br>
</TD>
</TR>
</TABLE>
<H3>4.5 <A name="calculationAgentScheme">calculationAgentScheme</A>
</H3>
<H4>Definition:</H4>
<P>The specification of how a calculation agent will be determined.</P>
<H4>URI:</H4>
<P>http://www.fpml.org/spec/2001/calculation-agent-party-1-0</P>
<H4>Coding Scheme</H4>
<TABLE BORDER="1" CELLSPACING="1" CELLPADDING="4">
<TR>
<TH VALIGN="TOP">CODE</TH><TH VALIGN="TOP">SOURCE</TH><TH VALIGN="TOP">DESCRIPTION</TH>
</TR>
<TR>
<TD VALIGN="TOP">ExercisingParty</TD><TD VALIGN="TOP">ISDA</TD><TD VALIGN="TOP">The party that gives notice of exercise.  Per 2000 ISDA Definitions, Section 11.1. Parties, paragraph (d).<br>
<br>
</TD>
</TR>
<TR>
<TD VALIGN="TOP">NonExercisingParty</TD><TD VALIGN="TOP">ISDA</TD><TD VALIGN="TOP">The party that is given notice of exercise.  Per 2000 ISDA Definitions, Section 11.1. Parties, paragraph (e).<br>
<br>
</TD>
</TR>
</TABLE>
<H3>4.6 <A name="compoundingMethodScheme">compoundingMethodScheme</A>
</H3>
<H4>Definition:</H4>
<P>The compounding calculation method</P>
<H4>URI:</H4>
<P>http://www.fpml.org/spec/2000/compounding-method-1-0</P>
<H4>Coding Scheme</H4>
<TABLE BORDER="1" CELLSPACING="1" CELLPADDING="4">
<TR>
<TH VALIGN="TOP">CODE</TH><TH VALIGN="TOP">SOURCE</TH><TH VALIGN="TOP">DESCRIPTION</TH>
</TR>
<TR>
<TD VALIGN="TOP">Flat</TD><TD VALIGN="TOP">ISDA</TD><TD VALIGN="TOP">Flat compounding. Compounding excludes the spread. Note that the first compounding period has it's interest calculated including any spread then subsequent periods compound this at a rate excluding the spread.<br>
<br>
</TD>
</TR>
<TR>
<TD VALIGN="TOP">None</TD><TD VALIGN="TOP">n/a</TD><TD VALIGN="TOP">No compounding is to be applied.<br>
<br>
</TD>
</TR>
<TR>
<TD VALIGN="TOP">Straight</TD><TD VALIGN="TOP">FpML</TD><TD VALIGN="TOP">Straight compounding. Compounding includes the spread.<br>
<br>
</TD>
</TR>
</TABLE>
<H3>4.7 <A name="countryScheme">countryScheme</A>
</H3>
<H4>Definition:</H4>
<P>The code representation of a country.</P>
<H4>URI:</H4>
<P>http://www.fpml.org/ext/iso3166</P>
<H4>Description:</H4>
			<P>A valid country code as defined by the ISO standard 3166 - Codes for representation of countries.</P>
		<H3>4.8 <A name="currencyScheme">currencyScheme</A>
</H3>
<H4>Definition:</H4>
<P>The code representation of a currency.</P>
<H4>URI:</H4>
<P>http://www.fpml.org/ext/iso4217</P>
<H4>Description:</H4>
			<P>A valid currency code as defined by the ISO standard 4217 - Codes for representation of currencies and funds.</P>
		<H3>4.9 <A name="cutNameScheme">cutNameScheme</A>
</H3>
<H4>Definition:</H4>
<P>The specification of the cut name, or expiry date and time, for an FX OTC option.</P>
<H4>URI:</H4>
<P>http://www.fpml.org/spec/2002/cut-name-scheme-1-0</P>
<H4>Coding Scheme</H4>
<TABLE BORDER="1" CELLSPACING="1" CELLPADDING="4">
<TR>
<TH VALIGN="TOP">CODE</TH><TH VALIGN="TOP">SOURCE</TH><TH VALIGN="TOP">DESCRIPTION</TH>
</TR>
<TR>
<TD VALIGN="TOP">Comex</TD><TD VALIGN="TOP">FpML</TD><TD VALIGN="TOP">2:30 p.m. New York time.<br>
<br>
</TD>
</TR>
<TR>
<TD VALIGN="TOP">ECB</TD><TD VALIGN="TOP">FpML</TD><TD VALIGN="TOP">1:30 p.m. London time.<br>
<br>
</TD>
</TR>
<TR>
<TD VALIGN="TOP">LondonEveningGold</TD><TD VALIGN="TOP">FpML</TD><TD VALIGN="TOP">3:00 p.m. London time.<br>
<br>
</TD>
</TR>
<TR>
<TD VALIGN="TOP">LondonEveningPgm</TD><TD VALIGN="TOP">FpML</TD><TD VALIGN="TOP">2:00 p.m. London time.<br>
<br>
</TD>
</TR>
<TR>
<TD VALIGN="TOP">LondonMorningGold</TD><TD VALIGN="TOP">FpML</TD><TD VALIGN="TOP">10:30 a.m. London time.<br>
<br>
</TD>
</TR>
<TR>
<TD VALIGN="TOP">LondonMorningPgm</TD><TD VALIGN="TOP">FpML</TD><TD VALIGN="TOP">9:45 a.m. London time.<br>
<br>
</TD>
</TR>
<TR>
<TD VALIGN="TOP">Mexico</TD><TD VALIGN="TOP">FpML</TD><TD VALIGN="TOP">12:30 p.m. New York time.<br>
<br>
</TD>
</TR>
<TR>
<TD VALIGN="TOP">NewYork</TD><TD VALIGN="TOP">FpML</TD><TD VALIGN="TOP">10:00 a.m. New York time.<br>
<br>
</TD>
</TR>
<TR>
<TD VALIGN="TOP">NewYorkPgm</TD><TD VALIGN="TOP">FpML</TD><TD VALIGN="TOP">9:30 a.m. New York time.<br>
<br>
</TD>
</TR>
<TR>
<TD VALIGN="TOP">SilverLondon</TD><TD VALIGN="TOP">FpML</TD><TD VALIGN="TOP">12:15 p.m. London time.<br>
<br>
</TD>
</TR>
</TABLE>
<H3>4.10 <A name="dateRelativeToScheme">dateRelativeToScheme</A>
</H3>
<H4>Definition:</H4>
<P>The specification of the anchor date when calculating a derived date as a relative offset from this anchor date.</P>
<H4>URI:</H4>
<P>http://www.fpml.org/spec/2001/date-relative-to-2-0</P>
<H4>Coding Scheme</H4>
<TABLE BORDER="1" CELLSPACING="1" CELLPADDING="4">
<TR>
<TH VALIGN="TOP">CODE</TH><TH VALIGN="TOP">SOURCE</TH><TH VALIGN="TOP">DESCRIPTION</TH>
</TR>
<TR>
<TD VALIGN="TOP">CalculationPeriodEndDate</TD><TD VALIGN="TOP">FpML</TD><TD VALIGN="TOP">The derived date will be calculated as a relative offset from the end date of a calculation period.<br>
<br>
</TD>
</TR>
<TR>
<TD VALIGN="TOP">CalculationPeriodStartDate</TD><TD VALIGN="TOP">FpML</TD><TD VALIGN="TOP">The derived date will be calculated as a relative offset from the start date of a calculation period.<br>
<br>
</TD>
</TR>
<TR>
<TD VALIGN="TOP">CashSettlementPaymentDate</TD><TD VALIGN="TOP">FpML</TD><TD VALIGN="TOP">The derived date will be calculated as a relative offset from the Cash Settlement Payment Date.<br>
<br>
</TD>
</TR>
<TR>
<TD VALIGN="TOP">ExerciseDate</TD><TD VALIGN="TOP">FpML</TD><TD VALIGN="TOP">The derived date will be calculated as a relative offset from the Exercise Date.<br>
<br>
</TD>
</TR>
<TR>
<TD VALIGN="TOP">MandatoryEarlyTerminationDate</TD><TD VALIGN="TOP">FpML</TD><TD VALIGN="TOP">The derived date will be calculated as a relative offset from the Mandatory Early Termination Date.<br>
<br>
</TD>
</TR>
<TR>
<TD VALIGN="TOP">PaymentDate</TD><TD VALIGN="TOP">FpML</TD><TD VALIGN="TOP">The derived date will be calculated as a relative offset from the payment date<br>
<br>
</TD>
</TR>
<TR>
<TD VALIGN="TOP">ResetDate</TD><TD VALIGN="TOP">FpML</TD><TD VALIGN="TOP">The derived date will be calculated as a relative offset from the reset date<br>
<br>
</TD>
</TR>
</TABLE>
<H3>4.11 <A name="dayCountFractionScheme">dayCountFractionScheme</A>
</H3>
<H4>Definition:</H4>
<P>The specification for how the number of days between two dates is calculated for purposes of calculation of a fixed or floating payment amount and the basis for how many days are assumed to be in a year. Day Count Fraction is an ISDA term. The equivalent AFB (Association Francaise de Banques) term is Calculation Basis</P>
<H4>URI:</H4>
<P>http://www.fpml.org/spec/2000/day-count-fraction-1-0</P>
<H4>Coding Scheme</H4>
<TABLE BORDER="1" CELLSPACING="1" CELLPADDING="4">
<TR>
<TH VALIGN="TOP">CODE</TH><TH VALIGN="TOP">SOURCE</TH><TH VALIGN="TOP">DESCRIPTION</TH>
</TR>
<TR>
<TD VALIGN="TOP">1/1</TD><TD VALIGN="TOP">ISDA</TD><TD VALIGN="TOP">Per Annex to the 2000 ISDA Definitions (June 2000 Version), Section 4.16. Day Count Fraction, paragraph (a), i.e.<br>
<br>if "1/1" is specified, 1.<br>
<br>
</TD>
</TR>
<TR>
<TD VALIGN="TOP">30/360</TD><TD VALIGN="TOP">ISDA</TD><TD VALIGN="TOP">Per Annex to the 2000 ISDA Definitions (June 2000 Version), Section 4.16. Day Count Fraction, paragraph (e), i.e.<br>
<br>if "30/360", "360/360" or "Bond Basis" is specified, the number of days in the Calculation Period or Compounding Period in respect of which payment is being made divided by 360 (the number of days to be calculated on the basis of a year of 360 days with 12 30-day months (unless (i) the last day of the Calculation Period or Compounding Period is the 31st day of a month but the first day of the Calculation Period or Compounding Period is a day other than the 30th or 31st day of a month, in which case the month that includes that last day shall not be considered to be shortened to a 30-day month, or (ii) the last day of the Calculation Period or Compounding Period is the last day of the month of February, in which case the month of February shall not be considered to be lengthened to a 30-day month)).<br>
<br>
</TD>
</TR>
<TR>
<TD VALIGN="TOP">30E/360</TD><TD VALIGN="TOP">ISDA</TD><TD VALIGN="TOP">Per Annex to the 2000 ISDA Definitions (June 2000 Version), Section 4.16. Day Count Fraction, paragraph (f), i.e.<br>
<br>if "30E/360" or "Eurobond Basis" is specified, the number of days in the Calculation Period or Compounding Period in respect of which payment is being made divided by 360 (the number of days to be calculated on the basis of a year of 360 days with 12 30-day months, without regard to the date of the first day or last day of the Calculation Period or Compounding Period unless, in the case of the final Calculation Period or Compounding Period, the Termination Date is the last day of the month of February, in which case the month of February shall not be considered to be lengthened to a 30-day month).<br>
<br>
</TD>
</TR>
<TR>
<TD VALIGN="TOP">ACT/360</TD><TD VALIGN="TOP">ISDA</TD><TD VALIGN="TOP">Per Annex to the 2000 ISDA Definitions (June 2000 Version), Section 4.16. Day Count Fraction, paragraph (d), i.e.<br>
<br>if "Actual/360", "Act/360" or "A/360" is specified, the actual number of days in the Calculation Period or Compounding Period in respect of which payment is being made divided by 360.<br>
<br>
</TD>
</TR>
<TR>
<TD VALIGN="TOP">ACT/365.FIXED</TD><TD VALIGN="TOP">ISDA</TD><TD VALIGN="TOP">Per Annex to the 2000 ISDA Definitions (June 2000 Version), Section 4.16. Day Count Fraction, paragraph (c), i.e.<br>
<br>if "Actual/365 (Fixed)", "Act/365 (Fixed)", "A/365 (Fixed)" or "A/365F" is specified, the actual number of days in the Calculation Period or Compounding Period in respect of which payment is being made divided by 365.<br>
<br>
</TD>
</TR>
<TR>
<TD VALIGN="TOP">ACT/ACT.AFB</TD><TD VALIGN="TOP">AFB</TD><TD VALIGN="TOP">The Fixed/Floating Amount will be calculated in accordance with the "BASE EXACT/EXACT" day count fraction, as defined in the "Definitions Communes ?lusieurs Additifs Techniques" published by the Association Fran?se des Banques in September 1994.<br>
<br>
</TD>
</TR>
<TR>
<TD VALIGN="TOP">ACT/ACT.ISDA</TD><TD VALIGN="TOP">ISDA</TD><TD VALIGN="TOP">Per Annex to the 2000 ISDA Definitions (June 2000 Version), Section 4.16. Day Count Fraction, paragraph (b), i.e.<br>
<br>If "Actual/365", "Act/365", "A/365", "Actual/Actual" or "Act/Act" is specified, the actual number of days in the Calculation Period or Compounding Period in respect of which the payment is being made divided by 365 (or, if any portion of that Calculation Period or Compounding Period falls in a leap year, the sum of (i) the actual number of days in that portion of the Calculation Period or Compounding Period falling in a leap year divided by 366 and (ii) the actual number of days in that portion of the Calculation Period or Compounding Period falling in a non-leap year divided by 365).<br>
<br>
</TD>
</TR>
<TR>
<TD VALIGN="TOP">ACT/ACT.ISMA</TD><TD VALIGN="TOP">ISMA</TD><TD VALIGN="TOP">The Fixed/Floating Amount will be calculated in accordance with Rule 251 of the statutes, by-laws, rules and recommendations of the International Securities Market Association, as published in April 1999, as applied to straight and convertible bonds issued after December 31, 1998, as though the Fixed/Floating Amount were the interest coupon on such a bond.<br>
<br>
</TD>
</TR>
</TABLE>
<H3>4.12 <A name="dayTypeScheme">dayTypeScheme</A>
</H3>
<H4>Definition:</H4>
<P>A day type classification used in counting the number of days between two dates.</P>
<H4>URI:</H4>
<P>http://www.fpml.org/spec/2000/day-type-1-0</P>
<H4>Coding Scheme</H4>
<TABLE BORDER="1" CELLSPACING="1" CELLPADDING="4">
<TR>
<TH VALIGN="TOP">CODE</TH><TH VALIGN="TOP">SOURCE</TH><TH VALIGN="TOP">DESCRIPTION</TH>
</TR>
<TR>
<TD VALIGN="TOP">Business</TD><TD VALIGN="TOP">n/a</TD><TD VALIGN="TOP">When calculating the number of days between two dates the count includes only business days.<br>
<br>
</TD>
</TR>
<TR>
<TD VALIGN="TOP">Calendar</TD><TD VALIGN="TOP">n/a</TD><TD VALIGN="TOP">When calculating the number of days between two dates the count includes all calendar days.<br>
<br>
</TD>
</TR>
</TABLE>
<H3>4.13 <A name="discountingTypeScheme">discountingTypeScheme</A>
</H3>
<H4>Definition:</H4>
<P>The method of calculating discounted payment amounts</P>
<H4>URI:</H4>
<P>http://www.fpml.org/spec/2000/discounting-type-1-0</P>
<H4>Coding Scheme</H4>
<TABLE BORDER="1" CELLSPACING="1" CELLPADDING="4">
<TR>
<TH VALIGN="TOP">CODE</TH><TH VALIGN="TOP">SOURCE</TH><TH VALIGN="TOP">DESCRIPTION</TH>
</TR>
<TR>
<TD VALIGN="TOP">FRA</TD><TD VALIGN="TOP">ISDA</TD><TD VALIGN="TOP">Per ISDA 1991 Definitions, Section 9.3. Discounting, paragraph (b)<br>
<br>
</TD>
</TR>
<TR>
<TD VALIGN="TOP">Standard</TD><TD VALIGN="TOP">ISDA</TD><TD VALIGN="TOP">Per ISDA 1991 Definitions, Section 9.3. Discounting, paragraph (a)<br>
<br>
</TD>
</TR>
</TABLE>
<H3>4.14 <A name="exerciseStyleScheme">exerciseStyleScheme</A>
</H3>
<H4>Definition:</H4>
<P>The specification of how an FX OTC option will be exercised.</P>
<H4>URI:</H4>
<P>http://www.fpml.org/spec/2002/exercise-style-scheme-1-0</P>
<H4>Coding Scheme</H4>
<TABLE BORDER="1" CELLSPACING="1" CELLPADDING="4">
<TR>
<TH VALIGN="TOP">CODE</TH><TH VALIGN="TOP">SOURCE</TH><TH VALIGN="TOP">DESCRIPTION</TH>
</TR>
<TR>
<TD VALIGN="TOP">American</TD><TD VALIGN="TOP">FpML</TD><TD VALIGN="TOP">Option can be exercised on any date up to the expiry date.<br>
<br>
</TD>
</TR>
<TR>
<TD VALIGN="TOP">European</TD><TD VALIGN="TOP">FpML</TD><TD VALIGN="TOP">Option can only be exercised on the expiry date.<br>
<br>
</TD>
</TR>
</TABLE>
<H3>4.15 <A name="floatingRateIndexScheme">floatingRateIndexScheme</A>
</H3>
<H4>Definition:</H4>
<P>The specification of an ISDA Rate Option for purposes of determining a relevant raate on a given reset date. Several URIs are defined to allow floating rate index code definitions to be associated with specific definitions and provisions published by ISDA together with proprietary additions</P>
<H4>URI:</H4>
<P>http://www.fpml.org/ext/isda-2000-definitions</P>
<H4>Description:</H4>
			<P>Valid ISDA Rate Options as published by ISDA in the Annex to the 2000 Definitions, Section 7.1. Rate Options, and amended and supplemented through to the tradeDate of the trade. Amendments and supplements to the Annex will be deemed to have been made when published by ISDA</P>
		<H4>Alternate URIs:</H4>
<i>
<H4>URI:</H4>
<P>http://www.fpml.org/ext/isda-2000-definitions-june-2000-version-annex</P>
<H4>Description:</H4>
		<P>Valid ISDA Rate Options as published by ISDA in the Annex to the 2000 ISDA Definitions (June 2000 Version), Section 7.1. Rate Options.</P>
		<H4>URI:</H4>
<P>http://www.fpml.org/ext/isda-euro-definitions</P>
<H4>Description:</H4>
		<P>Valid ISDA Euro Rate Options as published by ISDA in the 1998 ISDA Euro Definintions, Section 3.1. Euro Rate Options</P>
		<H4>URI:</H4>
<P>http://www.fpml.org/ext/isda-1998-supplement</P>
<H4>Description:</H4>
		<P>Valid ISDA Rate Options as published by ISDA in the 1998 Supplement to the 1991 ISDA Definitions, Section 7.1. Rate Options</P>
		<H4>URI:</H4>
<P>http://www.fpml.org/ext/isda-1991-definitions</P>
<H4>Description:</H4>
		<P>Valid ISDA Rate Options as published by ISDA in the 1991 ISDA Definitions, Section 7.1. Rate Options</P>
		</i>
<H3>4.16 <A name="fxBarrierTypeScheme">fxBarrierTypeScheme</A>
</H3>
<H4>Definition:</H4>
<P>The specification of whether a barrier within an FX OTC option is a knockin or knockout, as well as whether it is a standard barrier or a reverse barrier.</P>
<H4>URI:</H4>
<P>http://www.fpml.org/spec/2002/fx-barrier-type-1-0</P>
<H4>Coding Scheme</H4>
<TABLE BORDER="1" CELLSPACING="1" CELLPADDING="4">
<TR>
<TH VALIGN="TOP">CODE</TH><TH VALIGN="TOP">SOURCE</TH><TH VALIGN="TOP">DESCRIPTION</TH>
</TR>
<TR>
<TD VALIGN="TOP">Knockin</TD><TD VALIGN="TOP">FpML</TD><TD VALIGN="TOP">Option exists once the barrier is hit.  The trigger rate is out-of-the money in relation to the strike rate.<br>
<br>
</TD>
</TR>
<TR>
<TD VALIGN="TOP">Knockout</TD><TD VALIGN="TOP">FpML</TD><TD VALIGN="TOP">Option ceases to exist once the barrier is hit.  The trigger rate is out-of the-money in relation to the strike rate.<br>
<br>
</TD>
</TR>
<TR>
<TD VALIGN="TOP">Reverseknockin</TD><TD VALIGN="TOP">FpML</TD><TD VALIGN="TOP">Option exists once the barrier is hit.  The trigger rate is in-the money in relation to the strike rate.<br>
<br>
</TD>
</TR>
<TR>
<TD VALIGN="TOP">Reverseknockout</TD><TD VALIGN="TOP">FpML</TD><TD VALIGN="TOP">Option ceases to exist once the barrier is hit.  The trigger rate is in-the money in relation to the strike rate.<br>
<br>
</TD>
</TR>
</TABLE>
<H3>4.17 <A name="informationProviderScheme">informationProviderScheme</A>
</H3>
<H4>Definition:</H4>
<P>The specification of a list of information providers and vendors who publish financial markets information.  Their information sources will typically be used to determine a relevant market rate, price or index.</P>
<H4>URI:</H4>
<P>http://www.fpml.org/spec/2001/information-provider-1-0</P>
<H4>Description:</H4>
		<P>List compiled from the Annex to the 2000 ISDA Definitions Section 7.2 - Certain Published and Displayed Sources</P>
		<H4>Coding Scheme</H4>
<TABLE BORDER="1" CELLSPACING="1" CELLPADDING="4">
<TR>
<TH VALIGN="TOP">CODE</TH><TH VALIGN="TOP">SOURCE</TH><TH VALIGN="TOP">DESCRIPTION</TH>
</TR>
<TR>
<TD VALIGN="TOP">BankOfCanada</TD><TD VALIGN="TOP">ISDA</TD><TD VALIGN="TOP">The central bank of Canada.<br>
<br>
</TD>
</TR>
<TR>
<TD VALIGN="TOP">Bloomberg</TD><TD VALIGN="TOP">ISDA</TD><TD VALIGN="TOP">Bloomberg LP.<br>
<br>
</TD>
</TR>
<TR>
<TD VALIGN="TOP">FederalReserve</TD><TD VALIGN="TOP">ISDA</TD><TD VALIGN="TOP">The Federal Reserve, the central bank of the United States.<br>
<br>
</TD>
</TR>
<TR>
<TD VALIGN="TOP">FHLBSF</TD><TD VALIGN="TOP">ISDA</TD><TD VALIGN="TOP">The Federal Home Loan Bank of San Francisco, or its successor.<br>
<br>
</TD>
</TR>
<TR>
<TD VALIGN="TOP">ISDA</TD><TD VALIGN="TOP">ISDA</TD><TD VALIGN="TOP">International Swaps and Derivatives Association, Inc.<br>
<br>
</TD>
</TR>
<TR>
<TD VALIGN="TOP">Reuters</TD><TD VALIGN="TOP">ISDA</TD><TD VALIGN="TOP">Reuters Group Plc.<br>
<br>
</TD>
</TR>
<TR>
<TD VALIGN="TOP">SAFEX</TD><TD VALIGN="TOP">ISDA</TD><TD VALIGN="TOP">South African Futures Exchange, or its successor.<br>
<br>
</TD>
</TR>
<TR>
<TD VALIGN="TOP">Telerate</TD><TD VALIGN="TOP">ISDA</TD><TD VALIGN="TOP">Telerate, Inc.<br>
<br>
</TD>
</TR>
</TABLE>
<H3>4.18 <A name="negativeInterestRateTreatmentScheme">negativeInterestRateTreatmentScheme</A>
</H3>
<H4>Definition:</H4>
<P>The method of calculating payment obligations when a floating rate is negative (either due to a quoted negative floating rate or by operation of a spread that is subtracted from the floating rate).</P>
<H4>URI:</H4>
<P>http://www.fpml.org/spec/2001/negative-interest-rate-treatment-scheme-1-0</P>
<H4>Coding Scheme</H4>
<TABLE BORDER="1" CELLSPACING="1" CELLPADDING="4">
<TR>
<TH VALIGN="TOP">CODE</TH><TH VALIGN="TOP">SOURCE</TH><TH VALIGN="TOP">DESCRIPTION</TH>
</TR>
<TR>
<TD VALIGN="TOP">NegativeInterestRateMethod</TD><TD VALIGN="TOP">ISDA</TD><TD VALIGN="TOP">Negative Interest Rate Method. Per 2000 ISDA Definitions, Section 6.4 Negative Interest Rates, paragraphs (b) and (c).<br>
<br>
</TD>
</TR>
<TR>
<TD VALIGN="TOP">ZeroInterestRateMethod</TD><TD VALIGN="TOP">ISDA</TD><TD VALIGN="TOP">Zero Interest Rate Method.  Per 2000 ISDA Definitions, Section 6.4. Negative Interest Rates, paragraphs (d) and (e).<br>
<br>
</TD>
</TR>
</TABLE>
<H3>4.19 <A name="payerReceiverScheme">payerReceiverScheme</A>
</H3>
<H4>Definition:</H4>
<P>The specification of an interest rate stream payer or receiver party.</P>
<H4>URI:</H4>
<P>http://www.fpml.org/spec/2001/payer-receiver-1-0</P>
<H4>Coding Scheme</H4>
<TABLE BORDER="1" CELLSPACING="1" CELLPADDING="4">
<TR>
<TH VALIGN="TOP">CODE</TH><TH VALIGN="TOP">SOURCE</TH><TH VALIGN="TOP">DESCRIPTION</TH>
</TR>
<TR>
<TD VALIGN="TOP">Payer</TD><TD VALIGN="TOP">FpML</TD><TD VALIGN="TOP">The party identified as the stream payer.<br>
<br>
</TD>
</TR>
<TR>
<TD VALIGN="TOP">Receiver</TD><TD VALIGN="TOP">FpML</TD><TD VALIGN="TOP">The party identified as the stream receiver.<br>
<br>
</TD>
</TR>
</TABLE>
<H3>4.20 <A name="payoutScheme">payoutScheme</A>
</H3>
<H4>Definition:</H4>
<P>The specification of how an FX OTC option with a trigger payout will be paid if the trigger condition is met.  The contract will specify whether the payout will occur immediately or on the original value date of the option.</P>
<H4>URI:</H4>
<P>http://www.fpml.org/spec/2002/payout-scheme-1-0</P>
<H4>Coding Scheme</H4>
<TABLE BORDER="1" CELLSPACING="1" CELLPADDING="4">
<TR>
<TH VALIGN="TOP">CODE</TH><TH VALIGN="TOP">SOURCE</TH><TH VALIGN="TOP">DESCRIPTION</TH>
</TR>
<TR>
<TD VALIGN="TOP">Deferred</TD><TD VALIGN="TOP">FpML</TD><TD VALIGN="TOP">If the trigger is hit, the option payout will not be paid now but will be paid on the value date of the original option.<br>
<br>
</TD>
</TR>
<TR>
<TD VALIGN="TOP">Immediate</TD><TD VALIGN="TOP">FpML</TD><TD VALIGN="TOP">If the trigger is hit, the option payout will be paid immediately (i.e., spot from the payout date).<br>
<br>
</TD>
</TR>
</TABLE>
<H3>4.21 <A name="payRelativeToScheme">payRelativeToScheme</A>
</H3>
<H4>Definition:</H4>
<P>The specification of whether payments occur relative to the calculation period start or end date, or the reset date.</P>
<H4>URI:</H4>
<P>http://www.fpml.org/spec/2000/pay-relative-to-1-0</P>
<H4>Coding Scheme</H4>
<TABLE BORDER="1" CELLSPACING="1" CELLPADDING="4">
<TR>
<TH VALIGN="TOP">CODE</TH><TH VALIGN="TOP">SOURCE</TH><TH VALIGN="TOP">DESCRIPTION</TH>
</TR>
<TR>
<TD VALIGN="TOP">CalculationPeriodEndDate</TD><TD VALIGN="TOP">n/a</TD><TD VALIGN="TOP">Payments will occur relative to the last day of each calculation period.<br>
<br>
</TD>
</TR>
<TR>
<TD VALIGN="TOP">CalculationPeriodStartDate</TD><TD VALIGN="TOP">n/a</TD><TD VALIGN="TOP">Payments will occur relative to the first day of each calculation period.<br>
<br>
</TD>
</TR>
<TR>
<TD VALIGN="TOP">ResetDate</TD><TD VALIGN="TOP">n/a</TD><TD VALIGN="TOP">Payments will occur relative to the reset date.<br>
<br>
</TD>
</TR>
</TABLE>
<H3>4.22 <A name="periodScheme">periodScheme</A>
</H3>
<H4>Definition:</H4>
<P>The specification of a time period</P>
<H4>URI:</H4>
<P>http://www.fpml.org/spec/2000/period-1-0</P>
<H4>Coding Scheme</H4>
<TABLE BORDER="1" CELLSPACING="1" CELLPADDING="4">
<TR>
<TH VALIGN="TOP">CODE</TH><TH VALIGN="TOP">SOURCE</TH><TH VALIGN="TOP">DESCRIPTION</TH>
</TR>
<TR>
<TD VALIGN="TOP">D</TD><TD VALIGN="TOP">n/a</TD><TD VALIGN="TOP">Day<br>
<br>
</TD>
</TR>
<TR>
<TD VALIGN="TOP">M</TD><TD VALIGN="TOP">n/a</TD><TD VALIGN="TOP">Month<br>
<br>
</TD>
</TR>
<TR>
<TD VALIGN="TOP">T</TD><TD VALIGN="TOP">n/a</TD><TD VALIGN="TOP">Term<br>
<br>
</TD>
</TR>
<TR>
<TD VALIGN="TOP">W</TD><TD VALIGN="TOP">n/a</TD><TD VALIGN="TOP">Week<br>
<br>
</TD>
</TR>
<TR>
<TD VALIGN="TOP">Y</TD><TD VALIGN="TOP">n/a</TD><TD VALIGN="TOP">Year<br>
<br>
</TD>
</TR>
</TABLE>
<H3>4.23 <A name="premiumQuoteBasisScheme">premiumQuoteBasisScheme</A>
</H3>
<H4>Definition:</H4>
<P>The specification of how the premium for an FX OTC option is quoted.</P>
<H4>URI:</H4>
<P>http://www.fpml.org/spec/2002/premium-quote-basis-scheme-1-0</P>
<H4>Coding Scheme</H4>
<TABLE BORDER="1" CELLSPACING="1" CELLPADDING="4">
<TR>
<TH VALIGN="TOP">CODE</TH><TH VALIGN="TOP">SOURCE</TH><TH VALIGN="TOP">DESCRIPTION</TH>
</TR>
<TR>
<TD VALIGN="TOP">Callcurrencyperputcurrency</TD><TD VALIGN="TOP">FpML</TD><TD VALIGN="TOP">Premium is quoted in the call currency as a percentage of the put currency.<br>
<br>
</TD>
</TR>
<TR>
<TD VALIGN="TOP">Explicit</TD><TD VALIGN="TOP">FpML</TD><TD VALIGN="TOP">Premium is quoted as an explicit amount.<br>
<br>
</TD>
</TR>
<TR>
<TD VALIGN="TOP">Percentageofcallcurrencyamount</TD><TD VALIGN="TOP">FpML</TD><TD VALIGN="TOP">Premium is quoted as a percentage of the callCurrencyAmount.<br>
<br>
</TD>
</TR>
<TR>
<TD VALIGN="TOP">Percentageofputcurrencyamount</TD><TD VALIGN="TOP">FpML</TD><TD VALIGN="TOP">Premium is quoted as a percentage of the putCurrencyAmount.<br>
<br>
</TD>
</TR>
<TR>
<TD VALIGN="TOP">Putcurrencypercallcurrency</TD><TD VALIGN="TOP">FpML</TD><TD VALIGN="TOP">Premium is quoted in the put currency as a percentage of the call currency.<br>
<br>
</TD>
</TR>
</TABLE>
<H3>4.24 <A name="quotationRateTypeScheme">quotationRateTypeScheme</A>
</H3>
<H4>Definition:</H4>
<P>The specification of the type of quotation rate to be obtained from each cash settlement reference bank.</P>
<H4>URI:</H4>
<P>http://www.fpml.org/spec/2001/quotation-rate-type-scheme-1-0</P>
<H4>Coding Scheme</H4>
<TABLE BORDER="1" CELLSPACING="1" CELLPADDING="4">
<TR>
<TH VALIGN="TOP">CODE</TH><TH VALIGN="TOP">SOURCE</TH><TH VALIGN="TOP">DESCRIPTION</TH>
</TR>
<TR>
<TD VALIGN="TOP">Ask</TD><TD VALIGN="TOP">FpML</TD><TD VALIGN="TOP">An ask rate.<br>
<br>
</TD>
</TR>
<TR>
<TD VALIGN="TOP">Bid</TD><TD VALIGN="TOP">FpML</TD><TD VALIGN="TOP">A bid rate.<br>
<br>
</TD>
</TR>
<TR>
<TD VALIGN="TOP">ExercisingPartyPays</TD><TD VALIGN="TOP">FpML</TD><TD VALIGN="TOP">If optional early termination is applicable to a swap transaction, the rate, which may be a bid or ask rate, which would result, if seller is in-the-money, in the higher absolute value of the cash settlement amount, or, is seller is out-of-the-money, in the lower absolute value of the cash settlement amount.<br>
<br>
</TD>
</TR>
<TR>
<TD VALIGN="TOP">Mid</TD><TD VALIGN="TOP">FpML</TD><TD VALIGN="TOP">A mid-market rate.<br>
<br>
</TD>
</TR>
</TABLE>
<H3>4.25 <A name="quoteBasisScheme">quoteBasisScheme</A>
</H3>
<H4>Definition:</H4>
<P>How an exchange rate is quoted</P>
<H4>URI:</H4>
<P>http://www.fpml.org/spec/2001/quote-basis-1-0</P>
<H4>Coding Scheme</H4>
<TABLE BORDER="1" CELLSPACING="1" CELLPADDING="4">
<TR>
<TH VALIGN="TOP">CODE</TH><TH VALIGN="TOP">SOURCE</TH><TH VALIGN="TOP">DESCRIPTION</TH>
</TR>
<TR>
<TD VALIGN="TOP">CURRENCY1PERCURRENCY2</TD><TD VALIGN="TOP">FpML (proposal)</TD><TD VALIGN="TOP">The amount of currency1 for one unit of currency2<br>
<br>
</TD>
</TR>
<TR>
<TD VALIGN="TOP">CURRENCY2PERCURRENCY1</TD><TD VALIGN="TOP">FpML (proposal)</TD><TD VALIGN="TOP">The amount of currency2 for one unit of currency1<br>
<br>
</TD>
</TR>
</TABLE>
<H3>4.26 <A name="rateTreatmentScheme">rateTreatmentScheme</A>
</H3>
<H4>Definition:</H4>
<P>The specification of methods for converting rates from one basis to another.</P>
<H4>URI:</H4>
<P>http://www.fpml.org/spec/2000/rate-treatment-1-0</P>
<H4>Coding Scheme</H4>
<TABLE BORDER="1" CELLSPACING="1" CELLPADDING="4">
<TR>
<TH VALIGN="TOP">CODE</TH><TH VALIGN="TOP">SOURCE</TH><TH VALIGN="TOP">DESCRIPTION</TH>
</TR>
<TR>
<TD VALIGN="TOP">BondEquivalentYield</TD><TD VALIGN="TOP">ISDA</TD><TD VALIGN="TOP">Negative Interest Rate Method.  Per 2000 ISDA Definitions, Section 6.4. Negative Interest Rates, paragraphs (b) and (c).<br>
<br>
</TD>
</TR>
<TR>
<TD VALIGN="TOP">MoneyMarketYield</TD><TD VALIGN="TOP">ISDA</TD><TD VALIGN="TOP">Zero Interest Rate Method.  Per 2000 ISDA Definitions, Section 6.4. Negative Interest Rates, paragraphs (d) and (e).<br>
<br>
</TD>
</TR>
</TABLE>
<H3>4.27 <A name="resetRelativeToScheme">resetRelativeToScheme</A>
</H3>
<H4>Definition:</H4>
<P>The specification of whether resets occur relative to the first or last day of a calculation period.</P>
<H4>URI:</H4>
<P>http://www.fpml.org/spec/2000/reset-relative-to-1-0</P>
<H4>Coding Scheme</H4>
<TABLE BORDER="1" CELLSPACING="1" CELLPADDING="4">
<TR>
<TH VALIGN="TOP">CODE</TH><TH VALIGN="TOP">SOURCE</TH><TH VALIGN="TOP">DESCRIPTION</TH>
</TR>
<TR>
<TD VALIGN="TOP">CalculationPeriodEndDate</TD><TD VALIGN="TOP">n/a</TD><TD VALIGN="TOP">Resets will occur relative to the last day of each calculation period.<br>
<br>
</TD>
</TR>
<TR>
<TD VALIGN="TOP">CalculationPeriodStartDate</TD><TD VALIGN="TOP">n/a</TD><TD VALIGN="TOP">Resets will occur relative to the first day of each calculation period.<br>
<br>
</TD>
</TR>
</TABLE>
<H3>4.28 <A name="rollConventionScheme">rollConventionScheme</A>
</H3>
<H4>Definition:</H4>
<P>The convention for determining the sequence of calculation period end dates. It is used in conjunction with a specified frequency and the regular period start date of a calculation period, e.g. semi-annual IMM roll dates.</P>
<H4>URI:</H4>
<P>http://www.fpml.org/spec/2000/roll-convention-1-0</P>
<H4>Coding Scheme</H4>
<TABLE BORDER="1" CELLSPACING="1" CELLPADDING="4">
<TR>
<TH VALIGN="TOP">CODE</TH><TH VALIGN="TOP">SOURCE</TH><TH VALIGN="TOP">DESCRIPTION</TH>
</TR>
<TR>
<TD VALIGN="TOP">1</TD><TD VALIGN="TOP">n/a</TD><TD VALIGN="TOP">Rolls on the 1st day of the month.<br>
<br>
</TD>
</TR>
<TR>
<TD VALIGN="TOP">10</TD><TD VALIGN="TOP">n/a</TD><TD VALIGN="TOP">Rolls on the 10th day of the month.<br>
<br>
</TD>
</TR>
<TR>
<TD VALIGN="TOP">11</TD><TD VALIGN="TOP">n/a</TD><TD VALIGN="TOP">Rolls on the 11th day of the month.<br>
<br>
</TD>
</TR>
<TR>
<TD VALIGN="TOP">12</TD><TD VALIGN="TOP">n/a</TD><TD VALIGN="TOP">Rolls on the 12th day of the month.<br>
<br>
</TD>
</TR>
<TR>
<TD VALIGN="TOP">13</TD><TD VALIGN="TOP">n/a</TD><TD VALIGN="TOP">Rolls on the 13th day of the month.<br>
<br>
</TD>
</TR>
<TR>
<TD VALIGN="TOP">14</TD><TD VALIGN="TOP">n/a</TD><TD VALIGN="TOP">Rolls on the 14th day of the month.<br>
<br>
</TD>
</TR>
<TR>
<TD VALIGN="TOP">15</TD><TD VALIGN="TOP">n/a</TD><TD VALIGN="TOP">Rolls on the 15th day of the month.<br>
<br>
</TD>
</TR>
<TR>
<TD VALIGN="TOP">16</TD><TD VALIGN="TOP">n/a</TD><TD VALIGN="TOP">Rolls on the 16th day of the month.<br>
<br>
</TD>
</TR>
<TR>
<TD VALIGN="TOP">17</TD><TD VALIGN="TOP">n/a</TD><TD VALIGN="TOP">Rolls on the 17th day of the month.<br>
<br>
</TD>
</TR>
<TR>
<TD VALIGN="TOP">18</TD><TD VALIGN="TOP">n/a</TD><TD VALIGN="TOP">Rolls on the 18th day of the month.<br>
<br>
</TD>
</TR>
<TR>
<TD VALIGN="TOP">19</TD><TD VALIGN="TOP">n/a</TD><TD VALIGN="TOP">Rolls on the 19th day of the month.<br>
<br>
</TD>
</TR>
<TR>
<TD VALIGN="TOP">2</TD><TD VALIGN="TOP">n/a</TD><TD VALIGN="TOP">Rolls on the 2nd day of the month.<br>
<br>
</TD>
</TR>
<TR>
<TD VALIGN="TOP">20</TD><TD VALIGN="TOP">n/a</TD><TD VALIGN="TOP">Rolls on the 20th day of the month.<br>
<br>
</TD>
</TR>
<TR>
<TD VALIGN="TOP">21</TD><TD VALIGN="TOP">n/a</TD><TD VALIGN="TOP">Rolls on the 21st day of the month.<br>
<br>
</TD>
</TR>
<TR>
<TD VALIGN="TOP">22</TD><TD VALIGN="TOP">n/a</TD><TD VALIGN="TOP">Rolls on the 22nd day of the month.<br>
<br>
</TD>
</TR>
<TR>
<TD VALIGN="TOP">23</TD><TD VALIGN="TOP">n/a</TD><TD VALIGN="TOP">Rolls on the 23rd day of the month.<br>
<br>
</TD>
</TR>
<TR>
<TD VALIGN="TOP">24</TD><TD VALIGN="TOP">n/a</TD><TD VALIGN="TOP">Rolls on the 24th day of the month.<br>
<br>
</TD>
</TR>
<TR>
<TD VALIGN="TOP">25</TD><TD VALIGN="TOP">n/a</TD><TD VALIGN="TOP">Rolls on the 25th day of the month.<br>
<br>
</TD>
</TR>
<TR>
<TD VALIGN="TOP">26</TD><TD VALIGN="TOP">n/a</TD><TD VALIGN="TOP">Rolls on the 26th day of the month.<br>
<br>
</TD>
</TR>
<TR>
<TD VALIGN="TOP">27</TD><TD VALIGN="TOP">n/a</TD><TD VALIGN="TOP">Rolls on the 27th day of the month.<br>
<br>
</TD>
</TR>
<TR>
<TD VALIGN="TOP">28</TD><TD VALIGN="TOP">n/a</TD><TD VALIGN="TOP">Rolls on the 28th day of the month.<br>
<br>
</TD>
</TR>
<TR>
<TD VALIGN="TOP">29</TD><TD VALIGN="TOP">n/a</TD><TD VALIGN="TOP">Rolls on the 29th day of the month.<br>
<br>
</TD>
</TR>
<TR>
<TD VALIGN="TOP">3</TD><TD VALIGN="TOP">n/a</TD><TD VALIGN="TOP">Rolls on the 3rd day of the month.<br>
<br>
</TD>
</TR>
<TR>
<TD VALIGN="TOP">30</TD><TD VALIGN="TOP">n/a</TD><TD VALIGN="TOP">Rolls on the 30th day of the month.<br>
<br>
</TD>
</TR>
<TR>
<TD VALIGN="TOP">4</TD><TD VALIGN="TOP">n/a</TD><TD VALIGN="TOP">Rolls on the 4th day of the month.<br>
<br>
</TD>
</TR>
<TR>
<TD VALIGN="TOP">5</TD><TD VALIGN="TOP">n/a</TD><TD VALIGN="TOP">Rolls on the 4th day of the month.<br>
<br>
</TD>
</TR>
<TR>
<TD VALIGN="TOP">6</TD><TD VALIGN="TOP">n/a</TD><TD VALIGN="TOP">Rolls on the 6th day of the month.<br>
<br>
</TD>
</TR>
<TR>
<TD VALIGN="TOP">7</TD><TD VALIGN="TOP">n/a</TD><TD VALIGN="TOP">Rolls on the 7th day of the month.<br>
<br>
</TD>
</TR>
<TR>
<TD VALIGN="TOP">8</TD><TD VALIGN="TOP">n/a</TD><TD VALIGN="TOP">Rolls on the 8th day of the month.<br>
<br>
</TD>
</TR>
<TR>
<TD VALIGN="TOP">9</TD><TD VALIGN="TOP">n/a</TD><TD VALIGN="TOP">Rolls on the 9th day of the month.<br>
<br>
</TD>
</TR>
<TR>
<TD VALIGN="TOP">CADIMM</TD><TD VALIGN="TOP">n/a</TD><TD VALIGN="TOP">The last trading day/expiration day of the Canadian Derivatives Exchange (Bourse de Montr&#39020; Inc) Three-month Canadian Bankers' Acceptance Futures (Ticker Symbol BAX). The second London banking day prior to the third Wednesday of the contract month. If the determined day is a Bourse or bank holiday in Montreal or Toronto, the last trading day shall be the previous bank business day. Per Canadian Derivatives Exchange BAX contract specification.<br>
<br>
</TD>
</TR>
<TR>
<TD VALIGN="TOP">EOM</TD><TD VALIGN="TOP">n/a</TD><TD VALIGN="TOP">Rolls on month end dates irrespective of the length of the month and the previous roll day.<br>
<br>
</TD>
</TR>
<TR>
<TD VALIGN="TOP">FRI</TD><TD VALIGN="TOP">n/a</TD><TD VALIGN="TOP">Rolling weekly on a Friday.<br>
<br>
</TD>
</TR>
<TR>
<TD VALIGN="TOP">FRN</TD><TD VALIGN="TOP">ISDA</TD><TD VALIGN="TOP">Roll days are determined according to the FRN Convention or Eurodollar Convention as described in ISDA 1991 definitions.<br>
<br>
</TD>
</TR>
<TR>
<TD VALIGN="TOP">IMM</TD><TD VALIGN="TOP">ISDA</TD><TD VALIGN="TOP">IMM Settlement Dates. The third Wednesday of the (delivery) month.<br>
<br>
</TD>
</TR>
<TR>
<TD VALIGN="TOP">MON</TD><TD VALIGN="TOP">n/a</TD><TD VALIGN="TOP">Rolling weekly on a Monday.<br>
<br>
</TD>
</TR>
<TR>
<TD VALIGN="TOP">None</TD><TD VALIGN="TOP">n/a</TD><TD VALIGN="TOP">The roll convention is not required. For example, in the case of a daily calculation frequency.<br>
<br>
</TD>
</TR>
<TR>
<TD VALIGN="TOP">SAT</TD><TD VALIGN="TOP">n/a</TD><TD VALIGN="TOP">Rolling weekly on a Saturday.<br>
<br>
</TD>
</TR>
<TR>
<TD VALIGN="TOP">SFE</TD><TD VALIGN="TOP">SFE</TD><TD VALIGN="TOP">Sydney Futures Exchange 90-Day Bank Accepted Bill Futures Settlement Dates. The second Friday of the (delivery) month.<br>
<br>
</TD>
</TR>
<TR>
<TD VALIGN="TOP">SUN</TD><TD VALIGN="TOP">n/a</TD><TD VALIGN="TOP">Rolling weekly on a Sunday.<br>
<br>
</TD>
</TR>
<TR>
<TD VALIGN="TOP">TBILL</TD><TD VALIGN="TOP">Bureau of the Public Debt</TD><TD VALIGN="TOP">13-week and 26-week U.S. Treasury Bill Auction Dates. Each Monday except for U.S. (New York) holidays when it will occur on a Tuesday.<br>
<br>
</TD>
</TR>
<TR>
<TD VALIGN="TOP">THU</TD><TD VALIGN="TOP">n/a</TD><TD VALIGN="TOP">Rolling weekly on a Thursday.<br>
<br>
</TD>
</TR>
<TR>
<TD VALIGN="TOP">TUE</TD><TD VALIGN="TOP">n/a</TD><TD VALIGN="TOP">Rolling weekly on a Tuesday.<br>
<br>
</TD>
</TR>
<TR>
<TD VALIGN="TOP">WED</TD><TD VALIGN="TOP">n/a</TD><TD VALIGN="TOP">Rolling weekly on a Wednesday.<br>
<br>
</TD>
</TR>
</TABLE>
<H3>4.29 <A name="roundingDirectionScheme">roundingDirectionScheme</A>
</H3>
<H4>Definition:</H4>
<P>The method of rounding a fractional number.</P>
<H4>URI:</H4>
<P>http://www.fpml.org/spec/2000/rounding-direction-1-0</P>
<H4>Coding Scheme</H4>
<TABLE BORDER="1" CELLSPACING="1" CELLPADDING="4">
<TR>
<TH VALIGN="TOP">CODE</TH><TH VALIGN="TOP">SOURCE</TH><TH VALIGN="TOP">DESCRIPTION</TH>
</TR>
<TR>
<TD VALIGN="TOP">Down</TD><TD VALIGN="TOP">n/a</TD><TD VALIGN="TOP">A fractional number will be rounded down to the specified number of decimal places (the precision).<br>
<br>
</TD>
</TR>
<TR>
<TD VALIGN="TOP">Nearest</TD><TD VALIGN="TOP">n/a</TD><TD VALIGN="TOP">A fractional number will be rounded either up or down to the specified number of decimal palces depending on it's value.<br>
<br>
</TD>
</TR>
<TR>
<TD VALIGN="TOP">Up</TD><TD VALIGN="TOP">n/a</TD><TD VALIGN="TOP">A fractional number will be rounded up to the specified number of decimal places (the precision).<br>
<br>
</TD>
</TR>
</TABLE>
<H3>4.30 <A name="routingIdCodeScheme">routingIdCodeScheme</A>
</H3>
<H4>Definition:</H4>
<P>The specification of the routing id code, which can be used to determine the coding convention for the settlement.</P>
<H4>URI:</H4>
<P>http://www.fpml.org/spec/2002/routing-id-code-scheme-1-0</P>
<H4>Coding Scheme</H4>
<TABLE BORDER="1" CELLSPACING="1" CELLPADDING="4">
<TR>
<TH VALIGN="TOP">CODE</TH><TH VALIGN="TOP">SOURCE</TH><TH VALIGN="TOP">DESCRIPTION</TH>
</TR>
<TR>
<TD VALIGN="TOP">ABA</TD><TD VALIGN="TOP">FpML</TD><TD VALIGN="TOP">ABA number.<br>
<br>
</TD>
</TR>
<TR>
<TD VALIGN="TOP">BIC</TD><TD VALIGN="TOP">FpML</TD><TD VALIGN="TOP">SWIFT-assigned BIC code.<br>
<br>
</TD>
</TR>
<TR>
<TD VALIGN="TOP">ChapsNumber</TD><TD VALIGN="TOP">FpML</TD><TD VALIGN="TOP">Chaps account number.<br>
<br>
</TD>
</TR>
<TR>
<TD VALIGN="TOP">ChipsUID</TD><TD VALIGN="TOP">FpML</TD><TD VALIGN="TOP">Chips UID code.<br>
<br>
</TD>
</TR>
<TR>
<TD VALIGN="TOP">IBAN</TD><TD VALIGN="TOP">FpML</TD><TD VALIGN="TOP">European Banking Federation number.<br>
<br>
</TD>
</TR>
<TR>
<TD VALIGN="TOP">NatBankId</TD><TD VALIGN="TOP">FpML</TD><TD VALIGN="TOP">National Bank id code.<br>
<br>
</TD>
</TR>
</TABLE>
<H3>4.31 <A name="settlementMethodScheme">settlementMethodScheme</A>
</H3>
<H4>Definition:</H4>
<P>The specification of the method for settling a particular trade.</P>
<H4>URI:</H4>
<P>http://www.fpml.org/spec/2002/settlement-method-scheme-1-0</P>
<H4>Coding Scheme</H4>
<TABLE BORDER="1" CELLSPACING="1" CELLPADDING="4">
<TR>
<TH VALIGN="TOP">CODE</TH><TH VALIGN="TOP">SOURCE</TH><TH VALIGN="TOP">DESCRIPTION</TH>
</TR>
<TR>
<TD VALIGN="TOP">Chaps</TD><TD VALIGN="TOP">FpML</TD><TD VALIGN="TOP">To be settled via Chaps network.<br>
<br>
</TD>
</TR>
<TR>
<TD VALIGN="TOP">ChipsABA</TD><TD VALIGN="TOP">FpML</TD><TD VALIGN="TOP">To be settled via Chips ABA.<br>
<br>
</TD>
</TR>
<TR>
<TD VALIGN="TOP">ChipsUID</TD><TD VALIGN="TOP">FpML</TD><TD VALIGN="TOP">To be settled via Chips UID.<br>
<br>
</TD>
</TR>
<TR>
<TD VALIGN="TOP">CLS</TD><TD VALIGN="TOP">FpML</TD><TD VALIGN="TOP">To be settled via CLS Bank.<br>
<br>
</TD>
</TR>
<TR>
<TD VALIGN="TOP">DDA</TD><TD VALIGN="TOP">FpML</TD><TD VALIGN="TOP">To be settled over DDA account.<br>
<br>
</TD>
</TR>
<TR>
<TD VALIGN="TOP">Fedwire</TD><TD VALIGN="TOP">FpML</TD><TD VALIGN="TOP">To be settled via U.S. Fedwire.<br>
<br>
</TD>
</TR>
<TR>
<TD VALIGN="TOP">SWIFT</TD><TD VALIGN="TOP">FpML</TD><TD VALIGN="TOP">To be settled via SWIFT network.<br>
<br>
</TD>
</TR>
</TABLE>
<H3>4.32 <A name="sideRateBasisScheme">sideRateBasisScheme</A>
</H3>
<H4>Definition:</H4>
<P>The specification of how an individual currency in an FX trade is quoted relative to the base currency.</P>
<H4>URI:</H4>
<P>http://www.fpml.org/spec/2002/side-rate-basis-scheme-1-0</P>
<H4>Coding Scheme</H4>
<TABLE BORDER="1" CELLSPACING="1" CELLPADDING="4">
<TR>
<TH VALIGN="TOP">CODE</TH><TH VALIGN="TOP">SOURCE</TH><TH VALIGN="TOP">DESCRIPTION</TH>
</TR>
<TR>
<TD VALIGN="TOP">Basecurrencypercurrency1</TD><TD VALIGN="TOP">FpML</TD><TD VALIGN="TOP">The amount of the baseCurrency for one unit of exchangedCurrency1.<br>
<br>
</TD>
</TR>
<TR>
<TD VALIGN="TOP">Basecurrencypercurrency2</TD><TD VALIGN="TOP">FpML</TD><TD VALIGN="TOP">The amount of the baseCurrency for one unit of exchangedCurrency2.<br>
<br>
</TD>
</TR>
<TR>
<TD VALIGN="TOP">Currency1perbasecurrency</TD><TD VALIGN="TOP">FpML</TD><TD VALIGN="TOP">The amount of the exchangedCurrency1 for one unit of baseCurrency.<br>
<br>
</TD>
</TR>
<TR>
<TD VALIGN="TOP">Currency2perbasecurrency</TD><TD VALIGN="TOP">FpML</TD><TD VALIGN="TOP">The amount of the exchangedCurrency2 for one unit of baseCurrency.<br>
<br>
</TD>
</TR>
</TABLE>
<H3>4.33 <A name="standardSettlementStyleScheme">standardSettlementStyleScheme</A>
</H3>
<H4>Definition:</H4>
<P>The code specification of whether a trade is settling using standard settlement instructions as well as whether it is a candidate for settlement netting.</P>
<H4>URI:</H4>
<P>http://www.fpml.org/spec/2002/standard-settlement-style-scheme-1-0</P>
<H4>Coding Scheme</H4>
<TABLE BORDER="1" CELLSPACING="1" CELLPADDING="4">
<TR>
<TH VALIGN="TOP">CODE</TH><TH VALIGN="TOP">SOURCE</TH><TH VALIGN="TOP">DESCRIPTION</TH>
</TR>
<TR>
<TD VALIGN="TOP">Net</TD><TD VALIGN="TOP">FpML</TD><TD VALIGN="TOP">This trade is a candidate for settlement netting.<br>
<br>
</TD>
</TR>
<TR>
<TD VALIGN="TOP">Standard</TD><TD VALIGN="TOP">FpML</TD><TD VALIGN="TOP">This trade will settle using standard pre-determined funds settlement instructions.<br>
<br>
</TD>
</TR>
<TR>
<TD VALIGN="TOP">StandardAndNet</TD><TD VALIGN="TOP">FpML</TD><TD VALIGN="TOP">This trade will settle using standard pre-determined funds settlement instructions and is a candidate for settlement netting.<br>
<br>
</TD>
</TR>
</TABLE>
<H3>4.34 <A name="stepRelativeToScheme">stepRelativeToScheme</A>
</H3>
<H4>Definition:</H4>
<P>The specification of whether a percentage rate change, used to calculate a change in notional outstanding, is expressed as a percentage of the initial notional amount or the previously outstanding notional amount.</P>
<H4>URI:</H4>
<P>http://ww.fpml.org/spec/2000/step-relative-to-1-0</P>
<H4>Coding Scheme</H4>
<TABLE BORDER="1" CELLSPACING="1" CELLPADDING="4">
<TR>
<TH VALIGN="TOP">CODE</TH><TH VALIGN="TOP">SOURCE</TH><TH VALIGN="TOP">DESCRIPTION</TH>
</TR>
<TR>
<TD VALIGN="TOP">Initial</TD><TD VALIGN="TOP">n/a</TD><TD VALIGN="TOP">Change in notional to be applied is calculated by multiplying the percentage rate by the initial notional amount.<br>
<br>
</TD>
</TR>
<TR>
<TD VALIGN="TOP">Previous</TD><TD VALIGN="TOP">n/a</TD><TD VALIGN="TOP">Change in notional to be applied is calculated by multiplying the percentage rate by the previously outstanding notional amount.<br>
<br>
</TD>
</TR>
</TABLE>
<H3>4.35 <A name="strikeQuoteBasisScheme">strikeQuoteBasisScheme</A>
</H3>
<H4>Definition:</H4>
<P>The specification of how an FX OTC option strike price is quoted.</P>
<H4>URI:</H4>
<P>http://www.fpml.org/spec/2002/strike-quote-basis-scheme-1-0</P>
<H4>Coding Scheme</H4>
<TABLE BORDER="1" CELLSPACING="1" CELLPADDING="4">
<TR>
<TH VALIGN="TOP">CODE</TH><TH VALIGN="TOP">SOURCE</TH><TH VALIGN="TOP">DESCRIPTION</TH>
</TR>
<TR>
<TD VALIGN="TOP">Callcurrencyperputcurrency</TD><TD VALIGN="TOP">FpML</TD><TD VALIGN="TOP">The strike price is an amount of callCurrency per one unit of putCurrency.<br>
<br>
</TD>
</TR>
<TR>
<TD VALIGN="TOP">Putcurrencypercallcurrency</TD><TD VALIGN="TOP">FpML</TD><TD VALIGN="TOP">The strike price is an amount of putCurrency per one unit of callCurrency.<br>
<br>
</TD>
</TR>
</TABLE>
<H3>4.36 <A name="touchConditionScheme">touchConditionScheme</A>
</H3>
<H4>Definition:</H4>
<P>The specification of, for American-style digitals, whether the trigger level must be touched or not touched.</P>
<H4>URI:</H4>
<P>http://www.fpml.org/spec/2002/touch-condition-scheme-1-0</P>
<H4>Coding Scheme</H4>
<TABLE BORDER="1" CELLSPACING="1" CELLPADDING="4">
<TR>
<TH VALIGN="TOP">CODE</TH><TH VALIGN="TOP">SOURCE</TH><TH VALIGN="TOP">DESCRIPTION</TH>
</TR>
<TR>
<TD VALIGN="TOP">Notouch</TD><TD VALIGN="TOP">FpML</TD><TD VALIGN="TOP">The spot rate has not touched the predetermined trigger rate at any time over the life of the option for the payout to occur.<br>
<br>
</TD>
</TR>
<TR>
<TD VALIGN="TOP">Touch</TD><TD VALIGN="TOP">FpML</TD><TD VALIGN="TOP">The spot rate must have touched the predetermined trigger rate at any time over the life of the option for the payout to occur.<br>
<br>
</TD>
</TR>
</TABLE>
<H3>4.37 <A name="triggerConditionScheme">triggerConditionScheme</A>
</H3>
<H4>Definition:</H4>
<P>The specification of whether a payout will occur on an option depending upon whether the spot rate is above or below the trigger rate.</P>
<H4>URI:</H4>
<P>http://www.fpml.org/spec/2002/trigger-condition-scheme-1-0</P>
<H4>Coding Scheme</H4>
<TABLE BORDER="1" CELLSPACING="1" CELLPADDING="4">
<TR>
<TH VALIGN="TOP">CODE</TH><TH VALIGN="TOP">SOURCE</TH><TH VALIGN="TOP">DESCRIPTION</TH>
</TR>
<TR>
<TD VALIGN="TOP">Above</TD><TD VALIGN="TOP">FpML</TD><TD VALIGN="TOP">The spot rate must be greater than or equal to the trigger rate.<br>
<br>
</TD>
</TR>
<TR>
<TD VALIGN="TOP">Below</TD><TD VALIGN="TOP">FpML</TD><TD VALIGN="TOP">The spot rate must be less than or equal to the trigger rate.<br>
<br>
</TD>
</TR>
</TABLE>
<H3>4.38 <A name="weeklyRollConventionScheme">weeklyRollConventionScheme</A>
</H3>
<H4>Definition:</H4>
<P>The specification of a weekly roll day.</P>
<H4>URI:</H4>
<P>http://wwww.fpml.org/spec/2000/weekly-roll-convention-1-0</P>
<H4>Coding Scheme</H4>
<TABLE BORDER="1" CELLSPACING="1" CELLPADDING="4">
<TR>
<TH VALIGN="TOP">CODE</TH><TH VALIGN="TOP">SOURCE</TH><TH VALIGN="TOP">DESCRIPTION</TH>
</TR>
<TR>
<TD VALIGN="TOP">FRI</TD><TD VALIGN="TOP">n/a</TD><TD VALIGN="TOP">Friday<br>
<br>
</TD>
</TR>
<TR>
<TD VALIGN="TOP">MON</TD><TD VALIGN="TOP">n/a</TD><TD VALIGN="TOP">Monday<br>
<br>
</TD>
</TR>
<TR>
<TD VALIGN="TOP">SAT</TD><TD VALIGN="TOP">n/a</TD><TD VALIGN="TOP">Saturday<br>
<br>
</TD>
</TR>
<TR>
<TD VALIGN="TOP">SUN</TD><TD VALIGN="TOP">n/a</TD><TD VALIGN="TOP">Sunday<br>
<br>
</TD>
</TR>
<TR>
<TD VALIGN="TOP">THU</TD><TD VALIGN="TOP">n/a</TD><TD VALIGN="TOP">Thursday<br>
<br>
</TD>
</TR>
<TR>
<TD VALIGN="TOP">TUE</TD><TD VALIGN="TOP">n/a</TD><TD VALIGN="TOP">Tuesday<br>
<br>
</TD>
</TR>
<TR>
<TD VALIGN="TOP">WED</TD><TD VALIGN="TOP">n/a</TD><TD VALIGN="TOP">Wednesday<br>
<br>
</TD>
</TR>
</TABLE>
</UL>
</UL>
</BODY>
</HTML>
