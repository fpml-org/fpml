@echo off

call env

rem copy the errata files
:errata
copy /y %HTMLDIR%\%CONFIRMATION%\%FPML%-%TARGET_VER%-%ERRATAHTMLFILE% %HTMLDIR%\%FPML%-%TARGET_VER%-%ERRATAHTMLFILE%
copy /y %HTMLDIR%\%CONFIRMATION%\%FPML%%CSSEXTENSION% %HTMLDIR%\%FPML%%CSSEXTENSION%

rem generate the master schema and generating files zip in xml folder
:master schema

set MASTERSCHEMADIR=%FPML%-%TARGET_VER%%MASTERSCHEMAANDKEYS%

if not exist "%MASTERSCHEMADIR%" mkdir %MASTERSCHEMADIR%
xcopy /e /s /y "%EXTERN%" "%MASTERSCHEMADIR%\%EXTERN%\"
xcopy /e /s /y "%SCRIPTDIR%" "%MASTERSCHEMADIR%\%SCRIPTDIR%\"
xcopy /e /s /y "%SOURCEDIR%\%SCHEMA%" "%MASTERSCHEMADIR%\%SOURCEDIR%\%SCHEMA%\"

copy /y %ADD-SCHEMA-VERSION%%BATEXTENSION% %MASTERSCHEMADIR%\%ADD-SCHEMA-VERSION%%BATEXTENSION%
copy /y %ADD-SCHEMA-VERSIONS%%BATEXTENSION% %MASTERSCHEMADIR%\%ADD-SCHEMA-VERSIONS%%BATEXTENSION%
copy /y %COPYXML%%BATEXTENSION% %MASTERSCHEMADIR%\%COPYXML%%BATEXTENSION%
copy /y %DELTIDES%%BATEXTENSION% %MASTERSCHEMADIR%\%DELTIDES%%BATEXTENSION%
copy /y %DO-ALL%%BATEXTENSION% %MASTERSCHEMADIR%\%DO-ALL%%BATEXTENSION%
copy /y %ENV%%BATEXTENSION% %MASTERSCHEMADIR%\%ENV%%BATEXTENSION%
copy /y FpML%SPPEXTENSION% %MASTERSCHEMADIR%\FpML%SPPEXTENSION%
copy /y %GEN-EXTENSION-SCHEMA-FOR-VIEW%%BATEXTENSION% %MASTERSCHEMADIR%\%GEN-EXTENSION-SCHEMA-FOR-VIEW%%BATEXTENSION%
copy /y %GEN-HIERARCHY%%BATEXTENSION% %MASTERSCHEMADIR%\%GEN-HIERARCHY%%BATEXTENSION%
copy /y %GEN-TRANS%%BATEXTENSION% %MASTERSCHEMADIR%\%GEN-TRANS%%BATEXTENSION%
copy /y %GEN-TRANS-EXAMPLES%%BATEXTENSION% %MASTERSCHEMADIR%\%GEN-TRANS-EXAMPLES%%BATEXTENSION%
copy /y %TIDY%%EXEEXTENSION% %MASTERSCHEMADIR%\%TIDY%%EXEEXTENSION%
copy /y %TIDY-EXAMPLE%%BATEXTENSION% %MASTERSCHEMADIR%\%TIDY-EXAMPLE%%BATEXTENSION%
copy /y %TIDY-EXAMPLES%%BATEXTENSION% %MASTERSCHEMADIR%\%TIDY-EXAMPLES%%BATEXTENSION%
copy /y %TIDY-SCHEMA%%BATEXTENSION% %MASTERSCHEMADIR%\%TIDY-SCHEMA%%BATEXTENSION%
copy /y %TIDY-SCHEMAS%%BATEXTENSION% %MASTERSCHEMADIR%\%TIDY-SCHEMAS%%BATEXTENSION%

rem create zip
"extern\7-Zip\7z.exe" a -tzip "%MASTERSCHEMADIR%%ZIPEXTENSION%" "%MASTERSCHEMADIR%"

move %MASTERSCHEMADIR%%ZIPEXTENSION% %XMLDIR%\%MASTERSCHEMADIR%%ZIPEXTENSION%

rmdir /s /q %MASTERSCHEMADIR%

:generate xsd changes
rem generate xsd changed.pdf 

"%LIBREOFFICE%" --headless --convert-to pdf %SOURCEDIR%/changes.doc
cd "%XMLDIR%"
for /D %%A in (*) do ( 
	copy /y ..\changes.pdf %%~nxA\changes.pdf
)
cd ..
IF EXIST changes.pdf DEL /F changes.pdf


:generate validation rules changes
rem generate validation-rules/changes.pdf

"%LIBREOFFICE%" --headless --convert-to pdf %SOURCEDIR%/validation/changes.doc
cd "%HTMLDIR%"
for /D %%A in (*) do ( 
	copy /y ..\changes.pdf %%~nxA\validation-rules\changes.pdf
)
cd ..

IF EXIST changes.pdf DEL /F changes.pdf


:copy xml into html

cd "%XMLDIR%"
for /D %%A in (*) do ( 
	xcopy /e /s /y "%%~nxA" "..\%HTMLDIR%\%%~nxA\%XMLDIR%\"
)
cd ..

:create html and xml zip files

rem xml
cd "%XMLDIR%"
for /D %%A in (*) do (
	"..\extern\7-Zip\7z.exe" a -tzip "%%~nxA-%TARGET_VER%_%XMLDIR%%ZIPEXTENSION%" "%%~nxA"
)
cd ..

rem html
cd "%HTMLDIR%"
for /D %%A in (*) do (
	if NOT "%%~nxA"=="%SVG%" (
		if NOT "%%~nxA"=="%DOCUMENTSFOLDER%" (
			"..\extern\7-Zip\7z.exe" a -tzip "%FPML%-%TARGET_VER%-%BUILDNUMBER%-%VERSIONSTATUS%-%STATUSREVISION%-%%~nxA_doc%ZIPEXTENSION%" "%%~nxA"
		)
	)
)
cd ..


:create merged schema

call do-schema-merge-xsd-generate-all-views
cd "%SCHEMAMERGEDDIR%"
	for /D %%A in (*) do (
		"..\extern\7-Zip\7z.exe" a -tzip "%%~nxA-%SCHEMAMERGEDDIR%-%TARGET_VER%%ZIPEXTENSION%" "%%~nxA"
		move %%~nxA-%SCHEMAMERGEDDIR%-%TARGET_VER%%ZIPEXTENSION% ..\%XMLDIR%\%%~nxA-%SCHEMAMERGEDDIR%-%TARGET_VER%%ZIPEXTENSION%
	)
cd ..

cd "%SCHEMAMERGEDDIRANNOTATIONS%"
	for /D %%A in (*) do (
		"..\extern\7-Zip\7z.exe" a -tzip "%%~nxA-%SCHEMAMERGEDDIRANNOTATIONS%-%TARGET_VER%%ZIPEXTENSION%" "%%~nxA"
		move %%~nxA-%SCHEMAMERGEDDIRANNOTATIONS%-%TARGET_VER%%ZIPEXTENSION% ..\%XMLDIR%\%%~nxA-%SCHEMAMERGEDDIRANNOTATIONS%-%TARGET_VER%%ZIPEXTENSION%
	)
cd ..

rmdir /s /q %SCHEMAMERGEDDIR%
rmdir /s /q %SCHEMAMERGEDDIRANNOTATIONS%

:create html documents folder

xcopy /e /s /y "%DOCUMENTSFOLDER%" "%HTMLDIR%\%DOCUMENTSFOLDER%\"


:end
