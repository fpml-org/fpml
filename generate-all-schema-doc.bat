@echo off
rem Author:  Brian Lynn, GEM, for ISDA
rem May 2007
rem copyright ISDA, 2007
rem
rem Generate schema documentation files of the specified type for all schema files
rem
rem Usage:
rem 	generate-all-schema-doc [ALL|HTML|XML|PDF|XMLPDF] [view]
rem
rem E.g.:
rem 	generate-all-schema-doc HTML master
rem

call env

set VIEW=%2
if not "%VIEW%" == "" goto process
call generate-all-schema-doc %1 master
call generate-all-schema-doc %1 pretrade
call generate-all-schema-doc %1 reporting
call generate-all-schema-doc %1 confirmation
goto end

:process
set DOCTYPE=%1
if "%DOCTYPE%" == "" set DOCTYPE=ALL

if "%HTMLDIR%" =="" set HTMLDIR=html
set HTMLOUT=%HTMLDIR%\%VIEW%
if NOT EXIST %HTMLDIR% MD %HTMLDIR%
if EXIST %HTMLOUT% goto dotemp
echo make HTMLdir
MD %HTMLOUT%

:dotemp
if "%TEMPDIR%" =="" set TEMPDIR=tmp
if EXIST %TEMPDIR% goto doPDF
echo make Tempdir
MD %TEMPDIR%

:doPDF
if "%PDFDIR%"=="" set PDFDIR=pdf
if NOT EXIST %PDFDIR% MD %PDFDIR%
set PDFOUT=%PDFDIR%\%VIEW%
echo ======= VIEW=%VIEW% === PDFOUT=%PDFOUT% =====================
if EXIST %PDFOUT% goto clean
echo make PDFdir
MD %PDFOUT%

:clean
rem echo clean Tempdir
rem if /i "%DOCTYPE%" == "ALL" del /q %TEMPDIR%\*.*
rem if /i "%DOCTYPE%" == "XML" del /q %TEMPDIR%\*.*
rem if /i "%DOCTYPE%" == "XMLPDF" del /q %TEMPDIR%\*.*
rem echo clean HTML dir
rem if /i "%DOCTYPE%" == "ALL" del /q %HTMLOUT%\*.*
rem if /i "%DOCTYPE%" == "HTML" del /q %HTMLOUT%\*.*

:merge
echo Merging files
set SOURCE_DIR=%XMLDIR%\%VIEW%
if "%VIEW%"=="master" set SOURCE_DIR=%SOURCE_SCHEMA_DIR%
echo on
set ROOT=%CD%
PUSHD %SOURCE_DIR%
java -cp "%ROOT%/ibmext.jar" com.ibm.fpml.Merge fpml*.xsd > "%ROOT%\%TEMPDIR%\MERGED_%VIEW%.$$$"
POPD 

echo Generating %DOCTYPE% documentation

FOR %%I IN (%SOURCE_DIR%\fpml-*.xsd) DO call generate-schema-doc %%~nI %DOCTYPE% %SOURCE_DIR% %VIEW%

:end
