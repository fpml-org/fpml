@echo off
rem Author: Brian Lynn, Gem Soup LLC, for ISDA, 
rem Modified by Marc Gratacos, ISDA
rem Created:  March., 2003.
rem Last Time Mofidified: March 2004.
rem Copyright 2004, ISDA
rem
rem Generate HTML version of FpML spec 
rem

echo Generate FpML spec
echo ==================
echo .
rem copy SVG files from Turbo XML directory 
call fetch-svg
rem copy examples and schema files
echo  --------------------------------------------------------------------
call copyXml.bat
rem Generate HTML intro sections (copies images, too)
echo  --------------------------------------------------------------------
call do-intro-html.bat
rem Generate Menu for Navigation
echo  --------------------------------------------------------------------
call do-left-menu.bat
rem Generate HTML intro sections but broken into multiple files
echo  --------------------------------------------------------------------
call do-intro-html-multiple-files.bat
rem Generate Menu for Navigation (multiple files) 
echo  --------------------------------------------------------------------
call do-left-menu-multiple-files.bat
rem Generate Schema Reference Documentation
echo  --------------------------------------------------------------------
call generate-all-schema-doc ALL
rem call do-schema-html.bat
rem Generate docbook format schema reference 
echo  .
echo  --------------------------------------------------------------------
rem call do-schema-xml.bat
rem Generate PDF for all sections
rem call do-all-pdf.bat
echo  --------------------------------------------------------------------
rem Generate individual files for coding Schemes
call do-scheme-files.bat
echo  --------------------------------------------------------------------
rem Generate individual HTML files for validation rules
call do-validation-rules.bat
echo  --------------------------------------------------------------------


