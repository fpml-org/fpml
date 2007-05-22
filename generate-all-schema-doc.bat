@echo off
rem Author:  Brian Lynn, GEM, for ISDA
rem May 2007
rem copyright ISDA, 2007
rem
rem Generate schema documentation files of the specified type for all schema files
rem
rem Usage:
rem 	generate-all-schema-doc [ALL|HTML|XML|PDF|XMLPDF]
rem
rem E.g.:
rem 	generate-all-schema-doc HTML
rem

call env

set DOCTYPE=%1
if "%DOCTYPE%" == "" set DOCTYPE=ALL

if "%HTMLDIR%" =="" set HTMLDIR=html
if EXIST %HTMLDIR% goto dotemp
echo make HTMLdir
MD %HTMLDIR%

:dotemp
if "%TEMPDIR%" =="" set TEMPDIR=tmp
if EXIST %TEMPDIR% goto doPDF
echo make Tempdir
MD %TEMPDIR%

:doPDF
if "%PDFDIR%" =="" set PDFDIR=pdf
if EXIST %PDFDIR% goto clean
echo make Tempdir
MD %PDFDIR%

:clean
echo clean Tempdir
if /i "%DOCTYPE%" == "ALL" del /q %TEMPDIR%\*.*
if /i "%DOCTYPE%" == "XML" del /q %TEMPDIR%\*.*
if /i "%DOCTYPE%" == "XMLPDF" del /q %TEMPDIR%\*.*
echo clean HTML dir
if /i "%DOCTYPE%" == "ALL" del /q %HTMLDIR%\*.*
if /i "%DOCTYPE%" == "HTML" del /q %HTMLDIR%\*.*

:merge
echo Merging files
echo on
set ROOT=%CD%
PUSHD %SOURCE_SCHEMA_DIR%
java -cp "%ROOT%/ibmext.jar" com.ibm.fpml.Merge fpml*.xsd > "%ROOT%\%TEMPDIR%\MERGED.$$$"
POPD 

echo Generating %DOCTYPE% documentation

FOR %%I IN (%SOURCE_SCHEMA_DIR%\fpml-*.xsd) DO call generate-schema-doc %%~nI %DOCTYPE% %SOURCE_SCHEMA_DIR%  

