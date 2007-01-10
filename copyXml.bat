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

rem copy examples from source to xml directory, updating version numbers/namespaces

rem xcopy /i /q /y  src\credit-derivatives\examples %TARGET%\credit-derivatives
rem xcopy /i /q /y  src\interest-rate-derivatives\examples %TARGET%\interest-rate-derivatives
rem xcopy /i /q /y  src\inflation-swaps\examples %TARGET%\inflation-swaps
rem xcopy /i /q /y  src\fx-derivatives\examples %TARGET%\fx-derivatives
rem xcopy /i /q /y  src\equity-options\examples %TARGET%\equity-options
rem xcopy /i /q /y  src\equity-swaps\examples %TARGET%\equity-swaps
rem xcopy /i /q /y  src\total-return-swaps\examples %TARGET%\total-return-swaps
rem xcopy /i /q /y  src\equity-forwards\examples %TARGET%\equity-forwards
rem xcopy /i /q /y  src\variance-swaps\examples %TARGET%\variance-swaps
rem xcopy /i /q /y  src\messaging\examples %TARGET%\messaging\
rem xcopy /i /q /y  src\messaging\examples\allocations %TARGET%\messaging\allocations
rem xcopy /i /q /y  src\messaging\examples\amendments %TARGET%\messaging\amendments
rem xcopy /i /q /y  src\messaging\examples\party-roles %TARGET%\messaging\confirmations
rem xcopy /i /q /y  src\messaging\examples\increases %TARGET%\messaging\increases
rem xcopy /i /q /y  src\messaging\examples\terminations %TARGET%\messaging\terminations
rem xcopy /i /q /y  src\messaging\examples\party-roles %TARGET%\messaging\party-roles
rem xcopy /i /q /y  src\messaging\examples\novations %TARGET%\messaging\novations
rem xcopy /i /q /y  src\messaging\examples\cash-flow-matching %TARGET%\messaging\cash-flow-matching
rem xcopy /i /q /y  src\valuation\examples %TARGET%\valuation
rem echo next two sections don't have examples, ignore messages
rem xcopy /i /q /y  src\main\examples %TARGET%\main
rem xcopy /i /q /y  src\arch\examples %TARGET%\arch

call update-all-example-versions

rem generate schema files from source to xml directory 
rem xcopy /i /q /y  src\schema %TARGET%
set VERSION=%TARGET_VER%
call add-schema-versions %VERSION%

copy src\Readme.txt %TARGET%

call deltildes.bat
