module d_ff_async_reset_tb (); 
    reg clk, reset, d, q;

    initial begin $dumpfile("waveform.vcd");
        $dumpvars(0, d_ff_async_reset_tb);
    end

    initial begin 
        $display("time  \t reset\t d q");
        $monitor("%g    \t %b     \t %b %b", $time, reset, d, q);
    end 

    initial begin 
        clk = 0;
    end 
    always begin 
        #5 clk = ~clk;
    end 

    initial begin 
    d = 1'bx;
        reset = 0;
        #10 d = 0;
        reset = 1;
        #40 d = 1;
        #40 d = 0;
        #40 $finish;
    end

    d_ff_async_reset d_ff_async_reset_DUT(
        .clk (clk), 
        .reset  (reset), 
        .d (d), 
        .q (q)
    );
endmodule