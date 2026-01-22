module decoder_16_tb ();

    reg enable;
    reg [3:0] binary_in;
    reg [15:0] decoder_out;

    initial begin $dumpfile("waveform.vcd");
        $dumpvars(0, decoder_16_tb);
    end

    initial begin 
        $display("time\t enable binary_in decoder_out");
        $monitor("%g\t %b %b %b", $time, enable, binary_in, decoder_out);
    end 

    initial begin 
        enable = 0;
        binary_in = 4'b0;
        repeat(15) begin 
            #10 binary_in++;
        end 
        #10 enable = 1;
        binary_in = 4'b0;
        repeat(15) begin 
            #10 binary_in++;
        end 
        #10 $finish;
    end 

    decoder_16 decoder_16_DUT(
        .enable (enable), 
        .binary_in (binary_in), 
        .decoder_out (decoder_out)
    );

endmodule