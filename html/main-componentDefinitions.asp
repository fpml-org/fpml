<%response.buffer=true%>
<html>
<head>
<TITLE>FpML Main Component Definitions</TITLE>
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
<H1 ALIGN="LEFT">FpML Main Component Definitions<br>Working Draft 30 January 2002</H1>
<H2 ALIGN="LEFT">Version:
			3.0<br>
</H2>
<H4 ALIGN="LEFT">This version:
			<i>http://www.fpml.org/spec/2002/wd-fpml-main-componentDefinitions-3-0-2002-01-30</i>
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
<B>DTD:</B>wd-fpml-dtd-main-3-0-2002-01-30.dtd<H2>Entity Definitions</H2>
<H3>
<A NAME="FpML_Party"></A><FONT FACE="Courier New,Courier">FpML_Party</FONT>
</H3>
<FONT FACE="Arial,Times Roman" SIZE="-1">
<BR>
<B><I>Description:</I></B>
<BR>
<BR>
<P>An entity for defining party identifier information.</P>
</FONT><FONT FACE="Arial,Times Roman" SIZE="-1">
<P>
<BR>
<B><I>Figure:</I></B>
</P>
<P>
<BR>
<IMG SRC="images\FpML_Party.gif"></P>
</FONT><FONT FACE="Arial,Times Roman" SIZE="-1">
<P>
<BR>
<B><I>Contents:</I></B>
</P>
</FONT><FONT FACE="Courier New,Courier" SIZE="-1">
			<BR>
<B>partyId</B>
  (exactly one occurrence; of type <i>string</i>, an enumerated domain value defined by <i<i><A href="schemeDefinitions.asp#partyIdScheme">partyIdScheme</A></i>)
   <UL>
<UL>
<BR>
</UL>
<LI>
<P>A party identifier, e.g. a S.W.I.F.T. bank identifier code (BIC).</P>
</LI>
</UL>
			<BR>
<B>partyName</B>
  (zero or one occurrence; of type <i>string</i>)
  <UL>
<UL>
<BR>
</UL>
<LI>
<P>The name of the party. A free format string. FpML does not define usage rules for this element</P>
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
<A href="dataDictionary.asp#party">party</A>
</P>
</FONT><FONT FACE="Arial,Times Roman" SIZE="-1">
<P>
<BR>
<B><I>DTD Fragment:</I></B>
</P>
</FONT><FONT FACE="Courier New,Courier" SIZE="-1">
<P>
<BR>&lt;!ENTITY % FpML_Party "partyId , partyName?"&gt;</P>
<BR>
</FONT>
<HR ALIGN="CENTER">
<H3>
<A NAME="FpML_PartyTradeIdentifier"></A><FONT FACE="Courier New,Courier">FpML_PartyTradeIdentifier</FONT>
</H3>
<FONT FACE="Arial,Times Roman" SIZE="-1">
<BR>
<B><I>Description:</I></B>
<BR>
<BR>
<P>An entity for defining one or more trade reference identifiers allocated to the trade by a party. A link identifier allows the trade to be associated with other related trades, e.g. trades forming part of a larger structured transaction. It is expected that for external communication of a trade there will be only one tradeId sent in the document per party.</P>
</FONT><FONT FACE="Arial,Times Roman" SIZE="-1">
<P>
<BR>
<B><I>Figure:</I></B>
</P>
<P>
<BR>
<IMG SRC="images\FpML_PartyTradeIdentifier.gif"></P>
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
<B>tradeId</B>
  (one or more occurrences; of type <i>string</i>, an enumerated domain value defined by <i<i><A href="schemeDefinitions.asp#tradeIdScheme">tradeIdScheme</A></i>)
   <UL>
<UL>
<BR>
</UL>
<LI>
<P>A trade reference identifier allocated by a party. FpML does not define the domain values associated with this element. Note that the domain values for this element are not strictly an enumerated list.</P>
</LI>
</UL>
			<BR>
<B>linkId</B>
  (zero or more occurrences; of type <i>string</i>, an enumerated domain value defined by <i<i><A href="schemeDefinitions.asp#linkIdScheme">linkIdScheme</A></i>)
   <UL>
<UL>
<BR>
</UL>
<LI>
<P>A link identifier allowing the trade to be associated with other related trades, e.g. the linkId may contain a tradeId for an associated trade or several related trades may be given the same linkId. FpML does not define the domain values associated with this element. Note that the domain values for this element are not strictly an enumerated list.</P>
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
<A href="dataDictionary.asp#partyTradeIdentifier">partyTradeIdentifier</A>
</P>
</FONT><FONT FACE="Arial,Times Roman" SIZE="-1">
<P>
<BR>
<B><I>DTD Fragment:</I></B>
</P>
</FONT><FONT FACE="Courier New,Courier" SIZE="-1">
<P>
<BR>&lt;!ENTITY % FpML_PartyTradeIdentifier "partyReference , tradeId+ , linkId*"&gt;</P>
<BR>
</FONT>
<HR ALIGN="CENTER">
<H3>
<A NAME="FpML_ProductSelection"></A><FONT FACE="Courier New,Courier">FpML_ProductSelection</FONT>
</H3>
<FONT FACE="Arial,Times Roman" SIZE="-1">
<BR>
<B><I>Description:</I></B>
<BR>
<BR>
<P>An entity listing the available products within FpML.</P>
</FONT><FONT FACE="Arial,Times Roman" SIZE="-1">
<P>
<BR>
<B><I>Figure:</I></B>
</P>
<P>
<BR>
<IMG SRC="images\FpML_ProductSelection.gif"></P>
</FONT><FONT FACE="Arial,Times Roman" SIZE="-1">
<P>
<BR>
<B><I>Contents:</I></B>
</P>
</FONT><FONT FACE="Courier New,Courier" SIZE="-1">
			<BR>Either<UL>
<BR>
<B>bulletPayment</B>
  (exactly one occurrence; contains the sub-element(s) defined by exactly one occurrence of the entity <A HREF="ird-componentDefinitions.asp#FpML_BulletPayment">FpML_BulletPayment</A>)
  <UL>
<UL>
<BR>
</UL>
<LI>
<P>A product to represent one or more known payments.</P>
</LI>
</UL>
</UL>
<BR>Or<UL>
<BR>
<B>capFloor</B>
  (exactly one occurrence; contains the sub-element(s) defined by exactly one occurrence of the entity <A HREF="ird-componentDefinitions.asp#FpML_CapFloor">FpML_CapFloor</A>)
  <UL>
<UL>
<BR>
</UL>
<LI>
<P>A cap, floor or cap floor structures product definition.</P>
</LI>
</UL>
</UL>
<BR>Or<UL>
<BR>
<B>fra</B>
  (exactly one occurrence; contains the sub-element(s) defined by exactly one occurrence of the entity <A HREF="ird-componentDefinitions.asp#FpML_Fra">FpML_Fra</A>)
  <UL>
<UL>
<BR>
</UL>
<LI>
<P>A forward rate agreement product definition.</P>
</LI>
</UL>
</UL>
<BR>Or<UL>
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
</UL>
<BR>Or<UL>
<BR>
<B>swaption</B>
  (exactly one occurrence; contains the sub-element(s) defined by exactly one occurrence of the entity <A HREF="ird-componentDefinitions.asp#FpML_Swaption">FpML_Swaption</A>)
  <UL>
<UL>
<BR>
</UL>
<LI>
<P>A swaption product definition.</P>
</LI>
</UL>
</UL>
<BR>Or<UL>
<BR>
<B>fxSingleLeg</B>
  (exactly one occurrence; contains the sub-element(s) defined by exactly one occurrence of the entity <A HREF="fx-componentDefinitions.asp#FpML_FXLeg">FpML_FXLeg</A>)
  <UL>
<UL>
<BR>
</UL>
<LI>
<P>A single-legged FX transaction definition (e.g., spot or forward).</P>
</LI>
</UL>
</UL>
<BR>Or<UL>
<BR>
<B>fxSwap</B>
  (exactly one occurrence; contains the sub-element(s) defined by exactly one occurrence of the entity <A HREF="fx-componentDefinitions.asp#FpML_FXSwap">FpML_FXSwap</A>)
  <UL>
<UL>
<BR>
</UL>
<LI>
<P>An FX deal consisting of two single FX legs.</P>
</LI>
</UL>
</UL>
<BR>Or<UL>
<BR>
<B>fxSimpleOption</B>
  (exactly one occurrence; contains the sub-element(s) defined by exactly one occurrence of the entity <A HREF="fx-componentDefinitions.asp#FpML_FXOptionLeg">FpML_FXOptionLeg</A>)
  <UL>
<UL>
<BR>
</UL>
<LI>
<P>Defines a simple FX OTC option.</P>
</LI>
</UL>
</UL>
<BR>Or<UL>
<BR>
<B>fxBarrierOption</B>
  (exactly one occurrence; contains the sub-element(s) defined by exactly one occurrence of the entity <A HREF="fx-componentDefinitions.asp#FpML_FXBarrierOption">FpML_FXBarrierOption</A>)
  <UL>
<UL>
<BR>
</UL>
<LI>
<P>A barrier option definition.  Accommodates one or many barriers, with or without a payout.</P>
</LI>
</UL>
</UL>
<BR>Or<UL>
<BR>
<B>fxDigitalOption</B>
  (exactly one occurrence; of type <i>string</i>)
  <UL>
<UL>
<BR>
</UL>
<LI>
<P>Defines different types of digital and binary options.</P>
</LI>
</UL>
</UL>
<BR>Or<UL>
<BR>
<B>fxAverageRateOption</B>
  (exactly one occurrence; contains the sub-element(s) defined by exactly one occurrence of the entity <A HREF="fx-componentDefinitions.asp#FpML_FXAverageRateOption">FpML_FXAverageRateOption</A>)
  <UL>
<UL>
<BR>
</UL>
<LI>
<P>An average rate option definition.</P>
</LI>
</UL>
</UL>
<BR>Or<UL>
<BR>
<B>strategy</B>
  (exactly one occurrence; contains the sub-element(s) defined by exactly one occurrence of the entity <A HREF="main-componentDefinitions.asp#FpML_Strategy">FpML_Strategy</A>)
  <UL>
<UL>
<BR>
</UL>
<LI>
<P>A trade containing multiple products.  It is envisaged that this will be used to represent structured products.</P>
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
<A href="main-componentDefinitions.asp#FpML_Strategy">FpML_Strategy</A>
<BR>
<A href="main-componentDefinitions.asp#FpML_Trade">FpML_Trade</A>
</P>
</FONT><FONT FACE="Arial,Times Roman" SIZE="-1">
<P>
<BR>
<B><I>DTD Fragment:</I></B>
</P>
</FONT><FONT FACE="Courier New,Courier" SIZE="-1">
<P>
<BR>&lt;!ENTITY % FpML_ProductSelection "(bulletPayment | capFloor | fra | swap | swaption | fxSingleLeg | fxSwap | fxSimpleOption | fxBarrierOption | fxDigitalOption | fxAverageRateOption | strategy)"&gt;</P>
<BR>
</FONT>
<HR ALIGN="CENTER">
<H3>
<A NAME="FpML_Strategy"></A><FONT FACE="Courier New,Courier">FpML_Strategy</FONT>
</H3>
<FONT FACE="Arial,Times Roman" SIZE="-1">
<BR>
<B><I>Description:</I></B>
<BR>
<BR>
<P>An entity to define a group of products making up a single trade.</P>
</FONT><FONT FACE="Arial,Times Roman" SIZE="-1">
<P>
<BR>
<B><I>Figure:</I></B>
</P>
<P>
<BR>
<IMG SRC="images\FpML_Strategy.gif"></P>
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
<B>inherited element(s)</B> (this entity inherits the element(s) defined by
  exactly one occurrence of the entity <A HREF="#FpML_ProductSelection">FpML_ProductSelection</A>)
  <UL>
<UL>
<BR>
</UL>
<LI>
<P>An entity listing the available products within FpML.</P>
</LI>
</UL>
			<BR>
<B></B>
  (one or more occurrences;
		</FONT><FONT FACE="Arial,Times Roman" SIZE="-1">
<P>
<BR>
<B><I>Used by:</I></B>
</P>
</FONT><FONT FACE="Courier New,Courier" SIZE="-1">
<P>
<BR>
<A href="dataDictionary.asp#strategy">strategy</A>
</P>
</FONT><FONT FACE="Arial,Times Roman" SIZE="-1">
<P>
<BR>
<B><I>DTD Fragment:</I></B>
</P>
</FONT><FONT FACE="Courier New,Courier" SIZE="-1">
<P>
<BR>&lt;!ENTITY % FpML_Strategy "%FpML_Product; ,(%FpML_ProductSelection;)+"&gt;</P>
<BR>
</FONT>
<HR ALIGN="CENTER">
<H3>
<A NAME="FpML_Trade"></A><FONT FACE="Courier New,Courier">FpML_Trade</FONT>
</H3>
<FONT FACE="Arial,Times Roman" SIZE="-1">
<BR>
<B><I>Description:</I></B>
<BR>
<BR>
<P>An entity for defining an FpML trade.</P>
</FONT><FONT FACE="Arial,Times Roman" SIZE="-1">
<P>
<BR>
<B><I>Figure:</I></B>
</P>
<P>
<BR>
<IMG SRC="images\FpML_Trade.gif"></P>
</FONT><FONT FACE="Arial,Times Roman" SIZE="-1">
<P>
<BR>
<B><I>Contents:</I></B>
</P>
</FONT><FONT FACE="Courier New,Courier" SIZE="-1">
			<BR>
<B>tradeHeader</B>
  (exactly one occurrence; contains the sub-element(s) defined by exactly one occurrence of the entity <A HREF="main-componentDefinitions.asp#FpML_TradeHeader">FpML_TradeHeader</A>)
  <UL>
<UL>
<BR>
</UL>
<LI>
<P>The information on the trade which is not product specific, e.g. trade date.</P>
</LI>
</UL>
			<BR>
<B>inherited element(s)</B> (this entity inherits the element(s) defined by
  exactly one occurrence of the entity <A HREF="#FpML_ProductSelection">FpML_ProductSelection</A>)
  <UL>
<UL>
<BR>
</UL>
<LI>
<P>An entity listing the available products within FpML.</P>
</LI>
</UL>
			<BR>
<B>party</B>
  (one or more occurrences; contains the sub-element(s) defined by exactly one occurrence of the entity <A HREF="main-componentDefinitions.asp#FpML_Party">FpML_Party</A>)
  <UL>
<UL>
<BR>
</UL>
<LI>
<P>The parties obligated to make payments from time to time during the term of the trade. This will include, at a minimum, the principal parties involved in the swap or forward rate agreement. Other parties paying or receiving fees, commissions etc. must also be specified if referenced in other party payments.</P>
</LI>
</UL>
			<BR>
<B>otherPartyPayment</B>
  (zero or more occurrences; contains the sub-element(s) defined by exactly one occurrence of the entity <A HREF="shared-componentDefinitions.asp#FpML_Fee">FpML_Fee</A>)
  <UL>
<UL>
<BR>
</UL>
<LI>
<P>Other fees or additional payments associated with the trade, e.g. broker commissions, where one or more of the parties involved are not principal parties involved in the trade.</P>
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
<A href="dataDictionary.asp#trade">trade</A>
</P>
</FONT><FONT FACE="Arial,Times Roman" SIZE="-1">
<P>
<BR>
<B><I>DTD Fragment:</I></B>
</P>
</FONT><FONT FACE="Courier New,Courier" SIZE="-1">
<P>
<BR>&lt;!ENTITY % FpML_Trade "tradeHeader , %FpML_ProductSelection; , party+ , otherPartyPayment*"&gt;</P>
<BR>
</FONT>
<HR ALIGN="CENTER">
<H3>
<A NAME="FpML_TradeHeader"></A><FONT FACE="Courier New,Courier">FpML_TradeHeader</FONT>
</H3>
<FONT FACE="Arial,Times Roman" SIZE="-1">
<BR>
<B><I>Description:</I></B>
<BR>
<BR>
<P>An entity for defining trade related information which is not product specific.</P>
</FONT><FONT FACE="Arial,Times Roman" SIZE="-1">
<P>
<BR>
<B><I>Figure:</I></B>
</P>
<P>
<BR>
<IMG SRC="images\FpML_TradeHeader.gif"></P>
</FONT><FONT FACE="Arial,Times Roman" SIZE="-1">
<P>
<BR>
<B><I>Contents:</I></B>
</P>
</FONT><FONT FACE="Courier New,Courier" SIZE="-1">
			<BR>
<B>partyTradeIdentifier</B>
  (one or more occurrences; contains the sub-element(s) defined by exactly one occurrence of the entity <A HREF="main-componentDefinitions.asp#FpML_PartyTradeIdentifier">FpML_PartyTradeIdentifier</A>)
  <UL>
<UL>
<BR>
</UL>
<LI>
<P>The trade reference identifier(s) allocated to the trade by the parties involved.</P>
</LI>
</UL>
			<BR>
<B>tradeDate</B>
  (exactly one occurrence; of type <i>date</i>)
  <UL>
<UL>
<BR>
</UL>
<LI>
<P>The trade date.</P>
</LI>
</UL>
			<BR>
<B>calculationAgentPartyReference</B>
  (zero or more occurrences; an <i>empty</i> element containing an <i>href</i> attribute)
  <UL>
<UL>
<BR>
</UL>
<LI>
<P>A pointer style reference to a party identifier defined elsewhere in the document. The party referenced is the ISDA Calculation Agent for the trade.  If more than one party is referenced then the parties are assumed to be co-calculation agents, i.e. they have joint responsibility.</P>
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
<A href="dataDictionary.asp#tradeHeader">tradeHeader</A>
</P>
</FONT><FONT FACE="Arial,Times Roman" SIZE="-1">
<P>
<BR>
<B><I>DTD Fragment:</I></B>
</P>
</FONT><FONT FACE="Courier New,Courier" SIZE="-1">
<P>
<BR>&lt;!ENTITY % FpML_TradeHeader "partyTradeIdentifier+ , tradeDate , calculationAgentPartyReference*"&gt;</P>
<BR>
</FONT>
<HR ALIGN="CENTER">
</BODY>
</HTML>
