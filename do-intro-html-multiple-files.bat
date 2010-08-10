@echo off
rem Author: Brian Lynn, GEM LLC, for ISDA, 
rem Created:  Jan., 2003.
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
set FILE=%TARGET%\fpml-%TARGET_VER%-intro-1.html
if exist %FILE% del %FILE%
%SAXON% -o %FILE% %SOURCEDIR%\fpml-main-1.xml %SCRIPTDIR%\documentBaseMultipleFiles.xsl date="%DATE%" time="%TIME%" sectionNumber="1" view="%VIEW%"

set FILE=%TARGET%\fpml-%TARGET_VER%-intro-2.html
if exist %FILE% del %FILE%
%SAXON% -o %FILE% %SOURCEDIR%\fpml-main-2.xml %SCRIPTDIR%\documentBaseMultipleFiles.xsl date="%DATE%" time="%TIME%" sectionNumber="2" view="%VIEW%"

set FILE=%TARGET%\fpml-%TARGET_VER%-intro-3.html
if exist %FILE% del %FILE%
%SAXON% -o %FILE% %SOURCEDIR%\fpml-main-3.xml %SCRIPTDIR%\documentBaseMultipleFiles.xsl date="%DATE%" time="%TIME%" sectionNumber="3" view="%VIEW%"

set FILE=%TARGET%\fpml-%TARGET_VER%-intro-4.html
if exist %FILE% del %FILE%
%SAXON% -o %FILE% %SOURCEDIR%\fpml-main-4.xml %SCRIPTDIR%\documentBaseMultipleFiles.xsl date="%DATE%" time="%TIME%" sectionNumber="4" view="%VIEW%"

set FILE=%TARGET%\fpml-%TARGET_VER%-intro-5.html
if exist %FILE% del %FILE%
%SAXON% -o %FILE% %SOURCEDIR%\fpml-main-5.xml %SCRIPTDIR%\documentBaseMultipleFiles.xsl date="%DATE%" time="%TIME%" sectionNumber="5" view="%VIEW%"

set FILE=%TARGET%\fpml-%TARGET_VER%-intro-6.html
if exist %FILE% del %FILE%
%SAXON% -o %FILE% %SOURCEDIR%\fpml-main-6.xml %SCRIPTDIR%\documentBaseMultipleFiles.xsl date="%DATE%" time="%TIME%" sectionNumber="6" view="%VIEW%"

set FILE=%TARGET%\fpml-%TARGET_VER%-intro-7.html
if exist %FILE% del %FILE%
%SAXON% -o %FILE% %SOURCEDIR%\fpml-main-7.xml %SCRIPTDIR%\documentBaseMultipleFiles.xsl date="%DATE%" time="%TIME%" sectionNumber="7" view="%VIEW%"

set FILE=%TARGET%\fpml-%TARGET_VER%-intro-8.html
if exist %FILE% del %FILE%
%SAXON% -o %FILE% %SOURCEDIR%\fpml-main-8.xml %SCRIPTDIR%\documentBaseMultipleFiles.xsl date="%DATE%" time="%TIME%" sectionNumber="8" view="%VIEW%"

set FILE=%TARGET%\fpml-%TARGET_VER%-intro-9.html
if exist %FILE% del %FILE%
%SAXON% -o %FILE% %SOURCEDIR%\fpml-main-9.xml %SCRIPTDIR%\documentBaseMultipleFiles.xsl date="%DATE%" time="%TIME%" sectionNumber="9" view="%VIEW%"

set FILE=%TARGET%\fpml-%TARGET_VER%-intro-10.html
if exist %FILE% del %FILE%
%SAXON% -o %FILE% %SOURCEDIR%\fpml-main-10.xml %SCRIPTDIR%\documentBaseMultipleFiles.xsl date="%DATE%" time="%TIME%" sectionNumber="10" view="%VIEW%"

set FILE=%TARGET%\fpml-%TARGET_VER%-intro-11.html
if exist %FILE% del %FILE%
%SAXON% -o %FILE% %SOURCEDIR%\fpml-main-11.xml %SCRIPTDIR%\documentBaseMultipleFiles.xsl date="%DATE%" time="%TIME%" sectionNumber="11" view="%VIEW%"

set FILE=%TARGET%\fpml-%TARGET_VER%-intro-12.html
if exist %FILE% del %FILE%
%SAXON% -o %FILE% %SOURCEDIR%\fpml-main-12.xml %SCRIPTDIR%\documentBaseMultipleFiles.xsl date="%DATE%" time="%TIME%" sectionNumber="12" view="%VIEW%"

set FILE=%TARGET%\fpml-%TARGET_VER%-intro-13.html
if exist %FILE% del %FILE%
%SAXON% -o %FILE% %SOURCEDIR%\fpml-main-13.xml %SCRIPTDIR%\documentBaseMultipleFiles.xsl date="%DATE%" time="%TIME%" sectionNumber="13" view="%VIEW%"

rem schema reference
rem note the parameter
set STRIPVER=0
if /i "%VIEW%" == "MASTER" set STRIPVER=1

set FILE=%TARGET%\fpml-%TARGET_VER%-intro-14.html
if exist %FILE% del %FILE%
%SAXON% -o %FILE% %SOURCEDIR%\fpml-main-14.xml %SCRIPTDIR%\documentBaseMultipleFiles.xsl date="%DATE%" time="%TIME%" sectionNumber="14" stripver="%STRIPVER%" version="%TARGET_VER%" view="%VIEW%"

set FILE=%TARGET%\fpml-%TARGET_VER%-intro-15.html
if exist %FILE% del %FILE%
%SAXON% -o %FILE% %SOURCEDIR%\fpml-main-15.xml %SCRIPTDIR%\documentBaseMultipleFiles.xsl date="%DATE%" time="%TIME%" sectionNumber="15"  view="%VIEW%"

set FILE=%TARGET%\fpml-%TARGET_VER%-intro-16.html
if exist %FILE% del %FILE%
%SAXON% -o %FILE% %SOURCEDIR%\fpml-main-16.xml %SCRIPTDIR%\documentBaseMultipleFiles.xsl date="%DATE%" time="%TIME%" sectionNumber="16" view="%VIEW%"

set FILE=%TARGET%\fpml-%TARGET_VER%-intro-17.html
if exist %FILE% del %FILE%
%SAXON% -o %FILE% %SOURCEDIR%\fpml-main-17.xml %SCRIPTDIR%\documentBaseMultipleFiles.xsl date="%DATE%" time="%TIME%" sectionNumber="17" view="%VIEW%"

set FILE=%TARGET%\fpml-%TARGET_VER%-intro-18.html
if exist %FILE% del %FILE%
%SAXON% -o %FILE% %SOURCEDIR%\fpml-main-18.xml %SCRIPTDIR%\documentBaseMultipleFiles.xsl date="%DATE%" time="%TIME%" sectionNumber="18" view="%VIEW%"

set FILE=%TARGET%\fpml-%TARGET_VER%-intro-19.html
if exist %FILE% del %FILE%
%SAXON% -o %FILE% %SOURCEDIR%\fpml-main-19.xml %SCRIPTDIR%\documentBaseMultipleFiles.xsl date="%DATE%" time="%TIME%" sectionNumber="19" view="%VIEW%"

set FILE=%TARGET%\fpml-%TARGET_VER%-intro-20.html
if exist %FILE% del %FILE%
%SAXON% -o %FILE% %SOURCEDIR%\fpml-main-20.xml %SCRIPTDIR%\documentBaseMultipleFiles.xsl date="%DATE%" time="%TIME%" sectionNumber="20" view="%VIEW%"

set FILE=%TARGET%\fpml-%TARGET_VER%-intro-21.html
if exist %FILE% del %FILE%
%SAXON% -o %FILE% %SOURCEDIR%\fpml-main-21.xml %SCRIPTDIR%\documentBaseMultipleFiles.xsl date="%DATE%" time="%TIME%" sectionNumber="21" view="%VIEW%"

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
