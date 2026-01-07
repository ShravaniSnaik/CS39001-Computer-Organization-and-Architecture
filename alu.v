
`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
//GROUP NO.33
//ANANYA MONDAL 23CS10002
//SHRAVANI NAIK 23CS30051
//////////////////////////////////////////////////////////////////////////////////

module alu(
    input  [31:0] x,
    input  [31:0] y,
    input  [4:0]  op,
    output reg [31:0] z
);
    integer i;
    always @(*) begin
        case(op)
            5'b00000: z = x + y;                       // ADD
            5'b00001: z = x - y;                       // SUB
            5'b00010: z = x & y;                       // AND
            5'b00011: z = x | y;                       // OR
            5'b00100: z = x ^ y;                       // XOR
            5'b00101: z = ~ (x | y);                       // NOR
            5'b00110: z = x << y;                 // SLL
            5'b00111: z = x >> y;               // SRL
            5'b01000: z = $signed(x) >>> y[4:0];       // SRA
            5'b01001: z = ($signed(x) < $signed(y)) ? 32'b1 : 32'b0;    // SLT            
            5'b01010: z = ($signed(x) > $signed(y)) ? 32'b1 : 32'b0;    // SLT  
            5'b01011: z = ~x;                          // NOT  
            5'b01100: z = x + 1;                       // INC
            5'b01101: z = x - 1;                       // DEC
            5'b01110: begin
                        z = 0;
                        for (i=0;i<32;i=i+1)
                            z = z + x[i];
                     end
           
           
            default: z = 32'b0;
        endcase
    end
endmodule