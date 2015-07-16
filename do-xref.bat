@echo off
rem Copyright (c) 2002-2015
REM do-xref.bat
REM Generate the cross-reference structure for the schema
rem assumes copyxml was done prior to this to create the target schema files
REM Usage:
REM 	do-xref [ALL|MASTER|<view>]

set VIEW=%1
if "%VIEW%" == "" set VIEW=ALL

if  not "%VIEW%" == "ALL" goto master_xref
call do-xref master
call do-xref reporting
call do-xref confirmation
rem call do-xref pretrade

goto end

:master_xref

echo Do Cross-Ref of Schema %VIEW% reference
echo ==================================
REM set up environment variables
call env

REM Merge all the schemas into one big file

if /i not "%VIEW%" == "MASTER" goto view_xref
cd src\schema

goto gen_xref

:view_xref
if not exist xml\%VIEW% goto bad_view
cd xml\%VIEW%

echo For new Documentaion, will be used to add Annotation from Schema %VIEW% 
echo ==================================
:gen_xref
java -cp ..\..\ibmext.jar com.ibm.fpml.Merge fpml*.xsd > ..\..\tmp\MERGED_%VIEW%.xml

:gen_xref
java -cp ..\..\ibmext.jar com.ibm.fpml.Merge fpml*.xsd > ..\..\%TEMPDIR%\MERGED_%VIEW%.$$$
cd ..\..

%SAXON% -o %TEMPDIR%\%VIEW%_xref.xml %TEMPDIR%\MERGED_%VIEW%.$$$ scripts\gen-xref.xsl 

goto end
:bad_view
echo Bad view %VIEW%

:end
