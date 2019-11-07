@echo off
rem Copyright (c) 2002-2015
rem
rem Generate PDF confirmations for confirmation view of FpML spec
set VIEW=%1

if "%VIEW%" == "" set VIEW=%MASTER%
if /i not "%VIEW%" == "%ALLCAPS%" goto gen

call do-all-pdf-confirmations %MASTER%
call do-all-pdf-confirmations %CONFIRMATION%
call do-all-pdf-confirmations %REPORTING%
call do-all-pdf-confirmations %RECORDKEEPING%

goto end
:gen
if "%VIEW%" == "%PRETRADE%" goto end
if "%VIEW%" == "%LEGAL%" goto end
if "%VIEW%" == "%TRANSPARENCY%" goto end

echo ==================
echo Generate PDF files
echo ==================

rem creates /PDF/%VIEW%/confirmations/ directory 
rem  in this case  /%VIEW%/ should be always /confirmation. this variable is passed from do-all.bat
set TARGDIR=%PDFDIR%\%VIEW%\%CONFIRMATIONS%
if not exist %PDFDIR% md %PDFDIR%
cd %PDFDIR%
if not exist %VIEW% md %VIEW%
cd %VIEW%
if not exist %CONFIRMATIONS% md %CONFIRMATIONS%
cd..
cd..
@echo off
echo Done

rem copy confirmations into PDF dir
xcopy /q /s /y /i %SOURCEDIR%\%CREDITDERIVATIVES%\%CONFIRMATIONS% %TARGDIR%
xcopy /q /s /y /i %SOURCEDIR%\%COMMODITYDERIVATIVES%\%CONFIRMATIONS% %TARGDIR%
xcopy /q /s /y /i %SOURCEDIR%\%INTERESTRATEDERIVATIVES%\%CONFIRMATIONS% %TARGDIR%
xcopy /q /s /y /i %SOURCEDIR%\%FXDERIVATIVES%\%CONFIRMATIONS% %TARGDIR%
xcopy /q /s /y /i %SOURCEDIR%\%REPO%\%CONFIRMATIONS% %TARGDIR%
xcopy /q /s /y /i %SOURCEDIR%\%LOAN%\%CONFIRMATIONS% %TARGDIR%
rem copy confirmations into HTML dir
xcopy /q /s /y /i %SOURCEDIR%\%CREDITDERIVATIVES%\%CONFIRMATIONS% %HTMLDIR%\%VIEW%\%CONFIRMATIONS%
xcopy /q /s /y /i %SOURCEDIR%\%COMMODITYDERIVATIVES%\%CONFIRMATIONS% %HTMLDIR%\%VIEW%\%CONFIRMATIONS%
xcopy /q /s /y /i %SOURCEDIR%\%INTERESTRATEDERIVATIVES%\%CONFIRMATIONS% %HTMLDIR%\%VIEW%\%CONFIRMATIONS%
xcopy /q /s /y /i %SOURCEDIR%\%FXDERIVATIVES%\%CONFIRMATIONS% %HTMLDIR%\%VIEW%\%CONFIRMATIONS%
xcopy /q /s /y /i %SOURCEDIR%\%REPO%\%CONFIRMATIONS% %HTMLDIR%\%VIEW%\%CONFIRMATIONS%
xcopy /q /s /y /i %SOURCEDIR%\%LOAN%\%CONFIRMATIONS% %HTMLDIR%\%VIEW%\%CONFIRMATIONS%

:end
