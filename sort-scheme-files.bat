REM sort-scheme-files.bat
rem Copyright (c) 2002-2021
REM Generate the XML files for the schemes
REM Modified by Brian Lynn ISDA January 2013
REM
echo Sor XML files for the Schemes Folder %1
echo ==================================
REM set up environment variables
set VIEW=%1
if "%VIEW%" == "" set VIEW=master
call env %VIEW%


rem CREATE NEW FOLDER
md codelisttemp

rem COPY ALL THE FILES FROM THE CODELIST FOLDER AND SORT THE CODELIST VALUES IN THEM IN A LEXICAL ORDER
FOR %%I IN (%1\*.xml) DO call do-sortcode-xml %%~nI


rem REPLACE ALL THE XML FILES FROM CODELIST WITH THE FILES WITH CORRECT LEXICAL ORDER FOR CODEVALUES FORM COLDELISTTEMP.
copy /Y codelisttemp\*.xml %1\*.xml 

rem DELETE THE TEMP FOLDER CREATED
rmdir /s /q codelisttemp
