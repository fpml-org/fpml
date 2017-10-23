rem @echo off
rem Author:  Brian Lynn, GEM LLC for ISDA
rem May 2003, updated Jan-Aug 2007
rem Copyright (c) 2002-2015
rem Usage:
rem 	copyxml [view] [all|schema|ex]
set VIEW=%1
if "%VIEW%" == "" set VIEW=all
set SCOPE=%2
if "%SCOPE%" == "" set SCOPE=all

if  "%VIEW%" == "master" goto end

if /i not "%VIEW%" == "ALL" goto xref
call copyXml pretrade %2
call copyXml transparency %2
call copyXml recordkeeping %2
call copyXml reporting %2
call copyXml confirmation %2
call copyXml legal %2

goto end

:xref
rem
echo Generate %VIEW% view
echo ======================
call env
set TARGET=%XMLDIR%\%VIEW%

if not exist %TARGET% md %TARGET%


if /i "%SCOPE%" == "ex" goto ex
del /q %TARGET%\*.xsd

rem generate schema files from source to xml directory 
set VERSION=%TARGET_VER%
call add-schema-versions %VERSION% %VIEW%

call tidy-schemas xml\%VIEW%

:ex
if /i "%SCOPE%" == "schema" goto end
del /s /q %TARGET%\*.xml
call generate-view-examples %VERSION% %VIEW%
if "%VIEW%" == "legal" goto gen
call tidy-examples xml\%VIEW%

:gen
if "%VIEW%" == "transparency" call gen-trans-examples
rem if "%VIEW%" == "recordkeeping" call gen-flat-messages
if NOT "%VIEW%" == "recordkeeping" goto final 

Rem Delete the reg reporting folder if present
rd /q /s %XMLDIR%\reg-reporting

rem set REGRPT=%XMLDIR%\reg-reporting
rem if not exist %REGRPT% md %REGRPT%
rem del /q /s %REGRPT%\*.*
rem copy /y %TARGET%\*.xsd %REGRPT%
rem del /q %TARGET%\fpml-main-reg-reporting-%VERSION%.xsd
rem del /q %TARGET%\fpml-reg-reporting-%VERSION%.xsd
rem md %REGRPT%\redesign-samples
rem move /y %TARGET%\redesign-samples\*.xml %REGRPT%\redesign-samples
rem rd  /q /s  %TARGET%\redesign-samples
rem md %REGRPT%\redesign-events
rem move /y %TARGET%\redesign-events\*.xml %REGRPT%\redesign-events
rem rd  /q /s  %TARGET%\redesign-events
rem ren %REGRPT%\fpml-main-%VERSION%.xsd fpml-main-orig-%VERSION%.xsd
rem ren %REGRPT%\fpml-main-reg-reporting-%VERSION%.xsd fpml-main-%VERSION%.xsd

rem update folder names to new conventions
pushd %TARGET%
ren redesign-samples reg-report-samples
ren redesign-events reg-report-events
popd

call rpt-gen-refs
call rpt-convert-to-reg-report
call rpt-convert-regreport-to-flat-product
call rpt-convert-regreport-to-flat-product
call rpt-convert-to-rts22
copy %SOURCEDIR%\recordkeeping-view-examples\auth.016.001.01.xsd %TARGET%

md %TARGET%\scripts
del /s /q %TARGET%\scripts\*.*
copy %SCRIPTDIR%\recordkeeping-*.xsl %TARGET%\scripts
copy %SOURCEDIR%\recordkeeping-view-examples\FpML_Key_Product_Fields.xls %TARGET%\scripts\FpML_Key_Product_Fields.xls
copy %SOURCEDIR%\recordkeeping-view-examples\ProductData.xml %TARGET%\scripts\ProductData.xml

md %TARGET%\batch
del /s /q %TARGET%\batch\*.*
copy rpt-*.bat %TARGET%\batch
ren %TARGET%\batch\rpt-env.bat env.bat
copy gen-flat-messages.bat %TARGET%\batch

md %TARGET%\extern
del /s /q %TARGET%\extern\*.*
copy extern\saxon*.jar %TARGET%\extern

:final
rem call update-all-example-versions

copy src\Readme.txt %TARGET%
copy FpML.spp %TARGET%

call deltildes.bat

:end
