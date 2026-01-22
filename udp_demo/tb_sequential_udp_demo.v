primitive udp_latch (
    q,
    clk,
    d
);

output q; 
input clk;
input d;

reg q;

// UDP function code 
// clk d q q+
table
    // ? means unknown
    0   1 : ? : 1;
    0   0 : ? : 0;
    // - means no value change
    1   ? : ? : -;
endtable 

endprimitive;