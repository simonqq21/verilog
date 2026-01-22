/* ------------------------------------------------------------------------
Design Name: encoder_priority_inverted_16
File Name encoder_priority_inverted_16.v
Function:  
This 16-line inverted order priority encoder converts a one-hot signal into a 
4-bit code. The output 4-bit code is the lowest value of whatever one-hot 
signals are set.
Author: simonqq21
//------------------------------------------------------------------------
*/

module encoder_priority_inverted_16(enable, encoder_in, binary_out);

input enable; 
input [15:0] encoder_in;
output [3:0] binary_out;

reg [3:0] binary_out;

assign binary_out = (!enable)? 0 : (
    (encoder_in[0])? 0: 
    (encoder_in[1])? 1: 
    (encoder_in[2])? 2: 
    (encoder_in[3])? 3: 
    (encoder_in[4])? 4: 
    (encoder_in[5])? 5: 
    (encoder_in[6])? 6: 
    (encoder_in[7])? 7:
    (encoder_in[8])? 8: 
    (encoder_in[9])? 9: 
    (encoder_in[10])? 10: 
    (encoder_in[11])? 11: 
    (encoder_in[12])? 12: 
    (encoder_in[13])? 13: 
    (encoder_in[14])? 14: 15
);

endmodule