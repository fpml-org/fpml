<% Response.CacheControl = "no-cache" %>
<% Response.AddHeader "Pragma", "no-cache" %>
<% Response.Expires = -1 %>
<% 
if Request.Cookies("FpML").HasKeys then
%>
<!-- Cookies are present -->
<%		
else 
%>

<%
	response.redirect "../../registration.asp"
end if
%>
<html>
<head>
<TITLE>Specifications - FpML Financial Products Markup Language</TITLE>

<META HTTP-EQUIV="Content-Type" CONTENT="text/html; charset=iso-8859-1">
<link rel="stylesheet" href="../../../fpml.css">
<!-- Include file containing javascript for rollovers -->
<!--#include file="../../../includes/lvl4-java.htm"-->
<!-- End include -->
</HEAD>
<BODY BGCOLOR=#FFFFFF ONLOAD="preloadImages();">
<TABLE width=800 cellpadding=0 cellspacing=0 border=0>
<TR><TD valign=top>
<!-- Begin editable area -->

<!-- begin level 1 top nav -->
<!--#include file="../../../includes/lvl4-topnav.htm"-->
<!-- end level 1 top nav -->

<!-- Section Navigation Begin -->
<!--#include file="../../../documents/includes/lvl4-section-nav.htm"-->
<!-- End Section Navigation -->

<!-- Title -->
<TABLE WIDTH=800 BORDER=0 CELLPADDING=0 CELLSPACING=0>
<TR><TD colspan=4><IMG SRC="../../../images/fpml2_24.gif" WIDTH=800 HEIGHT=1></TD></TR>
<TR>
	<TD width=21><IMG SRC="../../../images/left-arrow.gif" WIDTH=21 HEIGHT=19></TD>
	      <TD id="pagetitle" width=550 align=center class="pageheading">  
            <font color="#336699">FpML Documents > Specifications ></font>Working Draft FpML Version 3.0 <!-- Section Title End -->
          </TD>
	      <TD width=115><IMG SRC="../../../images/right-arrow.gif" WIDTH=21 HEIGHT=19></TD>
	      <TD width=150>&nbsp;</TD>
</TR>
<TR><TD COLSPAN=4><IMG SRC="../../../images/fpml2_29.gif" WIDTH=800 HEIGHT=1></TD></TR>
</TABLE>
<!-- title end -->

<TABLE width=800 cellpadding=5 cellspacing=0 border=0>
<TR>
	<!-- Begin Left side Content Area --> 
	  <TD width=140 valign=top class="left-side">
		<table width=100% cellpadding=5 cellspacing=5 border=0 align="right">&nbsp;
		<!--
		  <tr> 
			<td class="news-heading">See Also</td>
		  </tr>

		  <tr> 
			<td> 
			  <a href="../../../contacts/index.asp" class="news-links">Contacts</a>
			
			</td>
		  </tr>
		-->
		</table>
	  </TD><TD width=10 valign=top>
		  <img src="../../../images/spacer.gif" width=1 height=400>
		</TD>
		<!-- End Left side Content Area --> 

          <TD id="maincontent" width=600 valign=top> <!-- Begin Main Content Area --> 
      <h2>Working Draft April 17, 2002</h2>
      <p><b><i>This version:</i></b></p>
      <dir> 
        <p><a href="index.asp"><b>http://www.fpml.org/spec/2002/wd-fpml-3-0-2002-04-17</b></a></p>
        <p>Available <A HREF="html-wd-fpml-3-0-2002-04-17/fpml.html" target="_blank">online</A> 
			or can be downloaded as <A HREF="pdf-wd-fpml-3-0-2002-04-17.zip">pdf</A>, 
			with a separate provision for the <A HREF="dtd-wd-fpml-3-0-2002-04-17.zip">DTD</A>,
			<A HREF="samples-ird-fpml-3-0-2002-04-17.zip">IRD Samples</A>,&nbsp;<A HREF="eqd-samples-fpml-3-0-2002-04-17.zip">EqD Samples</A>, and <A HREF="fxsamples.zip">FX Samples</A>.
			An archive of the public comments on this document is available 
			together with an <A HREF="http://groups.yahoo.com/group/fpml-issues/files/wd-fpml-3-0-2002-04-17-errata.htm">errata list</A>.</p>
      </dir>
      <p><b><i>Latest version:</i></b></p>
      <dir> 
        <p><a href="../../fpml-3-0/index.asp"><b>http://www.fpml.org/spec/fpml-3-0</b></a></p>
      </dir>
      <p><b><i>Previous version:</i></b></p>
      <dir> 
        <p><a href="../../2002/wd-fpml-3-0/index.asp"><b>http://www.fpml.org/spec/2002/wd-fpml-3-0-2002-01-30</b></a></p>
      </dir>
      <p>Financial Products Markup Language is subject to the <a href="../../../documents/license/index.asp">FpML 
        Public License.</a></p>
            <!-- End Main Content Area --> </TD>
</TR>
</TABLE>

<!-- End editable area -->
<!--#include file="../../../includes/footer.htm"-->

</TD></TR>
</TABLE>
</BODY>
</HTML>