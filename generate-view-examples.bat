@echo off
rem Author:  Brian Lynn, GEM, for ISDA
rem Jan 2006, updated 2009
rem Copyright (c) 2002-2015
rem
rem Generate all example files with updated version numbers
rem
rem Usage:
rem 	generate-view-examples [version] [view]
rem
rem E.g.:
rem 	generate-view-examples 4-2 confirmation
rem

set VERSION=%1
set VIEW=%2
call env.bat %VIEW%

if "%VERSION%" == "" set VERSION=%TARGET_VER%
if "%VIEW%" == "" set VIEW=confirmation

set SRC=src\%VIEW%-view-examples

echo geenerate examples for version = %VERSION%

FOR /d %%I IN (%SRC%\*) DO call generate-examples %%~nI %VERSION% %VIEW%

goto end

:old
call generate-examples extensions %VERSION% %VIEW%
call generate-examples bond-options %VERSION% %VIEW%
call generate-examples commodity-derivatives %VERSION% %VIEW%
call generate-examples correlation-swaps %VERSION% %VIEW%
call generate-examples credit-derivatives %VERSION% %VIEW%
call generate-examples dividend-swaps %VERSION% %VIEW%
call generate-examples equity-forwards %VERSION% %VIEW%
call generate-examples equity-options %VERSION% %VIEW%
call generate-examples equity-swaps %VERSION% %VIEW%
call generate-examples fx-derivatives %VERSION% %VIEW%
call generate-examples inflation-swaps %VERSION% %VIEW%
call generate-examples interest-rate-derivatives %VERSION% %VIEW%
call generate-examples loan %VERSION% %VIEW%
call generate-examples messaging %VERSION% %VIEW%
call generate-examples repo %VERSION% %VIEW%
call generate-examples total-return-swaps %VERSION% %VIEW%
call generate-examples validation %VERSION% %VIEW%
call generate-examples variance-swaps %VERSION% %VIEW%
call generate-examples volatility-swaps %VERSION% %VIEW%
call generate-examples valuation %VERSION% %VIEW%

:end
