REM do-schema-xml.bat
rem Copyright (c) 2002-2012
REM Generate the XML documentation for the schema files (to be converted to PDF)
echo Do XML version of Schema reference
echo ==================================
REM set up environment variables
call env

rem call do-merge.bat
@echo on
rem %SAXON8% -o view-overrides.html %TEMPDIR%\view-overrides.xml scripts\disp-view-overrides.xsl 
%SAXON8% -o view-overrides.html view-overrides.xml scripts\disp-view-overrides.xsl 

