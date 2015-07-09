@echo off
rem Author:  Brian Lynn, GEM, for ISDA
rem Jan 2006
rem Copyright (c) 2002-2015
rem
rem Generate all example files with updated version numbers
rem
rem Usage:
rem 	update-example-versions [version]
rem
rem E.g.:
rem 	update-all-example-versions 5-0
rem

set VERSION=%1
call env.bat
if "%VERSION%" == "" set VERSION=%TARGET_VER%

call update-example-versions commodity-derivatives %VERSION%
call update-example-versions credit-derivatives %VERSION%
call update-example-versions equity-forwards %VERSION%
call update-example-versions equity-options %VERSION%
call update-example-versions equity-swaps %VERSION%
call update-example-versions fx-derivatives %VERSION%
call update-example-versions inflation-swaps %VERSION%
call update-example-versions interest-rate-derivatives %VERSION%
call update-example-versions messaging %VERSION%
call update-example-versions repo %VERSION%
call update-example-versions total-return-swaps %VERSION%
call update-example-versions variance-swaps %VERSION%
call update-example-versions volatility-swaps %VERSION%
call update-example-versions valuation %VERSION%
call update-example-versions bond-options %VERSION%
call update-example-versions dividend-swaps %VERSION%
call update-example-versions correlation-swaps %VERSION%
call update-example-versions loan %VERSION%
