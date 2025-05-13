@echo off
ECHO Deleting previously generated validation reports, if any...
del validation_errors
if not exist "validation_errors" mkdir validation_errors
ECHO Generating the last version of coding-schemes...
call do-scheme-merge.bat
cd validation

set FILESREPOSITORYDIR=files-repository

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
			java -jar toolkit.jar -t files-core -p files-fpml -S %FILESREPOSITORYDIR% -c %FILESREPOSITORYDIR%/catalog-fpml-%TARGET_VER%-rec-1.xml -b 5-12 -w http://www.fpml.org/FpML-5/%%~nxA -r AllRules -i ../xml/%%~nxA/%%~nxB/%%~nxC/ -o %VALERRORSDIR%/%%~nxA/%%~nxB/%%~nxC.xml
		)
		IF NOT "!isThird!"=="true" (
			rem java -jar toolkit.jar -t files-core -p files-fpml -S %FILESREPOSITORYDIR% -c %FILESREPOSITORYDIR%/catalog-fpml-%TARGET_VER%.xml -b 5-11 -w http://www.fpml.org/FpML-5/%%~nxA -r AllRules -i ../xml/%%~nxA/%%~nxB/ -o %VALERRORSDIR%/%%~nxA/%%~nxB.xml
			
			if %%~nxB==new-events (
				rem java -jar toolkit.jar -t files-core -p files-fpml -S files-fpml/data -c files-fpml/catalog-fpml-%TARGET_VER%-tr-1.xml -b 5-11 -w http://www.fpml.org/FpML-5/recordkeeping -s Ext -v 5-11 -n http://www.sdr.com/regreporting -r AllRules -i ../xml/recordkeeping/new-events -o validation_errors/%%~nxA/%%~nxB.xml
				java -jar toolkit.jar -t files-core -p files-fpml -S %FILESREPOSITORYDIR% -c %FILESREPOSITORYDIR%/catalog-fpml-%TARGET_VER%-rec-1.xml -b 5-12 -w http://www.fpml.org/FpML-5/%%~nxA -s Ext -v 5-12 -n http://www.sdr.com/regreporting -r AllRules -i ../xml/%%~nxA/%%~nxB/ -o %VALERRORSDIR%/%%~nxA/%%~nxB.xml
			)else (
				java -jar toolkit.jar -t files-core -p files-fpml -S %FILESREPOSITORYDIR% -c %FILESREPOSITORYDIR%/catalog-fpml-%TARGET_VER%-rec-1.xml -b 5-12 -w http://www.fpml.org/FpML-5/%%~nxA -r AllRules -i ../xml/%%~nxA/%%~nxB/ -o %VALERRORSDIR%/%%~nxA/%%~nxB.xml
			)
		)
	)
)
endlocal

pause

