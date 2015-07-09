@echo off
rem Copyright (c) 2002-2015
REM run-msg-check
REM Runs a check that the appropriate message rules/documentation is present in h the master
REM Usage:
REM 	run-msg-check

echo Do Message check of master
echo ==================================
REM set up environment variables
call env

REM Merge all the schemas into one big file

cd src\schema

set VIEW=MASTER
:gen_xref
echo Gen merge file
java -cp ..\..\ibmext.jar com.ibm.fpml.Merge fpml*.xsd > ..\..\%TEMPDIR%\MERGED_%VIEW%.$$$
cd ..\..

echo Run saxon
%SAXON% -o %TEMPDIR%\valmsg.xml %TEMPDIR%\MERGED_%VIEW%.$$$ scripts\validate-messages.xsl 
echo Done 

goto end
:bad_view
echo Bad view %VIEW%

:end
