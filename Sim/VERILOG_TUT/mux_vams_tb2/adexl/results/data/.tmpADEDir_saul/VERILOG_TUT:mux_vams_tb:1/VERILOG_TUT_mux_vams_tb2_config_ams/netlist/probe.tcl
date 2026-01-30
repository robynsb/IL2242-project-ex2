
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
probe -create -emptyok -database ams_database {mux_vams_tb2.in[3]}
probe -create -emptyok -database ams_database {mux_vams_tb2.in[2]}
probe -create -emptyok -database ams_database {mux_vams_tb2.in[1]}
probe -create -emptyok -database ams_database {mux_vams_tb2.in[0]}
probe -create -emptyok -database ams_database {mux_vams_tb2.sel[3]}
probe -create -emptyok -database ams_database {mux_vams_tb2.sel[2]}
probe -create -emptyok -database ams_database {mux_vams_tb2.sel[1]}
probe -create -emptyok -database ams_database {mux_vams_tb2.sel[0]}
probe -create -emptyok -database ams_database {mux_vams_tb2.out}
probe -create -emptyok -database ams_database {mux_vams_tb2.en}
probe -create -emptyok -database ams_database {mux_vams_tb2.dec[1]}
probe -create -emptyok -database ams_database {mux_vams_tb2.dec[0]}

