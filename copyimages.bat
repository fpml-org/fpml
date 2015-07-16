@echo off
rem Author:  Brian Lynn, Global Electronic Markets LLC for ISDA
rem July 2015
rem Copyright (c) 2002-2015
rem
echo Copy Image Files
echo ================
set VIEW=%1
if "%VIEW%" == "" set VIEW=master
call env
set TARGET=%HTMLDIR%\%VIEW%\images

echo +++++++++++++++++++++++++++
echo TARGET is %TARGET%
echo +++++++++++++++++++++++++++

echo create/clear directory
rem clear out the directory
if exist %TARGET% rd /s /q %TARGET%
md %TARGET%

echo copy files

rem copy files from source to images directory

copy src\*.gif %TARGET%
xcopy /i /q /y  src\credit-derivatives\images %TARGET%\credit-derivatives
xcopy /i /q /y  src\commodity-derivatives\images %TARGET%\commodity-derivatives
xcopy /i /q /y  src\cross-asset-products\images %TARGET%\cross-asset-products
xcopy /i /q /y  src\interest-rate-derivatives\images %TARGET%\interest-rate-derivatives
xcopy /i /q /y  src\fx-derivatives\images %TARGET%\fx-derivatives
xcopy /i /q /y  src\equity-options\images %TARGET%\equity-options
xcopy /i /q /y  src\equity-swaps\images %TARGET%\equity-swaps
xcopy /i /q /y  src\collateral\images %TARGET%\collateral
xcopy /i /q /y  src\correlation-swaps\images %TARGET%\correlation-swaps
xcopy /i /q /y  src\dividend-swaps\images %TARGET%\dividend-swaps
xcopy /i /q /y  src\variance-swaps\images %TARGET%\variance-swaps
xcopy /i /q /y  src\main\images %TARGET%\main
rem xcopy /i /q /y  src\architecture\images %TARGET%\architecture
xcopy /i /q /y  src\messaging\images %TARGET%\messagingxcopy /i /q /y  src\repo\images %TARGET%\repo
xcopy /i /q /y  src\bond-options\images %TARGET%\bond-options
xcopy /i /q /y  src\legal\images %TARGET%\legal
xcopy /i /q /y  src\loan\images %TARGET%\loan
xcopy /i /q /y  src\validation\images %TARGET%\validation
xcopy /i /q /y  src\valuation\images %TARGET%\valuation
xcopy /i /q /y  src\images %TARGET%
xcopy /i /q /y  src\images %HTMLDIR%\svg
xcopy /i /q /y  src\messaging\images %TARGET%\messaging

