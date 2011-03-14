@echo off
rem Author: Marc Gratacos, ISDA, 
rem Created:  May, 2005
rem copyright ISDA, 2011
rem
rem Generate HTML version of FpML Architecture Specification 
rem
echo Do HTML for Architecture Specification
echo ===========================================================
call env

echo Generate HTML Architecture Spec frame
echo -------------------------------------
set FILE=%HTMLDIR%\rec-fpml-arch-2-1-2007-12-14-frame.html
if exist %FILE% del %FILE%
%SAXON% -o %FILE% %SOURCEDIR%\architecture\fpml-arch-2-1.xml %SCRIPTDIR%\createFrame.xsl tocTabFile="tocTab01.js"

rem Generate HTML version of arch spec
echo -----------------------------------------
set FILE=%HTMLDIR%\rec-fpml-arch-2-1-2007-12-14.html
if exist %FILE% del %FILE%
%SAXON% -o %FILE% %SOURCEDIR%\architecture\fpml-arch-2-1.xml %SCRIPTDIR%\documentBase.xsl

rem Generate tocTab01 javascript file
echo -------------------------------
echo Generate tocTab1 javascript file
echo --------------------------------
set FILE=%HTMLDIR%\tocTab01.js
if exist %FILE% del %FILE%
%SAXON% -o %FILE% %SOURCEDIR%\architecture\fpml-arch-2-1.xml %SCRIPTDIR%\createTocTab.xsl targetFile="rec-fpml-arch-2-1-2007-12-14.html"

echo =======================================


:end
