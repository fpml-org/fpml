@echo off
rem Author:  Steven Lord?
rem Modified by:  Brian Lynn, Gem Soup LLC for ISDA
rem Jan.-March 2003
rem copyright ISDA, 2007
rem
rem Run FOP
echo Running Fop 
echo ----------------

rem set environment variables
call env

echo Starting pdf creation ...

@echo on
%FOP% %1 %2 %3 %4 %5 %6 %7 %8
goto end


:end


