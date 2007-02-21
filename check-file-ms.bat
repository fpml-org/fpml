@echo off
rem Author: Brian Lynn, GEM LLC, for ISDA, 
rem Created:  Aug., 2003.
rem Copyright 2003-2007
rem
rem validate using msxsl
rem
call env

echo == MS validate %2 in %1
rem 
if exist %2.txt del tmp\%2.txt
msxsl %1\%2.xml %SCRIPTDIR%\msvalidate.xsl -v -o tmp\%2.txt filename=%2.xml 

rem %SAXON% -o \tmp\check-scheme.xml xml\%1\%2 %SCRIPTDIR%\validate-schemes.xsl
rem %XALAN% -OUT \tmp\check-scheme.xml -IN xml\%1\%2  -XSL %SCRIPTDIR%\validate-schemes.xsl
type tmp\%2.txt


:end
