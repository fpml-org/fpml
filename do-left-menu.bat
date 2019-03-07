@echo off
rem Author:  Marc Gratacos (ISDA)
rem July 2015
rem Copyright (c) 2002-2015
rem
echo Copy Javascript Files
echo ================
set VIEW=%1
if "%VIEW%" == "" set VIEW=%MASTER%
call env %VIEW%

REM %TARGET_VER% - is the current version of the FpML schema (for example 4-3). The value is set in env.bat
set TARGET=%HTMLDIR%\%VIEW%

echo TARGET is %TARGET%

rem copy files from source to images directory

copy %JAVASCRIPTDIR%\*%JAVASCRIPTEXTENSION% %TARGET%
copy %JAVASCRIPTDIR%\*%CSSEXTENSION% %TARGET%
copy %JAVASCRIPTDIR%\*%HTMLEXTENSION% %TARGET%



echo =======================================

rem Generate HTML Intro frame
echo -----------------------
echo Generate HTML Intro frame
echo -----------------------
set FILE=%TARGET%\%FPML%-%TARGET_VER%-%PARTIALINTROFRAMEHTMLFILE%
echo file is %FILE%
echo sourcedir is %SOURCEDIR%
echo scriptdir is %SCRIPTDIR%
echo view is %VIEW%
echo -----------------------
if exist %FILE% del %FILE%
%SAXON% -o %FILE% %SOURCEDIR%\%FPMLMAINXMLFILE% %SCRIPTDIR%\%CREATEFRAMEXSLFILE% tocTabFile="%TOCTABFILE1%" view="%VIEW%"
echo listing is: 
dir %FILE%
echo -------------------------------

rem Generate tocTab1 javascript file
echo -------------------------------
echo Generate tocTab1 javascript file
echo --------------------------------
set FILE=%TARGET%\%TOCTABFILE1%
if exist %FILE% del %FILE%
%SAXON% -o %FILE% %SOURCEDIR%\%FPMLMAINXMLFILE% %SCRIPTDIR%\%CREATETOCTABXSLFILE% targetFile="%FPML%-%TARGET_VER%-%INTROHTMLFILE%" view="%VIEW%"

echo =======================================

if /i "%VIEW%" == "%MASTER%" goto postexamples
rem Generate HTML Examples frame
echo ---------------------------
echo Generate HTML Examples frame
echo ---------------------------
set FILE=%TARGET%\%FPML%-%TARGET_VER%-%EXAMPLESFRAMEHTMLFILE%
if exist %FILE% del %FILE%
%SAXON% -o %FILE% %SOURCEDIR%\%FPMLEXAMPLESXMLFILE% %SCRIPTDIR%\%CREATEFRAMEXSLFILE% tocTabFile="%TOCTABFILE2%" view="%VIEW%"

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
