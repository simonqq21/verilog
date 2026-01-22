module udp_body_tb(); 

reg b,c;
wire a; 

udp_body udp (a,b,c); 

initial begin 
    $dumpfile("waveform.vcd");
    $dumpvars(0, udp_body_tb);
    $monitor("B = %b C = %b A = %b", b, c, a);
    b = 0;
    c = 0; 
    #1 b = 1;
    #1 b = 0;
    #1 c = 1; 
    #1 c = 0; 
    #1 b = 1'bx; 
    c = 1;
    #1 c = 0;
    #1 c = 1'bx;
    b = 1;
    #1 b = 0;
    #1 $finish;
end 
endmodule