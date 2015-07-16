@echo off
rem Author: Brian Lynn, GEM LLC, for ISDA, 
rem Created:  Aug., 2003.
rem Copyright (c) 2002-2015
rem
rem validate using msxsl
rem usage:
rem   check-file-ms [dir] [filename] [logfile]
rem
call env

echo == MS validate %2 in %1
rem 
set LOG=%2.txt
if exist %LOG% del /q %LOG%
msxsl %1\%2.xml %SCRIPTDIR%\msvalidate.xsl -v -o %LOG% filename=%2.xml 
if not ERRORLEVEL 1 goto delete

rem %SAXON% -o \tmp\check-scheme.xml xml\%1\%2 %SCRIPTDIR%\validate-schemes.xsl
rem %XALAN% -OUT \tmp\check-scheme.xml -IN xml\%1\%2  -XSL %SCRIPTDIR%\validate-schemes.xsl
if exist %LOG% type %LOG%
goto end

:delete
if exist %LOG% del /s %LOG%

:end
