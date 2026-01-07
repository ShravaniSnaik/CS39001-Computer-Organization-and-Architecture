`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// GROUP NO. 33
//23CS1002   23CS30051
//ANANYA MONDAL  ;    SHRAVANI NAIK

module risc(
    input  wire clk,      // 100 MHz FPGA clock
    input  wire rst,           // BTNC reset button
    //input  wire INT,           // Interrupt input (unused now)
    input  wire [3:0] show,    // Register display select
    input  wire [0:0] sw,      // Switch to toggle LED display (lower/upper 16 bits)
      // Register display (for debugging)
    output wire [15:0] led     // LED output for final result
);  

    
    wire INT=1'b0;
wire [31:0] disp;

   
 
    wire [31:0] PC, NPC, ins, finalPC;
    wire [31:0] A, B, Rdin, aluip1, aluip2, alures, aluip_fin1, aluip_fin2, LMD;
    wire [5:0] opcode;
    wire [4:0] func, rs, rt, rd, destReg;
    wire [15:0] imm16;
    wire [25:0] imm26;
    wire [31:0] extimm16, extimm26, finimm;
    wire [4:0] aluOp;
    wire [2:0] brOp;
    wire aluSrc, regAluOut, rdMem, wrMem, mToReg, wrReg, updPC, isBranch, immSel, isCmov;

 
    wire halt_detected;
    wire run_enable;

    // FSM to start automatically and stop at HALT
    processor_control AUTO (
        .clk(clk),
        .reset(rst),
        .halt_detected(halt_detected),
        .run_enable(run_enable)
    );

 
    // Replace behavioral ins_mem with Vivado Block Memory Generator IP
 blk_mem_gen_0 IMB(
  .clka(~clk),
  .addra(PC[9:0]),
  .douta(ins),
  .ena(1'b1),
  .wea(1'b0),
   .dina(32'b0)
   );
//  ins_mem IM(
//      .addr(PC),
//        .ins(ins),
//        .rst(rst)
//    );


//    data_mem DM(
//        .clk(clk),
//        .rst(rst),
//        .addr(alures),
//        .wrData(B),
//        .wrMem(wrMem),
//        .rdMem(rdMem),
//        .rdData(LMD)
//    );
    
     blk_mem_gen_1 DB(
  .clka(~clk),
  .addra(alures),
  .douta(LMD),
  .ena(rdMem),
  .wea(wrMem),
   .dina(B)
   );


    ins_decoder ID(
        .ins(ins),
        .opcode(opcode),
        .func(func),
        .rs(rs),
        .rt(rt),
        .rd(rd),
        .imm16(imm16),
        .imm26(imm26),
        .PC(PC)
    );

    control_unit CPU(
        .clk(clk),
        .rst(rst),
        .INT(INT),
        .opcode(opcode),
        .func(func),
        .aluOp(aluOp),
        .brSel(brOp),
        .aluSrc(aluSrc),
        .regDest(regAluOut),
        .rdMem(rdMem),
        .wrMem(wrMem),
        .RegSrc(mToReg),
        .wrReg(wrReg),
        .immSel(immSel),
        .updPC(updPC),
        .isCmov(isCmov)
    );


    branch_comp BC(.clk(clk), .brOp(brOp), .rsOut(A), .isBranch(isBranch));

    cmov_comp CC(
        .clk(clk),
        .isCmov(isCmov),
        .A(A), .B(B),
        .aluip1(aluip1),
        .aluip2(aluip2),
        .aluip_fin1(aluip_fin1),
        .aluip_fin2(aluip_fin2)
    );

    alu ALU(.x(aluip_fin1), .y(aluip_fin2), .op(aluOp), .z(alures));

    pc_inc INC(.PC(PC), .NPC(NPC));

    mux2x1N #(.N(32)) MUX_PC (.d0(NPC), .d1(alures), .sel(isBranch), .Z(finalPC));

    mux2x1N #(.N(5)) MUX_DEST_REG (.d0(rt), .d1(rd), .sel(regAluOut), .Z(destReg));
   
 
    program_counter PCControl(
        .clk(clk),
        .rst(rst),
        .PCin(finalPC),
        .updPC(updPC && run_enable),  // only update when run_enable = 1
        .PCout(PC),
        .run_enable(run_enable)
    );

    
    regfile16 RB(
        .clk(clk),
        .rst(rst),
        .wrReg(wrReg && run_enable),  // disable write after HALT
        .rs(rs),
        .rt(rt),
        .destReg(destReg),
        .rdData1(A),
        .rdData2(B),
        .wrData(Rdin),
        .disp(disp),
        .showReg(show)
    );


    sign_ext #(.N(16), .M(32)) SGEXT16(.in(imm16), .out(extimm16));
    sign_ext #(.N(26), .M(32)) SGEXT26(.in(imm26), .out(extimm26));

    mux2x1N #(.N(32)) MUX_IMM(.d0(extimm16), .d1(extimm26), .sel(immSel), .Z(finimm));
    mux2x1N #(.N(32)) MUX_ALUIN1(.d0(PC), .d1(A), .sel(brOp[2]), .Z(aluip1));
    mux2x1N #(.N(32)) MUX_ALUIN2(.d0(finimm), .d1(B), .sel(aluSrc), .Z(aluip2));
    mux2x1N #(.N(32)) MUX_MEM(.d0(alures), .d1(LMD), .sel(mToReg), .Z(Rdin));

    assign halt_detected = (opcode == 6'b100100);  // assuming 100100 is HALT opcode

    
   
    assign led = (sw[0]) ? disp[31:16] : disp[15:0];

endmodule   
