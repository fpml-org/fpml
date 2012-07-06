REM do-scheme-xml.bat
rem Copyright (c) 2002-2012
REM Generate the XML files for the schemes
echo Do XML files for the FpML Schemes
echo ==================================
REM set up environment variables
set VIEW=%1
if "%VIEW%" == "" set VIEW=master
call env

%SAXON% -o NUL %SOURCEDIR%\fpml-schemeDefinitions.xml %SCRIPTDIR%\doc2scheme.xsl pwd="codelist"

rem copy files (readme and schema) from codelist source to generated codelist directory

copy src\codelist\*.xsd codelist\
copy src\codelist\*.txt codelist\
