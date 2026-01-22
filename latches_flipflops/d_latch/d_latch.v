module d_latch(
    reset,
    en,
    d,
    q
);

input reset;
input en;
input d; 
output q;

reg q; 

always @(reset or en or d) begin: D_LATCH 
    if (~reset) begin 
        q <= 0;
    end else begin 
        if (en) begin 
            q <= d;
        end 
    end 
end 

endmodule 