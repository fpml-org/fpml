@echo off
call env

REM --------------------------------------------------------------------
REM 1) Create an output directory for reference checks if needed:
REM --------------------------------------------------------------------
set "LOG_FOLDER=%CHECKERERRORSDIR%\%SCHEMAERRORS%\%SCHEMAUNUSEDFILES%"
if not exist "%LOG_FOLDER%" (
    mkdir "%LOG_FOLDER%"
)

REM --------------------------------------------------------------------
REM 2) Prepare a summary file (overwrite if it already exists).
REM --------------------------------------------------------------------
set "SUMMARY_FILE=%LOG_FOLDER%\unused_schema_files_summary.txt"
echo Unreferenced XSD Summary - %date% %time% > "%SUMMARY_FILE%"
echo. >> "%SUMMARY_FILE%"

REM --------------------------------------------------------------------
REM 3) Confirm the Java class is available in %SCHEMAVALIDATIONDIR%.
REM --------------------------------------------------------------------
if not exist "%SCHEMAVALIDATIONDIR%\%XSDDEPENDENCYCHECKER%.class" (
    echo "ERROR: Java class (%XSDDEPENDENCYCHECKER%.class) not found in %SCHEMAVALIDATIONDIR%."
    exit /b 1
)

REM --------------------------------------------------------------------
REM 4) Process each schema view, pointing to the main schema that
REM    should reference them.
REM --------------------------------------------------------------------
call :CHECK_UNUSED "%XMLDIR%\%CONFIRMATION%"   "%XMLDIR%\%CONFIRMATION%\fpml-main-%TARGET_VER%.xsd"
call :CHECK_UNUSED "%XMLDIR%\%LEGAL%"          "%XMLDIR%\%LEGAL%\fpml-main-%TARGET_VER%.xsd"
call :CHECK_UNUSED "%XMLDIR%\%PRETRADE%"       "%XMLDIR%\%PRETRADE%\fpml-main-%TARGET_VER%.xsd"
call :CHECK_UNUSED "%XMLDIR%\%RECORDKEEPING%"  "%XMLDIR%\%RECORDKEEPING%\fpml-main-%TARGET_VER%.xsd"
call :CHECK_UNUSED "%XMLDIR%\%REPORTING%"      "%XMLDIR%\%REPORTING%\fpml-main-%TARGET_VER%.xsd"
call :CHECK_UNUSED "%XMLDIR%\%TRANSPARENCY%"   "%XMLDIR%\%TRANSPARENCY%\fpml-main-%TARGET_VER%.xsd"
call :CHECK_UNUSED "%SOURCE_SCHEMA_DIR%"     "%SOURCE_SCHEMA_DIR%\fpml-main.xsd"

goto :EOF


:CHECK_UNUSED
REM --------------------------------------------------------------------
REM Receives 2 parameters:
REM   1) Subfolder name
REM   2) Full path to the main schema (including .xsd)
REM --------------------------------------------------------------------
set "XSD_DIR=%~1"
set "MAIN_XSD=%~2"

REM Make a short name for the log file by using the folder name (with 
REM some quick substitution in case the path has backslashes).
set "FOLDER_SLASHED=%~1"
set "FOLDER_UNDERSCORE=%FOLDER_SLASHED:\=_%"
set "LOG_FILE=%LOG_FOLDER%\%FOLDER_UNDERSCORE%_unused.txt"

echo Checking unreferenced XSDs in "%XSD_DIR%" using main schema "%MAIN_XSD%" ...
echo. 

REM Overwrite the log file each time:
echo Unreferenced XSD Check - %date% %time% > "%LOG_FILE%"
echo Main Schema: %MAIN_XSD% >> "%LOG_FILE%"
echo Checking Folder: %XSD_DIR% >> "%LOG_FILE%"
echo. >> "%LOG_FILE%"

REM --------------------------------------------------------------------
REM Run the Java checker.  It prints which .xsd files (if any)
REM    are not referenced by MAIN_XSD.
REM --------------------------------------------------------------------
java -cp "%SCHEMAVALIDATIONDIR%" %XSDDEPENDENCYCHECKER% "%MAIN_XSD%" "%XSD_DIR%" >> "%LOG_FILE%" 2>&1

REM --------------------------------------------------------------------
REM Append lines containing "NOT referenced" to the summary file.
REM --------------------------------------------------------------------
echo. >> "%SUMMARY_FILE%"
find /i "ERROR: " "%LOG_FILE%" >> "%SUMMARY_FILE%"
echo. >> "%SUMMARY_FILE%"

exit /b
