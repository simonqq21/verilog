module up_down_counter_with_load_tb();

reg clk,reset,en,up_down,load;
reg [7:0] data,out;

initial begin 
    $dumpfile("waveform.vcd");
    $dumpvars(0, up_down_counter_with_load_tb);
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

    #2580 
        up_down = 0; 

    #1500
        reset = 0;

    #1510
        reset = 1;
        en= 0;
        load = 1;
        data = 8'h88;
    #20 
        load = 0;
        en= 1;
        up_down = 1; 
        
    #150 
        $finish;
end 

up_down_counter_with_load up_down_counter_with_load_DUT(
    .clk (clk),
    .reset (reset),
    .en (en),
    .up_down (up_down),
    .load (load),
    .data (data),
    .out (out)
);

endmodule