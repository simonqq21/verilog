module mux_case_tb ();
    reg din_0, din_1, sel, mux_out;

    initial begin $dumpfile("waveform.vcd");
        $dumpvars(0, mux_case_tb);
    end

    initial begin 
        $display("time\t din_0 din_1 sel mux_out");
        $monitor("%g\t %b %b %b %b", $time, din_0, din_1, sel, mux_out);
    end 

    initial begin
        din_0 = 1;
        din_1 = 0;
        sel = 0;
        #10 sel = 1;
        din_0 = 0;
        din_1 = 1;
        #10 $finish;
    end 

    mux_case mux_case_DUT(
        .din_0 (din_0), 
        .din_1 (din_1), 
        .sel (sel), 
        .mux_out (mux_out)
    );

endmodule