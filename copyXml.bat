rem @echo off
rem Author:  Brian Lynn, Gem Soup LLC for ISDA
rem May 2003
rem copyright ISDA, 2003
rem
echo Copy XML files
echo ==============
call env
set TARGET=%XMLDIR%

if exist %TARGET% rd /s /q %TARGET%
md %TARGET%


rem generate schema files from source to xml directory 
set VERSION=%TARGET_VER%
call add-schema-versions %VERSION% pretrade
call add-schema-versions %VERSION% confirmation
call add-schema-versions %VERSION% reporting
call tidy-schemas xml

call generate-view-examples %VERSION% pretrade
call generate-view-examples %VERSION% confirmation
call generate-view-examples %VERSION% reporting

call tidy-examples xml

rem call update-all-example-versions

copy src\Readme.txt %TARGET%
copy FpML.spp %TARGET%

call deltildes.bat
