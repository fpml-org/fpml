rem call rpt-conv-rts22 xml\recordkeeping\reg-report-flat-product iso\gen record-ex600-ird-vanilla-swap
for %%I in (xml\recordkeeping\reg-report-flat-product\*.xml) DO call rpt-conv-rts22 xml\recordkeeping\reg-report-flat-product iso\gen %%~nI
