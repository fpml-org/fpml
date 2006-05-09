@echo off
rem Author: Brian Lynn, Gem Soup LLC, for ISDA, 
rem Created:  Jan., 2003.
rem Copyright ISDA 2003
rem
rem Generate PDF version of FpML spec 
rem
echo ==================
echo Generate PDF files
echo ==================
rem set environment variables
call env

rem set up directories
rem temporary directory
if exist %TEMPDIR% del %TEMPDIR%\*.fo
if not exist %TEMPDIR% md %TEMPDIR%

rem pdf directory
if not exist %PDFDIR% md %PDFDIR%

rem goto index

:intro
call makepdf fpml-main documentBaseFO fpml-4-2-intro

:schemes
rem make schemes file pdf
call makepdf fpml-schemeDefinitions schemeDefinitionsFO fpml-4-2-schemes
:ex
rem rem make examples file pdf
call makepdf fpml-examples documentBaseFO fpml-4-2-examples

:schemas
rem make schema files pdf
call makepdf ..\%TEMPDIR%\fpml-eqs-4-2 schemaDocBookFO fpml-eqs-4-2
call makepdf ..\%TEMPDIR%\fpml-eqd-4-2 schemaDocBookFO fpml-eqd-4-2
call makepdf ..\%TEMPDIR%\fpml-cd-4-2 schemaDocBookFO fpml-cd-4-2
call makepdf ..\%TEMPDIR%\fpml-ird-4-2 schemaDocBookFO fpml-ird-4-2
call makepdf ..\%TEMPDIR%\fpml-fx-4-2 schemaDocBookFO fpml-fx-4-2
call makepdf ..\%TEMPDIR%\fpml-shared-4-2 schemaDocBookFO fpml-shared-4-2
call makepdf ..\%TEMPDIR%\fpml-enum-4-2 schemaDocBookFO fpml-enum-4-2
call makepdf ..\%TEMPDIR%\fpml-main-4-2 schemaDocBookFO fpml-main-4-2
call makepdf ..\%TEMPDIR%\fpml-doc-4-2 schemaDocBookFO fpml-doc-4-2
call makepdf ..\%TEMPDIR%\fpml-asset-4-2 schemaDocBookFO fpml-asset-4-2
call makepdf ..\%TEMPDIR%\fpml-msg-4-2 schemaDocBookFO fpml-msg-4-2

rem assumes xref has been generated
:index
call makepdf ..\%TEMPDIR%\xref documentBaseFO fpml-4-2-index

@echo off
echo Done

rem copy confirmations
xcopy /q /s /y /i %SOURCEDIR%\credit-derivatives\confirmations pdf\confirmations

:end
