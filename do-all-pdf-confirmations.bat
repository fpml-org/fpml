@echo off
rem Copyright (c) 2002-2019
rem
rem Generate PDF confirmations for confirmation view of FpML spec
set VIEW=%1
if "%VIEW%" == "" set VIEW=master
if /i not "%VIEW%" == "ALL" goto gen

call do-all-pdf-confirmations master
call do-all-pdf-confirmations confirmation

goto end
:gen
if "%VIEW%" == "reporting" goto end
if "%VIEW%" == "recordkeeping" goto end
if "%VIEW%" == "transparency" goto end

echo ==================
echo Generate PDF files
echo ==================
rem set environment variables
call env

rem creates /PDF/%VIEW%/confirmations/ directory 
rem  in this case  /%VIEW%/ should be always /confirmation. this variable is passed from do-all.bat
set TARGDIR=%PDFDIR%\%VIEW%\confirmations
if not exist %PDFDIR% md %PDFDIR%
cd %PDFDIR%
if not exist %VIEW% md %VIEW%
cd %VIEW%
if not exist confirmations md confirmations
cd..
cd..
@echo off
echo Done

rem copy confirmations into PDF dir
xcopy /q /s /y /i %SOURCEDIR%\credit-derivatives\confirmations %TARGDIR%
xcopy /q /s /y /i %SOURCEDIR%\commodity-derivatives\confirmations %TARGDIR%
xcopy /q /s /y /i %SOURCEDIR%\interest-rate-derivatives\confirmations %TARGDIR%
xcopy /q /s /y /i %SOURCEDIR%\fx-derivatives\confirmations %TARGDIR%
xcopy /q /s /y /i %SOURCEDIR%\repo\confirmations %TARGDIR%
xcopy /q /s /y /i %SOURCEDIR%\loan\confirmations %TARGDIR%
rem copy confirmations into HTML dir
xcopy /q /s /y /i %SOURCEDIR%\credit-derivatives\confirmations %HTMLDIR%\%VIEW%\confirmations
xcopy /q /s /y /i %SOURCEDIR%\commodity-derivatives\confirmations %HTMLDIR%\%VIEW%\confirmations
xcopy /q /s /y /i %SOURCEDIR%\interest-rate-derivatives\confirmations %HTMLDIR%\%VIEW%\confirmations
xcopy /q /s /y /i %SOURCEDIR%\fx-derivatives\confirmations %HTMLDIR%\%VIEW%\confirmations
xcopy /q /s /y /i %SOURCEDIR%\repo\confirmations %HTMLDIR%\%VIEW%\confirmations
xcopy /q /s /y /i %SOURCEDIR%\loan\confirmations %HTMLDIR%\%VIEW%\confirmations

:end
