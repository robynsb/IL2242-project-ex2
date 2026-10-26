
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
probe -create -emptyok -database ams_database {DAC_clocked_vams_tb.in[7]}
probe -create -emptyok -database ams_database {DAC_clocked_vams_tb.in[6]}
probe -create -emptyok -database ams_database {DAC_clocked_vams_tb.in[5]}
probe -create -emptyok -database ams_database {DAC_clocked_vams_tb.in[4]}
probe -create -emptyok -database ams_database {DAC_clocked_vams_tb.in[3]}
probe -create -emptyok -database ams_database {DAC_clocked_vams_tb.in[2]}
probe -create -emptyok -database ams_database {DAC_clocked_vams_tb.in[1]}
probe -create -emptyok -database ams_database {DAC_clocked_vams_tb.in[0]}
probe -create -emptyok -database ams_database {DAC_clocked_vams_tb.clk}
probe -create -emptyok -database ams_database {DAC_clocked_vams_tb.en}
probe -create -emptyok -database ams_database {DAC_clocked_vams_tb.out_p}
probe -create -emptyok -database ams_database {DAC_clocked_vams_tb.out_n}

