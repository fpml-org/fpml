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

rem copy examples from source to xml directory

xcopy /i /q /y  src\cd\examples %TARGET%\cd
xcopy /i /q /y  src\ird\examples %TARGET%\ird
xcopy /i /q /y  src\fx\examples %TARGET%\fx
xcopy /i /q /y  src\eqd\examples %TARGET%\eqd
xcopy /i /q /y  src\eqs\examples %TARGET%\eqs
xcopy /i /q /y  src\eqf\examples %TARGET%\eqf
xcopy /i /q /y  src\eqvs\examples %TARGET%\eqvs
xcopy /i /q /y  src\msg\examples %TARGET%\msg
xcopy /i /q /y  src\pr\examples %TARGET%\pr
echo next two sections don't have examples, ignore messages
xcopy /i /q /y  src\main\examples %TARGET%\main
xcopy /i /q /y  src\arch\examples %TARGET%\arch


rem copy schema files from source to xml directory and each example directory
xcopy /i /q /y  src\schema %TARGET%

copy src\Readme %TARGET%

call deltildes.bat
