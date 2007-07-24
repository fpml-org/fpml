@echo off
rem Author:  Brian Lynn, GEM, for ISDA
rem May 2007
rem copyright ISDA, 2007
rem
rem Generate schema documentation files of the specified type for one schema file
rem (assumes that the merged file has been generated first)
rem
rem Usage:
rem 	generate-schema-doc [schema-file-no-ext] [ALL|HTML|XML|PDF|XMLPDF] [source_dir] [view]
rem
rem E.g.:
rem 	generate-schema-doc fpml-main HTML src\schema master
rem

call env

set SCHEMA=%1
if "%SCHEMA%" == "" set SCHEMA=fpml-main
set DOCTYPE=%2
if "%DOCTYPE%" == "" set DOCTYPE=ALL
set SRCDIR=%3
if "%SRCDIR%" == "" set SRCDIR=%SOURCE_SCHEMA_DIR%
set VIEW=%4
if "%VIEW%" == "" set VIEW=master

rem set parameter
rem remove leading "fpml"
set SECTION=%SCHEMA:fpml-=%

rem remove any trailing version numbers
set SECTION=%SECTION:-0=%
set SECTION=%SECTION:-1=%
set SECTION=%SECTION:-2=%
set SECTION=%SECTION:-3=%
set SECTION=%SECTION:-4=%
set SECTION=%SECTION:-5=%

rem replace hyphen with space
set SECTION=%SECTION:-= %

echo Area is %SECTION%

@echo on
goto %DOCTYPE%

:ALL
:HTML
@echo on
%XALAN% -HTML -IN %TEMPDIR%\MERGED_%VIEW%.$$$ -XSL %SCRIPTDIR%\gen-schema-html.xsl -OUT %HTMLOUT%\%SCHEMA%.html -PARAM schema "%SCHEMA%.xsd" -PARAM area "%SECTION%" -PARAM date "%DATE%" -PARAM time "%TIME%" -PARAM view "%VIEW%"
@echo off

if not "%DOCTYPE%" == "ALL" goto :EOF
:XML
:XMLPDF
@echo on
%XALAN% org.apache.xalan.xslt.Process -XML -IN %TEMPDIR%\MERGED_%VIEW%.$$$ -XSL scripts\gen-schema-xml.xsl -OUT %TEMPDIR%\%SCHEMA%.$$$ -PARAM schema "%SCHEMA%.xsd" -PARAM area "%SECTION%" -PARAM date "%DATE%" -PARAM view "%VIEW%"
@echo off

rename %TEMPDIR%\%SCHEMA%.$$$  %SCHEMA%.xml

if /i "%DOCTYPE%" == "XML" goto :EOF

:PDF
@echo on
call makepdf ..\%TEMPDIR%\%SCHEMA% schemaDocBookFO %SCHEMA% pdf\%VIEW% %PDFOUT%
@echo off

goto :EOF

