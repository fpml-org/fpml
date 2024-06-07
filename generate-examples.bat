@echo off
rem Author:  Brian Lynn, GEM, for ISDA
rem Jan 2006, updated 2009
rem Copyright (c) 2002-2015
rem
rem Generate examples for a specific view
rem
rem Usage:
rem 	generate-examples [assetclass-dir] [version] [view] [prefix]
rem
rem E.g.:
rem 	update-example-versions 5-0 confirmation 
rem


rem echo ***** Update Examples version %1 %2 %3 %4

set GROUP=%1
if "%GROUP%" == "" goto end

set VERSION=%2
set VIEW=%3
call env %VIEW%

if "%VERSION%" == "" set VERSION=%TARGET_VER%


set PREFIX=%4\
if "%PREFIX%" == "\" set PREFIX=

rem echo ***** Moving the loan examples only to the reporting view
rem if "%GROUP%" == "loan" if not "%VIEW%" == "reporting" goto skip    201502 LL Commented out, the loan stuff is in confirmation

:generate

rem echo Prefix is %PREFIX%
set SRC=%SOURCEDIR%\%VIEW%%VIEWEXAMPLESDIR%\%PREFIX%%GROUP%
rem echo SRC1 is %SRC%

rem if NOT "%PREFIX%" == "" set SRC=%SOURCEDIR%\%PREFIX%examples\%GROUP%
rem echo SRC2 is %SRC%
set BUMP=0
setlocal enabledelayedexpansion
set charToCount=\

set count=0
for /l %%i in (0, 1, 999) do (
    set char=!PREFIX:~%%i,1!
    if "!char!"=="" goto endLoop
    if "!char!"=="%charToCount%" set /a count+=1
)

:endLoop
endlocal & set BUMP=%count%

if NOT EXIST %SRC% set SRC=%GROUP%
if NOT EXIST %SRC% goto notfound
set DEST=%XMLDIR%\%VIEW%\%PREFIX%%GROUP%

if EXIST %DEST% goto conv
MD %DEST%

:conv
echo Generating examples for [%SRC%] version %VERSION% into %DEST% with bump=%BUMP% and view=%VIEW%

FOR %%I IN (%SRC%\*%XMLEXTENSION%) DO call generate-example %SRC% %DEST% %%~nI %VERSION% %VIEW% %BUMP%

FOR /d %%I IN (%SRC%\*.*) DO call generate-examples %%~nI %VERSION% %VIEW% %GROUP%  


goto end

:skip
echo Skipping %SRC% in %VIEW%
goto end

:notfound
echo Input %SRC% not found

:end
