module tb_jk_ff; 
    reg j,k,clk,q; 
    
    initial begin 
        $dumpfile("waveform.vcd");
        $dumpvars(0, tb_jk_ff);
    end

    initial begin 
        $display("time\t  j k\t q");
        $monitor ("%g\t %b %b\t %b", $time, j, k, q);
    end 

    always begin
        #5 clk = ~clk;
    end

    initial begin
        clk = 0;
        {j,k} = 2'b00;
        #10 {j,k} = 2'b01;
        #40 {j,k} = 2'b00;
        #40 {j,k} = 2'b10;
        #40 {j,k} = 2'b00;
        #40 {j,k} = 2'b11;
        #80 $finish;
    end
    
    jk_ff jk0 (
        .j(j),
        .k(k),
        .clk(clk),
        .q(q));
endmodule
