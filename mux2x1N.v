`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// GROUP NO. 33
//23CS1002   23CS30051
//ANANYA MONDAL  ;    SHRAVANI NAIK

//////////////////////////////////////////////////////////////////////////////////


module mux2x1N #(parameter N = 32)
(
    input wire [N-1: 0] d0, d1,
    input wire sel,
    output wire [N-1: 0] Z
);

    genvar i;
    generate
        for(i = 0; i < N; i=i+1)
        begin
            mux2x1 MUX(.d0(d0[i]), .d1(d1[i]), .sel(sel), .Z(Z[i]));
        end
    endgenerate
endmodule


