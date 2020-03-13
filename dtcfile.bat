set FN=%1
if "%FN%"=="" THEN set FN=record-ex600-ird-vanilla-swap
call rpt-conv-reg-report src\regreporting-view-examples\samples\ xml\regreporting\full-product %FN%
call rpt-conv-regrpt-to-flat-prod xml\regreporting\full-product xml\regreporting\flat-product %FN%
call rpt-conv-regrpt-to-dtcc xml\regreporting\flat-product xml\regreporting\dtcc %FN%

set LOGFILE=schema_errors\%FN%
java -cp %XERCESPATH% sax.Counter -n -v -s -f -dv xml\regreporting\full-product\%FN%.xml 2> %LOGFILE%_full.txt
java -cp %XERCESPATH% sax.Counter -n -v -s -f -dv xml\regreporting\flat-product\%FN%.xml 2> %LOGFILE%_flat.txt
java -cp %XERCESPATH% sax.Counter -n -v -s -f -dv xml\regreporting\dtcc\%FN%.xml 2> %LOGFILE%_dtcc.txt

