rem Copyright (c) 2002-2013
rem author: Jordi Barceló
rem date: December 10, 2013
rem description: Check Orphan Elements for each Generated View Schema
echo Check for Orphan Elements  - START
echo =====================================
REM set up environment variables
call env
set VIEW=%1
if "%VIEW%" == "" set VIEW=master
set TARGET=%HTMLDIR%\%VIEW%\schemaRef
set XMLVIEWDIR=%XMLDIR%\%VIEW%
MD orphans-report

java -jar extern/xsd-orphan-remove-1.0-full.jar  %XMLVIEWDIR%/fpml-main-%TARGET_VER%.xsd orphans-report/%VIEW% orphans-report/log_%VIEW%.txt