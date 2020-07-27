@echo off

call env.bat

if not exist "check_errors\coding_schemes_errors" mkdir check_errors\coding_schemes_errors

:findSchemeFromSource

del "%SRCSCHEMES%%XMLEXTENSION%" >nul 2>&1

%SAXON8% %SOURCEDIR%/fpml-schemeDefinitions%XMLEXTENSION% %SCRIPTDIR%/%FINDSCHEMEFROMSOURCE%%SCRIPTEXTENSION% >> %SRCSCHEMES%%XMLEXTENSION%

:checkSchemes

del "check_errors/coding_schemes_errors/%MISSINGSCHEMES%%XMLEXTENSION%" >nul 2>&1

%SAXON8% %DUMMY%.xsd %SCRIPTDIR%/%CHECKSCHEMES%%SCRIPTEXTENSION% >> check_errors/coding_schemes_errors/%MISSINGSCHEMES%%XMLEXTENSION%

:lookForErrors

SETLOCAL EnableExtensions EnableDelayedExpansion

set globalError=false

for /f "delims=" %%a in ('Type "check_errors\coding_schemes_errors\%MISSINGSCHEMES%%XMLEXTENSION%"') do (
	rem echo %%a
	set fileLine="%%a"
	echo.!fileLine! | findstr /C:"<uri" 1>nul
	if errorlevel 1 (
		rem echo %%a
	)else (
		set globalError=true
	)
)

del "%SRCSCHEMES%%XMLEXTENSION%" >nul 2>&1

if !globalError!==true (
	endlocal & set globalError=true
)

if %globalError%==true (
	echo [Error] Scheme errors found. Check check_errors/coding_schemes_errors/%MISSINGSCHEMES%%XMLEXTENSION% for more information.
	pause
)

