module gray_code_counter_tb();
reg clk;
reg reset;
reg en;
reg up_down;
reg load;
reg [7:0] data;
reg [7:0] out;

initial begin 
    $dumpfile("waveform.vcd");
    $dumpvars(0, gray_code_counter_tb);
end 

initial @(posedge clk) begin 
    $display("time\t reset en up_down load data out ");
    $monitor("%g\t %b     %b  %b       %b    %h   %h", $time,reset,en,up_down,load,data,out);
end 

initial begin 
    clk = 0;
end 
always begin 
    #5 clk = ~clk;
end 

initial begin
        reset = 0;
        load = 0;
        data = 0;
        en = 0;
        up_down = 0;
    #20 
        reset = 1;
        up_down = 1; 
        en = 1;
    #2600
        $finish;
end 

gray_code_counter gray_code_counter_DUT(
    .clk (clk),
    .reset (reset),
    .en (en),
    .up_down (up_down),
    .load (load),
    .data (data),
    .out (out)
);

endmodule 