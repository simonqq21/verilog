module one_hot_counter_with_load_tb();

reg clk,reset,en,up_down,load;
reg [3:0] data;
reg [7:0] out;

initial begin 
    $dumpfile("waveform.vcd");
    $dumpvars(0, one_hot_counter_with_load_tb);
end 

initial @(posedge clk) begin 
    $display("time\t reset en up_down load data out ");
    $monitor("%g\t %b     %b  %b       %b    %h    %b", $time,reset,en,up_down,load,data,out);
end 

initial begin 
    clk = 0;
end 
always begin 
    #5 clk = ~clk;
end 

initial begin 
        reset = 0;
        en = 0;
        up_down = 0;
        load = 0;
        data = 3'b0;
    #20
        reset = 1;
        en = 1; 
        up_down = 1; 
    #70
        up_down = 0; 

    #70
        load = 1;
        data = 3;
        up_down = 1;
    #10 
        load = 0;
    #50

    #10 
        reset = 0;
    #10 
        $finish;
end 

one_hot_counter_with_load one_hot_counter_with_load_DUT(
    .clk (clk),
    .reset (reset),
    .en (en),
    .up_down (up_down),
    .load (load),
    .data (data),
    .out (out)
);

endmodule