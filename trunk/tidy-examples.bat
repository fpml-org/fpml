REM do-schema-xml
REM Generate the XML documentation for the schema files (to be converted to PDF)
echo Do XML version of Schema reference
echo ==================================
REM set up environment variables
call env

cd src\%1\examples

del *.*~
FOR %%I IN (*.xml) DO call ..\..\..\tidy-example.bat %%~nI.xml 

cd ..\..\..
