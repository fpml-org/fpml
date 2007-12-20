@echo off
rem Author: Brian Lynn, Gem Soup LLC, for ISDA, 
rem Created:  Jan., 2003.
rem Copyright ISDA 2007
rem
rem Generate PDF version of FpML spec 
rem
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
if not exist %PDFDIR% md %PDFDIR%

rem goto index

:intro
call makepdf fpml-main documentBaseFO fpml-%TARGET_VER%-intro

:schemes
rem make schemes file pdf
call makepdf fpml-schemeDefinitions schemeDefinitionsFO fpml-%TARGET_VER%-schemes
:ex
rem rem make examples file pdf
call makepdf fpml-examples documentBaseFO fpml-%TARGET_VER%-examples

:schemas
rem make schema files pdf
call makepdf ..\%TEMPDIR%\fpml-asset-%TARGET_VER% schemaDocBookFO fpml-asset-%TARGET_VER%
call makepdf ..\%TEMPDIR%\fpml-bond-option-%TARGET_VER% schemaDocBookFO fpml-bond-option.xsd-%TARGET_VER%
call makepdf ..\%TEMPDIR%\fpml-cashflow-matching-%TARGET_VER% schemaDocBookFO fpml-cashflow-matching-%TARGET_VER%
call makepdf ..\%TEMPDIR%\fpml-cd-%TARGET_VER% schemaDocBookFO fpml-cd-%TARGET_VER%
rem call makepdf ..\%TEMPDIR%\fpml-cm-%TARGET_VER% schemaDocBookFO fpml-cm-%TARGET_VER%
call makepdf ..\%TEMPDIR%\fpml-doc-%TARGET_VER% schemaDocBookFO fpml-doc-%TARGET_VER%
call makepdf ..\%TEMPDIR%\fpml-enum-%TARGET_VER% schemaDocBookFO fpml-enum-%TARGET_VER%
call makepdf ..\%TEMPDIR%\fpml-eqd-%TARGET_VER% schemaDocBookFO fpml-eqd-%TARGET_VER%
call makepdf ..\%TEMPDIR%\fpml-eq-shared-%TARGET_VER% schemaDocBookFO fpml-eq-shared-%TARGET_VER%
call makepdf ..\%TEMPDIR%\fpml-fx-%TARGET_VER% schemaDocBookFO fpml-fx-%TARGET_VER%
call makepdf ..\%TEMPDIR%\fpml-ird-%TARGET_VER% schemaDocBookFO fpml-ird-%TARGET_VER%
call makepdf ..\%TEMPDIR%\fpml-loan-%TARGET_VER% schemaDocBookFO fpml-loan-%TARGET_VER%
call makepdf ..\%TEMPDIR%\fpml-main-%TARGET_VER% schemaDocBookFO fpml-main-%TARGET_VER%
call makepdf ..\%TEMPDIR%\fpml-mktenv-%TARGET_VER% schemaDocBookFO fpml-mktenv-%TARGET_VER%
call makepdf ..\%TEMPDIR%\fpml-msg-%TARGET_VER% schemaDocBookFO fpml-msg-%TARGET_VER%
call makepdf ..\%TEMPDIR%\fpml-posttrade-%TARGET_VER% schemaDocBookFO fpml-posttrade-%TARGET_VER%
call makepdf ..\%TEMPDIR%\fpml-option-shared-%TARGET_VER% schemaDocBookFO fpml-option-shared-%TARGET_VER%
rem call makepdf ..\%TEMPDIR%\fpml-repo-%TARGET_VER% schemaDocBookFO fpml-repo-%TARGET_VER%
call makepdf ..\%TEMPDIR%\fpml-reporting-%TARGET_VER% schemaDocBookFO fpml-reporting-%TARGET_VER%
call makepdf ..\%TEMPDIR%\fpml-return-swaps-%TARGET_VER% schemaDocBookFO fpml-return-swaps-%TARGET_VER%
call makepdf ..\%TEMPDIR%\fpml-correlation-swaps-%TARGET_VER% schemaDocBookFO fpml-correlation-swaps-%TARGET_VER%
call makepdf ..\%TEMPDIR%\fpml-variance-swaps-%TARGET_VER% schemaDocBookFO fpml-variance-swaps-%TARGET_VER%
call makepdf ..\%TEMPDIR%\fpml-dividend-swaps-%TARGET_VER% schemaDocBookFO fpml-dividend-swaps-%TARGET_VER%
call makepdf ..\%TEMPDIR%\fpml-riskdef-%TARGET_VER% schemaDocBookFO fpml-riskdef-%TARGET_VER%
call makepdf ..\%TEMPDIR%\fpml-shared-%TARGET_VER% schemaDocBookFO fpml-shared-%TARGET_VER%
call makepdf ..\%TEMPDIR%\fpml-tradeexec-%TARGET_VER% schemaDocBookFO fpml-tradeexec-%TARGET_VER%
call makepdf ..\%TEMPDIR%\fpml-valuation-%TARGET_VER% schemaDocBookFO fpml-valuation-%TARGET_VER%
call makepdf ..\%TEMPDIR%\fpml-valuation-base-%TARGET_VER% schemaDocBookFO fpml-valuation-base-%TARGET_VER%

rem assumes xref has been generated
:index
call makepdf ..\%TEMPDIR%\xref documentBaseFO fpml-%TARGET_VER%-index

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
