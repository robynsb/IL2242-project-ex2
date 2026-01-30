
# This is the NC-SIM(R) probe command file
# used in the AMS-ADE integration.


#
# Database settings
#
if { [info exists ::env(AMS_RESULTS_DIR) ] } { set AMS_RESULTS_DIR $env(AMS_RESULTS_DIR)} else {set AMS_RESULTS_DIR "../psf"}
database -open ams_database -into ${AMS_RESULTS_DIR} -default

#
# Probe settings
#
probe -create -emptyok -database ams_database {stimulus_tb.dec[1]}
probe -create -emptyok -database ams_database {stimulus_tb.dec[0]}
probe -create -emptyok -database ams_database {stimulus_tb.enable}
probe -create -emptyok -database ams_database {stimulus_tb.clk}
probe -create -emptyok -database ams_database {stimulus_tb.OUT_DIG[5]}
probe -create -emptyok -database ams_database {stimulus_tb.OUT_DIG[4]}
probe -create -emptyok -database ams_database {stimulus_tb.OUT_DIG[3]}
probe -create -emptyok -database ams_database {stimulus_tb.OUT_DIG[2]}
probe -create -emptyok -database ams_database {stimulus_tb.OUT_DIG[1]}
probe -create -emptyok -database ams_database {stimulus_tb.OUT_DIG[0]}
probe -create -emptyok -database ams_database {stimulus_tb.VIN}
probe -create -emptyok -database ams_database {stimulus_tb.I5.ampout}
probe -create -emptyok -database ams_database {stimulus_tb.I5.DEC[3]}
probe -create -emptyok -database ams_database {stimulus_tb.I5.DEC[2]}
probe -create -emptyok -database ams_database {stimulus_tb.I5.DEC[1]}
probe -create -emptyok -database ams_database {stimulus_tb.I5.DEC[0]}

