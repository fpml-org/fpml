@echo off
call env

REM --------------------------------------------------------------------
REM 1) Create the output directories if they do not exist:
REM --------------------------------------------------------------------
set "LOG_FOLDER=%CHECKERERRORSDIR%\%SCHEMAERRORS%\%SCHEMAINDIVIDUALVALIDATION%"
if not exist "%LOG_FOLDER%" (
    mkdir "%LOG_FOLDER%"
)

REM --------------------------------------------------------------------
REM 2) Prepare a summary file to hold all errors.
REM    (Overwrite if it already exists.)
REM --------------------------------------------------------------------
set "SUMMARY_FILE=%LOG_FOLDER%\schema_errors_summary.txt"
echo Schema Validation Summary - %date% %time% > "%SUMMARY_FILE%"
echo. >> "%SUMMARY_FILE%"

REM Confirm the Java class is actually available:
if not exist %SCHEMAVALIDATIONDIR%\%INDIVIDUALXSDVALIDATOR%.class (
    echo ERROR: Java class not found in %SCHEMAVALIDATIONDIR%
    exit /b 1
)

REM --------------------------------------------------------------------
REM 3) Process each schema subfolder by calling a label.
REM --------------------------------------------------------------------
call :PROCESS_SCHEMAS "confirmation"
call :PROCESS_SCHEMAS "legal"
call :PROCESS_SCHEMAS "pretrade"
call :PROCESS_SCHEMAS "recordkeeping"
call :PROCESS_SCHEMAS "reporting"
call :PROCESS_SCHEMAS "transparency"

REM --------------------------------------------------------------------
REM 3b) Now also process the master view located at src\schema
REM --------------------------------------------------------------------
call :PROCESS_MASTER_VIEW

REM --------------------------------------------------------------------
REM 4) Done—exit the script.
REM --------------------------------------------------------------------
goto :EOF

:PROCESS_SCHEMAS
REM --------------------------------------------------------------------
REM Receive subfolder name as parameter, build paths, then validate.
REM --------------------------------------------------------------------
set "XSD_DIR=%XMLDIR%\%~1"
set "LOG_FILE=%LOG_FOLDER%\%~1_schema_errors.txt"

echo Validating schemas in %XSD_DIR%...
REM Overwrite the log file each time:
echo Validation Log - %date% %time% > "%LOG_FILE%"
echo. >> "%LOG_FILE%"

for %%F in ("%XSD_DIR%\*.xsd") do (
    java -cp %SCHEMAVALIDATIONDIR% %INDIVIDUALXSDVALIDATOR% "%%F" >> "%LOG_FILE%" 2>&1
    echo ----------------------------------- >> "%LOG_FILE%"
    echo. >> "%LOG_FILE%"
)

REM Append only lines containing "ERROR" to the summary file
echo. >> "%SUMMARY_FILE%"
find /i "ERROR" "%LOG_FILE%" >> "%SUMMARY_FILE%"
echo. >> "%SUMMARY_FILE%"
echo. >> "%SUMMARY_FILE%"

exit /b

:PROCESS_MASTER_VIEW
REM --------------------------------------------------------------------
REM This new label is specifically for validating the master view at
REM src\schema. We keep the same validation logic but point to a
REM different location and a different log file name.
REM --------------------------------------------------------------------
set "XSD_DIR=%SRC%\%SCHEMA%"
set "LOG_FILE=%LOG_FOLDER%\master_view_schema_errors.txt"

echo Validating master view schemas in %XSD_DIR%...
echo Validation Log - %date% %time% > "%LOG_FILE%"
echo. >> "%LOG_FILE%"

for %%F in ("%XSD_DIR%\*.xsd") do (
    java -cp %SCHEMAVALIDATIONDIR% %INDIVIDUALXSDVALIDATOR% "%%F" >> "%LOG_FILE%" 2>&1
    echo ----------------------------------- >> "%LOG_FILE%"
    echo. >> "%LOG_FILE%"
)

REM Append only lines containing "ERROR" to the summary file
echo. >> "%SUMMARY_FILE%"
find /i "ERROR" "%LOG_FILE%" >> "%SUMMARY_FILE%"
echo. >> "%SUMMARY_FILE%"
echo. >> "%SUMMARY_FILE%"

exit /b
