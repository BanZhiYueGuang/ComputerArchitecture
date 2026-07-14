`timescale 1ns / 1ps


module CtrlUnit(
    input[31:0] inst,
    input cmp_res,
    output Branch, ALUSrc_A, ALUSrc_B, DatatoReg, RegWrite, mem_w,
        MIO, rs1use, rs2use,
    output [1:0] hazard_optype,// ?
    output [2:0] ImmSel, 
    output [2:0] cmp_ctrl,// 用于后面模块的数据比较
    output [3:0] ALUControl,
    output illegal,//new ID检测出之后，flush掉ID的指令
    output ecall,// new
    output mret,// new
    output JALR,
    output wire jal// new
);

    wire[6:0] funct7 = inst[31:25];
    wire[2:0] funct3 = inst[14:12];
    wire[6:0] opcode = inst[6:0];

    // judge operation type
    wire Rop = opcode == 7'b0110011;
    wire Iop = opcode == 7'b0010011;
    wire Bop = opcode == 7'b1100011;
    wire Lop = opcode == 7'b0000011;
    wire Sop = opcode == 7'b0100011;
    wire LUIop = opcode == 7'b0110111;
    wire AUIPCop = opcode == 7'b0010111;//rd = PC + (immediate << 12)
    wire JALop = opcode == 7'b1101111;
    wire JALRop = opcode == 7'b1100111;
    
    // judge func7
    wire funct7_0  = funct7 == 7'h0;// 7'b0000000
    wire funct7_32 = funct7 == 7'h20;// 7'b0100000

    // judge func3
    wire funct3_0 = funct3 == 3'h0;// 7'b000
    wire funct3_1 = funct3 == 3'h1;// 7'b001
    wire funct3_2 = funct3 == 3'h2;// 7'b010
    wire funct3_3 = funct3 == 3'h3;// 7'b011
    wire funct3_4 = funct3 == 3'h4;// 7'b100
    wire funct3_5 = funct3 == 3'h5;// 7'b101
    wire funct3_6 = funct3 == 3'h6;// 7'b110
    wire funct3_7 = funct3 == 3'h7;// 7'b111

    // judge R-type operation
    wire ADD  = Rop & funct3_0 & funct7_0;
    wire SUB  = Rop & funct3_0 & funct7_32;
    wire SLL  = Rop & funct3_1 & funct7_0;
    wire SLT  = Rop & funct3_2 & funct7_0;
    wire SLTU = Rop & funct3_3 & funct7_0;
    wire XOR  = Rop & funct3_4 & funct7_0;
    wire SRL  = Rop & funct3_5 & funct7_0;
    wire SRA  = Rop & funct3_5 & funct7_32;
    wire OR   = Rop & funct3_6 & funct7_0;
    wire AND  = Rop & funct3_7 & funct7_0;

    // judge I-type operation
    wire ADDI  = Iop & funct3_0;	
    wire SLTI  = Iop & funct3_2;
    wire SLTIU = Iop & funct3_3;
    wire XORI  = Iop & funct3_4;
    wire ORI   = Iop & funct3_6;
    wire ANDI  = Iop & funct3_7;
    wire SLLI  = Iop & funct3_1 & funct7_0;
    wire SRLI  = Iop & funct3_5 & funct7_0;
    wire SRAI  = Iop & funct3_5 & funct7_32;

    // judge B-type operation
    wire BEQ = Bop & funct3_0;                            //to fill sth. in 
    wire BNE = Bop & funct3_1;                            //to fill sth. in 
    wire BLT = Bop & funct3_4;                            //to fill sth. in 
    wire BGE = Bop & funct3_5;                            //to fill sth. in 
    wire BLTU = Bop & funct3_6;                           //to fill sth. in 
    wire BGEU = Bop & funct3_7;                           //to fill sth. in 

    // judge load operation
    wire LB =  Lop & funct3_0;                            //to fill sth. in 
    wire LH =  Lop & funct3_1;                            //to fill sth. in 
    wire LW =  Lop & funct3_2;                            //to fill sth. in 
    wire LBU = Lop & funct3_4;                            //to fill sth. in 
    wire LHU = Lop & funct3_5;                            //to fill sth. in 

    // judge store operation
    wire SB = Sop & funct3_0;                             //to fill sth. in 
    wire SH = Sop & funct3_1;                             //to fill sth. in 
    wire SW = Sop & funct3_2;                             //to fill sth. in 

    wire LUI   = LUIop;                          //to fill sth. in 
    wire AUIPC = AUIPCop;                          //to fill sth. in 

    wire JAL  = JALop;                           //to fill sth. in 
    assign JALR = JALRop;                        //to fill sth. in 

    wire R_valid = AND | OR | ADD | XOR | SLL | SRL | SRA | SUB | SLT | SLTU;
    wire I_valid = ANDI | ORI | ADDI | XORI | SLLI | SRLI | SRAI | SLTI | SLTIU;
    wire B_valid = BEQ | BNE | BLT | BGE | BLTU | BGEU;
    wire L_valid = LW | LH | LB | LHU | LBU;
    wire S_valid = SW | SH | SB;


    assign Branch = (((cmp_res == 1'b1) && B_valid));// jal?  
    assign jal = JAL;    
    // cmp_res is 1 means that is branch | jar
    // just compare in all cases and branch = 1 when branch types and cmpres =1
    // adding jar because jar always jump                 //to fill sth. in 

    parameter Imm_type_I = 3'b001;
    parameter Imm_type_B = 3'b010;
    parameter Imm_type_J = 3'b011;
    parameter Imm_type_S = 3'b100;
    parameter Imm_type_U = 3'b101;
    assign ImmSel = {3{I_valid | JALR | L_valid}} & Imm_type_I |
                    {3{B_valid}}                  & Imm_type_B |
                    {3{JAL}}                      & Imm_type_J |
                    {3{S_valid}}                  & Imm_type_S |
                    {3{LUI | AUIPC}}              & Imm_type_U ;


    assign cmp_ctrl = (BEQ == 1'b1) ? 3'b001 : 
                      (BNE == 1'b1) ? 3'b010 :
                      (BLT == 1'b1) ? 3'b011 :
                      (BLTU == 1'b1) ? 3'b100 :
                      (BGE == 1'b1) ? 3'b101 :
                      (BGEU == 1'b1) ? 3'b110 :
                      3'b111;//3位              //to fill sth. in 

    assign ALUSrc_A = !(JALRop == 1'b1);// ?                         //to fill sth. in 

    assign ALUSrc_B = Iop | Lop |LUIop | JALRop;                         //to fill sth. in 

    parameter ALU_ADD  = 4'b0001;
    parameter ALU_SUB  = 4'b0010;
    parameter ALU_AND  = 4'b0011;
    parameter ALU_OR   = 4'b0100;
    parameter ALU_XOR  = 4'b0101;
    parameter ALU_SLL  = 4'b0110;
    parameter ALU_SRL  = 4'b0111;
    parameter ALU_SLT  = 4'b1000;
    parameter ALU_SLTU = 4'b1001;
    parameter ALU_SRA  = 4'b1010;
    parameter ALU_Ap4  = 4'b1011;
    parameter ALU_Bout = 4'b1100;
    assign ALUControl = {4{ADD | ADDI | L_valid | S_valid | AUIPC}} & ALU_ADD  |
                        {4{SUB}}                                    & ALU_SUB  |
                        {4{AND | ANDI}}                             & ALU_AND  |
                        {4{OR | ORI}}                               & ALU_OR   |
                        {4{XOR | XORI}}                             & ALU_XOR  |
                        {4{SLL | SLLI}}                             & ALU_SLL  |
                        {4{SRL | SRLI}}                             & ALU_SRL  |
                        {4{SLT | SLTI}}                             & ALU_SLT  |
                        {4{SLTU | SLTIU}}                           & ALU_SLTU |
                        {4{SRA | SRAI}}                             & ALU_SRA  |
                        {4{JAL | JALR}}                             & ALU_Ap4  |
                        {4{LUI}}                                    & ALU_Bout ;

    assign DatatoReg = L_valid;

    assign RegWrite = R_valid | I_valid | JAL | JALR | L_valid | LUI | AUIPC;

    assign mem_w = S_valid;

    assign MIO = L_valid | S_valid;

    assign rs1use =  !(LUIop == 1'b1);                        //to fill sth. in 

    assign rs2use = R_valid | B_valid | S_valid;                         //to fill sth. in 

    assign hazard_optype = (R_valid | I_valid == 1'b1) ? 2'b1 :
                           (L_valid == 1'b1) ? 2'd2 :
                           (S_valid == 1'b1) ? 2'd3 : 
                           2'd0;                  
    // to get the type of ID//to fill sth. in 
    assign ecall = inst == 32'h00000073;
    assign mret = inst == 32'h30200073;
    wire nop;
    assign nop = inst == 32'h00000000;
    assign illegal = !nop &&(!(Rop | Iop | Bop | Lop | Sop | LUIop | AUIPCop | JALop | JALRop | ecall | mret)
                     | (JALRop && !funct3_0)
                     | (Bop && !(funct3_0|funct3_1|funct3_4|funct3_5|funct3_6|funct3_7))
                     | (Lop && !(funct3_0|funct3_1|funct3_2|funct3_4|funct3_5))
                     | (Sop && !(funct3_0|funct3_1|funct3_2))
                     | (Iop && !(funct3_0|funct3_2|funct3_3|funct3_4|funct3_6|funct3_7|(funct3_1&&funct7_0)|(funct3_5&&funct7_0)|(funct3_5&&funct7_32)))
                     | (Rop && !((funct3_0&&funct7_0)|(funct3_0&&funct7_32)|(funct3_1&&funct7_0)|(funct3_2&&funct7_0)|(funct3_3&&funct7_0)|(funct3_4&&funct7_0)|(funct3_5&&funct7_0)|(funct3_5&&funct7_32)|(funct3_6&&funct7_0)|(funct3_7&&funct7_0))));// opcode is illegal
endmodule