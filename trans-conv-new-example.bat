rem @echo off
rem Author:  Brian Lynn, GEM, for ISDA
rem May 2019
rem Copyright (c) 2002-2019
rem
rem convert a transparency view example to public disclosure
rem
rem usage:
rem rpt-conv-new-example  [source_dir] [source_file_name] [target_file_name]

set SRCDIR=%1
set SRCFN=%2
set TRGFN=%3

echo convert %SRCDIR% %SRCFN%

call trans-conv-public-disclosure %SRCDIR% xml\transparency\deprecated\new\legacy-product %SRCFN% %TRGFN%
rem echo   "@@@@"
rem echo  "converting to flat"
rem echo   "@@@@"
call trans-conv-pubrpt-to-flat-prod xml\transparency\deprecated\new\legacy-product xml\transparency\deprecated\new\flat-product %TRGFN% %TRGFN%

