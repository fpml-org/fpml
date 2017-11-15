rem call rpt-conv-rts22 xml\recordkeeping\reg-report-flat-product iso\gen record-ex600-ird-vanilla-swap
md %TARGET%\rts22
del /s /q %TARGET%\rts22\*.*
for %%I in (%TARGET%\flat-product\*.xml) DO call rpt-conv-rts22 %TARGET%\flat-product %TARGET%\rts22 %%~nI
