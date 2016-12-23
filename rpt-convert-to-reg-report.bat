@echo off
rem Author:  Brian Lynn, GEM, for ISDA
rem Oct 2015
rem Copyright (c) 2002-2015
rem
rem Convert products to a generic regulatory reporting product
rem
rem Usage:
rem 	rpt-convert-to-reg-report
rem
rem E.g.:
rem


echo ***** convert to generic reporting product


call env.bat
:generate

set SRC=intermediate\with-references
echo SRC1 is %SRC%

del /q %SRC%\*.*~

if NOT EXIST %SRC% goto notfound
rem set DEST=intermediate\reg-report-full-product
rem set DEST=xml\reg-reporting\reg-report-full-product

if EXIST %DEST% goto conv
MD %DEST%

:conv
echo Converting to generic reporting product [%SRC%] 

FOR %%I IN (%SRC%\*.xml) DO call rpt-conv-reg-report %SRC% %DEST% %%~nI 



goto end

:skip
echo Skipping %SRC% in %SRCVIEW%
goto end

:notfound
echo Input %SRC% not found

:end
