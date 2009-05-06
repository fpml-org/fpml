@echo off
rem Author:  Brian Lynn, GEM, for ISDA
rem Jan 2006
rem copyright ISDA, 2009
rem
rem Generate examples for a specific view
rem
rem Usage:
rem 	generate-examples [assetclass-dir] [version] [view] [prefix]
rem
rem E.g.:
rem 	update-example-versions 5-0 confirmation 
rem


echo ***** Update Examples version %1 %2 %3 %4
set ASSET=%1
if "%ASSET%" == "" set ASSET=equity-forwards

set VERSION=%2
call env.bat
if "%VERSION%" == "" set VERSION=%TARGET_VER%

set VIEW=%3

set PREFIX=%4\
if "%PREFIX%" == "\" set PREFIX=

echo ***** Moving the loan examples only to the reporting view
if "%ASSET%" == "loan" if not "%VIEW%" == "reporting" goto skip

if not "%ASSET%" == "valuation" goto check_messaging
if "%VIEW%" == "reporting" goto generate
goto skip

:check_messaging
if not "%PREFIX%"=="messaging\" goto generate


goto %VIEW%
:pretrade
goto skip

:reporting
if "%1"=="confirmation" goto skip
goto generate


:confirmation
if "%1"=="confirmation" goto generate
goto skip

goto generate


:generate

echo Prefix is %PREFIX%
set SRC=%SOURCEDIR%\%ASSET%\examples
if NOT "%PREFIX%" == "" set SRC=%SOURCEDIR%\%PREFIX%examples\%ASSET%
set BUMP=0
if NOT "%PREFIX%" == "" set BUMP=1

if NOT EXIST %SRC% set SRC=%ASSET%
if NOT EXIST %SRC% goto notfound
set DEST=%XMLDIR%\%VIEW%\%PREFIX%%ASSET%

if EXIST %DEST% goto conv
MD %DEST%

:conv
echo Generating examples for [%SRC%] version %VERSION% into %DEST% with bump=%BUMP% and view=%VIEW%

FOR %%I IN (%SRC%\*.xml) DO call generate-example %SRC% %DEST% %%~nI %VERSION% %VIEW% %BUMP%

FOR /d %%I IN (%SRC%\*.*) DO call generate-examples %%~nI %VERSION% %VIEW% %ASSET%  


goto end

:skip
echo Skipping %SRC% in %VIEW%
goto end

:notfound
echo Input %SRC% not found

:end
