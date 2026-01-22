module t_ff_tb ();
    reg clk, reset, t, q;

    initial begin $dumpfile("waveform.vcd");
        $dumpvars(0, t_ff_tb);
    end

    initial begin 
        $display("time  \t reset\t t q");
        $monitor("%g    \t %b     \t %b %b", $time, reset, t, q);
    end   

    initial begin 
        clk = 0;
    end 
    always begin 
        #5 clk = ~clk;
    end 

    initial begin 
    t = 1'bx;
    reset = 0; 
    #10 t = 0;
    reset = 1; 
    #40 t = 1; 
    #50 t = 0;
    #20 t = 1;
    #20 $finish;
    end 

    t_ff t_ff_DUT(
        .clk (clk),
        .reset (reset),
        .t (t),
        .q (q)
    );
endmodule 