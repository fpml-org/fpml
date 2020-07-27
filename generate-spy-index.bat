@echo off
rem Copyright (c) 2002-2015
REM Usage:
REM 	generate-spy-index

set VIEW=%1
if "%VIEW%" == "" set VIEW=master

set TEMPDIR=tmp
set SRCDIR=src\schema\spy
set FILENAME=fpml


echo Do index of spy doc
echo ==================================
call env %VIEW%

%SAXON% -o %TEMPDIR%\%VIEW%_spyindex.xml %SRCDIR%\%FILENAME%.html scripts\indexSpyDoc.xsl 

goto end
:bad_view
echo Bad view %VIEW%

:end
