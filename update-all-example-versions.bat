@echo off
rem Author:  Brian Lynn, GEM, for ISDA
rem Jan 2006
rem copyright ISDA, 2011
rem
rem Generate all example files with updated version numbers
rem
rem Usage:
rem 	update-example-versions [version]
rem
rem E.g.:
rem 	update-all-example-versions 4-2
rem

set VERSION=%1
call env.bat
if "%VERSION%" == "" set VERSION=%TARGET_VER%
set SRC=%SOURCEDIR%

FOR /d %%I IN (%SRC%\*.*) DO call update-example-versions %%~nI %VERSION% 
