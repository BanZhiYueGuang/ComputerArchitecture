`timescale 1ns / 1ps

module EEI_CSRRegs(
    input clk, rst,
    input[11:0] raddr, waddr,// read write address
    input[31:0] wdata,// write data
    input csr_w,// write enable
    input[1:0] csr_wsc_mode,//write/set/clear
    input op_level,// new
    input op_all,// new
    output[31:0] rdata,
    output[31:0] mstatus
);

    reg[31:0] CSR [0:15][0:1];// 16 32bit registers and 16 = 2^4

    // Address mapping. The address is 12 bits, but only 4 bits are used in this module.
    // in ppt,so we should use [3:0] number
    // mstatus 0x0300;mtvec 0x0305;mepc 0x0341;mcasue 0x0342
    // 根据最低三位即可完成四个寄存器的映射
    // mstatus-0;mtvec-5?4;mepc-1;mcause-2
    wire raddr_valid = raddr[11:7] == 5'h6 && raddr[5:3] == 3'h0;//00_11_0-r/w machine;00_0
    wire[3:0] raddr_map = (raddr[6] << 3) + raddr[2:0];
    // mstatus 0000 d0
    // mtvec 0101 d5
    // mepc 1001 d9
    // mcause 1010 d10
    wire waddr_valid = waddr[11:7] == 5'h6 && waddr[5:3] == 3'h0;
    wire[3:0] waddr_map = (waddr[6] << 3) + waddr[2:0];

    assign mstatus = CSR[0][op_level];// output and 0 is the mstatus register
    assign rdata = CSR[raddr_map][op_level];// output

    integer i,j;
    always@(posedge clk or posedge rst) begin
        if(rst) begin
            for(i = 0;i <= 1;i = i + 1) begin
                for(j = 0;j <= 15;j = j + 1) begin
                    if(j == 0)
                        CSR[j][i] <= 32'h88;
                    else if(j == 4)
                        CSR[j][i] <= 32'hfff;
                    else
                        CSR[j][i] <= 0;
                end
            end
		end
        else if(csr_w) begin
            case(csr_wsc_mode)
                2'b01:begin CSR[waddr_map][op_level] <= wdata;if(op_all) CSR[waddr_map][1-op_level] <= wdata;end
                2'b10:begin CSR[waddr_map][op_level] <= CSR[waddr_map][op_level] | wdata;if(op_all) CSR[waddr_map][1-op_level] <= CSR[waddr_map][op_level] | wdata;end// set
                2'b11:begin CSR[waddr_map][op_level] <= CSR[waddr_map][op_level] & ~wdata;if(op_all) CSR[waddr_map][1-op_level] <= CSR[waddr_map][op_level] & ~wdata;end// clear
                default: CSR[waddr_map][op_level] <= wdata;
            endcase            
        end
    end
endmodule