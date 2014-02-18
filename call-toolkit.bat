rem Copyright (c) 2002-2013
rem author: Jordi Barcelo
rem date: December 16, 2013
rem description: Launch FpML Toolkit Validation for FpML generated examples

echo =====================================
REM set up environment variables
call env
set VIEW=%1
if "%VIEW%" == "" set VIEW=master
set TARGET=%HTMLDIR%\%VIEW%\schemaRef
set XMLVIEWDIR=%XMLDIR%\%VIEW%
echo Launch FpML-toolkit for %VIEW%  - START


java -jar extern/toolkit.jar  -catalog  extern/files-fpml/catalog-fpml-%TARGET_VER%.xml %XMLVIEWDIR% > toolkit/log_%VIEW%.txt
