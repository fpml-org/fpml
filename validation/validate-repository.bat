@echo off
ECHO Deleting previously generated validation reports, if any...
set VALERRORSDIR=validation_errors_repository
set FILESREPOSITORYDIR=files-repository


cd validation
SETLOCAL EnableDelayedExpansion
for /D %%A in (../xml/*) do ( 
	rem view
	if not exist "%VALERRORSDIR%\%%~nxA" mkdir %VALERRORSDIR%\%%~nxA
	for /D %%B in (../xml/%%~nxA/*) do ( 
		rem folder
		set isThird=false
		for /D %%C in (../xml/%%~nxA/%%~nxB/*) do ( 
			if not exist "%VALERRORSDIR%\%%~nxA\%%~nxB" mkdir %VALERRORSDIR%\%%~nxA\%%~nxB
			rem folder
			set isThird=true
			java -jar toolkit.jar -t files-core -p files-fpml -S %FILESREPOSITORYDIR% -c %FILESREPOSITORYDIR%/catalog-fpml-%TARGET_VER%.xml -b 5-11 -w http://www.fpml.org/FpML-5/%%~nxA -r AllRules -i ../xml/%%~nxA/%%~nxB/%%~nxC/ -o %VALERRORSDIR%/%%~nxA/%%~nxB/%%~nxC.xml
		)
		IF NOT "!isThird!"=="true" (
			java -jar toolkit.jar -t files-core -p files-fpml -S %FILESREPOSITORYDIR% -c %FILESREPOSITORYDIR%/catalog-fpml-%TARGET_VER%.xml -b 5-11 -w http://www.fpml.org/FpML-5/%%~nxA -r AllRules -i ../xml/%%~nxA/%%~nxB/ -o %VALERRORSDIR%/%%~nxA/%%~nxB.xml
		)
	)
)
endlocal
