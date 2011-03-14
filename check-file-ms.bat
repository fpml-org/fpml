@echo off
rem Author: Brian Lynn, Gem Soup LLC, for ISDA, 
rem Created:  Aug., 2003.
rem copyright ISDA, 2011
rem
rem validate using msxsl
rem
call env

echo ---------------------------
rem 
if exist %2.txt del tmp\%2.txt
msxsl xml\%1\%2.xml %SCRIPTDIR%\msvalidate.xsl -v -o tmp\%2.txt filename=%2.xml 

rem %SAXON% -o \tmp\check-scheme.xml xml\%1\%2 %SCRIPTDIR%\validate-schemes.xsl
rem %XALAN% -OUT \tmp\check-scheme.xml -IN xml\%1\%2  -XSL %SCRIPTDIR%\validate-schemes.xsl
type tmp\%2.txt


:end
