<?php 
require('../../inc/header.inc.spec.php');
require('../../inc/auth.inc.spec.php'); 
?>

<?php 
include('../../phpheaderspec.txt'); 
?>

<?php  
	   $version = "FpML 1.0";
	   $prefix = "fpml-1-0-";
	   $archversion = "2.0";
	   $archurl = "http://www.fpml.org/spec/2004/rec-fpml-arch-2-0-2004-05-14/";
	   
	   $type = "Trial Recommendation";
	   $prevtype = "Last Call Working Draft";
	   
	   $errataurl = "http://groups.yahoo.com/group/fpml-issues/messages";
	   $pdfurl = "tr-fpml-1-0-2000-09-25.pdf";
	   $wordurl = "tr-fpml-1-0-2000-09-25.doc";
	   $htmlurl = "index.html";
	   $frameurl = "intro-frame.html";
	   
	   $url = "http://www.fpml.org/spec/2000/tr-fpml-1-0-2000-09-25";	   
	   $prevurl = "http://www.fpml.org/spec/2000/wd-fpml-1-0-2000-06-01";	   
	   
	   $date = "September 25, 2000";
	   $prevdate = "June 1, 2000";	   
?>
	   
<a name="top"></a>
<table id="main" width="100%" cellpadding="4" cellspacing="0" border="0">
<tr valign="top">
<td width="20%" id="leftcol">
<div id="navcolumn">
<div class="toolgroup" id="projecttools">
<div class="label">
<strong></strong>
</div>
<div class="menu">
<div class="body">
<div>
<a href="../../../spec/">FpML Specifications</a>
        
<div>
<a href="../../../spec/index.html">About Specifications</a>
</div>
        
<div>
<a href="../../../spec/index2.html"></a>
</div>
        
<div>
<a href="../../../spec/register.php">Register</a>
</div>
        
<div>
<a href="../../../spec/login.php">Login</a>
</div>
        
<div>
<a href="../../../spec/latest.php">Latest FpML Specifications</a>
</div>
        
<div>
<a href="../../../spec/latest.html"></a>
</div>
        
<div>
<a href="../../../spec/archive.php">FpML Specifications Archive</a>
</div>
        
<div>
<a href="../../../spec/archive.html"></a>
</div>
        
        
    
</div>
</div>
</div>
</div>
</div>
</div>
<div class="strut">&nbsp;</div>
</td><td>
<div class="content">
<div align="right" id="topmodule">
<table width="100%" cellpadding="3" cellspacing="0" border="0">
<tr>
<td class="tasknav"><a href="http://www.isda.org/">ISDA</a> &gt; <a href="http://www.fpml.org/">FpML: Financial Products Markup Language</a><script src="../skin/breadcrumbs.js" language="JavaScript" type="text/javascript"></script></td><td class="tasknav" id="issueid">
<div align="right">
<div id="skinconf-txtlink"></div>
<div align="right">
<center>

</center>
</div>
</div>
</td>
</tr>
</table>
</div>
<div id="bodycol">
<div id="apphead">
<h2>
<em>
<?php 
echo $version." ".$type." - ".$date;
?>
</em>
</h2>
</div>
<div class="app" id="projecthome">
<ul class="minitoc">
<li>
<a href="#Document+Name+and+Type">
<?php 
echo $url;
?>
</a>
</li>
</ul>
    
<a name="N1000D"></a><a name="Document+Name+and+Type"></a>
            <div class="h3"> 
              <h2> <br>
                <br>
                <a href="#top"><img height="15" width="27" src="http://www.fpml.org/images/fpmlbullet4.jpg"></a> 
                <?php 
echo $version;
echo " ".$type;
?>
              </h2>
              <table class="float" width="100%" cellpadding="3" cellspacing="2" border="1">
                <tr> 
                  <td colspan="1" rowspan="1"> <strong> 
                    <?php 
echo $version;
echo " ".$type;
echo " - ".$date;
?>
                    </strong> </td>
                </tr>
                <tr> 
                  <td colspan="1" rowspan="1"> <strong>Available online formats 
                    :</strong> <ul>
		    <!--
                      <li> 
                        <?php 
echo"<a href=html/".$prefix.$frameurl.">HTML format with Menu</a>: View in HTML format using frames and a javascript menu to facilitate navigation through the specfication.";
?>
                      </li>
		      -->
                      <li class="pdf"> 
                        <?php 
echo "<a href=pdf/".$pdfurl.">PDF format</a>: View/Download PDF format of the complete document.<p></p>
<p></li>"; 
?>   
 <li class="word"> 
                        <?php 
echo "<a href=".$wordurl.">Word format</a>: View/Download Word format of the complete document.<p></p>
<p></li>"; 
?>                        
<p></p>
<!--
                        <?php            

echo "<li><a href=html/".$prefix.$htmlurl.">XHTML format</a>: View in XHTML format to reduce browser compatibility errors (no menu).<p></p>
<p/></li>"; 
?>
                      <li> <a href="xml.zip">FpML Schema and Examples</a> (zip 
                        file): Download the FpML Schema and examples directly.</li>
                      <li> <a href="schemes.zip">FpML Coding Schemes</a> (zip 
                        file): Download the FpML Coding Schemes for this version.</li>
                      <li> <a href="FpML-4-1/validation/">FpML Validation Rules</a> 
                        : Supplementary business constraints in addition to the 
                        FpML Schema. 
                        <p></p>
                        <p></p>
                      </li>
		      -->
		      <li><a href="fpml-dtd-1-0-2000-09-25.dtd">FpML DTD</a> (dtd file): Download the DTD file.</li>
		      <li><a href="sample-fpml-1-0-2000-09-25.ZIP">Sample FpML</a> (zip file): Download the FpML examples.</li>
		        <p></p>
                        <p></p>
                      <?php 
echo "<li class=errata><a href=".$errataurl.">Errata List</a>: View an errata document for this specification.</li>"; 
?>
                    </ul></td>
                </tr>
              </table>
              <div class="h4"> </div>
      
<p></p>
      
<div class="h4">
<table class="float" width="100%" cellpadding="3" cellspacing="2" border="1">
        
<tr>
          
                    <td colspan="1" rowspan="1"> <strong>Previous Version :</strong> 
                    </td>
        
</tr>
        
<tr>
          
<td colspan="1" rowspan="1">
            
<ul> 
<?php echo "<li><a href=".$prevurl.">".$version." ".$prevtype." - ".$prevdate."</a></li>"; ?>              
</ul>
          
</td>
        
</tr>
      
</table>
</div>
      
<p></p>
      
<div class="h4">
<table class="float" width="100%" cellpadding="3" cellspacing="2" border="1">
        
<tr>
          
<td colspan="1" rowspan="1">
            <strong>Additional Sources :</strong>
          </td>
        
</tr>
        
<tr>
          
<td colspan="1" rowspan="1">
            
<ul>             
<!--
<?php echo 
"<li><a href=".$archurl.">FpML Architecture Version ".$archversion."</a> : Defines the technical standards and principles on which the FpML definitions are based.<p></p>"; ?>
<p></p>
-->
</li>
             
              
              
                        <li> <a href="http://www.fpml.org/issues">FpML Issues 
                          List </a> : Post and view comments/issues about the 
                          FpML specifications.</li>              
              
            
</ul>
          
</td>
        
</tr>
      
</table>
</div>
      
<p></p>
      
      
<p></p>
      
              <p>Current FpML Public License can be found <a href="../../../documents/license.html">here</a>.</p>
      
<p></p>
      
<p>We welcome all comments on this document, comments should be sent by filling in the form at
        the following link: <a href="http://www.fpml.org/issues">FpML Issues List</a>.</p>
      
<p></p>
    
</div>
  
</div>
</div>
</div>
</td>
</tr>
</table>
<a name="middle"></a>
<div id="footer">
<center>
<table cellpadding="4" cellspacing="0" border="0">
<tr>
<td></td><td><font size="-3">Copyright &copy; 1999-2005&nbsp; International Swaps and Derivatives Association, Inc.</font><font size="-3"> All rights reserved.</font><font size="-3">
<div id="feedback">
        Send all web-related feedback and questions about this page to: <a id="feedbackto" href="mailto:webmaster@fpml.org?subject=Feedback%C2%A0spec/index2.html">webmaster@fpml.org</a>
</div>
</font></td><td nowrap="nowrap" align="right"><img alt="cocoon" src="http://www.fpml.org/images/built-with-cocoon.gif"></td>
</tr>
</table>
</center>
</div>
<a name="bottom"></a>
</body>
</html>
