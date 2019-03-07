@echo off
setlocal EnableExtensions EnableDelayedExpansion
for /f "delims=" %%a in ('Type "%copyrightVersionsYearsTextFile%"') do (
    set /a count+=1
    set "Line[!count!]=%%a"
)

set YEARTEMP=""
set found="no"
For /L %%i in (1,1,%Count%) do (

	for %%a in (!Line[%%i]!) do (
		set b=%%a
		IF !found!=="yes" set YEARTEMP=!b!
		if !b!==%TARGET_VER% set found="yes"
	)
	set found="no"
)
set YEAR2=!YEARTEMP!
endlocal & set ORIGINALYEAR=%YEAR2%