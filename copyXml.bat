@echo off
rem Author:  Brian Lynn, GEM LLC for ISDA
rem May 2003, updated Jan-Aug 2007
rem Copyright (c) 2002-2015
rem Usage:
rem 	copyxml [view] [all|schema|ex]
set VIEW=%1
if "%VIEW%" == "" set VIEW=all
set SCOPE=%2
if "%SCOPE%" == "" set SCOPE=all

if  "%VIEW%" == "%MASTER%" goto end
call env %VIEW%
if /i not "%VIEW%" == "ALL" goto xref
call copyXml %PRETRADE% %2
call copyXml %TRANSPARENCY% %2
call copyXml %RECORDKEEPING% %2
call copyXml %REPORTING% %2
call copyXml %CONFIRMATION% %2
call copyXml %LEGAL% %2
rem call copyXml regreporting %2

goto end

:xref
rem
echo Generate %VIEW% view
echo ======================
echo call env %VIEW%
call env %VIEW%
echo ======================
set TARGET=%XMLDIR%\%VIEW%
echo target is %TARGET%, version is %TARGET_VER%
echo ======================

if not exist %TARGET% md %TARGET%


if /i "%SCOPE%" == "ex" goto ex
del /q %TARGET%\*%XSDEXTENSION%

rem generate schema files from source to xml directory 
set VERSION=%TARGET_VER%
call add-schema-versions %VERSION% %VIEW%

call tidy-schemas %XMLDIR%\%VIEW%


:ex
if /i "%SCOPE%" == "%SCHEMA%" goto end
del /s /q %TARGET%\*%XMLEXTENSION%
call generate-view-examples %VERSION% %VIEW%
if "%VIEW%" == "%LEGAL%" goto gen
call tidy-examples %XMLDIR%\%VIEW%

:gen
if "%VIEW%" == "%TRANSPARENCY%" call gen-trans-examples



if NOT "%VIEW%" == "recordkeeping" goto final 

del /q  xml\recordkeeping\new-events\*_v2.xml


rem update folder names to new conventions
rem pushd %TARGET%
rem ren redesign-samples reg-report-samples
rem ren redesign-events reg-report-events5-(0|[1-9][0-9]{0,2})
rem popd
if not exist intermediate md intermediate
call rpt-preprocess
call rpt-convert-to-reg-disclosure
call rpt-convert-regreport-to-flat-product
rem call rpt-convert-regreport-to-dtcc
rem copy %SOURCEDIR%\regreporting-view-examples\auth.016.001.01.xsd %TARGET%
rem call rpt-convert-to-rts22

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
rd /s /q intermediate
:final


rem call update-all-example-versions

copy %READMEFILE% %TARGET%
copy %FPMLSPP% %TARGET%

call deltildes.bat

:end
