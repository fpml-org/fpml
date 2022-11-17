@echo off

rem This script is used to validate the xml examples generated using the currently generated schemas. 
rem the it has two layers of validation: syntax validation and business validation. The syntax validation
rem will check if the xml syntax of the files is or not correct and the business validation will check 
rem if there are business related errors in the xml example.

rem You can use one argument to execute this script to specify the level of detail the error messages will
rem provide. If you execute the script with WARNING as an argument, you will get the business and syntax
rem errors that are generated. If you execute the script with INFO as an argument you will only see
rem the syntax errors. If no arguments are provided, this script will execute as if INFO log level was provided.

rem This script expects the user to be using valid xsd schemas as this script only checks for xml files errors.
rem To check if the xsd schemas are valid you should execute the check script in the root directory and 
rem check if there are any errors in the schema_errors directory.

rem This script is based in the toolkit.jar wich can be used independently. You can find the jar and
rem a readme for its execution in the validation directory.

rem Usage:
rem 	call_do-validation-handCoded-repository [INFO|WARNING]

cd ..
call env.bat
set logLevel=%1
if "%logLevel%" == "" set logLevel=INFO


if not exist %XMLDIR% (
	echo missing %XMLDIR% directory
	goto end
)



ECHO Generating the last version of coding-schemes...
call do-scheme-merge.bat
cd %VALIDATIONDIRECTORY%
move ../%MERGED_SCHEMES_DIRECTORY%/%SCHEMESNAME%%TARGET_VER%_basic%XMLEXTENSION% %FILESREPOSITORYDIRECTORY%/%SCHEMESNAME%%TARGET_VER%%XMLEXTENSION%

call validate-repository

rem collect errors
cd %VALIDATIONERRORSREPOSITORYDIRECTORY%
rem for /r %%i in (*) do call ../collectError %%i
SETLOCAL EnableExtensions EnableDelayedExpansion

set globalSyntax=false
set globalBusiness=false
	
for /r %%i in (*) do (
	

	for /f "delims=" %%a in ('Type "%%i"') do (
		
		set fileLine="%%a"
		
		echo.!fileLine! | findstr /C:"!fileOpenPattern!" 1>nul

			if errorlevel 1 (
				echo.!fileLine! | findstr /C:"!fileClosePattern!" 1>nul

				if errorlevel 1 (
					echo.!fileLine! | findstr /C:"!validationErrorPattern!" 1>nul

					if errorlevel 1 (
					  echo.!fileLine! | findstr /C:"!syntaxErrorPattern!" 1>nul

						if errorlevel 0 (
							set state=syntaxError
						)
					)else (set state=validationError)
				)else (set state=fileClose)

			)else (set state=fileOpen)

		if !state!==fileOpen (
			set validationError=false
			set syntaxError=false
			set localFile=!fileLine:~14,-3!
			
		)
		if !state!==fileClose (
			if !validationError!==true (
				set globalBusiness=true
				if !syntaxError!==true (
					echo !SYNTAXANDBUSINESSERRORMESSAGE! !localFile!
					set globalSyntax=true
				)else if !logLevel!==WARNING echo !BUSINESSERRORMESSAGE! !localFile!
			)else (if !syntaxError!==true (echo !SYNTAXERRORMESSAGE! !localFile!
			set globalSyntax=true))
			set validationError=false
			set syntaxError=false
		)
		if !state!==validationError (
			set validationError=true
		)
		if !state!==syntaxError (
			set syntaxError=true
		)	
	)
)
)

if !globalSyntax!==true (
	if !globalBusiness!==true (
		endlocal & set globalSyntax=true & set globalBusiness=true
	)else endlocal & set globalSyntax=true & set globalBusiness=false)
)

if !globalSyntax!==false (
		if !globalBusiness!==true (
			endlocal & set globalSyntax=false & set globalBusiness=true
		)else endlocal & set globalSyntax=false & set globalBusiness=false)
)


if %globalSyntax%==true (
	echo %SYNTAXERRORFINALMESSAGE%
	echo %SYNTAXERRORFINALMESSAGE% > toolkitValidationSummary.txt
)
if %globalSyntax%==false (
	if %globalBusiness%==true (
		echo %WARNERRORFINALMESSAGE%
		echo %WARNERRORFINALMESSAGE% > toolkitValidationSummary.txt
	)else (
		echo %INFOERRORFINALMESSAGE%
		echo %INFOERRORFINALMESSAGE% > toolkitValidationSummary.txt
	)
)

:end
