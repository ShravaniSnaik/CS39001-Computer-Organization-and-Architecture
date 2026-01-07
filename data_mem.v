`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// GROUP NO. 33
//23CS1002   23CS30051
//ANANYA MONDAL  ;    SHRAVANI NAIK

//////////////////////////////////////////////////////////////////////////////////
module data_mem(
    input wire clk, rst,
    input [31:0] addr,
    input [31:0] wrData,
    input wrMem, rdMem,
    output reg signed [31:0] rdData
);

    reg signed [31:0] mem [0:1023];
    integer i;  // <<<<<<<<<<<<<<<< declare outside always block

    always @(posedge clk ) begin
        if (rst) begin
          
             for (i = 0; i < 1024; i = i + 1) begin
                mem[i] <= i;
            end
        end else begin
            if (wrMem) begin
                mem[addr[9:0]] <= wrData;
            end
            if (rdMem) begin
                rdData <= mem[addr[9:0]];
            end
        end
    end

endmodule
