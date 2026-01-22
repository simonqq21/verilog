module d_latch_tb();

reg reset, en, d, q;

initial begin 
    $dumpfile("waveform.vcd");
    $dumpvars(0, d_latch_tb);
end 

initial begin 
    $display("time\t reset en d q");
    $monitor("%g\t %b     %b  %b %b", $time,reset, en, d, q);
end 

initial begin 
    reset = 0;
    en = 0;
    d = 0;
    #10 reset = 1;
    #10 d = 1;
    #10 en = 1;
    repeat(2) begin 
    #10 en = 1;
    d = 0;
    #10 d = 1;
    #10 en = 0;
    #10 d = 0;
    end 

    #10 $finish;
end 

d_latch d_latch_DUT(
    .reset (reset),
    .en (en),
    .d (d),
    .q (q)
);

endmodule