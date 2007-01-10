@echo off
rem Author:  Brian Lynn, GEM, for ISDA
rem Jan 2006
rem copyright ISDA, 2006
rem
rem Generate a version of the schema files with no version in the file name.
rem
rem Usage:
rem 	update-example-versions [assetclass-dir] [version]
rem
rem E.g.:
rem 	update-example-versions 4-2
rem

echo ***** Update Examples version %1 %2 %3
set ASSET=%1
if "%ASSET%" == "" set ASSET=equity-forwards

set VERSION=%2
call env.bat
if "%VERSION%" == "" set VERSION=%TARGET_VER%

set PREFIX=%3\
if "%PREFIX%" == "\" set PREFIX=


echo Prefix is %PREFIX%
set SRC=%SOURCEDIR%\%ASSET%\examples
if NOT "%PREFIX%" == "" set SRC=%SOURCEDIR%\%PREFIX%examples\%ASSET%
set BUMP=0
if NOT "%PREFIX%" == "" set BUMP=1

if NOT EXIST %SRC% set SRC=%ASSET%
if NOT EXIST %SRC% goto notfound
set DEST=%XMLDIR%\%PREFIX%%ASSET%

if EXIST %DEST% goto conv
MD %DEST%

:conv
echo Generating examples for [%PREFIX%][%ASSET%] version %VERSION% into %DEST% with bump=%BUMP%

FOR /d %%I IN (%SRC%\*.*) DO call update-example-versions %%~nI %VERSION% %ASSET%


FOR %%I IN (%SRC%\*.xml) DO call update-example-version %SRC% %DEST% %%~nI %VERSION% %BUMP%
goto end

:notfound
echo Input %SRC% not found

:end
