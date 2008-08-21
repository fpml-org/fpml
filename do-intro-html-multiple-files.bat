@echo off
rem Author: Brian Lynn, Gem Soup LLC, for ISDA, 
rem Created:  Jan., 2003.
rem Copyright 2007
rem
rem Generate HTML version of FpML spec 
rem
echo Do HTML for Introduction, Scheme descriptions, and examples
echo ===========================================================
call env

rem create a \tmp directory if it doesn't already exist
if not exist %TEMPDIR% md %TEMPDIR%

REM %TARGET_VER% - is the current version of the FpML schema (for example 4-3). The value is set in env.bat
rem Generate HTML version of schemes files
set FILE=%HTMLDIR%\fpml-%TARGET_VER%-schemes.html
if exist %FILE% del %FILE%
echo Generate scheme definitions
echo ---------------------------
%SAXON% -o %FILE% %SOURCEDIR%\fpml-schemeDefinitions.xml %SCRIPTDIR%\schemeDefinitions.xsl date="%DATE%" time="%TIME%"

rem Generate HTML version of intro files
echo -----------------------------------------
echo Generate intro sections in different files
echo -----------------------------------------
set FILE=%HTMLDIR%\fpml-%TARGET_VER%-intro-1.html
if exist %FILE% del %FILE%
%SAXON% -o %FILE% %SOURCEDIR%\fpml-main-1.xml %SCRIPTDIR%\documentBaseMultipleFiles.xsl date="%DATE%" time="%TIME%" sectionNumber="1"

set FILE=%HTMLDIR%\fpml-%TARGET_VER%-intro-2.html
if exist %FILE% del %FILE%
%SAXON% -o %FILE% %SOURCEDIR%\fpml-main-2.xml %SCRIPTDIR%\documentBaseMultipleFiles.xsl date="%DATE%" time="%TIME%" sectionNumber="2"

set FILE=%HTMLDIR%\fpml-%TARGET_VER%-intro-3.html
if exist %FILE% del %FILE%
%SAXON% -o %FILE% %SOURCEDIR%\fpml-main-3.xml %SCRIPTDIR%\documentBaseMultipleFiles.xsl date="%DATE%" time="%TIME%" sectionNumber="3"

set FILE=%HTMLDIR%\fpml-%TARGET_VER%-intro-4.html
if exist %FILE% del %FILE%
%SAXON% -o %FILE% %SOURCEDIR%\fpml-main-4.xml %SCRIPTDIR%\documentBaseMultipleFiles.xsl date="%DATE%" time="%TIME%" sectionNumber="4"

set FILE=%HTMLDIR%\fpml-%TARGET_VER%-intro-5.html
if exist %FILE% del %FILE%
%SAXON% -o %FILE% %SOURCEDIR%\fpml-main-5.xml %SCRIPTDIR%\documentBaseMultipleFiles.xsl date="%DATE%" time="%TIME%" sectionNumber="5"

set FILE=%HTMLDIR%\fpml-%TARGET_VER%-intro-6.html
if exist %FILE% del %FILE%
%SAXON% -o %FILE% %SOURCEDIR%\fpml-main-6.xml %SCRIPTDIR%\documentBaseMultipleFiles.xsl date="%DATE%" time="%TIME%" sectionNumber="6"

set FILE=%HTMLDIR%\fpml-%TARGET_VER%-intro-7.html
if exist %FILE% del %FILE%
%SAXON% -o %FILE% %SOURCEDIR%\fpml-main-7.xml %SCRIPTDIR%\documentBaseMultipleFiles.xsl date="%DATE%" time="%TIME%" sectionNumber="7"

set FILE=%HTMLDIR%\fpml-%TARGET_VER%-intro-8.html
if exist %FILE% del %FILE%
%SAXON% -o %FILE% %SOURCEDIR%\fpml-main-8.xml %SCRIPTDIR%\documentBaseMultipleFiles.xsl date="%DATE%" time="%TIME%" sectionNumber="8"

set FILE=%HTMLDIR%\fpml-%TARGET_VER%-intro-9.html
if exist %FILE% del %FILE%
%SAXON% -o %FILE% %SOURCEDIR%\fpml-main-9.xml %SCRIPTDIR%\documentBaseMultipleFiles.xsl date="%DATE%" time="%TIME%" sectionNumber="9"

set FILE=%HTMLDIR%\fpml-%TARGET_VER%-intro-10.html
if exist %FILE% del %FILE%
%SAXON% -o %FILE% %SOURCEDIR%\fpml-main-10.xml %SCRIPTDIR%\documentBaseMultipleFiles.xsl date="%DATE%" time="%TIME%" sectionNumber="10"

set FILE=%HTMLDIR%\fpml-%TARGET_VER%-intro-11.html
if exist %FILE% del %FILE%
%SAXON% -o %FILE% %SOURCEDIR%\fpml-main-11.xml %SCRIPTDIR%\documentBaseMultipleFiles.xsl date="%DATE%" time="%TIME%" sectionNumber="11"

set FILE=%HTMLDIR%\fpml-%TARGET_VER%-intro-12.html
if exist %FILE% del %FILE%
%SAXON% -o %FILE% %SOURCEDIR%\fpml-main-12.xml %SCRIPTDIR%\documentBaseMultipleFiles.xsl date="%DATE%" time="%TIME%" sectionNumber="12"

set FILE=%HTMLDIR%\fpml-%TARGET_VER%-intro-13.html
if exist %FILE% del %FILE%
%SAXON% -o %FILE% %SOURCEDIR%\fpml-main-13.xml %SCRIPTDIR%\documentBaseMultipleFiles.xsl date="%DATE%" time="%TIME%" sectionNumber="13"

set FILE=%HTMLDIR%\fpml-%TARGET_VER%-intro-14.html
if exist %FILE% del %FILE%
%SAXON% -o %FILE% %SOURCEDIR%\fpml-main-14.xml %SCRIPTDIR%\documentBaseMultipleFiles.xsl date="%DATE%" time="%TIME%" sectionNumber="14"

set FILE=%HTMLDIR%\fpml-%TARGET_VER%-intro-15.html
if exist %FILE% del %FILE%
%SAXON% -o %FILE% %SOURCEDIR%\fpml-main-15.xml %SCRIPTDIR%\documentBaseMultipleFiles.xsl date="%DATE%" time="%TIME%" sectionNumber="15"

set FILE=%HTMLDIR%\fpml-%TARGET_VER%-intro-16.html
if exist %FILE% del %FILE%
%SAXON% -o %FILE% %SOURCEDIR%\fpml-main-16.xml %SCRIPTDIR%\documentBaseMultipleFiles.xsl date="%DATE%" time="%TIME%" sectionNumber="16"

set FILE=%HTMLDIR%\fpml-%TARGET_VER%-intro-17.html
if exist %FILE% del %FILE%
%SAXON% -o %FILE% %SOURCEDIR%\fpml-main-17.xml %SCRIPTDIR%\documentBaseMultipleFiles.xsl date="%DATE%" time="%TIME%" sectionNumber="17"

set FILE=%HTMLDIR%\fpml-%TARGET_VER%-intro-18.html
if exist %FILE% del %FILE%
%SAXON% -o %FILE% %SOURCEDIR%\fpml-main-18.xml %SCRIPTDIR%\documentBaseMultipleFiles.xsl date="%DATE%" time="%TIME%" sectionNumber="18"

set FILE=%HTMLDIR%\fpml-%TARGET_VER%-intro-19.html
if exist %FILE% del %FILE%
%SAXON% -o %FILE% %SOURCEDIR%\fpml-main-19.xml %SCRIPTDIR%\documentBaseMultipleFiles.xsl date="%DATE%" time="%TIME%" sectionNumber="19"

set FILE=%HTMLDIR%\fpml-%TARGET_VER%-intro-20.html
if exist %FILE% del %FILE%
%SAXON% -o %FILE% %SOURCEDIR%\fpml-main-20.xml %SCRIPTDIR%\documentBaseMultipleFiles.xsl date="%DATE%" time="%TIME%" sectionNumber="20"

rem Generate HTML version of examples file
set FILE=%HTMLDIR%\fpml-%TARGET_VER%-examples.html
if exist %FILE% del %FILE%
echo ----------------------
echo Generate examples file
echo ----------------------
%SAXON% -o %FILE% %SOURCEDIR%\fpml-examples.xml %SCRIPTDIR%\documentBase.xsl date="%DATE%" time="%TIME%"

rem Generate cross-refs
echo ---------------------
echo Generating cross-refs
echo ---------------------
call do-xref
set FILE=%HTMLDIR%\fpml-%TARGET_VER%-index.html
if exist %FILE% del %FILE%
%SAXON% -o %FILE% %TEMPDIR%\xref.xml %SCRIPTDIR%\documentBase.xsl date="%DATE%" time="%TIME%"

call copyImages

rem copy confirmations
echo ---------------------
echo Copying confirmations
echo ---------------------
xcopy /i /q /s /y %SOURCEDIR%\cd\confirmations %HTMLDIR%\confirmations

:end
