@echo off
rem Author:  Brian Lynn, GEM, for ISDA
rem Jan 2011
rem copyright ISDA, 2011-
rem
rem Check a directory of schema files
rem
rem usage:
rem check-schemas [view] 

call env.bat
set VIEW=%1
if not "%VIEW%"=="" goto check

call check-schemas confirmation
call check-schemas reporting
rem call check-schemas recordkeeping
rem call check-schemas transparency
goto end

:check
FOR %%I IN (xml\%VIEW%\*.xsd) DO call check-schema %%~nI xml\%VIEW%

:end
