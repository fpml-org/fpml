rem Copyright (c) 2002-2015
del /s src\*.*~
rd /s /q xml\recordkeeping
rem call add-schema-versions 5-1 recordkeeping
rem call generate-view-examples 5-1 recordkeeping
rem call check recordkeeping ALL
rem call check-dir xml\reg-reporting ALL reg-reporting
rem call combine_errors reg-reporting
