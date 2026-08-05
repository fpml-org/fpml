@echo off
rem Author:  Brian Lynn, GEM, for ISDA
rem Oct 2015
rem Copyright (c) 2002-2015
rem
rem Convert products to a generic regulatory reporting product
rem
rem Usage:
rem 	rpt-convert-to-reg-disclosure [targdir]
rem
rem E.g.:
rem


echo ***** convert to generic reporting product

if not "%1" == "" set TARGET= %1

call env.bat recordkeeping
:generate

set SRC=%SCRIPTTMPDIR%
rem echo SRC1 is %SRC%

del /q %SRC%\*.*~

if NOT EXIST %SRC% goto notfound
rem set DEST=intermediate\reg-report-full-product
set DEST=%TARGET%\full-product
set "DEPRECATEDDEST=%TARGET%\%DEPRECATEDFOLDERNAME%\full-product"

if NOT EXIST "%DEST%" MD "%DEST%"
if NOT EXIST "%DEPRECATEDDEST%" MD "%DEPRECATEDDEST%"

:conv
echo Converting to generic reporting product [%SRC%]

setlocal EnableDelayedExpansion
FOR %%I IN ("%SRC%\*%XMLEXTENSION%") DO (
	
	set "FN=%%~nI"
	
rem Forcing deprecation since the source does not contain deprecated in its filename.

rem	if "!FN:%DEPRECATEDFILENAMESTRING%=!" NEQ "!FN!" (
rem		call rpt-conv-reg-disclosure %SRC% %DEPRECATEDDEST% %%~nI 
rem	) else (
rem		call rpt-conv-reg-disclosure %SRC% %DEST% %%~nI 
rem	)
	call rpt-conv-reg-disclosure %SRC% %DEPRECATEDDEST% %%~nI 
)
endlocal

goto end

:skip
echo Skipping %SRC% in %SRCVIEW%
goto end

:notfound
echo Input %SRC% not found

:end
