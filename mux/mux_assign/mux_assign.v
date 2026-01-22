
/* ------------------------------------------------------------------------
Design Name: mux_assign
File Name mux_assign.v
Function:  
This 1-bit 2-1 multiplexer multiplexes two input lines into one output line
depending on the value of the sel signal. 
Author: simonqq21
//------------------------------------------------------------------------
*/

module mux_assign(din_0, din_1, sel, mux_out); 

input din_0;
input din_1;
input sel;
output mux_out; 

reg mux_out; 

assign mux_out = (!sel) ? din_0 : din_1;

endmodule