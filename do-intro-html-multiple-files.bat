@echo off
rem Author: Brian Lynn, GEM LLC, for ISDA, 
rem Created:  Jan., 2003; revised April 2011
rem Copyright (c) 2002-2015
rem
rem Generate HTML version of FpML spec 
rem
echo Do HTML for Introduction, Scheme descriptions, and examples
echo ===========================================================
set VIEW=%1
call env %VIEW%
if "%VIEW%" == "" set VIEW=%MASTER%
call env %VIEW%

REM %TARGET_VER% - is the current version of the FpML schema (for example 4-3). The value is set in env.bat
set TARGET=%HTMLDIR%\%VIEW%

rem Generate HTML version of intro files
echo -----------------------------------------
echo Generate intro sections in different files
echo -----------------------------------------
echo clean up old intros
del %TARGET%\%FPML%-%TARGET_VER%-%INTRO%-?%HTMLEXTENSION%
del %TARGET%\%FPML%-%TARGET_VER%-%INTRO%-??%HTMLEXTENSION%

echo generate new intros
%SAXON% -o NUL %SOURCEDIR%\%FPMLMAINXMLFILE% %SCRIPTDIR%\%DOCUMENTBASESPLITFILES% date="%DATE%" time="%TIME%" view="%VIEW%" version="%TARGET_VER%" targetDir="%TARGET%"
echo done generating new intros


if /i "%VIEW%" == "%MASTER%" goto errata
rem Generate HTML version of examples file
set FILE=%TARGET%\%FPML%-%TARGET_VER%-%EXAMPLESHTMLFILE%
if exist %FILE% del %FILE%
echo ----------------------
echo Generate examples file
echo ----------------------
%SAXON% -o %FILE% %SOURCEDIR%\%FPMLEXAMPLESXMLFILE% %SCRIPTDIR%\%DOCUMENTBASEXSLFILE% date="%DATE%" time="%TIME%" view="%VIEW%"

:errata
rem Generate cross-refs
rem echo ---------------------
rem echo Generating cross-refs
rem echo ---------------------
rem call do-xref
rem set FILE=%TARGET%\fpml-%TARGET_VER%-index.html
rem rem if exist %FILE% del %FILE%
rem %SAXON% -o %FILE% %TEMPDIR%\xref.xml %SCRIPTDIR%\documentBase.xsl date="%DATE%" time="%TIME%"

call copyImages %VIEW%

if /i "%VIEW%" == "%MASTER%" goto copyconfo
if /i "%VIEW%" == "%CONFIRMATION%" goto copyconfo
goto end

:copyconfo
rem copy confirmations
echo ---------------------
echo Copying confirmations
echo ---------------------
md %TARGET%\%CONFIRMATIONS%
xcopy /i /q /s /y %SOURCEDIR%\cd\%CONFIRMATIONS% %TARGET%\%CONFIRMATIONS%

:end
