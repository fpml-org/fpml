REM Merge subschemas into one master schema
rem Copyright (c) 2002-2013
REM This is a test batch file, not part of the overall process, that will generate merged schema for each view
echo This is a test batch file, not part of the overall process, that will generate merged schema for each view

rem call do-schema-merge-xsd pretrade
call do-schema-merge-xsd reporting
call do-schema-merge-xsd confirmation
call do-schema-merge-xsd transparency
call do-schema-merge-xsd recordkeeping
call do-schema-merge-xsd pretrade
call do-schema-merge-xsd legal
:end
@echo off
