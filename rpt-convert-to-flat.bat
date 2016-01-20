@echo off
rem Author:  Brian Lynn, GEM, for ISDA
rem Oct 2015
rem Copyright (c) 2002-2015
rem
rem Convert products to a flat regulatory reporting representation
rem
rem Usage:
rem 	rpt-convert-to-flat
rem
rem E.g.:
rem


echo ***** convert to generic reporting product


call env.bat
:generate

set SRC=intermediate\generic-reporting-product
echo SRC1 is %SRC%

del /q %SRC%\*.*~

if NOT EXIST %SRC% goto notfound
rem set DEST=intermediate\flattened-reg-view
set DEST=xml\recordkeeping\flattened-reg-view

if EXIST %DEST% goto conv
MD %DEST%

:conv
echo Converting to flat reporting representation [%SRC%] 

FOR %%I IN (%SRC%\*.xml) DO call rpt-conv-flat %SRC% %DEST% %%~nI 



goto end

:skip
echo Skipping %SRC% in %SRCVIEW%
goto end

:notfound
echo Input %SRC% not found

:end
