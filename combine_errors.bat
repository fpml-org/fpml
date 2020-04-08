@echo off
rem Author:  Brian Lynn, GEM LLC for ISDA
rem July 2015
rem Copyright (c) 2002-2015
rem
rem Combine validation error files for a view
rem Usage:  combine_errors [view]

set VIEW=%1
if "%VIEW%" == "" set VIEW=confirmation
copy schema_errors\%VIEW%_*_scheme.txt schema_errors\%VIEW%_scheme.txt>nul
del /q schema_errors\%VIEW%_*_scheme.txt> NUL 2>&1
rem copy schema_errors\%VIEW%_*_errors.txt schema_errors\%VIEW%_schema_errs.txt
find /v "dsig" schema_errors\%VIEW%_*_errors.txt  >> schema_errors\%VIEW%_schema_errs.txt

Rem delete the result if size = 0
for %%A in (schema_errors\%VIEW%_schema_errs.txt) do if %%~zA == 0 del schema_errors\%VIEW%_schema_errs.txt > NUL 2>&1
del /q schema_errors\%VIEW%_*_errors.txt> NUL 2>&1

copy schema_errors\%VIEW%_*_err.txt schema_errors\%VIEW%_ms_schema.txt>nul
del /q schema_errors\%VIEW%_*_err.txt> NUL 2>&1
rem copy schema_errors\%VIEW%_*_errors.txt schema_errors\%VIEW%_schema_errs.txt
