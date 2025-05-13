REM do-sortcode-xml.bat
rem Copyright (c) 2002-2015
REM Generate the XML files for the schemes
rem file created by Maithili Koli ISDA January 2013
rem SORTS THE CODELIST IN A LEXICAL ODERER IN A FOLDER CALLED CODELISTTEMP
echo ==================================
REM set up environment variables
rem set DIR=%1
rem if "%DIR%" == "" set DIR=codelist
call env master

rem echo %SCRIPTDIR%
rem echo %DIR%
rem echo %XALAN%

set FILE=%1
set DIR=%2

echo %FILE%.xml
rem %SAXON% -o codelisttemp\%FILE%.xml codelist\%FILE%.xml %SCRIPTDIR%\sort-codelist.xsl 
rem %XALAN% -IN codelist\%FILE%.xml -XSL %SCRIPTDIR%\sort-codelist.xsl  -OUT codelisttemp\%FILE%.xml 
rem %SAXON9% -o codelisttemp\%FILE%.xml codelist\%FILE%.xml %SCRIPTDIR%\sort-codelist.xsl 


rem echo %SAXON9he%
rem echo %SCRIPTDIR%
rem
echo running sort

%SAXON8OLD% -o codelisttemp\%FILE%.xml %DIR%\%FILE%.xml %SCRIPTDIR%\sort-codelist.xsl 

rem pwd="codelist"


