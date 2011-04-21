@echo off
rem Author:  Brian Lynn, GEM LLC for ISDA
rem March. 2003
rem copyright ISDA, 2003-2010
rem
rem Usage:
rem   check [view] [ALL|SCHEMA|CODES]

rem call all validation for each directory to check examples

rem copy xml files to target locations
set VIEW=%1
if "%VIEW%" == "" set VIEW=ALL
set CHECK=%2
if "%CHECK%" == "" set CHECK=ALL
call copyxml %VIEW%

rem create directory to output error files
if not exist schema_errors md schema_errors
del /q schema_errors\*.*
if not exist tmp md tmp


rem check each directory
if "%VIEW%" == "ALL" call check-dir xml %CHECK%
if NOT "%VIEW%" == "ALL" call check-dir xml\%VIEW% %CHECK% %VIEW%

call combine_errors confirmation
call combine_errors reporting
call combine_errors pretrade
call combine_errors transparency
call combine_errors recordkeeping

