REM do-schema-xml.bat
REM Generate the XML documentation for the schema files (to be converted to PDF)
echo Do XML version of Schema reference
echo ==================================
REM set up environment variables
call env

REM Merge all the schemas into one big file

rem call copyxml [assumes copyxml was done prior to this]
cd xml
java -cp ..\ibmext.jar com.ibm.fpml.Merge fpml*.xsd > ..\%TEMPDIR%\MERGED.$$$
cd ..

rem goto eqd
@echo on
%SAXON% -o %TEMPDIR%\xref.xml %TEMPDIR%\MERGED.$$$ scripts\gen-xref.xsl 

