REM do-example
REM Generate the XML documentation for the schema files (to be converted to PDF)
echo Do XML version of Schema reference
echo ==================================
REM set up environment variables

rem assumes we are in an examples directory
echo Tidying %1
..\..\..\tidy -wrap 4096  -xml -utf8 < %1 > _%1
ren %1 $%1
ren _%1 %1
