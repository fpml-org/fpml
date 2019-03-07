@echo off
setlocal EnableExtensions EnableDelayedExpansion
for /f "delims=" %%a in ('Type "%originalPublicationDateDayTextFile%"') do (
    set /a count+=1
    set "Line[!count!]=%%a"
)

set DATETEMP=""
set found="no"
For /L %%i in (1,1,%Count%) do (

	for %%a in (!Line[%%i]!) do (
		set b=%%a
		IF !found!=="yes" set DATETEMP=!b!
		if !b!==%TARGET_VER%-%BUILDNUMBER% set found="yes"
	)
	set found="no"
)
set DATE2=!DATETEMP!
endlocal & set ORIGINALDATEDAY=%DATE2%

setlocal EnableExtensions EnableDelayedExpansion
for /f "delims=" %%a in ('Type "%originalPublicationDateMonthTextFile%"') do (
    set /a count+=1
    set "Line[!count!]=%%a"
)

set DATETEMP=""
set found="no"
For /L %%i in (1,1,%Count%) do (

	for %%a in (!Line[%%i]!) do (
		set b=%%a
		IF !found!=="yes" set DATETEMP=!b!
		if !b!==%TARGET_VER%-%BUILDNUMBER% set found="yes"
	)
	set found="no"
)
set DATE2=!DATETEMP!

endlocal & set ORIGINALDATEMONTH=%DATE2%

setlocal EnableExtensions EnableDelayedExpansion
for /f "delims=" %%a in ('Type "%originalPublicationDateMonthNumberTextFile%"') do (
    set /a count+=1
    set "Line[!count!]=%%a"
)

set DATETEMP=""
set found="no"
For /L %%i in (1,1,%Count%) do (

	for %%a in (!Line[%%i]!) do (
		set b=%%a
		IF !found!=="yes" set DATETEMP=!b!
		if !b!==%TARGET_VER%-%BUILDNUMBER% set found="yes"
	)
	set found="no"
)
set DATE2=!DATETEMP!

endlocal & set ORIGINALDATEMONTHNUMBER=%DATE2%

setlocal EnableExtensions EnableDelayedExpansion
for /f "delims=" %%a in ('Type "%originalPublicationDateYearTextFile%"') do (
    set /a count+=1
    set "Line[!count!]=%%a"
)

set DATETEMP=""
set found="no"
For /L %%i in (1,1,%Count%) do (

	for %%a in (!Line[%%i]!) do (
		set b=%%a
		IF !found!=="yes" set DATETEMP=!b!
		if !b!==%TARGET_VER%-%BUILDNUMBER% set found="yes"
	)
	set found="no"
)
set DATE2=!DATETEMP!
endlocal & set ORIGINALDATEYEAR=%DATE2%