@echo off
rem Author:  Brian Lynn, GEM, for ISDA
rem Jan 2006
rem copyright ISDA, 2009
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
call env.bat
if "%VERSION%" == "" set VERSION=%TARGET_VER%
if "%VIEW%" == "" set VIEW=confirmation

call generate-examples extensions %VERSION% %VIEW%
call generate-examples bond-options %VERSION% %VIEW%
rem call generate-examples commodity-derivatives %VERSION% %VIEW%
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
rem call generate-examples repo %VERSION% %VIEW%
call generate-examples total-return-swaps %VERSION% %VIEW%
call generate-examples validation %VERSION% %VIEW%
call generate-examples variance-swaps %VERSION% %VIEW%
call generate-examples valuation %VERSION% %VIEW%
