@echo off
rem Author: Brian Lynn, Gem Soup LLC, for ISDA, 
rem Created:  Jan., 2003.
rem Copyright 2003
rem
rem Generate HTML version of FpML spec 
rem
echo Do HTML for Introduction, Scheme descriptions, and examples
echo ===========================================================
call env

rem Generate HTML version of schemes files
set FILE=%HTMLDIR%\fpml-4-2-schemes.html
if exist %FILE% del %FILE%
echo Generate scheme definitions
echo ---------------------------
%SAXON% -o %FILE% %SOURCEDIR%\fpml-schemeDefinitions.xml %SCRIPTDIR%\schemeDefinitions.xsl date="%DATE%" time="%TIME%"

rem Generate HTML version of intro file
echo -----------------------
echo Generate intro sections
echo -----------------------
set FILE=%HTMLDIR%\fpml-4-2-intro.html
if exist %FILE% del %FILE%
%SAXON% -o %FILE% %SOURCEDIR%\fpml-main.xml %SCRIPTDIR%\documentBase.xsl date="%DATE%" time="%TIME%"

rem Generate HTML version of examples file
set FILE=%HTMLDIR%\fpml-4-2-examples.html
if exist %FILE% del %FILE%
echo ----------------------
echo Generate examples file
echo ----------------------
%SAXON% -o %FILE% %SOURCEDIR%\fpml-examples.xml %SCRIPTDIR%\documentBase.xsl date="%DATE%" time="%TIME%"

rem Generate HTML version of Errata file
set FILE=%HTMLDIR%\fpml-4-2-errata.html
if exist %FILE% del %FILE%
echo ----------------------
echo Generate errata file
echo ----------------------
%SAXON% -o %FILE% %SOURCEDIR%\fpml-errata.xml %SCRIPTDIR%\createErrata.xsl date="%DATE%" time="%TIME%"

rem Generate cross-refs
echo ---------------------
echo Generating cross-refs
echo ---------------------
call do-xref
set FILE=%HTMLDIR%\fpml-4-2-index.html
if exist %FILE% del %FILE%
%SAXON% -o %FILE% %TEMPDIR%\xref.xml %SCRIPTDIR%\documentBase.xsl date="%DATE%" time="%TIME%"

call copyImages

rem copy confirmations
echo ---------------------
echo Copying confirmations
echo ---------------------
xcopy /i /q /s /y %SOURCEDIR%\cd\confirmations %HTMLDIR%\confirmations

:end
