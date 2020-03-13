@echo off
rem Author:  Brian Lynn, GEM, for ISDA
rem Jan 2011
rem Copyright (c) 2002-2015
rem
rem Check a directory of schema files
rem
rem usage:
rem check-schemas [view] 

set VIEW=%1
call env.bat %VIEW%
if not "%VIEW%"=="" goto check

call check-schemas confirmation
call check-schemas reporting
call check-schemas recordkeeping
call check-schemas transparency
call check-schemas pretrade
call check-schemas legal
goto end

:check
FOR %%I IN (xml\%VIEW%\*.xsd) DO call check-schema %%~nI xml\%VIEW%

:end
