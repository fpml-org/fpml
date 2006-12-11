@echo off
rem Author:  Brian Lynn, Gem Soup LLC for ISDA
rem March. 2003
rem copyright ISDA, 2003
rem

rem call all validation for each directory to check examples

rem copy xml files to target locations
call copyxml

rem create directory to output error files
md schema_errors


rem check each directory
call check-dir equity-options equity-options
call check-dir equity-swaps equity-swaps
call check-dir interest-rate-derivatives interest-rate-derivatives
call check-dir fx-derivatives fx-derivatives
call check-dir credit-derivatives credit-derivatives
call check-dir messaging messaging
call check-dir messaging/allocations messaging_allocations
call check-dir messaging/amendments messaging_amendments
call check-dir messaging/cash-flow-matching messaging_cash-flow-matching
call check-dir messaging/confirmations messaging_confirmations
call check-dir messaging/increases messaging_increases
call check-dir messaging/novations messaging_novations
call check-dir messaging/party-roles messaging_party-roles
call check-dir messaging/terminations messaging_terminations
call check-dir messaging/contract-notifications contract_notifications
call check-dir equity-forwards equity-forwards
call check-dir valuation valuation
call check-dir variance-swaps variance-swaps
call check-dir inflation-swaps inflation-swaps
call check-dir total-return-swaps total-return-swaps
