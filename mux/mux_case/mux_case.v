
/* ------------------------------------------------------------------------
Design Name: mux_case
File Name mux_case.v
Function:  
This 1-bit 2-1 multiplexer multiplexes two input lines into one output line
depending on the value of the sel signal. 
Author: simonqq21
//------------------------------------------------------------------------
*/

module mux_case(din_0, din_1, sel, mux_out); 

input din_0;
input din_1;
input sel;
output mux_out; 

reg mux_out; 

always @ (sel or din_0 or din_1) begin : MUX
    case (sel) 
        1'b0: mux_out = din_0;
        1'b1: mux_out = din_1;
        default: mux_out = 1'bx;
    endcase
end

endmodule