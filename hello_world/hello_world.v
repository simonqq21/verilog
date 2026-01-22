module tb; 
initial begin 
    $dumpfile("hello_world.vcd");
    $dumpvars(0, tb);
    $display("Hello world from verilog!"); 
end
endmodule
// iverilog -o hello_world hello_world.v
// vvp hello_world