@echo off
rem Author: Brian Lynn, Gem Soup LLC, for ISDA, 
rem Created:  March., 2003.
rem copyright ISDA, 2011
rem Modified to migrate to oXygen-generated documentation for schema
rem
rem Generate HTML version of FpML spec 
rem

echo Generate FpML spec
echo ==================
echo .
rem copy SVG files from Turbo XML directory 
rem DISABLED (switch to oXygen documentation) call fetch-svg
rem copy examples and schema files
echo  --------------------------------------------------------------------
call copyXml.bat
rem Generate HTML intro sections (copies images, too)
echo  --------------------------------------------------------------------
call do-intro-html.bat
rem  copy CSS into HTML folder
echo  --------------------------------------------------------------------
call copyCSS.bat
rem Generate Menu for Navigation
echo  --------------------------------------------------------------------
call do-left-menu.bat
rem Generate HTML intro sections but broken into multiple files
echo  --------------------------------------------------------------------
call do-intro-html-multiple-files.bat
rem Generate Menu for Navigation (multiple files) 
echo  --------------------------------------------------------------------
call do-scheme-html.bat
rem Generate HTML documentation for the coding schemes 
echo  --------------------------------------------------------------------
call do-left-menu-multiple-files.bat
rem Generate Schema Reference Documentation
rem DISABLED (switch to oXygen documentation) call do-schema-html.bat
echo  --------------------------------------------------------------------
rem Generate schema documentation using oXygen
call do-schemaDocumentation_oXygen.bat
echo  --------------------------------------------------------------------
call do-schema-xml.bat
rem Generate PDF for all sections
call do-all-pdf.bat
echo  --------------------------------------------------------------------
rem Generate individual files for coding Schemes
call do-scheme-files.bat
echo  --------------------------------------------------------------------
rem Generate individual HTML files for validation rules
call do-validation-rules.bat
echo  --------------------------------------------------------------------
echo  --------------------------------------------------------------------
rem Merge subschemas into one master schema.
call do-schema-merge-xsd.bat
echo  --------------------------------------------------------------------

