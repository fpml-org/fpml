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

xcopy /i /q /y  src\credit-derivatives\examples %TARGET%\credit-derivatives
xcopy /i /q /y  src\interest-rate-derivatives\examples %TARGET%\interest-rate-derivatives
xcopy /i /q /y  src\inflation-swaps\examples %TARGET%\inflation-swaps
xcopy /i /q /y  src\fx-derivatives\examples %TARGET%\fx-derivatives
xcopy /i /q /y  src\equity-options\examples %TARGET%\equity-options
xcopy /i /q /y  src\equity-swaps\examples %TARGET%\equity-swaps
xcopy /i /q /y  src\total-return-swaps\examples %TARGET%\total-return-swaps
xcopy /i /q /y  src\equity-forwards\examples %TARGET%\equity-forwards
xcopy /i /q /y  src\variance-swaps\examples %TARGET%\variance-swaps
xcopy /i /q /y  src\messaging\examples %TARGET%\messaging\
xcopy /i /q /y  src\messaging\examples\allocations %TARGET%\messaging\allocations
xcopy /i /q /y  src\messaging\examples\amendments %TARGET%\messaging\amendments
xcopy /i /q /y  src\messaging\examples\confirmations %TARGET%\messaging\confirmations
xcopy /i /q /y  src\messaging\examples\increases %TARGET%\messaging\increases
xcopy /i /q /y  src\messaging\examples\terminations %TARGET%\messaging\terminations
xcopy /i /q /y  src\messaging\examples\party-roles %TARGET%\messaging\party-roles
xcopy /i /q /y  src\messaging\examples\novations %TARGET%\messaging\novations
xcopy /i /q /y  src\messaging\examples\cash-flow-matching %TARGET%\messaging\cash-flow-matching
xcopy /i /q /y  src\messaging\examples\contract-notifications %TARGET%\messaging\contract-notifications
xcopy /i /q /y  src\valuation\examples %TARGET%\valuation
echo next two sections don't have examples, ignore messages
xcopy /i /q /y  src\main\examples %TARGET%\main
xcopy /i /q /y  src\arch\examples %TARGET%\arch


rem copy schema files from source to xml directory and each example directory
xcopy /i /q /y  src\schema %TARGET%

copy src\Readme.txt %TARGET%

call deltildes.bat
