REM do-schema-xml.bat
rem Copyright (c) 2002-2015
REM Generate the XML documentation for the schema files (to be converted to PDF)
echo Do XML version of Schema reference
echo ==================================
REM set up environment variables
call env

rem call do-merge.bat
@echo on
%SAXON8% -o %TEMPDIR%\schema-dangling.xml %TEMPDIR%\MASTER.$$$ scripts\check-schema-dangling.xsl 

