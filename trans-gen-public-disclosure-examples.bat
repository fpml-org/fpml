
echo trans gen public disclosure examples
if not exist xml\transparency\deprecated\new md xml\transparency\deprecated\new
if not exist xml\transparency\deprecated\new\legacy-product md xml\transparency\deprecated\new\legacy-product
if not exist xml\transparency\deprecated\new\flat-product md xml\transparency\deprecated\new\flat-product

call trans-conv-new-example xml\transparency\generated-products\interest-rate-derivatives ird-ex01-vanilla-swap deprecated-ird-ex01-vanilla-swap

rem credit
rem call trans-conv-new-example xml\transparency\generated-products\credit-derivatives cd-ex17-short-us-corp-portfolio-compression
rem call trans-conv-new-example xml\transparency\generated-products\credit-derivatives cd-ex18-standard-north-american-corp

rem equity options 
call trans-conv-new-example xml\transparency\generated-products\equity-options eqd-ex01-american-call-stock-long-form deprecated-eqd-ex01-american-call-stock-long-form

rem equity swaps 
call trans-conv-new-example xml\transparency\generated-products\equity-swaps eqs-ex06-single-index-long-form deprecated-eqs-ex06-single-index-long-form

rem fx
call trans-conv-new-example xml\transparency\generated-products\fx-derivatives fx-ex03-fx-fwd deprecated-fx-ex03-fx-fwd
call trans-conv-new-example xml\transparency\generated-products\fx-derivatives fx-ex09-euro-opt deprecated-fx-ex09-euro-opt

rem commodities
call trans-conv-new-example xml\transparency\generated-products\commodity-derivatives com-ex3-gas-swap-prices-last-three-days deprecated-com-ex3-gas-swap-prices-last-three-days
call trans-conv-new-example xml\transparency\generated-products\commodity-derivatives com-ex10-physical-oil-pipeline-crude-wti-floating-price deprecated-com-ex10-physical-oil-pipeline-crude-wti-floating-price
call trans-conv-new-example xml\transparency\generated-products\commodity-derivatives com-ex14-physical-gas-europe-ttf-fixed-price deprecated-com-ex14-physical-gas-europe-ttf-fixed-price
call trans-conv-new-example xml\transparency\generated-products\commodity-derivatives com-ex16-physical-power-us-eei-floating-price deprecated-com-ex16-physical-power-us-eei-floating-price
call trans-conv-new-example xml\transparency\generated-products\commodity-derivatives com-ex20-physical-coal-us-fixed-price deprecated-com-ex20-physical-coal-us-fixed-price
