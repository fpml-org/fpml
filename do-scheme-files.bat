REM do-scheme-xml.bat
rem Copyright (c) 2002-2015
REM Generate the XML files for the schemes
REM Modified by Maithili Koli ISDA January 2013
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

rem CREATE NEW FOLDER
md codelisttemp

rem COPY ALL THE FILES FROM THE CODELIST FOLDER AND SORT THE CODELIST VALUES IN THEM IN A LEXICAL ORDER
FOR %%I IN (codelist\*.xml) DO call do-sortcode-xml %%~nI


rem REPLACE ALL THE XML FILES FROM CODELIST WITH THE FILES WITH CORRECT LEXICAL ORDER FOR CODEVALUES FORM COLDELISTTEMP.
copy /Y codelisttemp\*.xml codelist\*.xml 

rem DELETE THE TEMP FOLDER CREATED
rmdir /s /q codelisttemp
