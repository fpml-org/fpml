@echo off
rem Author:  Brian Lynn, Gem Soup LLC for ISDA
rem March. 2003
rem copyright ISDA, 2003
rem

rem call all validation for each directory to check examples

rem copy xml files to target locations
call copyxml

rem check whether there are circular includes between schema files
call check-circular-includes

rem create directory to output error files
if not exist schema_errors md schema_errors
if not exist tmp md tmp

rem check each directory
call check-dir bond-options
rem call check-dir commodity-derivatives 
call check-dir correlation-swaps
call check-dir credit-derivatives 
call check-dir dividend-swaps
call check-dir equity-forwards 
call check-dir equity-options 
call check-dir equity-swaps 
call check-dir fx-derivatives 
call check-dir inflation-swaps
call check-dir interest-rate-derivatives
call check-dir loan
call check-dir messaging 
call check-dir messaging/allocations messaging_allocations
call check-dir messaging/amendments messaging_amendments
call check-dir messaging/cash-flow-matching messaging_cash-flow-matching
call check-dir messaging/confirmations messaging_confirmations
call check-dir messaging/contract-notifications messaging_contract-notifications
call check-dir messaging/increases messaging_increases
call check-dir messaging/novations messaging_novations
call check-dir messaging/party-roles messaging_party-roles
call check-dir messaging/terminations messaging_terminations
call check-dir messaging/portfolio-reconciliation messaging_portfolio_reconciliation
rem call check-dir repo
call check-dir total-return-swaps
call check-dir validation/invalid-testcases validation_invalid-testcases
call check-dir validation/valid-testcases validation_valid-testcases
call check-dir valuation
call check-dir variance-swaps 


 

