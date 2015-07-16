@echo off
rem Author: Brian Lynn, Gem Soup LLC, for ISDA, 
rem Created:  Aug., 2003.
rem Copyright (c) 2002-2015
rem
rem Check scheme contents
rem usage: 
rem 	check-scheme [dir] [filename] [logfilename]
rem
call env

rem echo ---------------------------
rem 
msxsl %1\%2.xml %SCRIPTDIR%\validate-schemes.xsl -o %3 filename=%2.xml 
if not errorlevel 1 goto end
type %3

rem %SAXON% -o \tmp\check-scheme.xml xml\%1\%2 %SCRIPTDIR%\validate-schemes.xsl
rem %XALAN% -OUT \tmp\check-scheme.xml -IN xml\%1\%2  -XSL %SCRIPTDIR%\validate-schemes.xsl


:end
