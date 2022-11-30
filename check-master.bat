@echo off
rem Author:  Brian Lynn, GEM LLC for ISDA
rem March. 2015
rem Copyright (c) 2002-2015
rem
rem Usage:
rem   check-master

rem call all validation for each directory to check examples


rem create directory to output error files
if not exist master_schema_errors md master_schema_errors
del /q master_schema_errors\*.*
if not exist tmp md tmp

ren src\schema schema_orig
ren src\schema_loose schema

call check-master-dir src\confirmation-view-examples
call check-master-dir src\reporting-view-examples
call check-master-dir src\recordkeeping-view-examples
call check-master-dir src\pretrade-view-examples
call check-master-dir src\transparency-view-examples
call check-master-dir src\legal-view-examples

ren src\schema schema_loose 
ren src\schema_orig schema

echo "Copying and extracting"

find /v "view:view" master_schema_errors\*.txt | find /v "Cannot resolve the name"  | find /v "Failed to read imported schema" > master_errors.txt

echo "Done"
