call record.bat
copy /y schema_errors\recordkeeping_schema_errs.txt . 

call trans.bat
copy /y schema_errors\transparency_schema_errs.txt . 

call conf.bat
copy /y schema_errors\confirmation_schema_errs.txt . 

call report.bat
copy /y schema_errors\reporting_schema_errs.txt . 

call pre.bat
copy /y schema_errors\pretrade_schema_errs.txt . 

call legal.bat
copy /y schema_errors\legal_schema_errs.txt . 


