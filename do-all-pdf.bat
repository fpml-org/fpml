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
call makepdf fpml-main documentBaseFO fpml-4-3-intro

:schemes
rem make schemes file pdf
call makepdf fpml-schemeDefinitions schemeDefinitionsFO fpml-4-3-schemes
:ex
rem rem make examples file pdf
call makepdf fpml-examples documentBaseFO fpml-4-3-examples

:schemas
rem skip this
goto index
rem make schema files pdf
call makepdf ..\%TEMPDIR%\fpml-asset-4-3 schemaDocBookFO fpml-asset-4-3
call makepdf ..\%TEMPDIR%\fpml-bond-option-4-3 schemaDocBookFO fpml-bond-option.xsd-4-3
call makepdf ..\%TEMPDIR%\fpml-cashflow-matching-4-3 schemaDocBookFO fpml-cashflow-matching-4-3
call makepdf ..\%TEMPDIR%\fpml-cd-4-3 schemaDocBookFO fpml-cd-4-3
call makepdf ..\%TEMPDIR%\fpml-cm-4-3 schemaDocBookFO fpml-cm-4-3
call makepdf ..\%TEMPDIR%\fpml-doc-4-3 schemaDocBookFO fpml-doc-4-3
call makepdf ..\%TEMPDIR%\fpml-enum-4-3 schemaDocBookFO fpml-enum-4-3
call makepdf ..\%TEMPDIR%\fpml-eqd-4-3 schemaDocBookFO fpml-eqd-4-3
call makepdf ..\%TEMPDIR%\fpml-eq-shared-4-3 schemaDocBookFO fpml-eq-shared-4-3
call makepdf ..\%TEMPDIR%\fpml-fx-4-3 schemaDocBookFO fpml-fx-4-3
call makepdf ..\%TEMPDIR%\fpml-ird-4-3 schemaDocBookFO fpml-ird-4-3
call makepdf ..\%TEMPDIR%\fpml-main-4-3 schemaDocBookFO fpml-main-4-3
call makepdf ..\%TEMPDIR%\fpml-mktenv-4-3 schemaDocBookFO fpml-mktenv-4-3
call makepdf ..\%TEMPDIR%\fpml-msg-4-3 schemaDocBookFO fpml-msg-4-3
call makepdf ..\%TEMPDIR%\fpml-posttrade-4-3 schemaDocBookFO fpml-posttrade-4-3
call makepdf ..\%TEMPDIR%\fpml-option-shared-4-3 schemaDocBookFO fpml-option-shared-4-3
rem call makepdf ..\%TEMPDIR%\fpml-repo-4-3 schemaDocBookFO fpml-repo-4-3
call makepdf ..\%TEMPDIR%\fpml-reporting-4-3 schemaDocBookFO fpml-reporting-4-3
call makepdf ..\%TEMPDIR%\fpml-return-swaps-4-3 schemaDocBookFO fpml-return-swaps-4-3
call makepdf ..\%TEMPDIR%\fpml-riskdef-4-3 schemaDocBookFO fpml-riskdef-4-3
call makepdf ..\%TEMPDIR%\fpml-shared-4-3 schemaDocBookFO fpml-shared-4-3
call makepdf ..\%TEMPDIR%\fpml-tradeexec-4-3 schemaDocBookFO fpml-tradeexec-4-3
call makepdf ..\%TEMPDIR%\fpml-valuation-4-3 schemaDocBookFO fpml-valuation-4-3
call makepdf ..\%TEMPDIR%\fpml-valuation-base-4-3 schemaDocBookFO fpml-valuation-base-4-3

rem assumes xref has been generated
:index
call makepdf ..\%TEMPDIR%\xref documentBaseFO fpml-4-3-index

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
