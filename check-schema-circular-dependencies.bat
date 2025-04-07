@echo off
call env

REM --------------------------------------------------------------------
REM 1) Create an output directory for reference checks if needed:
REM --------------------------------------------------------------------
set "LOG_FOLDER=%CHECKERERRORSDIR%\%SCHEMAERRORS%\%SCHEMACIRCULARDEPENDENCIES%"
if not exist "%LOG_FOLDER%" (
    mkdir "%LOG_FOLDER%"
)

REM --------------------------------------------------------------------
REM 2) Prepare a summary file (overwrite if it already exists).
REM --------------------------------------------------------------------
set "SUMMARY_FILE=%LOG_FOLDER%\schema_circular_dependencies_summary.txt"
echo Unreferenced XSD Summary - %date% %time% > "%SUMMARY_FILE%"
echo. >> "%SUMMARY_FILE%"

REM --------------------------------------------------------------------
REM 3) Confirm the Java class is available in %SCHEMAVALIDATIONDIR%.
REM --------------------------------------------------------------------
if not exist "%SCHEMAVALIDATIONDIR%\%XSDCIRCULARDEPENDENCIESCHECKER%.class" (
    echo "ERROR: Java class (%XSDCIRCULARDEPENDENCIESCHECKER%.class) not found in %SCHEMAVALIDATIONDIR%."
    exit /b 1
)

REM --------------------------------------------------------------------
REM 4) Process each schema view, pointing to the main schema that
REM    should reference them.
REM --------------------------------------------------------------------
call :CHECK_CIRCULAR_DEPENDENCIES "%XMLDIR%\%CONFIRMATION%\fpml-main-%TARGET_VER%.xsd"
call :CHECK_CIRCULAR_DEPENDENCIES "%XMLDIR%\%LEGAL%\fpml-main-%TARGET_VER%.xsd"
call :CHECK_CIRCULAR_DEPENDENCIES "%XMLDIR%\%PRETRADE%\fpml-main-%TARGET_VER%.xsd"
call :CHECK_CIRCULAR_DEPENDENCIES "%XMLDIR%\%RECORDKEEPING%\fpml-main-%TARGET_VER%.xsd"
call :CHECK_CIRCULAR_DEPENDENCIES "%XMLDIR%\%REPORTING%\fpml-main-%TARGET_VER%.xsd"
call :CHECK_CIRCULAR_DEPENDENCIES "%XMLDIR%\%TRANSPARENCY%\fpml-main-%TARGET_VER%.xsd"
call :CHECK_CIRCULAR_DEPENDENCIES "%SOURCE_SCHEMA_DIR%\fpml-main.xsd"

goto :EOF

:CHECK_CIRCULAR_DEPENDENCIES
REM --------------------------------------------------------------------
REM Receives 1 parameter:
REM  	Path to the main schema (including .xsd)
REM --------------------------------------------------------------------
set "MAIN_XSD=%~1"

REM Make a short name for the log file by using the folder name (with 
REM some quick substitution in case the path has backslashes).
set "FOLDER_SLASHED=%~1"
set "FOLDER_UNDERSCORE=%FOLDER_SLASHED:\=_%"
set "LOG_FILE=%LOG_FOLDER%\%FOLDER_UNDERSCORE%_circular_dependencies.txt"

echo Circular dependencies XSD Check - %date% %time% > "%LOG_FILE%"
echo Main Schema: %MAIN_XSD% >> "%LOG_FILE%"
echo. >> "%LOG_FILE%"

REM --------------------------------------------------------------------
REM Run the Java checker.
REM --------------------------------------------------------------------
echo Checking circular dependencies in schema "%MAIN_XSD%" ...
java -cp "%SCHEMAVALIDATIONDIR%" %XSDCIRCULARDEPENDENCIESCHECKER% "%MAIN_XSD%" >> "%LOG_FILE%" 2>&1

REM --------------------------------------------------------------------
REM Append lines containing to the summary file.
REM --------------------------------------------------------------------
echo. >> "%SUMMARY_FILE%"
find /i "ERROR: " "%LOG_FILE%" >> "%SUMMARY_FILE%"
echo. >> "%SUMMARY_FILE%"

exit /b



