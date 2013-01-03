rem Copyright (c) 2002-2013
del /s src\*.*~
rd /s /q xml\transparency
rem call add-schema-versions 5-2 transparency
rem call generate-view-examples 5-2 transparency
call check transparency SCHEMA
