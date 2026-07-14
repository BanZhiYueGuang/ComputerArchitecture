`timescale 1ns / 1ps

//ecall 0x00100073
module ExceptionUnit(
    input clk,// keep pace with processor cpu
    input rst,// reset
    input csr_rw_in,// csr read/write ctrl
    input [1:0] csr_wsc_mode_in,// write/set/clear 00一定是不写
    input csr_w_imm_mux,// weather is immediate operation
    input [11:0] csr_rw_addr_in,// csr register index
    input [31:0] csr_w_data_reg,// data write into csr register from register
    input [4:0] csr_w_data_imm,// data write into csr register from immediate
    output[31:0] csr_r_data_out,// data read from the csr register//

    input interrupt,
    input illegal_inst,
    input ebreak_m,
    input l_access_fault,
    input s_access_fault,
    input ecall_m,

    input mret,

    input [31:0] epc_cur,// epc current
    input [31:0] epc_next,// epc next
    
    output [31:0] PC_redirect,// pc next
    output redirect_mux,

    output reg_FD_flush, reg_DE_flush, reg_EM_flush, reg_MW_flush, 
    output RegWrite_cancel// cancel write back to register
);
    parameter STATE_IDLE = 2'b00;
    parameter STATE_MEPC = 2'b01;
    parameter STATE_MCAUSE = 2'b10;
    
    // register need clock signal
    reg [11:0] csr_raddr, csr_waddr;
    reg [31:0] csr_wdata;
    reg csr_w;
    reg [1:0] csr_wsc;
    reg [31:0] curr_epc;
    reg [5:0] ei_cause;
    
    wire exp = illegal_inst | l_access_fault | s_access_fault | ecall_m | ebreak_m;
    wire [31:0] mstatus;
    reg mstatus_7;
    reg mstatus_3;
    
    wire [31:0] csr_r_out;

    CSRRegs csr(.clk(clk),.rst(rst),.csr_w(csr_w),
        .raddr(csr_raddr),.waddr(csr_waddr),
        .wdata(csr_wdata),
        .csr_wsc_mode(csr_wsc),
        .rdata(csr_r_out),
        .mstatus(mstatus)
    );
    // details in this module does not need us to cope with
    // In fact,mstatus/mepc/mtvec/mcause registers are written at different clock stage
    // change csr_raddr/csr_waddr/csr_wdata in different state

    //According to the diagram, design the Exception Unit
    reg [1:0] state;
    reg [1:0] next_state;
    
    initial begin
        csr_raddr = 12'b0;
        csr_wdata = 32'b0;
    end
    
    always @ (*) begin
        //default value
        next_state = STATE_IDLE;
        csr_w = 1'b0;
        csr_wsc = 2'b00;
        csr_waddr = 12'b0;
        csr_wdata = 32'b0;
        
        case(state)
            STATE_IDLE:begin
                if(mret)  begin
                    csr_w = 1'b1;
                    csr_wsc = 2'b01;
                    csr_waddr = 12'h300;
                    mstatus_3 = mstatus[3];
                    mstatus_7 = mstatus[7];
                    csr_wdata = {mstatus[31:8],1'b1,mstatus[6:4],mstatus_7,mstatus[2:0]};
                    csr_raddr = 12'h341;
                    next_state = STATE_IDLE;
                end else if(exp | interrupt) begin
                    csr_w = 1'b1;// 先按照该阶段打开，下一阶段关闭来设置
                    csr_wsc = 2'b01;// wirte
                    csr_waddr = 12'h300;
                    mstatus_7 = mstatus[7];
                    mstatus_3 = mstatus[3];
                    csr_wdata = {mstatus[31:8],mstatus_3,mstatus[6:4],1'b0,mstatus[2:0]};
                    // 因为我们均处理下一条PC，直接统一下一个周期直接写就可以即下一个状态
                    //curr_epc = epc_cur;
                    ei_cause = {illegal_inst,l_access_fault,s_access_fault,ecall_m,interrupt,ebreak_m};
                    next_state = STATE_MEPC;
                end else if(csr_rw_in) begin
                    csr_w = 1'b1;
                    csr_wsc = csr_wsc_mode_in;
                    csr_waddr = csr_rw_addr_in;
                    csr_wdata = csr_w_imm_mux ? {27'b0,csr_w_data_imm} : csr_w_data_reg;
                    csr_raddr = csr_rw_addr_in;
                    next_state = STATE_IDLE;
                end else begin
                    csr_w = 1'b0;
                    csr_wdata = 32'b0;
                    next_state = STATE_IDLE;
                end
            end
            STATE_MEPC:begin
                csr_w = 1'b1;
                csr_wsc = 2'b01;
                csr_waddr = 12'h341;
                csr_wdata = curr_epc;// ?
                csr_raddr = 12'h305;//?
                next_state = STATE_MCAUSE;
            end
            STATE_MCAUSE:begin
                csr_w = 1'b1;
                csr_wsc = 2'b01;
                csr_waddr = 12'h342;// ?
                if(ei_cause[1])
                    csr_wdata = {1'b1,31'b0};
                else if(ei_cause[5])
                    csr_wdata = {1'b0,31'd2};
                else if(ei_cause[4])
                    csr_wdata = {1'b0,31'd5};
                else if(ei_cause[3])
                    csr_wdata = {1'b0,31'd7};
                else if(ei_cause[2])
                    csr_wdata = {1'b0,31'd11};
                else if(ei_cause[1])
                    csr_wdata = {1'b0,31'd3};
                else
                    csr_wdata = 32'hffffffff;
                next_state = STATE_IDLE;
            end
            default:next_state = STATE_IDLE;
        endcase
    end
    
    always @ (posedge clk or posedge rst) begin
        if(rst) begin
            curr_epc <= 32'b0;
            state <= STATE_IDLE;
        end else begin
            //csr_wsc = csr_wsc_mode_in;
            //csr_wdata = (csr_w_imm_mux == 1'b1) ? csr_w_data_imm : csr_w_data_reg;
            if((state == STATE_IDLE) && (exp | interrupt))
                curr_epc <= epc_cur;
            state <= next_state;
        end
    end
    
    assign reg_FD_flush = (((exp | interrupt) == 1'b1) | mret | (state == STATE_MEPC)) ? 1'b1 : 1'b0;
    assign reg_DE_flush = (((exp | interrupt) == 1'b1) | mret) ? 1'b1 : 1'b0;
    assign reg_EM_flush = (((exp | interrupt) == 1'b1) | mret) ? 1'b1 : 1'b0;
    assign reg_MW_flush = ((exp | interrupt) == 1'b1) ? 1'b1 : 1'b0;
    assign RegWrite_cancel = ((exp == 1'b1) & (interrupt == 1'b0)) ? 1'b1 : 1'b0;
    assign redirect_mux = ((state == STATE_MEPC) | mret) ? 1'b1 : 1'b0; 
    assign PC_redirect = csr_r_out;//((state == STATE_MEPC) | mret) ? csr_r_data_out : 32'b0;
    assign csr_r_data_out = csr_r_out;
endmodule