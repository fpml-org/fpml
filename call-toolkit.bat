rem Copyright (c) 2002-2015
rem author: Jordi Barcelo
rem date: July 09, 2015
rem description: Launch FpML Toolkit Validation for FpML generated examples

echo =====================================
REM set up environment variables
set VIEW=%1
call env %VIEW%

if "%VIEW%" == "" set VIEW=master
set TARGET=%HTMLDIR%\%VIEW%\schemaRef
set XMLVIEWDIR=%XMLDIR%\%VIEW%
echo Launch FpML-toolkit for %VIEW%  - START


java -jar validation/toolkit.jar  -catalog  validation/files-fpml/catalog-fpml-%TARGET_VER%.xml %XMLVIEWDIR% > validation-results/log_%VIEW%.txt
