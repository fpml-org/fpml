@echo OFF
echo Fetch SVG files from Turbo XML's directory
echo ==========================================
call env
set DEST=%HTMLDIR%\svg

REM Kill old SVG directory and build anew
if exist %DEST% rmdir /q /s %DEST%

REM Copy generated images from TurboXML output directory
FOR /D %%I in (%SCHEMADOCDIR%\fpml-*-4-2_xsd) DO xcopy /i /q /s /y "%%~fI" %DEST%\%%~nI

REM Erase the main SchemaDoc file from each directory
erase /s /q %DEST%\index.html

