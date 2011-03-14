@echo off
rem
rem copyright ISDA, 2011
rem Changes namespace and the xsi:schemaLocation paths of FpML examples, inside xml/*
rem
rem called from change-examples-namespace.bat
rem
rem Prerequisite: This assumes each example folder already exist (copied all examples from src\*\examples to xml\*), where the updated examples will be generated inside the same xml/../ examples folder
rem
rem Usage:
rem                                                %SAXON% -o %xmldir%\[SRC]   %XMLDIR%\[SRC] %SCRIPTDIR%\changeNamespace.xsl bump.level=[BUMP]
rem this works: java -jar extern\saxon.jar -t -o xml\bond-options xml\bond-options   scripts/changeNamespace.xsl                  bump.level=1
rem Usage: 
rem       [SRC]=bond-options
rem Usage:
rem        [BUMP]=1
rem
echo Change namespace of FpML examples in  xml/.../... examples 
echo =================================
call env
set SRC=%1
set BUMP=%2

%SAXON% -o %XMLDIR%\%SRC% %XMLDIR%\%SRC%\ %SCRIPTDIR%\changeNamespace.xsl bump.level=%BUMP%
