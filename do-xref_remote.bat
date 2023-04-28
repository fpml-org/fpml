@echo off
rem Copyright (c) 2002-2015
REM do-xref.bat
REM Generate the cross-reference structure for the schema
rem assumes copyxml was done prior to this to create the target schema files
REM Usage:
REM 	do-xref [ALL|MASTER|<view>]
set VIEW=%1
if "%VIEW%" == "" set VIEW=ALL
call env %VIEW%
if  not "%VIEW%" == "ALL" goto master_xref
call do-xref %MASTER%
call do-xref %REPORTING%
call do-xref %CONFIRMATION%
rem call do-xref pretrade

goto end

:master_xref

echo Do Cross-Ref of Schema %VIEW% reference
echo ==================================
REM set up environment variables



REM Merge all the schemas into one big file

if /i not "%VIEW%" == "%MASTERCAPS%" goto view_xref
cd %SOURCEDIR%\%SCHEMA%
goto gen_xref


:view_xref
if not exist %XMLDIR%\%VIEW% goto bad_view
cd %XMLDIR%\%VIEW%
echo For new Documentaion, will be used to add Annotation from Schema %VIEW% 
echo ==================================

:gen_xref

IF EXIST C:\software\jre1.8.0_311\bin (
	set JAVA_HOME=C:\software\jre1.8.0_311
)

"C:\software\jre1.8.0_311\bin\java" -cp ..\..\ibmext.jar com.ibm.fpml.Merge %FPML%*%XSDEXTENSION% > ..\..\%TEMPDIR%\%MERGED%_%VIEW%%XMLEXTENSION%

"C:\software\jre1.8.0_311\bin\java" -cp ..\..\ibmext.jar com.ibm.fpml.Merge %FPML%*%XSDEXTENSION% > ..\..\%TEMPDIR%\%MERGED%_%VIEW%%DOLAREXTENSION%
cd ..\..

%SAXON% -o %TEMPDIR%\%VIEW%_%XREFXMLFILE% %TEMPDIR%\%MERGED%_%VIEW%%DOLAREXTENSION% %SCRIPTDIR%\%GENXREFXSLFILE% maver=%MAJOR_VERSION% miver=%MINOR_VERSION%

goto end
:bad_view
echo Bad view %VIEW%

:end
