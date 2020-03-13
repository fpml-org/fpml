REM do-sortcode-xml.bat
rem Copyright (c) 2002-2015
REM Generate the XML files for the schemes
rem file created by Maithili Koli ISDA January 2013
rem SORTS THE CODELIST IN A LEXICAL ODERER IN A FOLDER CALLED CODELISTTEMP
echo ==================================
REM set up environment variables
set VIEW=%1
if "%VIEW%" == "" set VIEW=master
call env %VIEW%

rem echo %SCRIPTDIR%
rem echo %VIEW%
rem echo %XALAN%

set FILE=%1

echo %FILE%.xml
rem %SAXON% -o codelisttemp\%FILE%.xml codelist\%FILE%.xml %SCRIPTDIR%\sort-codelist.xsl 
rem %XALAN% -IN codelist\%FILE%.xml -XSL %SCRIPTDIR%\sort-codelist.xsl  -OUT codelisttemp\%FILE%.xml 
rem %SAXON9% -o codelisttemp\%FILE%.xml codelist\%FILE%.xml %SCRIPTDIR%\sort-codelist.xsl 

rem echo %SAXON9he%
rem echo %SCRIPTDIR%
rem pause 50
%SAXON8OLD% -o codelisttemp\%FILE%.xml codelist\%FILE%.xml %SCRIPTDIR%\sort-codelist.xsl 
rem pwd="codelist"


