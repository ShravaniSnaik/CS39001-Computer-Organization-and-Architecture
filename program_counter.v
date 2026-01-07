`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company:
// Engineer:
//
// Create Date: 15.10.2025 16:03:40
// Design Name:
// Module Name: program_counter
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
module program_counter(
    input rst,clk,updPC,
    input [31:0] PCin,
    input run_enable,
    output reg [31:0] PCout
);
    // initial begin
    //     PCout <= 0;
    // end

    always @(posedge clk)
    begin
        if(rst) begin
            PCout <= 0;
        end
        else if (updPC && run_enable) begin
//            $display("UPDATING PC to %d", PCin);
            PCout <= PCin;
        end
    end

endmodule


