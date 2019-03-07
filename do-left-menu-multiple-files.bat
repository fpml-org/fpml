@echo off
rem Author:  Marc Gratacos (ISDA)
rem July 2015
rem Copyright (c) 2002-2015
rem
echo Copy Javascript Files
echo ================
set VIEW=%1
call env %VIEW%
if "%VIEW%" == "" set VIEW=%MASTER%

call env %VIEW%

set TARGET=%HTMLDIR%\%VIEW%\

rem copy files from source to images directory

copy %JAVASCRIPTDIR%\*%JAVASCRIPTEXTENSION% %TARGET%
copy %JAVASCRIPTDIR%\*%CSSEXTENSION% %TARGET%
copy %JAVASCRIPTDIR%\*%HTMLEXTENSION% %TARGET%


rem Generate HTML Intro frame
echo -----------------------
echo Generate HTML Intro frame
echo -----------------------
set FILE=%TARGET%\%INDEXHTMLFILE%
if exist %FILE% del %FILE%
%SAXON% -o %FILE% %SOURCEDIR%\%FPMLMAINXMLFILE% %SCRIPTDIR%\%CREATEFRAMEXSLFILE% tocTabFile="%TOCTABFILE1_1%" version="%TARGET_VER%" view="%VIEW%"

rem Generate tocTab1 javascript file
echo -------------------------------
echo Generate tocTab1 javascript file
echo --------------------------------
set FILE=%TARGET%\%TOCTABFILE1_1%
if exist %FILE% del %FILE%
%SAXON% -o %FILE% %SOURCEDIR%\%FPMLMAINXMLFILE% %SCRIPTDIR%\%CREATETOCTABMULTIPLEFILESXSLFILE% targetFile="%FPML%-%TARGET_VER%-%INTROHTMLFILE%" version="%TARGET_VER%" view="%VIEW%"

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
set FILE=%TARGET%\%TOCTABFILE2%
if exist %FILE% del %FILE%
%SAXON% -o %FILE% %SOURCEDIR%\%FPMLEXAMPLESXMLFILE% %SCRIPTDIR%\%CREATETOCTABXSLFILE% targetFile="%FPML%-%TARGET_VER%-%EXAMPLESHTMLFILE%" view="%VIEW%"

echo =======================================

rem Generate HTML Index frame
echo -----------------------
echo Generate HTML Index frame
echo -----------------------
set FILE=%TARGET%\%FPML%-%TARGET_VER%-%INDEXFRAMEHTMLFILE%
if exist %FILE% del %FILE%
echo creating %FILE%
%SAXON% -o %FILE% %TEMPDIR%\%VIEW%_%XREFXMLFILE% %SCRIPTDIR%\%CREATEFRAMEXSLFILE% tocTabFile="%TOCTABFILE3%" view="%VIEW%"

rem Generate tocTab3 javascript file
echo -------------------------------
echo Generate tocTab3 javascript file
echo --------------------------------
set FILE=%TARGET%\%TOCTABFILE3%
if exist %FILE% del %FILE%
%SAXON% -o %FILE% %TEMPDIR%\%VIEW%_%XREFXMLFILE% %SCRIPTDIR%\%CREATETOCTABXSLFILE% targetFile="%FPML%-%TARGET_VER%-%INDEXHTMLFILE%" version="%TARGET_VER%" view="%VIEW%"



:end
