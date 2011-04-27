@echo off
rem Author:  Marc Gratacos (ISDA)
rem February. 2004
rem copyright ISDA, 2009
rem
echo Copy Javascript Files
echo ================
call env
REM %TARGET_VER% - is the current version of the FpML schema (for example 4-3). The value is set in env.bat
set VIEW=%1
if "%VIEW%" == "" set VIEW=master
set TARGET=%HTMLDIR%\%VIEW%

rem copy files from source to images directory

copy src\javascript\*.js %TARGET%
copy src\javascript\*.css %TARGET%
copy src\javascript\*.htm %TARGET%


rem Generate HTML Schemes frame
echo -----------------------
echo Generate HTML Schemes frame
echo -----------------------
set FILE=%TARGET%\fpml-%TARGET_VER%-schemes-frame.html
if exist %FILE% del %FILE%
%SAXON% -o %FILE% %SOURCEDIR%\fpml-main.xml %SCRIPTDIR%\createFrame.xsl tocTabFile="tocTab4.js" view="%VIEW%"
dir %FILE%

rem Generate tocTab4 javascript file
echo -------------------------------
echo Generate tocTab4 javascript file
echo --------------------------------
set FILE=%TARGET%\tocTab4.js
if exist %FILE% del %FILE%
%SAXON% -o %FILE% %SOURCEDIR%\fpml-schemeDefinitions.xml %SCRIPTDIR%\createTocTabSchemes.xsl targetFile="fpml-%TARGET_VER%-schemes.html" view="%VIEW%"

echo =======================================

rem Generate HTML Intro frame
echo -----------------------
echo Generate HTML Intro frame
echo -----------------------
set FILE=%TARGET%\fpml-%TARGET_VER%-intro-frame.html
echo file is %FILE%
echo sourcedir is %SOURCEDIR%
echo scriptdir is %SCRIPTDIR%
echo view is %VIEW%
echo -----------------------
if exist %FILE% del %FILE%
%SAXON% -o %FILE% %SOURCEDIR%\fpml-main.xml %SCRIPTDIR%\createFrame.xsl tocTabFile="tocTab1.js" view="%VIEW%"
echo listing is: 
dir %FILE%
echo -------------------------------

rem Generate tocTab1 javascript file
echo -------------------------------
echo Generate tocTab1 javascript file
echo --------------------------------
set FILE=%TARGET%\tocTab1.js
if exist %FILE% del %FILE%
%SAXON% -o %FILE% %SOURCEDIR%\fpml-main.xml %SCRIPTDIR%\createTocTab.xsl targetFile="fpml-%TARGET_VER%-intro.html" view="%VIEW%"

echo =======================================

if /i "%VIEW%" == "master" goto postexamples
rem Generate HTML Examples frame
echo ---------------------------
echo Generate HTML Examples frame
echo ---------------------------
set FILE=%TARGET%\fpml-%TARGET_VER%-examples-frame.html
if exist %FILE% del %FILE%
%SAXON% -o %FILE% %SOURCEDIR%\fpml-examples.xml %SCRIPTDIR%\createFrame.xsl tocTabFile="tocTab2.js" view="%VIEW%"

:postexamples


rem Generate tocTab2 javascript file
echo -------------------------------
echo Generate tocTab2 javascript file
echo --------------------------------
set FILE=%TARGET%\tocTab2.js
if exist %FILE% del %FILE%
%SAXON% -o %FILE% %SOURCEDIR%\fpml-examples.xml %SCRIPTDIR%\createTocTab.xsl targetFile="fpml-%TARGET_VER%-examples.html" view="%VIEW%"

echo =======================================

rem Generate HTML Index frame
echo -----------------------
echo Generate HTML Index frame
echo -----------------------
set FILE=%TARGET%\index.html
if exist %FILE% del %FILE%
%SAXON% -o %FILE% %TEMPDIR%\%VIEW%_xref.xml %SCRIPTDIR%\createFrame.xsl tocTabFile="tocTab3.js" view="%VIEW%"

rem Generate tocTab3 javascript file
echo -------------------------------
echo Generate tocTab3 javascript file
echo --------------------------------
set FILE=%TARGET%\tocTab3.js
if exist %FILE% del %FILE%
%SAXON% -o %FILE% %TEMPDIR%\%VIEW%_xref.xml %SCRIPTDIR%\createTocTab.xsl targetFile="fpml-%TARGET_VER%-index.html" view="%VIEW%"



:end
