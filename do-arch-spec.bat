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
set FILE=%HTMLDIR%\AWG\index-frame.html
if exist %FILE% del %FILE%
%SAXON% -o %FILE% %SOURCEDIR%\architecture\fpml-arch-3-0.xml %SCRIPTDIR%\createFrame.xsl tocTabFile="tocTab01.js"

rem Generate HTML version of arch spec
echo -----------------------------------------
set FILE=%HTMLDIR%\AWG\index.html
if exist %FILE% del %FILE%
%SAXON% -o %FILE% %SOURCEDIR%\architecture\fpml-arch-3-0.xml %SCRIPTDIR%\documentBase.xsl date="%DATE%" time="%TIME%"
xcopy /i /q /y src\fpml.css html\AWG

rem Generate tocTab01 javascript file
echo -------------------------------
echo Generate tocTab1 javascript file
echo --------------------------------
set FILE=%HTMLDIR%\AWG\tocTab01.js
if exist %FILE% del %FILE%
%SAXON% -o %FILE% %SOURCEDIR%\architecture\fpml-arch-3-0.xml %SCRIPTDIR%\createTocTab.xsl targetFile="index.html"
xcopy /i /q /y  src\architecture\images %HTMLDIR%\AWG\images
xcopy /i /q /y  src\images %HTMLDIR%\AWG\images
xcopy /i /q /y  src\javascript\blank.htm %HTMLDIR%\AWG
xcopy /i /q /y  src\javascript\content.css %HTMLDIR%\AWG
xcopy /i /q /y  src\javascript\displayToc.js %HTMLDIR%\AWG
xcopy /i /q /y  src\javascript\tocParas.js %HTMLDIR%\AWG
echo =======================================


:end
