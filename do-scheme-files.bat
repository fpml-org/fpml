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

if not exist codelist mkdir codelist
if not exist codelist_enh mkdir codelist_enh
del /q codelist\*.*
del /q codelist_enh\*.*

%SAXON% -o NUL %SOURCEDIR%\fpml-schemeDefinitions.xml %SCRIPTDIR%\doc2scheme.xsl pwd="codelist"
copy src\codelist\*.xsd codelist\
copy src\codelist\*.txt codelist\
rem call sort-scheme-files codelist   
rem already sorted!!

copy codelist\*.* codelist_enh

call do-xl-codes.bat

rem copy files (readme and schema) from codelist source to generated codelist directory



