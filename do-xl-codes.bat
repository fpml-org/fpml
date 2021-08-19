@echo off
REM do-scheme-xml.bat
rem Copyright (c) 2002-2015
REM Generate the XML files for the schemes
REM Modified by Maithili Koli ISDA January 2013
echo Do XML files for the FpML Schemes
echo ==================================
REM set up environment variables
set VIEW=%1
if "%VIEW%" == "" set VIEW=master
call env %VIEW%

if not "%REF_DATA_LOCATION%" == "" copy /y "%REF_DATA_LOCATION%"\fpml_reference_data.xml .

%SAXON8OLD% -o NUL fpml_reference_data.xml %SCRIPTDIR%\xl2scheme.xsl pwd="codelist"  extended="demo"
%SAXON8OLD% -o NUL fpml_reference_data.xml %SCRIPTDIR%\xl2scheme.xsl pwd="codelist_enh" extended="full" 
rem %SAXON% -o NUL fpml_reference_data.xml %SCRIPTDIR%\xl2scheme.xsl pwd="codelist" extended="majors" 
%SAXON8OLD% -o iso_extract.txt codelist\floating-rate-index-3-0.xml %SCRIPTDIR%\floating-rate-index.extract.xsl pwd="codelist_enh" 

