@echo off
rem Author: Brian Lynn, GEM LLC, for ISDA, 
rem Created:  Aug., 2003.
rem Copyright (c) 2002-2015
rem
rem validate using msxsl
rem usage:
rem   check-file-ms [dir] [filename] [log_prefix]
rem
call env

echo == MS validate %2 in %1
rem 
set LOG=%3_%2.txt
set LOG2=%3_%2_err.txt
if exist %LOG% del /q %LOG%
if exist %LOG2% del /q %LOG2%
msxsl %1\%2.xml %SCRIPTDIR%\msvalidate.xsl -v -o %LOG% filename=%2.xml 2> %LOG2%

if  ERRORLEVEL 0 goto delete

rem %SAXON% -o \tmp\check-scheme.xml xml\%1\%2 %SCRIPTDIR%\validate-schemes.xsl
rem %XALAN% -OUT \tmp\check-scheme.xml -IN xml\%1\%2  -XSL %SCRIPTDIR%\validate-schemes.xsl
if exist %LOG% type %LOG%
goto end

:delete
echo Delete
if exist %LOG2% type %LOG2%
if exist %LOG% del /s %LOG%

:end
