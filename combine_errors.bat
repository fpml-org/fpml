@echo off
rem Author:  Brian Lynn, GEM LLC for ISDA
rem July 2015
rem Copyright (c) 2002-2015
rem
rem Combine validation error files for a view
rem Usage:  combine_errors [view]

set VIEW=%1
if "%VIEW%" == "" set VIEW=confirmation
if not exist "check_errors\coding_schemes_errors" mkdir check_errors\coding_schemes_errors
if not exist "check_errors\example_errors" mkdir check_errors\example_errors

copy check_errors\%VIEW%_*_scheme.txt check_errors\coding_schemes_errors\%VIEW%_scheme.txt>nul
del /q check_errors\%VIEW%_*_scheme.txt> NUL 2>&1
rem copy check_errors\%VIEW%_*_errors.txt check_errors\%VIEW%_schema_errs.txt
find /V "dsig" check_errors\%VIEW%_*_errors.txt  >> check_errors\example_errors\%VIEW%_schema_errs_temp.txt
findstr /V "invalid" check_errors\example_errors\%VIEW%_schema_errs_temp.txt  >> check_errors\example_errors\%VIEW%_schema_errs.txt
rem find /V "invalid" check_errors\example_errors\%VIEW%_schema_errs.txt  >> check_errors\example_errors_onlyExcludingInvalid_normalFind\%VIEW%_schema_errs.txt
findstr /L "[Error]" check_errors\example_errors\%VIEW%_schema_errs.txt  >> check_errors\example_errors\example_errors_summary.txt
del /q check_errors\example_errors\%VIEW%_schema_errs_temp.txt> NUL 2>&1

Rem delete the result if size = 0
for %%A in (check_errors\%VIEW%_schema_errs.txt) do if %%~zA == 0 del check_errors\%VIEW%_schema_errs.txt> NUL 2>&1
del /q check_errors\%VIEW%_*_errors.txt> NUL 2>&1

copy check_errors\%VIEW%_*_err.txt check_errors\example_errors\%VIEW%_ms_schema.txt>nul
findstr /L "Error" check_errors\example_errors\%VIEW%_ms_schema.txt  >> check_errors\example_errors\example_errors_summary.txt
del /q check_errors\%VIEW%_*_err.txt> NUL 2>&1
rem copy check_errors\%VIEW%_*_errors.txt check_errors\%VIEW%_schema_errs.txt
