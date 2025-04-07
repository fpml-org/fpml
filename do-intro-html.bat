@echo off
rem Author: Brian Lynn, GEM LLC, for ISDA, 
rem Created:  Jan., 2003.
rem Copyright (c) 2002-2015
rem
rem Generate HTML version of FpML spec 
set VIEW=%1
if "%VIEW%" == "" set VIEW=%MASTER%
rem
echo Do HTML for Introduction, Scheme descriptions, and examples
echo ===========================================================


REM %TARGET_VER% - is the current version of the FpML schema (for example %TARGET_VER%). The value is set in env.bat
set TARGET=%HTMLDIR%\%VIEW%

rem Generate HTML version of intro file
echo -----------------------
echo Generate intro sections
echo -----------------------
set FILE=%TARGET%\%FPML%-%TARGET_VER%-%INTROHTMLFILE%
if exist %FILE% del %FILE%
set STRIPVER=0
if /i "%VIEW%" == "%MASTERCAPS%" set STRIPVER=1

echo view is %VIEW%


%SAXON% -o %FILE% %SOURCEDIR%\%FPMLMAINXMLFILE% %SCRIPTDIR%\%DOCUMENTBASEXSLFILE% date="%DATE%" time="%TIME%" stripver="%STRIPVER%" version="%TARGET_VER%" view="%VIEW%"

if /i "%VIEW%" == "%MASTER%" goto errata
rem Generate HTML version of examples file
set FILE=%TARGET%\%FPML%-%TARGET_VER%-%EXAMPLESHTMLFILE%
if exist %FILE% del %FILE%
echo ----------------------
echo Generate examples file
echo ----------------------
%SAXON% -o %FILE% %SOURCEDIR%\%FPML%-%EXAMPLESXMLFILE% %SCRIPTDIR%\%DOCUMENTBASEXSLFILE% date="%DATE%" time="%TIME%" view="%VIEW%"

:errata
rem Generate HTML version of Errata file
set FILE=%TARGET%\%FPML%-%TARGET_VER%-%ERRATAHTMLFILE%
if exist %FILE% del %FILE%
echo ----------------------
echo Generate errata file
echo ----------------------
%SAXON% -o %FILE% %SOURCEDIR%\%FPMLERRATAXMLFILE% %SCRIPTDIR%\%CREATEERRATAXSLFILE% date="%DATE%" time="%TIME%"

call copyImages %VIEW%

rem copy confirmations
echo ---------------------
echo Copying confirmations
echo ---------------------
xcopy /i /q /s /y %SOURCEDIR%\cd\%CONFIRMATIONS% %TARGET%\%CONFIRMATIONS%

rem copy blank.htm
echo ---------------------
echo Copying blank.htm
echo ---------------------
xcopy /i /q /y  src\javascript\blank.htm %HTMLDIR%\%VIEW%

:end
