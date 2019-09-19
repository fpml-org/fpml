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
	echo %%~nxA
	if not exist "validation_errors\%%~nxA" mkdir validation_errors\%%~nxA
	for /D %%B in (../xml/%%~nxA/*) do ( 
		rem folder
		echo SECOND FOR %%~nxB
		set isThird=false
		for /D %%C in (../xml/%%~nxA/%%~nxB/*) do ( 
			if not exist "validation_errors\%%~nxA\%%~nxB" mkdir validation_errors\%%~nxA\%%~nxB
			rem folder
			set isThird=true
			echo THIRD FOR %%~nxC isThird !isThird!
			java -jar toolkit.jar -t files-core -p files-fpml -S files-fpml/data -c files-fpml/catalog-fpml-5-11.xml -b 5-11 -w http://www.fpml.org/FpML-5/%%~nxA -r AllRules -i ../xml/%%~nxA/%%~nxB/%%~nxC/ -o validation_errors/%%~nxA/%%~nxB/%%~nxC.xml
		)
		echo SECOND FOR BEFORE IF %%~nxB !isThird!
		IF NOT "!isThird!"=="true" (
			echo SECOND FOR IN IF %%~nxB
			java -jar toolkit.jar -t files-core -p files-fpml -S files-fpml/data -c files-fpml/catalog-fpml-5-11.xml -b 5-11 -w http://www.fpml.org/FpML-5/%%~nxA -r AllRules -i ../xml/%%~nxA/%%~nxB/ -o validation_errors/%%~nxA/%%~nxB.xml
		)
	)
)
endlocal
pause

