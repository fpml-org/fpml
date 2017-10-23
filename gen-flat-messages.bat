set TARGET=xml\recordkeeping

call env.bat
call rpt-gen-refs.bat
call rpt-convert-to-reg-report.bat
call rpt-convert-regreport-to-flat-product.bat
call rpt-convert-to-rts22.bat
