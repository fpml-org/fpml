@echo off
rem Author: Marc Gratacos, ISDA, 
rem Created:  April, 2005
rem
rem Generate HTML version of FpML Architecture Specification 
rem
echo Do HTML for Architecture Specification
echo ===========================================================
call env

echo Generate HTML Architecture Spec frame
echo -------------------------------------
set FILE=%HTMLDIR%\fpml-arch-2-1-frame.html
if exist %FILE% del %FILE%
%SAXON% -o %FILE% %SOURCEDIR%\arch\fpml-arch-2-1.xml %SCRIPTDIR%\createFrame.xsl tocTabFile="tocTab01.js"

rem Generate HTML version of arch spec
echo -----------------------------------------
set FILE=%HTMLDIR%\wd-fpml-arch-2-1-2005-04-20.html
if exist %FILE% del %FILE%
%SAXON% -o %FILE% %SOURCEDIR%\arch\fpml-arch-2-1.xml %SCRIPTDIR%\documentBase.xsl

rem Generate tocTab01 javascript file
echo -------------------------------
echo Generate tocTab1 javascript file
echo --------------------------------
set FILE=%HTMLDIR%\tocTab01.js
if exist %FILE% del %FILE%
%SAXON% -o %FILE% %SOURCEDIR%\arch\fpml-arch-2-1.xml %SCRIPTDIR%\createTocTab.xsl targetFile="wd-fpml-arch-2-1-2005-04-20.html"

echo =======================================


:end
