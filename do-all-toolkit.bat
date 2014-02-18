REM Merge subschemas into one master schema
rem Copyright (c) 2002-2013
REM This is a test batch file, not part of the overall process, that will run Toolkit to check all examples for each view
echo This is a test batch file, not part of the overall process, that will run Toolkit to check all examples for each view

rem call check-toolkit pretrade
MD toolkit
call call-toolkit confirmation
call call-toolkit reporting
call call-toolkit pretrade
call call-toolkit transparency
call call-toolkit recordkeeping

:end
@echo off
