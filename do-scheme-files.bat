REM do-scheme-xml.bat
rem Copyright (c) 2002-2015
REM Generate the XML files for the schemes
REM Modified by Maithili Koli ISDA January 2013
echo Do XML files for the FpML Schemes
echo ==================================
REM set up environment variables
set VIEW=%1
if "%VIEW%" == "" set VIEW=master
call env %VIEW%

%SAXON% -o NUL %SOURCEDIR%\fpml-schemeDefinitions.xml %SCRIPTDIR%\doc2scheme.xsl pwd="codelist"


