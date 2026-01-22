module t_ff (
    clk,
    reset,
    t,
    q
);

input clk;
input reset; 
input t;
output q; 

reg q; 

always @(posedge clk or negedge reset) begin : T_FF 
    if (reset == 1'b0) begin 
        q <= 1'b0;
    end else begin 
        if (t == 1'b1) begin 
            q <= ~q;
        end 
    end 
end

endmodule 