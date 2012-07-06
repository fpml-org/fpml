rem Copyright (c) 2002-2012
del /s src\*.*~
rd /s /q xml\confirmation
rem call add-schema-versions 5-1 confirmation
rem call generate-view-examples 5-1 confirmation
call check confirmation SCHEMA
