REM Generates Orphan report
rem Copyright (c) 2002-2013
REM This is a test batch file, not part of the overall process, that will generate orphan report for each view
echo This is a test batch file, not part of the overall process, that will generate orphan report for each view

rd /S /Q orphans-report

rem call check-orphans pretrade
call check-orphans reporting
call check-orphans confirmation
call check-orphans transparency
call check-orphans recordkeeping
call check-orphans pretrade
:end
@echo off
