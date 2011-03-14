@echo off
rem Author: Brian Lynn, Gem Soup LLC, for ISDA, 
rem Created:  Jan., 2003.
rem copyright ISDA, 2011
rem
rem Generate PDF version of FpML spec 
rem
rem usage:  makepdf srcfile xslfile pdffile [outputdir]
rem set directories
call env
if "%4" == "" set OUTPUT_DIR=%PDFDIR%
if "%OUTPUT_DIR%" == "" set OUTPUT_DIR=%4

echo "Making PDF for %3"
echo ===========================================
%SAXON% -o %TEMPDIR%\%3.fo %SOURCEDIR%\%1.xml %SCRIPTDIR%\%2.xsl filename=%3

call pdf %TEMPDIR%\%3.fo %OUTPUT_DIR%\%3.pdf
echo .
