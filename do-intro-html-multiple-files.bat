@echo off
rem Author: Brian Lynn, GEM LLC, for ISDA, 
rem Created:  Jan., 2003; revised April 2011
rem Copyright 2009
rem
rem Generate HTML version of FpML spec 
rem
echo Do HTML for Introduction, Scheme descriptions, and examples
echo ===========================================================
set VIEW=%1
if "%VIEW%" == "" set VIEW=master
call env
REM %TARGET_VER% - is the current version of the FpML schema (for example 4-3). The value is set in env.bat
rem Generate HTML version of schemes files
set TARGET=%HTMLDIR%\%VIEW%
set FILE=%TARGET%\fpml-%TARGET_VER%-schemes.html
if exist %FILE% del %FILE%
echo Generate scheme definitions
echo ---------------------------
%SAXON% -o %FILE% %SOURCEDIR%\fpml-schemeDefinitions.xml %SCRIPTDIR%\schemeDefinitions.xsl date="%DATE%" time="%TIME%"

rem Generate HTML version of intro files
echo -----------------------------------------
echo Generate intro sections in different files
echo -----------------------------------------
echo clean up old intros
del %TARGET%\fpml-%TARGET_VER%-intro-?.html
del %TARGET%\fpml-%TARGET_VER%-intro-??.html

echo generate new intros
%SAXON% -o dummy.xml %SOURCEDIR%\fpml-main.xml %SCRIPTDIR%\documentBaseSplitFiles.xsl date="%DATE%" time="%TIME%" view="%VIEW%" version="%TARGET_VER%" targetDir="%TARGET%"
echo done generating new intros


if /i "%VIEW%" == "master" goto errata
rem Generate HTML version of examples file
set FILE=%TARGET%\fpml-%TARGET_VER%-examples.html
if exist %FILE% del %FILE%
echo ----------------------
echo Generate examples file
echo ----------------------
%SAXON% -o %FILE% %SOURCEDIR%\fpml-examples.xml %SCRIPTDIR%\documentBase.xsl date="%DATE%" time="%TIME%" view="%VIEW%"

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

if /i "%VIEW%" == "MASTER" goto copyconfo
if /i "%VIEW%" == "CONFIRMATION" goto copyconfo
goto end

:copyconfo
rem copy confirmations
echo ---------------------
echo Copying confirmations
echo ---------------------
md %TARGET%\confirmations
xcopy /i /q /s /y %SOURCEDIR%\cd\confirmations %TARGET%\confirmations

:end
