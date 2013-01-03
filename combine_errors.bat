@echo off
rem Author:  Brian Lynn, GEM LLC for ISDA
rem July 2007
rem Copyright (c) 2002-2013
rem
rem Combine validation error files for a view
rem Usage:  combine_errors [view]

set VIEW=%1
if "%VIEW%" == "" set VIEW=confirmation
copy schema_errors\%VIEW%_*_scheme.txt schema_errors\%VIEW%_scheme.txt
del /q schema_errors\%VIEW%_*_scheme.txt
copy schema_errors\%VIEW%_*_errors.txt schema_errors\%VIEW%_schema_errs.txt
del /q schema_errors\%VIEW%_*_errors.txt

