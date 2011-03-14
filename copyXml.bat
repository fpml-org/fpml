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

rem uncomment the following 2 lines if you need to migrate the versions when generating the xml directory
rem call update-all-example-versions
rem goto schema

rem copy examples from src\*\examples to xml\*
FOR /d %%I IN (%SOURCEDIR%\*) DO xcopy /S /Y /I %SOURCEDIR%\%%~nI\examples\*.* %XMLDIR%\%%~nI

rem Changes namespace and the xsi:schemaLocation paths of FpML examples, inside xml/* 
call change-examples-namespace.bat

:schema
rem generate schema files from source to xml directory 
rem xcopy /i /q /y  src\schema %TARGET%
set VERSION=%TARGET_VER%
call add-schema-versions %VERSION%
call tidy-schemas xml

copy src\Readme.txt %TARGET%
copy FpML.spp %TARGET%

call deltildes.bat
