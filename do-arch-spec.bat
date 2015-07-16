@echo off
rem Copyright (c) 2002-2015
rem Author: Marc Gratacos, ISDA, 
rem Created:  May, 2005
rem
rem Generate HTML version of FpML Architecture Specification 
rem
echo Do HTML for Architecture Specification
echo ===========================================================
call env

echo Generate HTML Architecture Spec frame
echo -------------------------------------
set FILE=%HTMLDIR%\index-frame.html
if exist %FILE% del %FILE%
%SAXON% -o %FILE% %SOURCEDIR%\architecture\fpml-arch-3-0.xml %SCRIPTDIR%\createFrame.xsl tocTabFile="tocTab01.js"

rem Generate HTML version of arch spec
echo -----------------------------------------
set FILE=%HTMLDIR%\index.html
if exist %FILE% del %FILE%
%SAXON% -o %FILE% %SOURCEDIR%\architecture\fpml-arch-3-0.xml %SCRIPTDIR%\documentBase.xsl

rem Generate tocTab01 javascript file
echo -------------------------------
echo Generate tocTab1 javascript file
echo --------------------------------
set FILE=%HTMLDIR%\tocTab01.js
if exist %FILE% del %FILE%
%SAXON% -o %FILE% %SOURCEDIR%\architecture\fpml-arch-3-0.xml %SCRIPTDIR%\createTocTab.xsl targetFile="index.html"

echo =======================================


:end
