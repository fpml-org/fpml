@echo off
rem
rem copyright ISDA, 2011
rem Changes namespace and the xsi:schemaLocation paths of FpML examples, inside xml/* 
rem
rem called from copyXml.bat
rem
rem Prerequisite: This assumes each example folder already exist (copied all examples from src\*\examples to xml\*), where the updated examples will be generated inside the same xml/../ examples folder
rem
rem Usage:
rem                      change-example-namespace [SRC]              bump.level
rem this works: change-example-namespace bond-options 1
rem Usage: 
rem       [SRC]=bond-options
rem Usage:
rem      bump.level=1
rem
echo Change namespaces of FpML examples in  xml/.../... examples 
echo =================================
call env

rem *********the following examples are burried "1" level deep and require the paths in xsi:schemaLocation modified from../../schema/  to  ../ *****
call change-example-namespace bond-options 1
call change-example-namespace commodity-derivatives 1
call change-example-namespace correlation-swaps 1
call change-example-namespace credit-derivatives 1
call change-example-namespace dividend-swaps 1
call change-example-namespace equity-forwards 1
call change-example-namespace equity-options 1
call change-example-namespace equity-swaps 1
call change-example-namespace fx-derivatives 1
call change-example-namespace inflation-swaps 1
call change-example-namespace interest-rate-derivatives 1
call change-example-namespace loan 1
call change-example-namespace messaging 1
rem call change-example-namespace repo 1
call change-example-namespace total-return-swaps 1
call change-example-namespace valuation 1
call change-example-namespace variance-swaps 1
call change-example-namespace correlation-swaps 1
rem *********the following examples are burried "2" levels deep and require the paths in xsi:schemaLocation modified from../../../schema/  to  ../../ *****
call change-example-namespace messaging\allocations 2
call change-example-namespace messaging\amendments 2
call change-example-namespace messaging\cash-flow-matching 2
call change-example-namespace messaging\confirmations 2
call change-example-namespace messaging\contract-notifications 2
call change-example-namespace messaging\increases 2
call change-example-namespace messaging\novations 2
call change-example-namespace messaging\party-roles 2
call change-example-namespace messaging\portfolio-reconciliation 2
call change-example-namespace messaging\terminations 2
call change-example-namespace validation\invalid-testcases 2
call change-example-namespace validation\valid-testcases 2