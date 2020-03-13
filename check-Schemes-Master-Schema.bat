@echo off

call env.bat

:findSchemeFromSource

del "%SRCSCHEMES%%XMLEXTENSION%" >nul 2>&1

%SAXON8% %SOURCEDIR%/fpml-schemeDefinitions%XMLEXTENSION% %SCRIPTDIR%/%FINDSCHEMEFROMSOURCE%%SCRIPTEXTENSION% >> %SRCSCHEMES%%XMLEXTENSION%

:checkSchemes

del "schema_errors/%MISSINGSCHEMES%%XMLEXTENSION%" >nul 2>&1

%SAXON8% %DUMMY%.xsd %SCRIPTDIR%/%CHECKSCHEMES%%SCRIPTEXTENSION% >> schema_errors/%MISSINGSCHEMES%%XMLEXTENSION%

:lookForErrors

SETLOCAL EnableExtensions EnableDelayedExpansion

set globalError=false

for /f "delims=" %%a in ('Type "schema_errors\%MISSINGSCHEMES%%XMLEXTENSION%"') do (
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
	echo [Error] Scheme errors found. Check schema_errors/%MISSINGSCHEMES%%XMLEXTENSION% for more information.
	pause
)

