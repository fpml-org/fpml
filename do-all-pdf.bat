@echo off
rem Author: Brian Lynn, GEM LLC, for ISDA, 
rem Created:  Jan., 2003.
rem Copyright ISDA 2007
rem
rem Generate PDF version of FpML spec 
set GENVIEW=%1
if "%GENVIEW%" == "" set GENVIEW=master
if /i not "%GENVIEW%" == "ALL" goto gen

call do-all-pdf master
call do-all-pdf pretrade
call do-all-pdf reporting
call do-all-pdf confirmation

goto end
:gen
echo ==================
echo Generate PDF files
echo ==================
rem set environment variables
call env
REM %TARGET_VER% - is the current version of the FpML schema (for example %TARGET_VER%). The value is set in env.bat
rem set up directories
rem temporary directory
if exist %TEMPDIR% del %TEMPDIR%\*.fo
if not exist %TEMPDIR% md %TEMPDIR%

rem pdf directory
set TARGDIR=%PDFDIR%\%GENVIEW%
if not exist %PDFDIR% md %PDFDIR%
if not exist %TARGDIR% md %TARGDIR%

rem goto index

:intro
call makepdf fpml-main documentBaseFO fpml-%TARGET_VER%-intro %GENVIEW%

:schemes
rem make schemes file pdf
call makepdf fpml-schemeDefinitions schemeDefinitionsFO fpml-%TARGET_VER%-schemes %GENVIEW%
:ex
rem rem make examples file pdf
call makepdf fpml-examples documentBaseFO fpml-%TARGET_VER%-examples %GENVIEW%

:schemas
call generate-all-schema-doc XMLPDF %GENVIEW%

rem skip this
goto index
rem make schema files pdf
call 
rem assumes xref has been generated
:index
call makepdf ..\%TEMPDIR%\%VIEW%_xref documentBaseFO fpml-%TARGET_VER%-index %GENVIEW%

@echo off
echo Done

rem copy confirmations
xcopy /q /s /y /i %SOURCEDIR%\credit-derivatives\confirmations pdf\confirmations
rem copy confirmations
xcopy /q /s /y /i %SOURCEDIR%\credit-derivatives\confirmations html\confirmations
rem copy confirmations
rem xcopy /q /s /y /i %SOURCEDIR%\commodity-derivatives\confirmations pdf\confirmations
rem copy confirmations
rem xcopy /q /s /y /i %SOURCEDIR%\commodity-derivatives\confirmations html\confirmations

:end
