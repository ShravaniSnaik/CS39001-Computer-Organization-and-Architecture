`timescale 1ns / 1ps
module processor_control (
    input  wire clk,
    input  wire reset,
    input  wire halt_detected,
    output reg  run_enable
);

    // State encoding (since no typedef/enum in Verilog-2001)
    parameter RUN  = 2'b00;
    parameter HALT = 2'b01;

    reg [1:0] state, next_state;

    // Sequential block: state transition
    always @(posedge clk ) begin
        if (reset)
            state <= RUN;  // Start immediately on reset
        else
            state <= next_state;
    end

    // Combinational next state logic
    always @(*) begin
        case (state)
            RUN:  next_state = halt_detected ? HALT : RUN;
            HALT: next_state = HALT;
            default: next_state = RUN;
        endcase
    end

    // Output logic
    always @(*) begin
        run_enable = (state == RUN);
    end

endmodule
