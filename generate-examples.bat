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

set GROUP=%1
if "%GROUP%" == "" goto end

set VERSION=%2
set VIEW=%3
call env %VIEW%

if "%VERSION%" == "" set VERSION=%TARGET_VER%

set PREFIX=%4\
if "%PREFIX%" == "\" set PREFIX=

set "DEPRECATEDFILENAMESTRING=deprecated"
set "DEPRECATEDFOLDERNAME=deprecated"

:generate
set SRC=%SOURCEDIR%\%VIEW%%VIEWEXAMPLESDIR%\%PREFIX%%GROUP%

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
set /A DEPRECATEDBUMP=BUMP+1

if NOT EXIST "%SRC%" set SRC=%GROUP%
if NOT EXIST "%SRC%" goto notfound

set "DEST=%XMLDIR%\%VIEW%\%PREFIX%%GROUP%"
set "DEPRECATEDDEST=%XMLDIR%\%VIEW%\%DEPRECATEDFOLDERNAME%\%PREFIX%%GROUP%"

if NOT EXIST "%DEST%" MD "%DEST%"
if NOT EXIST "%DEPRECATEDDEST%" MD "%DEPRECATEDDEST%"

:conv
echo Generating examples for [%SRC%] version %VERSION% into %DEST% with bump=%BUMP% and view=%VIEW%

setlocal EnableDelayedExpansion
FOR %%I IN ("%SRC%\*%XMLEXTENSION%") DO (
	
	set "FN=%%~nI"

	if "!FN:%DEPRECATEDFILENAMESTRING%=!" NEQ "!FN!" (
		rem echo The string contains "%DEPRECATEDFILENAMESTRING%"
		rem FIX: Removed quotes around the call arguments to prevent quote-injection
		call generate-example %SRC% %DEPRECATEDDEST% %%~nI %VERSION% %VIEW% %DEPRECATEDBUMP%
	) else (
		rem echo The string DOES NOT contain "%DEPRECATEDFILENAMESTRING%"
		rem FIX: Removed quotes around the call arguments to prevent quote-injection
		call generate-example %SRC% %DEST% %%~nI %VERSION% %VIEW% %BUMP%
	)
)
endlocal

rem FIX: Removed quotes around the recursive call arguments
FOR /d %%I IN ("%SRC%\*.*") DO call generate-examples %%~nI %VERSION% %VIEW% %GROUP%  

goto end

:skip
echo Skipping %SRC% in %VIEW%
goto end

:notfound
echo Input %SRC% not found

:end