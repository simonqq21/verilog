
module d_ff_async_reset (clk, reset, d, q); 

input clk;
input reset;
input d;
output q; 

reg q;

always @(posedge clk or negedge reset) begin 
    if (~reset) begin 
        q <= 1'b0;
    end else begin 
        q <= d;
    end 
end 

endmodule 