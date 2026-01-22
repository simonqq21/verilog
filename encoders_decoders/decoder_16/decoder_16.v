/* ------------------------------------------------------------------------
Design Name: decoder_16
File Name decoder_16.v
Function:  
This 16-line decoder converts a 4-bit code into a one-hot signal.
Author: simonqq21
//------------------------------------------------------------------------
*/

module decoder_16 (enable, binary_in, decoder_out);

input enable;
input [3:0] binary_in;
output [15:0] decoder_out;

reg [15:0] decoder_out; 

assign decoder_out = (!enable) ? 0 : (
    (binary_in == 16'h0) ? 16'h0001 : 
    (binary_in == 16'h1) ? 16'h0002 : 
    (binary_in == 16'h2) ? 16'h0004 : 
    (binary_in == 16'h3) ? 16'h0008 : 
    (binary_in == 16'h4) ? 16'h0010 : 
    (binary_in == 16'h5) ? 16'h0020 : 
    (binary_in == 16'h6) ? 16'h0040 : 
    (binary_in == 16'h7) ? 16'h0080 : 
    (binary_in == 16'h8) ? 16'h0100 : 
    (binary_in == 16'h9) ? 16'h0200 : 
    (binary_in == 16'hA) ? 16'h0400 : 
    (binary_in == 16'hB) ? 16'h0800 : 
    (binary_in == 16'hC) ? 16'h1000 : 
    (binary_in == 16'hD) ? 16'h2000 : 
    (binary_in == 16'hE) ? 16'h4000 : 16'h8000

);

endmodule