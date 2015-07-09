rem Copyright (c) 2002-2015
del /s src\*.*~
rd /s /q xml\reporting
rem call add-schema-versions 5-1 reporting
rem call generate-view-examples 5-1 reporting
call check reporting SCHEMA
