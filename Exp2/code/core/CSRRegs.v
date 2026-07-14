`timescale 1ns / 1ps

module CSRRegs(
    input clk, rst,
    input[11:0] raddr, waddr,// read write address
    input[31:0] wdata,// write data
    input csr_w,// write enable
    input[1:0] csr_wsc_mode,//write/set/clear
    output[31:0] rdata,
    output[31:0] mstatus
);

    reg[31:0] CSR [0:15];// 16 32bit registers and 16 = 2^4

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

    assign mstatus = CSR[0];// output and 0 is the mstatus register
    assign rdata = CSR[raddr_map];// output

    always@(posedge clk or posedge rst) begin
        if(rst) begin
			CSR[0] <= 32'h88;//；88-1000_1000 MIE-3;MPIE-7;MPP-12:11
			CSR[1] <= 0;
			CSR[2] <= 0;
			CSR[3] <= 0;
			CSR[4] <= 32'hfff;// fff-1111_1111_1111
			CSR[5] <= 0;
			CSR[6] <= 0;
			CSR[7] <= 0;
			CSR[8] <= 0;
			CSR[9] <= 0;
			CSR[10] <= 0;
			CSR[11] <= 0;
			CSR[12] <= 0;
			CSR[13] <= 0;
			CSR[14] <= 0;
			CSR[15] <= 0;
		end
        else if(csr_w) begin
            case(csr_wsc_mode)
                2'b01: CSR[waddr_map] = wdata;
                2'b10: CSR[waddr_map] = CSR[waddr_map] | wdata;// set
                2'b11: CSR[waddr_map] = CSR[waddr_map] & ~wdata;// clear
                default: CSR[waddr_map] = wdata;
            endcase            
        end
    end
endmodule