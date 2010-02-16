rem copyright ISDA, 2010
@echo OFF
echo Fetch SVG files from Turbo XML's directory
echo ==========================================
call env
REM %TARGET_VER% - is the current version of the FpML schema (for example 4-3). The value is set in env.bat
set DEST=%HTMLDIR%\svg

REM Kill old SVG directory and build anew
if exist %DEST% rmdir /q /s %DEST%

REM Copy generated images from TurboXML output directory
FOR /D %%I in (%SCHEMADOCDIR%\fpml-*-%TARGET_VER%_xsd) DO xcopy /i /q /s /y "%%~fI" %DEST%\%%~nI

REM Erase the main SchemaDoc file from each directory
erase /s /q %DEST%\index.html

