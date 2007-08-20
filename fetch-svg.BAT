@echo OFF
set VIEW=%1
if "%VIEW%" == "" set VIEW=master
call env
REM %TARGET_VER% - is the current version of the FpML schema (for example 4-3). The value is set in env.bat
rem set DEST=%HTMLDIR%\%VIEW%\svg
set DEST=%HTMLDIR%\%VIEW%\schemaDiagrams

set SRC=xml\%VIEW%\schemaDiagrams
if /i "%VIEW%" == "master" set SRC=src\schema\schemaDiagrams

echo Fetch SVG files from %SRC% for %VIEW%
echo ==========================================

REM Kill old image directory and build anew
if exist %DEST% rmdir /q /s %DEST%

REM Copy generated images from TurboXML output directory
rem FOR /D %%I in (%SCHEMADOCDIR%\fpml-*-%TARGET_VER%_xsd) DO xcopy /i /q /s /y "%%~fI" %DEST%\%%~nI
xcopy /q /i %SRC%\*.png %DEST%

REM Erase the main SchemaDoc file from each directory
rem erase /s /q %DEST%\index.html

