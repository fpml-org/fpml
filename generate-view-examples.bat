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
call env %VIEW%

if "%VERSION%" == "" set VERSION=%TARGET_VER%
if NOT "%VIEW%" == "" goto genstart
call generate-view-examples %VERSION% %REPORTING%
call generate-view-examples %VERSION% %CONFIRMATION%
call generate-view-examples %VERSION% %TRANSPARENCY%
call generate-view-examples %VERSION% %RECORDKEEPING%
call generate-view-examples %VERSION% %PRETRADE%
call generate-view-examples %VERSION% %LEGAL%
goto end

:genstart
set SRC=src\%VIEW%%VIEWEXAMPLESDIR%

echo generate examples for version = %VERSION%

FOR /d %%I IN (%SRC%\*) DO (
    call generate-examples %%~nI %VERSION% %VIEW%
    FOR /d %%J IN (%%I\*) DO (
        call generate-examples %%~nJ %VERSION% %VIEW% %%~nI
        FOR /d %%K IN (%%J\*) DO (
            call generate-examples %%~nK %VERSION% %VIEW% %%~nI\%%~nJ
        )
    )
)



:end
