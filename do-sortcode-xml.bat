REM do-sortcode-xml.bat
rem Copyright (c) 2002-2013
REM Generate the XML files for the schemes
rem file created by Maithili Koli ISDA January 2013
rem SORTS THE CODELIST IN A LEXICAL ODERER IN A FOLDER CALLED CODELISTTEMP
echo ==================================
REM set up environment variables
set VIEW=%1
if "%VIEW%" == "" set VIEW=master
call env

rem echo %SCRIPTDIR%
rem echo %VIEW%
rem echo %XALAN%

set FILE=%1

echo %FILE%.xml
%XALAN% -IN codelist\%FILE%.xml -XSL %SCRIPTDIR%\sort-codelist.xsl  -OUT codelisttemp\%FILE%.xml 

