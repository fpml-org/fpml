REM Merge subschemas into one master schema
REM This is a test batch file, not part of the overall process, that will generate merged schema for each view
echo This is a test batch file, not part of the overall process, that will generate merged schema for each view

rem call do-schema-merge-xsd pretrade
call do-schema-merge-xsd reporting
call do-schema-merge-xsd confirmation
rem call do-schema-merge-xsd transparency
rem call do-schema-merge-xsd recordkeeping

:end
@echo off
