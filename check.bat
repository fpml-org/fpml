@echo off
rem Author:  Brian Lynn, GEM LLC for ISDA
rem March. 2003
rem copyright ISDA, 2003-2007
rem

rem call all validation for each directory to check examples

rem copy xml files to target locations
call copyxml

rem create directory to output error files
if not exist schema_errors md schema_errors
del /q schema_errors\*.*
if not exist tmp md tmp


rem check each directory
call check-dir xml

call combine_errors confirmation
call combine_errors reporting
call combine_errors pretrade

rem call check-dir equity-options 
rem call check-dir equity-swaps 
rem call check-dir interest-rate-derivatives 
rem call check-dir fx-derivatives 
rem call check-dir credit-derivatives 
rem call check-dir messaging 
rem call check-dir messaging/allocations messaging_allocations
rem call check-dir messaging/amendments messaging_amendments
rem call check-dir messaging/cash-flow-matching messaging_cash-flow-matching
rem call check-dir messaging/confirmations messaging_confirmations
rem call check-dir messaging/contract-notifications messaging_contract-notifications
rem call check-dir messaging/increases messaging_increases
rem call check-dir messaging/novations messaging_novations
rem call check-dir messaging/party-roles messaging_party-roles
rem call check-dir messaging/terminations messaging_terminations
rem call check-dir equity-forwards 
rem call check-dir valuation 
rem call check-dir variance-swaps 
rem call check-dir inflation-swaps 
rem call check-dir total-return-swaps 
