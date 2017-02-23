rem Copyright (c) 2002-2015
@echo off
rem
cd ..
echo Do HTML for Scheme descriptions
echo ================================
call env
md merged-schemes
set destination=validation\files-fpml\data
set TARGET=merged-schemes
rem set IMAGES=%SCHEMEDIR%\images
rem md %IMAGES%

rem copy files from source to images directory

rem copy src\javascript\*.js %TARGET%
rem copy src\javascript\*.css %TARGET%
rem copy src\javascript\*.htm %TARGET%

rem copy CSS
rem echo ---------------------
rem copy %SOURCEDIR%\*.css %TARGET%


rem copy Images for menu
echo -------------------
rem copy %SOURCEDIR%\images\leaf.gif %IMAGES%
rem copy %SOURCEDIR%\images\minus.gif %IMAGES%
rem copy %SOURCEDIR%\images\plus.gif %IMAGES%

rem Generate HTML version of schemes files
set FILE=%TARGET%\schemes%TARGET_VER%.xml
if exist %FILE% del %FILE%
echo Generate scheme definitions
echo ---------------------------
%SAXON% -o %FILE% %SOURCEDIR%\fpml-schemeDefinitions.xml %SCRIPTDIR%\schemeDefinitions-merge.xsl date="%DATE%" time="%TIME%"
copy %FILE% %destination%
rem Generate HTML Schemes frame
rem echo -----------------------
rem echo Generate HTML Schemes frame
rem echo -----------------------
rem set FILE=%TARGET%\index.html
rem if exist %FILE% del %FILE%
rem %SAXON% -o %FILE% %SOURCEDIR%\fpml-schemes.xml %SCRIPTDIR%\createFrame.xsl tocTabFile="tocTab4.js"

rem Generate tocTab4 javascript file
rem echo -------------------------------
rem echo Generate tocTab4 javascript file
rem echo --------------------------------
rem set FILE=%TARGET%\tocTab4.js
rem if exist %FILE% del %FILE%
rem %SAXON% -o %FILE% %SOURCEDIR%\fpml-schemeDefinitions.xml %SCRIPTDIR%\createTocTabSchemes.xsl targetFile="fpml-schemes.html"

:end
