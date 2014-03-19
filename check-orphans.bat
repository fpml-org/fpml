rem Copyright (c) 2002-2013
rem author: Jordi Barcelo
rem date: December 16, 2013
rem description: Check Orphan Elements for each Generated View Schema
echo Orphan Remover Tool - START
echo =====================================
REM set up environment variables
call env
set VIEW=%1
if "%VIEW%" == "" set VIEW=master
set TARGET=%HTMLDIR%\%VIEW%\schemaRef
set XMLVIEWDIR=%XMLDIR%\%VIEW%

if exist orphans-report rd /s /q orphans-report
MD orphans-report

java -jar xsd-orphan-remove-1.0-full.jar xml/confirmation/fpml-main-%TARGET_VER%.xsd orphans-report/confirmation orphans-report/log_confirmation.txt
java -jar xsd-orphan-remove-1.0-full.jar xml/reporting/fpml-main-%TARGET_VER%.xsd orphans-report/reporting orphans-report/log_reporting.txt
java -jar xsd-orphan-remove-1.0-full.jar xml/pretrade/fpml-main-%TARGET_VER%.xsd orphans-report/pretrade orphans-report/log_pretrade.txt
java -jar xsd-orphan-remove-1.0-full.jar xml/recordkeeping/fpml-main-%TARGET_VER%.xsd orphans-report/recordkeeping orphans-report/log_recordkeeping.txt
java -jar xsd-orphan-remove-1.0-full.jar xml/transparency/fpml-main-%TARGET_VER%.xsd orphans-report/transparency orphans-report/log_transparency.txt
java -jar xsd-orphan-remove-1.0-full.jar xml/legal/fpml-main-%TARGET_VER%.xsd orphans-report/legal orphans-report/log_legal.txt



