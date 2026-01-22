module counter_tb();
    reg clock, reset, enable; 
    wire[3:0] counter_out; 

    initial begin $dumpfile("waveform.vcd");
        $dumpvars(0, counter_tb);
    end

    initial begin 
        $display ("time\t clk reset enable counter");	
        $monitor ("%g\t %b   %b     %b      %b",$time, clock, reset, enable, counter_out);	
        clock = 1; 
        reset = 0; 
        enable = 0; 
        #5 reset = 1; 
        #10 reset = 0; 
        #10 enable = 1; 
        #200 enable = 0; 
        #5 $finish; 
    end 

    always begin 
        #5 clock = ~clock; 
    end

    counter counter_DUT (
        .clock (clock),
        .reset (reset), 
        .enable (enable),
        .counter_out (counter_out)
    );
endmodule