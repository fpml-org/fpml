@echo off
rem Author: Brian Lynn, Gem Soup LLC, for ISDA, 
rem Created:  Jan., 2003.
rem Copyright 2003
rem
rem Generate HTML version of FpML spec 
rem
echo Do HTML for Architecture Specification 2.0
echo ===========================================================
call env

echo Generate HTML Architecture Spec frame
echo -------------------------------------
set FILE=%HTMLDIR%\fpml-arch-2-0-frame.html
if exist %FILE% del %FILE%
%SAXON% -o %FILE% %SOURCEDIR%\arch\fpml-arch-2-0.xml %SCRIPTDIR%\createFrame.xsl tocTabFile="tocTab01.js"

rem Generate HTML version of arch spec
echo -----------------------------------------
set FILE=%HTMLDIR%\rec-fpml-arch-2-0-2004-05-14.html
if exist %FILE% del %FILE%
%SAXON% -o %FILE% %SOURCEDIR%\arch\fpml-arch-2-0.xml %SCRIPTDIR%\documentBase.xsl

rem Generate tocTab01 javascript file
echo -------------------------------
echo Generate tocTab1 javascript file
echo --------------------------------
set FILE=%HTMLDIR%\tocTab01.js
if exist %FILE% del %FILE%
%SAXON% -o %FILE% %SOURCEDIR%\arch\fpml-arch-2-0.xml %SCRIPTDIR%\createTocTab.xsl targetFile="rec-fpml-arch-2-0-2004-05-14.html"

echo =======================================


:end
