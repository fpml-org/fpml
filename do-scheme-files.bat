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
rem set WD=codelist
rem if not exist %WD% mkdir %WD%
rem del /q %WD%\*.*
%SAXON8OLD% -o NUL %SOURCEDIR%\fpml-schemeDefinitions.xml %SCRIPTDIR%\doc2scheme.xsl pwd="%WD%" scope="no.excel"
rem FOR %%I IN (%WD%\*.xml) DO call do-sortcode-xml %%~nI %WD%
rem copy codelisttemp\*.xml %WD%\
rem copy src\codelist\*.xsd %WD%\
rem copy src\codelist\*.txt %WD%\


rem code lists from schemeDefinitions and Excel, no metadata at all
rem set WD=codelist_2_0_wd
rem if not exist %WD% mkdir %WD%
rem del /q %WD%\*.*
rem %SAXON% -o NUL %SOURCEDIR%\fpml-schemeDefinitions.xml %SCRIPTDIR%\doc2scheme.xsl pwd="%WD%" scope="basic.excel" extended="none"
rem %SAXON% -o NUL fpml_reference_data.xml %SCRIPTDIR%\xl2scheme.xsl pwd="%WD%"  extended="none"
rem copy src\codelist\*.xsd %WD%\
rem copy src\codelist\*.txt %WD%\

rem code lists from schemeDefinitions and Excel, basic (partial) metadata only - no full metadata for any currency
set WD=codelist
if not exist %WD% mkdir %WD%
del /q %WD%\*.*
%SAXON8OLD% -o NUL %SOURCEDIR%\fpml-schemeDefinitions.xml %SCRIPTDIR%\doc2scheme.xsl pwd="%WD%" scope="basic.excel" extended="basic"
%SAXON8OLD% -o NUL fpml_reference_data.xml %SCRIPTDIR%\xl2scheme.xsl pwd="%WD%"  extended="basic"
rem FOR %%I IN (%WD%\*.xml) DO call do-sortcode-xml %%~nI %WD%
rem copy codelisttemp\*.xml %WD%\
copy src\codelist\*.xsd %WD%\
copy src\codelist\*.txt %WD%\
copy src\codelist\*.css %WD%\

rem code lists from schemeDefinitions and Excel, full metadata 
set WD=codelist_enhanced_metadata
if not exist %WD% mkdir %WD%
del /q %WD%\*.*
%SAXON8OLD% -o NUL %SOURCEDIR%\fpml-schemeDefinitions.xml %SCRIPTDIR%\doc2scheme.xsl pwd="%WD%" scope="enhanced.excel" extended="full"
%SAXON8OLD% -o NUL fpml_reference_data.xml %SCRIPTDIR%\xl2scheme.xsl pwd="%WD%"  extended="full"
rem FOR %%I IN (%WD%\*.xml) DO call do-sortcode-xml %%~nI %WD%
rem copy codelisttemp\*.xml %WD%\
copy src\codelist\*.xsd %WD%\
copy src\codelist\*.txt %WD%\
copy src\codelist\*.css %WD%\

rem enhanced sample (demo) codelist, full metadata: floating rate index (one 2021 FRO per currency: CAD, EUR, GBP, USD)
rem and commodity reference price (three representative CRPs) and settlement rate option (three representative SROs)
rem sample entries are defined in sample.indices.TF, sample.crps.TF and sample.sros.TF in scripts\xl2scheme.xsl
set WD=codelist_enhanced_sample
if not exist %WD% mkdir %WD%
del /q %WD%\*.*
%SAXON8OLD% -o NUL fpml_reference_data.xml %SCRIPTDIR%\xl2scheme.xsl pwd="%WD%"  extended="sample"
copy src\codelist\*.xsd %WD%\
copy src\codelist\*.css %WD%\



:end 
