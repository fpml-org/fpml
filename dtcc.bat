copy src\regreporting-view-examples\dtccgtr.xsd xml\regreporting
call add-schema-version src\schema xml\regereporting fpml-reg-reporting 5-10a regreporting
rem call dtcquick record-ex600-ird-vanilla-swap
rem call dtcfile record-ex600-ird-vanilla-swap
rem call dtcfile record-ex601-ird-fra
rem call dtcfile record-ex602-ird-non-deliverable-settlement-swap
call dtcfile record-ex603-ird-basis-swap
rem call dtcfile record-ex604-ird-fixed-fixed-swap
rem call dtcfile record-ex610-cd-cds-single-name
rem call dtcfile record-ex615-cd-index-tranche
rem call dtcfile record-ex620-fx-forward
rem call dtcfile record-ex625-fx-vanilla-option
rem call dtcfile record-ex630-equity-option
rem call dtcfile record-ex650-commod-financial-fixed-float-swap
rem call dtcfile record-ex652-commod-phys-power-swap
rem call dtcfile record-ex653-commod-phys-oil-swap
rem call dtcfile record-ex608-inflation-swap
rem call dtcfile record-ex636-equity-dividend-swap
rem call dtcfile record-ex635-equity-variance-swap
rem call dtcfile record-ex633-equity-return-swap
