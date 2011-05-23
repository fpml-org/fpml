rem @echo off
rem Author:  Brian Lynn, Gem Soup LLC for ISDA
rem May 2003
rem copyright ISDA, 2011
rem
echo Copy XML files
echo ==============
call env
set TARGET=%XMLDIR%

if exist %TARGET% rd /s /q %TARGET%
md %TARGET%


rem Copy examples from src\*\examples to xml and Change namespace and the xsi:schemaLocation paths of FpML examples
call update-all-example-versions.bat

:schema
rem generate schema files from source to xml directory 
rem xcopy /i /q /y  src\schema %TARGET%
set VERSION=%TARGET_VER%
call add-schema-versions %VERSION%
call tidy-schemas xml

copy src\Readme.txt %TARGET%
copy FpML.spp %TARGET%

call deltildes.bat
