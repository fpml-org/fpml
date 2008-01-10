@echo off
rem Copyright ISDA 2008
rem
rem Generate PDF confirmations for confirmation view of FpML spec
set GENVIEW=%1
if "%GENVIEW%" == "" set GENVIEW=master
if /i not "%GENVIEW%" == "ALL" goto gen

call do-all-pdf-confirmations master
call do-all-pdf-confirmations confirmation

goto end
:gen
echo ==================
echo Generate PDF files
echo ==================
rem set environment variables
call env

rem creates /PDF/%GENVIEW%/confirmations/ directory 
rem  in this case  /%GENVIEW%/ should be always /confirmation. this variable is passed from do-all.bat
set TARGDIR=%PDFDIR%\%GENVIEW%\confirmations
if not exist %PDFDIR% md %PDFDIR%
cd %PDFDIR%
if not exist %GENVIEW% md %GENVIEW%
cd %GENVIEW%
if not exist confirmations md confirmations
cd..
cd..
@echo off
echo Done

rem copy confirmations into PDF dir
xcopy /q /s /y /i %SOURCEDIR%\credit-derivatives\confirmations %TARGDIR%
rem copy confirmations into HTML dir
xcopy /q /s /y /i %SOURCEDIR%\credit-derivatives\confirmations %HTMLDIR%\%GENVIEW%\confirmations

:end
