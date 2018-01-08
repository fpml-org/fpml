set FN=%1
if "%FN%"=="" THEN set FN=record-ex600-ird-vanilla-swap
call rpt-conv-reg-report src\regreporting-view-examples\samples\ xml\regreporting\full-product %FN%
call rpt-conv-regrpt-to-flat-prod xml\regreporting\full-product xml\regreporting\flat-product %FN%
call rpt-conv-regrpt-to-dtcc xml\regreporting\flat-product xml\regreporting\dtcc %FN%
