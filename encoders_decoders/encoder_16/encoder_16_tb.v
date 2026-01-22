module encoder_16_tb();
    reg enable;
    reg [15:0] encoder_in;
    reg [3:0] binary_out;

    initial begin $dumpfile("waveform.vcd");
        $dumpvars(0, encoder_16_tb);
    end

    initial begin 
        $display ("time\t encoder_in binary_out");
        $monitor("%g\t %b %b", $time, encoder_in, binary_out);
        encoder_in = 16'b0001;
        enable = 0;
        repeat(15) begin
            #10 encoder_in = encoder_in << 1;
        end
        encoder_in = 16'b0001;
        enable = 1;
        repeat(15) begin
            #10 encoder_in = encoder_in << 1;
        end
    end 

    encoder_16 encoder_16_dut (
        .enable (enable), 
        .encoder_in (encoder_in), 
        .binary_out (binary_out)
    );
endmodule