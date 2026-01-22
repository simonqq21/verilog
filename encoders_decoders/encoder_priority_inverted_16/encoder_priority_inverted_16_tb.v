module encoder_priority_inverted_16_tb();
    reg enable;
    reg [15:0] encoder_in;
    reg [3:0] binary_out;

    initial begin 
        $dumpfile("waveform.vcd");
        $dumpvars(0, encoder_priority_inverted_16_tb);
    end

    initial begin 
        $display ("time\t encoder_in binary_out");
        $monitor("%g\t %b %b", $time, encoder_in, binary_out);
        encoder_in = 16'h0001;
        enable = 0;
        repeat(15) begin
            #10 encoder_in = encoder_in << 1;
        end
        encoder_in = 16'h0001;
        enable = 1;
        repeat(15) begin
            #10 encoder_in = encoder_in << 1;
        end
        #10 encoder_in = 16'hF000;
        #10 encoder_in = 16'h0F00;
        #10 encoder_in = 16'h00F0;
        #10 encoder_in = 16'h000F;
    end 

    encoder_priority_inverted_16 encoder_priority_inverted_16_DUT (
        .enable (enable), 
        .encoder_in (encoder_in), 
        .binary_out (binary_out)
    );
endmodule