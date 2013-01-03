rem Copyright (c) 2002-2013
del /s src\*.*~
rd /s /q xml\recordkeeping
rem call add-schema-versions 5-1 recordkeeping
rem call generate-view-examples 5-1 recordkeeping
call check recordkeeping SCHEMA
