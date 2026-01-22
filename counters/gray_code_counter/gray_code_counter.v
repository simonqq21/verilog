module gray_code_counter(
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
input [7:0] data;
output [7:0] out;

reg [7:0] count;
reg [7:0] out;

always @(posedge clk or negedge reset) begin: GRAY_CODE_COUNTER 
    if (~reset) begin 
        count <= 8'b0;
    end else begin 
        if (load == 1'b1) begin 
            count <= data;
        end else if (en == 1'b1) begin 
            if (up_down == 1'b1) begin 
                count <= count + 1; 
            end else begin 
                count <= count - 1; 
            end 
        end
    end 
end 

assign out = {count[7], count[6:0]^count[7:1]};

endmodule