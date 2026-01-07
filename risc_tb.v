`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////

module risc_tb;

    // Inputs
    reg clk;
    reg rst;
    reg [3:0] show;
    reg [0:0] sw;

    // Outputs
    wire [15:0] led;

    // Instantiate the RISC processor
    risc uut (
        .clk(clk),
        .rst(rst),
        .show(show),
        .sw(sw),
        .led(led)
    );

    //==============================
    // CLOCK GENERATION
    //==============================
    always #0.001 clk = ~clk;   // 10 ns period = 100 MHz simulated clock

    //==============================
    // INITIALIZATION
    //==============================
    initial begin
        clk = 0;
        rst = 1;
        show = 4'b0011;     // Display register R2 by default
        sw = 0'b0;          // Show lower 16 bits on LED
   
        $display("Applying reset...");
        
        #1;
                rst = 0;


        // End simulation
        #500000 $finish;
    end

    //==============================
    // MONITOR SIGNALS
    //==============================
    initial begin
        $monitor("T=%0t | show=%0d | led=%h | PC=%h | Instruction=%h | ALUResult=%h | halt=%b",
                 $time, show, led, uut.PC, uut.ins, uut.alures, uut.halt_detected);
    end

    //==============================
    // WAVEFORM DUMP
    //==============================
    initial begin
        $dumpfile("risc_tb.vcd");
        $dumpvars(0, risc_tb);
    end

endmodule
