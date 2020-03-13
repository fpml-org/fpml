@echo off
ECHO Deleting previously generated validation reports, if any...
del validation_errors
if not exist "validation_errors" mkdir validation_errors
ECHO Generating the last version of coding-schemes...
call do-scheme-merge.bat
cd validation

SETLOCAL EnableDelayedExpansion
for /D %%A in (../xml/*) do ( 
	rem view
	if not exist "validation_errors\%%~nxA" mkdir validation_errors\%%~nxA
	for /D %%B in (../xml/%%~nxA/*) do ( 
		rem folder
		set isThird=false
		for /D %%C in (../xml/%%~nxA/%%~nxB/*) do ( 
			if not exist "validation_errors\%%~nxA\%%~nxB" mkdir validation_errors\%%~nxA\%%~nxB
			rem folder
			set isThird=true
			
			java -jar toolkit.jar -t files-core -p files-fpml -S files-fpml/data -c files-fpml/catalog-fpml-%TARGET_VER%-tr-1.xml -b 5-11 -w http://www.fpml.org/FpML-5/%%~nxA -r AllRules -i ../xml/%%~nxA/%%~nxB/%%~nxC/ -o validation_errors/%%~nxA/%%~nxB/%%~nxC.xml
		)
		IF NOT "!isThird!"=="true" (
			if %%~nxB==new-events (
				java -jar toolkit.jar -t files-core -p files-fpml -S files-fpml/data -c files-fpml/catalog-fpml-%TARGET_VER%-tr-1.xml -b 5-11 -w http://www.fpml.org/FpML-5/recordkeeping -s Ext -v 5-11 -n http://www.sdr.com/regreporting -r AllRules -i ../xml/%%~nxA/%%~nxB -o validation_errors/%%~nxA/%%~nxB.xml
			)else (
				java -jar toolkit.jar -t files-core -p files-fpml -S files-fpml/data -c files-fpml/catalog-fpml-%TARGET_VER%-tr-1.xml -b 5-11 -w http://www.fpml.org/FpML-5/%%~nxA -r AllRules -i ../xml/%%~nxA/%%~nxB/ -o validation_errors/%%~nxA/%%~nxB.xml
			)
		)
	)
)
endlocal

pause

