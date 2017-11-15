@echo off
rem Author: Brian Lynn, GEM LLC, for ISDA, 
rem Created:  Jan., 2003.
rem Copyright (c) 2002-2015
rem
rem Generate HTML version of FpML spec 
set VIEW=%1
if "%VIEW%" == "" set VIEW=master
rem
echo Do HTML for Introduction, Scheme descriptions, and examples
echo ===========================================================
call env %VIEW%

REM %TARGET_VER% - is the current version of the FpML schema (for example %TARGET_VER%). The value is set in env.bat
set TARGET=%HTMLDIR%\%VIEW%

rem Generate HTML version of intro file
echo -----------------------
echo Generate intro sections
echo -----------------------
set FILE=%TARGET%\fpml-%TARGET_VER%-intro.html
if exist %FILE% del %FILE%
set STRIPVER=0
if /i "%VIEW%" == "MASTER" set STRIPVER=1

echo view is %VIEW%
del %SOURCEDIR%\fpml-version.ent

if NOT "%VIEW%" == "regporting" copy /y  %SOURCEDIR%\fpml-version-entities.ent %SOURCEDIR%\fpml-version.ent
if /i "%VIEW%" == "REGREPORTING" copy /y %SOURCEDIR%\fpml-regreport-version.ent %SOURCEDIR%\fpml-version.ent


%SAXON% -o %FILE% %SOURCEDIR%\fpml-main.xml %SCRIPTDIR%\documentBase.xsl date="%DATE%" time="%TIME%" stripver="%STRIPVER%" version="%TARGET_VER%" view="%VIEW%"

if /i "%VIEW%" == "master" goto errata
rem Generate HTML version of examples file
set FILE=%TARGET%\fpml-%TARGET_VER%-examples.html
if exist %FILE% del %FILE%
echo ----------------------
echo Generate examples file
echo ----------------------
%SAXON% -o %FILE% %SOURCEDIR%\fpml-examples.xml %SCRIPTDIR%\documentBase.xsl date="%DATE%" time="%TIME%" view="%VIEW%"

:errata
rem Generate HTML version of Errata file
set FILE=%TARGET%\fpml-%TARGET_VER%-errata.html
if exist %FILE% del %FILE%
echo ----------------------
echo Generate errata file
echo ----------------------
%SAXON% -o %FILE% %SOURCEDIR%\fpml-errata.xml %SCRIPTDIR%\createErrata.xsl date="%DATE%" time="%TIME%"

call copyImages %VIEW%

rem copy confirmations
echo ---------------------
echo Copying confirmations
echo ---------------------
xcopy /i /q /s /y %SOURCEDIR%\cd\confirmations %TARGET%\confirmations

:end
