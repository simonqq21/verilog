module one_hot_counter_with_load(
    clk,
    reset,
    en,
    up_down,
    load,
    data,
    out
);

input clk;
input reset;
input en;
input up_down;
input load;
input [3:0] data;
output [7:0] out;

reg [7:0] out;

always @(posedge clk or negedge reset) begin 
    if (~reset) begin 
        out <= 8'b00000001;
    end else begin 
        if (load == 1'b1) begin 
            out <= 1 << data;
        end else if (en == 1'b1) begin 
            if (up_down == 1'b1) begin 
                out <= {out[6:0], out[7]};
            end else begin 
                out <= {out[0], out[7:1]};
            end
        end
    end
end 

endmodule 