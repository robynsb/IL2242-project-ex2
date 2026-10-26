// Created by ihdl
`timescale 1ns/10ps

`celldefine

module INHDX1 (A, Q);
//*****************************************************************
//   technology       : 180 nm bulk CMOS
//   module name      : INHDX1
//   version          : 5.0.0, Fri Jan 20 09:34:14 2023
//   cell_description : Inverter
//   last modified by : XLIB_PROC generated
//****************************************************************************

   input     A;
   output    Q;

// logic section:

// Function Q: !(A)
	not	i0 (Q, A);

// timing section:
   specify
      (A -=> Q) = (0.02, 0.02);
   endspecify
endmodule

`endcelldefine
