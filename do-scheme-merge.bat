rem Copyright (c) 2002-2015
@echo off
rem
echo Do HTML for Scheme descriptions
echo ================================
call env
md merged-schemes

set TARGET=merged-schemes
rem set IMAGES=%SCHEMEDIR%\images
rem md %IMAGES%

rem copy files from source to images directory

rem copy src\javascript\*.js %TARGET%
rem copy src\javascript\*.css %TARGET%
rem copy src\javascript\*.htm %TARGET%

rem copy CSS
rem echo ---------------------
rem copy %SOURCEDIR%\*.css %TARGET%


rem copy Images for menu
echo -------------------
rem copy %SOURCEDIR%\images\leaf.gif %IMAGES%
rem copy %SOURCEDIR%\images\minus.gif %IMAGES%
rem copy %SOURCEDIR%\images\plus.gif %IMAGES%

rem Generate HTML version of schemes files
set FILE_BASIC=%TARGET%\schemes%TARGET_VER%_basic_temp.xml
set FILE_ENHANCED=%TARGET%\schemes%TARGET_VER%_enhanced_temp.xml
set BASICFILE=%TARGET%\schemes%TARGET_VER%_basic.xml
set ENHANCEDFILE=%TARGET%\schemes%TARGET_VER%_enhanced.xml

if exist %FILE_BASIC% del %FILE_BASIC%
if exist %FILE_ENHANCED% del %FILE_ENHANCED%
if exist %BASICFILE% del %BASICFILE%
if exist %ENHANCEDFILE% del %ENHANCEDFILE%

if exist mergedSchemeErrors rd /s /q mergedSchemeErrors
if exist merged-schemes rd /s /q merged-schemes
if exist merged-schemes_withErrors rd /s /q merged-schemes_withErrors


echo Generating scheme definitions first phase from src/fpml-schemeDefinitions.xml
echo ---------------------------
%SAXON% -o %FILE_BASIC% %SOURCEDIR%\fpml-schemeDefinitions.xml %SCRIPTDIR%\schemeDefinitions-merge_basic.xsl date="%DATE%" time="%TIME%"
%SAXON% -o %FILE_ENHANCED% %SOURCEDIR%\fpml-schemeDefinitions.xml %SCRIPTDIR%\schemeDefinitions-merge_enhanced.xsl date="%DATE%" time="%TIME%"

echo Generating scheme definitions second phase from excel
echo ---------------------------
%SAXON% -o %BASICFILE% %FILE_BASIC% %SCRIPTDIR%\schemeIntegration_basic.xsl excelSchemes="../fpml_reference_data.xml"
%SAXON% -o %ENHANCEDFILE% %FILE_ENHANCED% %SCRIPTDIR%\schemeIntegration_enhanced.xsl excelSchemes="../fpml_reference_data.xml"
if exist %FILE_BASIC% del %FILE_BASIC%
if exist %FILE_ENHANCED% del %FILE_ENHANCED%
echo Merged schemes generated
echo -------------



echo -------------
echo Generating codelist
call do-scheme-files
rem %SAXON% -o placeHolderOutputFilet.txt %BASICFILE% %SCRIPTDIR%\validateMergeSchemeProcess.xsl generatedBasicCodelistFolder="../codelist" generatedMergedBasicSchemesFile="../merged-schemes/%BASICFILE%"
echo -------------
echo Starting merged schemes validation process
echo -------------
echo Validating base schemes
FOR %%f in (codelist/*.xml) DO (
	echo validating %%f
	%SAXON% -o mergedSchemeErrors/%%f_basic_errors.txt %BASICFILE% %SCRIPTDIR%\validateMergeSchemeProcess.xsl generatedCodelistFile="codelist/%%f" generatedMergedSchemesFile="../%BASICFILE%"
)
echo -------------
echo Validating enhanced schemes
FOR %%f in (codelist/*.xml) DO (
	echo validating %%f
	%SAXON% -o mergedSchemeErrors/%%f_enhanced_errors.txt %ENHANCEDFILE% %SCRIPTDIR%\validateMergeSchemeProcess.xsl generatedCodelistFile="codelist_enhanced_metadata/%%f" generatedMergedSchemesFile="../%BASICFILE%"
)

echo -------------
echo Sumarizing merged scheme generation errors
for %%f in (mergedSchemeErrors/*.txt) do (
	echo processing %%f
	(for /f usebackq^ eol^= %%a in ("mergedSchemeErrors/%%f") do break) && echo %%f contains errors && IF exist merged-schemes ren "merged-schemes" "merged-schemes_withErrors" || echo empty
	
)




:end
pause