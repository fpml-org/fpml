rem Copyright (c) 2002-2015
rem @echo off
rem
echo Do HTML for Scheme descriptions
echo "usage:  do-scheme-html [no.excel | basic.excel | enhanced.excel ] "
echo ================================
call env


set SCOPE=%1
if "%SCOPE%" == "" set SCOPE=no.excel
if "%SCOPE%" == "no.excel" set SCHEMEPATH=
if "%SCOPE%" == "basic.excel" set SCHEMEPATH=_2_0_wd_free_metadata
if "%SCOPE%" == "enhanced.excel" set SCHEMEPATH=_2_0_wd_enhanced_metadata

set TARGET=%SCHEMEDIR%%SCHEMEPATH%
echo TARGET is %TARGET%
md %TARGET%
set IMAGES=%TARGET%\images
md %IMAGES%

rem copy files from source to images directory

copy src\javascript\*.js %TARGET%
copy src\javascript\*.css %TARGET%
copy src\javascript\*.htm %TARGET%

rem copy CSS
echo ---------------------
copy %SOURCEDIR%\*.css %TARGET%


rem copy Images for menu
echo -------------------
copy %SOURCEDIR%\images\leaf.gif %IMAGES%
copy %SOURCEDIR%\images\minus.gif %IMAGES%
copy %SOURCEDIR%\images\plus.gif %IMAGES%

rem Generate HTML version of schemes files
set FILE=%TARGET%\fpml-schemes.html
if exist %FILE% del %FILE%
echo Generate scheme definitions
echo ---------------------------
%SAXON% -o %FILE% %SOURCEDIR%\fpml-schemeDefinitions.xml %SCRIPTDIR%\schemeDefinitions.xsl date="%DATE%" time="%TIME%" scope="%SCOPE%"

rem Generate HTML Schemes frame
echo -----------------------
echo Generate HTML Schemes frame
echo -----------------------
set FILE=%TARGET%\index.html
if exist %FILE% del %FILE%
%SAXON% -o %FILE% %SOURCEDIR%\fpml-schemes.xml %SCRIPTDIR%\createFrame.xsl tocTabFile="tocTab4.js" 

rem Generate tocTab4 javascript file
echo -------------------------------
echo Generate tocTab4 javascript file
echo --------------------------------
set FILE=%TARGET%\tocTab4.js
if exist %FILE% del %FILE%
%SAXON% -o %FILE% %SOURCEDIR%\fpml-schemeDefinitions.xml %SCRIPTDIR%\createTocTabSchemes.xsl targetFile="fpml-schemes.html" scope="%SCOPE%"

:end
