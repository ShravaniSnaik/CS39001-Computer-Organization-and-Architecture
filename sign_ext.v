
`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company:
// Engineer:
//
// Create Date: 15.10.2025 16:22:29
// Design Name:
// Module Name: sign_ext
// Project Name:
// Target Devices:
// Tool Versions:
// Description:
//
// Dependencies:
//
// Revision:
// Revision 0.01 - File Created
// Additional Comments:
//
//////////////////////////////////////////////////////////////////////////////////
module sign_ext #(parameter N = 16, parameter M = 32)
(
    input wire [N-1:0] in,
    output wire [M-1:0] out
);  

    assign out = { {(M-N){in[N-1]}}, in };

endmodule


