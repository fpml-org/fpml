@echo off
rem Author:  Brian Lynn, GEM LLC for ISDA
rem March. 2003
rem Copyright (c) 2002-2015
rem
rem Usage:
rem   check [view] [ALL|SCHEMA|CODES] [nocopy]

rem call all validation for each directory to check examples

rem copy xml files to target locations
call env.bat
rd /s /q check_errors
set CHKVIEW=%1
if "%CHKVIEW%" == "" set CHKVIEW=ALL
set CHECK=%2
if "%CHECK%" == "" set CHECK=ALL
set GENTYPE=%3
if "%GENTYPE%" == "" set GENTYPE=ALL

if /i "%GENTYPE%" == "nocopy" goto nocopy

echo Copy , view = %CHKVIEW%, type = %CHECK%
rem pause
call copyxml %CHKVIEW% ALL
echo Finsished Copy , view = %CHKVIEW%, type = %CHECK%

:nocopy

rem create directory to output error files
if not exist check_errors md check_errors
del /q check_errors\*.*
if not exist tmp md tmp

if /i "%CHECK%" == "SCHEMA" goto checkSchemas

:checkSchemas
rem check each directory
rem if "%CHKVIEW%" == "ALL" call check-dir src %CHECK%
if "%CHKVIEW%" == "ALL" call check-dir xml confirmation-view-examples
if "%CHKVIEW%" == "master" call check-dir xml confirmation-view-examples
if NOT "%CHKVIEW%" == "ALL" call check-dir xml\%CHKVIEW% %CHECK% %CHKVIEW%

echo Finished check, view = %CHKVIEW%, type = %CHECK%, now combining errors
rem pause

call combine_errors confirmation_business-processes
call combine_errors confirmation_products
call combine_errors confirmation
call combine_errors reporting
call combine_errors pretrade
call combine_errors transparency
call combine_errors recordkeeping
call combine_errors legal

if '%errorlevel%'=='1' (
	echo [INFO] Validation did not succeed. Check the report in the check_errors folder.
)

:checkBuildNumber
%SAXON8% %SOURCEDIR%/schema/fpml-doc%XSDEXTENSION% %SCRIPTDIR%/checkBuildNumber%SCRIPTEXTENSION% > extractedSchemaBuild.txt

FOR /F %%i IN (extractedSchemaBuild.txt) DO set buildNumberSchema=%%i

del "extractedSchemaBuild.txt" >nul 2>&1

if not "%BUILDNUMBER%"=="%buildNumberSchema%" (
	echo [ERROR] The build number present in the master schema does not correspond to the one in the enviroment variables
	echo [ERROR] The build number present in the master schema does not correspond to the one in the enviroment variables >> check_errors\example_errors\schema_errors_summary.txt
)

:checkSchemes
call check-Schemes-Master-Schema
echo Check, view = %CHKVIEW%, type = %CHECK%

if /i "%CHECK%" == "CODES" goto end

:checkSchema
if not exist %CHECKERERRORSDIR%\%SCHEMAERRORS% md %CHECKERERRORSDIR%\%SCHEMAERRORS%
del /q %CHECKERERRORSDIR%\%SCHEMAERRORS%\*.*

rem Schema checker
java -jar %SCHEMAVALIDATIONDIR%\%SCHEMACHECKERJAR% %CONFIRMATION% %XMLDIR% %CHECKERERRORSDIR%\%SCHEMAERRORS%\%SCHEMACHECKERERRORS%
java -jar %SCHEMAVALIDATIONDIR%\%SCHEMACHECKERJAR% %LEGAL% %XMLDIR% %CHECKERERRORSDIR%\%SCHEMAERRORS%\%SCHEMACHECKERERRORS%
java -jar %SCHEMAVALIDATIONDIR%\%SCHEMACHECKERJAR% %PRETRADE% %XMLDIR% %CHECKERERRORSDIR%\%SCHEMAERRORS%\%SCHEMACHECKERERRORS%
java -jar %SCHEMAVALIDATIONDIR%\%SCHEMACHECKERJAR% %RECORDKEEPING% %XMLDIR% %CHECKERERRORSDIR%\%SCHEMAERRORS%\%SCHEMACHECKERERRORS%
java -jar %SCHEMAVALIDATIONDIR%\%SCHEMACHECKERJAR% %REPORTING% %XMLDIR% %CHECKERERRORSDIR%\%SCHEMAERRORS%\%SCHEMACHECKERERRORS%
java -jar %SCHEMAVALIDATIONDIR%\%SCHEMACHECKERJAR% %TRANSPARENCY% %XMLDIR% %CHECKERERRORSDIR%\%SCHEMAERRORS%\%SCHEMACHECKERERRORS%


rem Circular dependencies
call check-schema-circular-dependencies.bat

rem Individual schema validation
call check-schema-individually.bat

rem Check unused xsd schema files
call check-schema-unused-xsd-files.bat

:end