@echo off
rem Author: Brian Lynn, GEM LLC, for ISDA, 
rem Created:  Jan., 2003.
rem Updated:  July., 2007.
rem Copyright (c) 2002-2015
rem
rem Generate PDF version of FpML spec 
rem
rem usage:  makepdf srcfile xslfile pdffile view
rem set directories
call env
set VIEW=%4
set OUTPUT_DIR=%PDFDIR%\%VIEW%

echo "Making PDF for %3, output dir =%OUTPUT_DIR%"
echo ===========================================
%SAXON% -o %TEMPDIR%\%3.fo %SOURCEDIR%\%1.xml %SCRIPTDIR%\%2.xsl filename=%3 view=%VIEW%

call pdf %TEMPDIR%\%3.fo %OUTPUT_DIR%\%3.pdf
echo .
