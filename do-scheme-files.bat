REM do-scheme-xml.bat
rem Copyright (c) 2002-2021
REM Generate the XML files for the schemes
REM Modified by Maithili Koli ISDA January 2013
echo Do XML files for the FpML Schemes
echo ==================================
REM set up environment variables
set VIEW=%1
if "%VIEW%" == "" set VIEW=master
call env %VIEW%


if not "%REF_DATA_LOCATION%" == "" copy /y "%REF_DATA_LOCATION%"\fpml_reference_data.xml .

md codelisttemp

rem basic ones from schemeDefinitions only 
set WD=codelist
if not exist %WD% mkdir %WD%
del /q %WD%\*.*
%SAXON% -o NUL %SOURCEDIR%\fpml-schemeDefinitions.xml %SCRIPTDIR%\doc2scheme.xsl pwd="%WD%" scope="no.excel"
copy src\codelist\*.xsd %WD%\
copy src\codelist\*.txt %WD%\


rem code lists from schemeDefinitions and Excel, no metadata at all
set WD=codelist_2_0_wd
if not exist %WD% mkdir %WD%
del /q %WD%\*.*
%SAXON% -o NUL %SOURCEDIR%\fpml-schemeDefinitions.xml %SCRIPTDIR%\doc2scheme.xsl pwd="%WD%" scope="basic.excel" extended="none"
%SAXON% -o NUL fpml_reference_data.xml %SCRIPTDIR%\xl2scheme.xsl pwd="%WD%"  extended="none"
copy src\codelist\*.xsd %WD%\
copy src\codelist\*.txt %WD%\

rem code lists from schemeDefinitions and Excel, basic metadata 
set WD=codelist_2_0_wd_free_metadata
if not exist %WD% mkdir %WD%
del /q %WD%\*.*
%SAXON% -o NUL %SOURCEDIR%\fpml-schemeDefinitions.xml %SCRIPTDIR%\doc2scheme.xsl pwd="%WD%" scope="basic.excel" extended="demo"
%SAXON% -o NUL fpml_reference_data.xml %SCRIPTDIR%\xl2scheme.xsl pwd="%WD%"  extended="demo"
copy src\codelist\*.xsd %WD%\
copy src\codelist\*.txt %WD%\

rem code lists from schemeDefinitions and Excel, full metadata 
set WD=codelist_2_0_wd_enhanced_metadata
if not exist %WD% mkdir %WD%
del /q %WD%\*.*
%SAXON% -o NUL %SOURCEDIR%\fpml-schemeDefinitions.xml %SCRIPTDIR%\doc2scheme.xsl pwd="%WD%" scope="enhanced.excel" extended="full"
%SAXON% -o NUL fpml_reference_data.xml %SCRIPTDIR%\xl2scheme.xsl pwd="%WD%"  extended="full"
copy src\codelist\*.xsd %WD%\
copy src\codelist\*.txt %WD%\


rem sort folders

set WD=codelist
FOR %%I IN (codelist\*.xml) DO call do-sortcode-xml %%~nI %WD%
copy codelisttemp\*.xml %WD%\


