rem @echo off
rem Author:  Brian Lynn, GEM LLC for ISDA
rem May 2003, updated Jan-Aug 2007
rem copyright ISDA, 2003-2007
set VIEW=%1
if "%VIEW%" == "" set VIEW=all

if  "%VIEW%" == "master" goto end

if /i not "%VIEW%" == "ALL" goto xref
call copyXml pretrade
call copyXml reporting
call copyXml confirmation

goto end

:xref
rem
echo Generate %VIEW% view
echo ======================
call env
set TARGET=%XMLDIR%\%VIEW%

if exist %TARGET% rd /s /q %TARGET%
md %TARGET%


rem generate schema files from source to xml directory 
set VERSION=%TARGET_VER%
call add-schema-versions %VERSION% %VIEW%
call tidy-schemas xml\%VIEW%

call generate-view-examples %VERSION% %VIEW%

call tidy-examples xml\%VIEW%

rem call update-all-example-versions

copy src\Readme.txt %TARGET%
copy FpML.spp %TARGET%

call deltildes.bat

:end
