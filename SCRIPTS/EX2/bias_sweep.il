load("SCRIPTS/EX2/run_bias_func.il")
; ** NMOS1 **
;L1 = 600n
;WF1 = 10u
;NF1 = 25
;IDS1 = 500u
;VDS1 = 900m

; ** PMOS4 **
;VDS4 = 900m
;IDS4 = 2m
;L4 = 500n
;WF4 = 10u
;NF4 = 25

;run_bias_with_params(L1 WF1 NF1 IDS1 VDS1 L4 WF4 NF4 IDS4 VDS4)


; ** NMOS1 **

L1 = 1.4u
;L1_list = list(200n, 400n, 600n, 800n, 1u, 1.2u, 1.4u, 1.6u, 1.8u, 2u)

WF1 = 10u
;WF1_list = list(5u, 7u, 8u, 9u, 10u, 11u, 12u, 13u, 14u, 15u)

NF1 = 10
NF1_list = list(5,6,7,8,9,10,11,12,13,14,15)

IDS1 = 500u
IDS1_list = list(100u, 150u, 200u, 250u)


VDS1 = 900m

; ** PMOS4 **
VDS4 = 900m


IDS4 = 2m
;IDS4_list = list(1m, 1.2m, 1.4m, 1.6m, 1.8m, 2m)


L4 = 250n
L4_list = list(180n, 200n, 250n, 275n, 300n, 325n, 350n, 400n)

WF4 = 10u

NF4 = 10
NF4_list = list(5,6,7,8,9,10,11,12,13,14,15)
;NF4_list = list(10)



Cc = 134f
Cc_list = list(130f,132f,134f,136f,138f,140f)


xvals = nil
bvals = nil

;foreach( L1 L1_list xval = L1
;foreach( L4 L4_list xval = L4
;foreach( WF1 WF1_list xval = WF1
;foreach( NF1 NF1_list xval = NF1
;foreach( NF4 NF4_list xval = NF4
;foreach( Cc Cc_list xval = Cc
;foreach( IDS1 IDS1_list xval = IDS1
;foreach( IDS4 IDS4_list xval = IDS4


    bw = run_bias_with_params( L1 WF1 NF1 IDS1 VDS1
                                 L4 WF4 NF4 IDS4 VDS4 Cc )
    xvals = cons( xval, xvals )
    bvals = cons( bw    / 1e6, bvals ) ; BW in MHz
)

xvals = reverse( xvals )
bvals = reverse( bvals )

;plot( list( xvals bvals ) )
wave = drCreateEmptyWaveform()

;; Populate its X and Y vectors from your lists
drPutWaveformXVec( wave drCreateVec('double xvals) )
drPutWaveformYVec( wave drCreateVec('double bvals) )

;; Now plot the waveform object
newWindow
plot( wave )



