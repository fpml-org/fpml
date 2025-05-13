@echo off

rem Usage:
rem 	do-publication [remote]
rem

set arg1=%1

if "%arg1%" == "remote" (
	call do-all remote
	call moveFiles
) else (
	call do-all
	call moveFiles
)


