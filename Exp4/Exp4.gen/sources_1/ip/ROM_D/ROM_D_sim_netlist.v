// Copyright 1986-2022 Xilinx, Inc. All Rights Reserved.
// Copyright 2022-2024 Advanced Micro Devices, Inc. All Rights Reserved.
// --------------------------------------------------------------------------------
// Tool Version: Vivado v.2024.2 (win64) Build 5239630 Fri Nov 08 22:35:27 MST 2024
// Date        : Mon May 11 14:42:07 2026
// Host        : LAPTOP-6I7OJEUU running 64-bit major release  (build 9200)
// Command     : write_verilog -force -mode funcsim -rename_top ROM_D -prefix
//               ROM_D_ ROM_D_sim_netlist.v
// Design      : ROM_D
// Purpose     : This verilog netlist is a functional simulation representation of the design and should not be modified
//               or synthesized. This netlist cannot be used for SDF annotated simulation.
// Device      : xc7k325tffg676-2L
// --------------------------------------------------------------------------------
`timescale 1 ps / 1 ps

(* CHECK_LICENSE_TYPE = "ROM_D,dist_mem_gen_v8_0_15,{}" *) (* downgradeipidentifiedwarnings = "yes" *) (* x_core_info = "dist_mem_gen_v8_0_15,Vivado 2024.2" *) 
(* NotValidForBitStream *)
module ROM_D
   (a,
    spo);
  input [9:0]a;
  output [31:0]spo;

  wire \<const0> ;
  wire [9:0]a;
  wire [31:0]\^spo ;
  wire [31:0]NLW_U0_dpo_UNCONNECTED;
  wire [31:0]NLW_U0_qdpo_UNCONNECTED;
  wire [31:0]NLW_U0_qspo_UNCONNECTED;
  wire [21:21]NLW_U0_spo_UNCONNECTED;

  assign spo[31:22] = \^spo [31:22];
  assign spo[21] = \<const0> ;
  assign spo[20:0] = \^spo [20:0];
  GND GND
       (.G(\<const0> ));
  (* C_FAMILY = "kintex7" *) 
  (* C_HAS_D = "0" *) 
  (* C_HAS_DPO = "0" *) 
  (* C_HAS_DPRA = "0" *) 
  (* C_HAS_I_CE = "0" *) 
  (* C_HAS_QDPO = "0" *) 
  (* C_HAS_QDPO_CE = "0" *) 
  (* C_HAS_QDPO_CLK = "0" *) 
  (* C_HAS_QDPO_RST = "0" *) 
  (* C_HAS_QDPO_SRST = "0" *) 
  (* C_HAS_WE = "0" *) 
  (* C_MEM_TYPE = "0" *) 
  (* C_PIPELINE_STAGES = "0" *) 
  (* C_QCE_JOINED = "0" *) 
  (* C_QUALIFY_WE = "0" *) 
  (* C_REG_DPRA_INPUT = "0" *) 
  (* c_addr_width = "10" *) 
  (* c_default_data = "0" *) 
  (* c_depth = "1024" *) 
  (* c_elaboration_dir = "./" *) 
  (* c_has_clk = "0" *) 
  (* c_has_qspo = "0" *) 
  (* c_has_qspo_ce = "0" *) 
  (* c_has_qspo_rst = "0" *) 
  (* c_has_qspo_srst = "0" *) 
  (* c_has_spo = "1" *) 
  (* c_mem_init_file = "ROM_D.mif" *) 
  (* c_parser_type = "1" *) 
  (* c_read_mif = "1" *) 
  (* c_reg_a_d_inputs = "0" *) 
  (* c_sync_enable = "1" *) 
  (* c_width = "32" *) 
  (* is_du_within_envelope = "true" *) 
  ROM_D_dist_mem_gen_v8_0_15 U0
       (.a(a),
        .clk(1'b0),
        .d({1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0}),
        .dpo(NLW_U0_dpo_UNCONNECTED[31:0]),
        .dpra({1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0}),
        .i_ce(1'b1),
        .qdpo(NLW_U0_qdpo_UNCONNECTED[31:0]),
        .qdpo_ce(1'b1),
        .qdpo_clk(1'b0),
        .qdpo_rst(1'b0),
        .qdpo_srst(1'b0),
        .qspo(NLW_U0_qspo_UNCONNECTED[31:0]),
        .qspo_ce(1'b1),
        .qspo_rst(1'b0),
        .qspo_srst(1'b0),
        .spo(\^spo ),
        .we(1'b0));
endmodule
`pragma protect begin_protected
`pragma protect version = 1
`pragma protect encrypt_agent = "XILINX"
`pragma protect encrypt_agent_info = "Xilinx Encryption Tool 2024.2"
`pragma protect key_keyowner="Synopsys", key_keyname="SNPS-VCS-RSA-2", key_method="rsa"
`pragma protect encoding = (enctype="BASE64", line_length=76, bytes=128)
`pragma protect key_block
QNtvE2CtVtCLMRpkLokNuGcllLrkXv1+lIa0yP+/1RuZi9oRL2LImNinlDdnYjplAMhYGl9XEctd
Vgvu47P/zXualZ0bLjhzg/aX77+nnnsogQe5QvbfAjNzC3kVXEI0ayxzBG4YOTRrN1s80vc8cnmF
luLtHMoVFTLV/Qa2ImY=

`pragma protect key_keyowner="Aldec", key_keyname="ALDEC15_001", key_method="rsa"
`pragma protect encoding = (enctype="BASE64", line_length=76, bytes=256)
`pragma protect key_block
EsS/DTw31dJ3RxUR5I9m01nWTF9kOWw8OcKsdprEfjEtZHh8rL+clyuQ4Lub9TZ7hvhtvdAM/yG2
lHSWYAypt558DVmIWXAhMktEhUX1YZsVivVh2JCr5Zwpv2M2Zgpbj/u5CVPA/hOLi6zvyslFmuPT
3xQPUx1QbvKJFKaAEIM90X8jh7Ib4ReOb/HDKfMoZpehJ5DROEpNQIMJc3A4xj1YwMvpm1sbGrQ9
BccqTOlUp26MHJqGfaW8k2zVxZWE6EBhTUryObnY6BMG0+oaqvkvNPmIC6DTQ67YDUMEXnF+a9tK
dg2+K6uDt3ntGg0h1nCEXfZlWGaD012YfXAM6A==

`pragma protect key_keyowner="Mentor Graphics Corporation", key_keyname="MGC-VELOCE-RSA", key_method="rsa"
`pragma protect encoding = (enctype="BASE64", line_length=76, bytes=128)
`pragma protect key_block
kvhusES6uczMSZDYIHCLM9JA6G0Ue0G1DJVuqxCaLmNC4FL9fKAJMgGDE9v7dXmHVzr0haCW3l6u
fhPWIv8RS4pQCBUcJ5SbLScY+RrgDxYCV6FAJc1MTcJeCsJL8Set1C2a1I9UMp9tKlbjsU4y7Fzw
zPrhH61jVSiSUHNOKA0=

`pragma protect key_keyowner="Mentor Graphics Corporation", key_keyname="MGC-VERIF-SIM-RSA-2", key_method="rsa"
`pragma protect encoding = (enctype="BASE64", line_length=76, bytes=256)
`pragma protect key_block
inENfe4FJDUWkXD2uskdmhcUKJs5FlDsfQejbIY+Kj3b3+VupqpRsdsVCOZR1iuI1YeUk/pEmpFO
UVwlLds+Gv462s6vzEryKKTUt5LwBWICjIOS1oipeNyRytMUgOzfB1ebbqE/qtSguwFkpuh+PM0R
G4XIc/yb+4ekv06FdCTwRsr1PPQhBN3dvlbmthDh+DlNg+451903inyVrElARA1sfsDyxLE5NXc6
aAGx9EnIlCMIyA3b+EHfUR2fpIJRv2WI8pXHp3BMkDFpFleQncgMRZawXlA8LyRTlEkQY9bWZloL
7c/PR9IocOI7Hgze6It+qoa1TMD4JYI1l4aiag==

`pragma protect key_keyowner="Real Intent", key_keyname="RI-RSA-KEY-1", key_method="rsa"
`pragma protect encoding = (enctype="BASE64", line_length=76, bytes=256)
`pragma protect key_block
fAUq8XfjyOSmYpeEsqFovnm9wo6MN+HSQMUxVb+8Tk7JxMZRzjIUavsTcxzCBGwV0cn9mhAROckY
ZL/S5ZCe9dNczc2GPLM/tKq0J00RTrg1/CnF83vDPBsTqPnubB8Ezocd9Y4mc7fpAqIK37xNhKWw
ZtaqQR5unbDfx1VXgu38tZOtw5xBdYDxXwTpiYO1CpppjaKYlkNgjn14fXojbu1WgOi5te1YIyMq
6VdV+a4vHs8ld5/Bzj1aYQpksd9HSmjhlvRbudp+Wzyeg/JQ/n/rVuL17spv9fRhRYzsYUmVpwVP
XHq7AEGPUxUsCR/hAlOZl74Y6CHWvMLJ1K3BJg==

`pragma protect key_keyowner="Xilinx", key_keyname="xilinxt_2023_11", key_method="rsa"
`pragma protect encoding = (enctype="BASE64", line_length=76, bytes=256)
`pragma protect key_block
viS1PaTaQyAmM0YlLlhPnaKoLyjFUdvV9D3cAsx0LAJDMTKtprr3n6TaJCVxoagTVaFkhc+XNiEY
3MerOEmTEA8PDu+i838+6oE2kSm2AaB5Ay8C2jAKzSTy+G+c1GMbYEnjHq5MNg4E2Jm1PtfCE0SP
QGvgfwSsSN87MBSHyAJsvK4mamZrAuhZWmEqZhT1QZb9hlijud9Tb/RRYib+D2mMfCdXddMWNqaP
NdLMgVMC4ANzo+0rYHrh4UTOeR7KaJJKQy/Mi4p71lRnZoN40Ii89TuZ3bJ7/8T+K5nbcuKUwuyJ
XJ0J8KclRbK50ihLP0KpXo2pm5KlA5/teSmkuQ==

`pragma protect key_keyowner="Metrics Technologies Inc.", key_keyname="DSim", key_method="rsa"
`pragma protect encoding = (enctype="BASE64", line_length=76, bytes=256)
`pragma protect key_block
E8Onz0icX0rH7d0giRecpH5/0LgSB945u0ZnuCpRBtsZWEDByWN4u/K25fQewqo49MlWTepnY6ih
PjoebsOpWNJfQPSgg1L0bPoxnmCScTQ3hQ5ihl7i5h3/1No6o6xyodzFdjfqaRjKZ1DO+MIkhv3p
Wud7PyjZ4Ms0FokgGRpYVWxKLCxoXBRSPbQIkSpW+K3g2YqKIKHjJgVcppXw0sCHzYPC/bkyQmjZ
8k8SsdLV0mSwakgdCD3RujY1sYU6IkirOvpJKHMqG/1D2ArNZwAHXLiJkN/DXZOTzXYo4fKSsO8t
aDIi9/VhLVFit4O+eoScusBihpNtrS8HEIm58w==

`pragma protect key_keyowner="Atrenta", key_keyname="ATR-SG-RSA-1", key_method="rsa"
`pragma protect encoding = (enctype="BASE64", line_length=76, bytes=384)
`pragma protect key_block
ucQchZNK5CXwhtcYBqqQo6DsBOn9eqPg9ol14ONJC8GgTGsYkXtBkLlTv9aOasMyBGKN6enj6sP+
s7C6NxtZw3YAebGfUqSi+R6H+puN46oekTmqVotJkXK/WUX7xc0M0TOcPeYC4XQrd9sz+skEsLch
WsFM9dm84HZ+mMle+By4OEV4LNHaptuAVTu3rrWiJBWidv754MkRpqk8volWGFKpMNLErMvOqMxG
F9s6Y8D2qI/Pj2ETd4xhrNxZ0rhgvZTwTnC+XVhYW76Sok0WNEyVVoIGWQpv3gKNjFII+klapSH7
MN6zCshLHtEpCoorA2TnPgEvygMo5sSLKaxQ5iReBX8bWyzYNdjmt/5qugSuwuMrQzq5lBIWyWRh
zgdZI0LLSMDwhJEpZn9+bRPoTPsjLDeIj0Z6rzMR4MT+giSf9DYoa+zPlnEeffzfWtay5W6s6cDb
xpf3cEtSFsYrgff3SGvHmmFRMQ8z641lLCvKuBP04YULFfd+A48W1oW3

`pragma protect key_keyowner="Cadence Design Systems.", key_keyname="CDS_RSA_KEY_VER_1", key_method="rsa"
`pragma protect encoding = (enctype="BASE64", line_length=76, bytes=256)
`pragma protect key_block
CAJIQgg4LFZ+P0oHwSwu+iEMgGfaKcnQZQrsU3X2LtjDX7mkLYSyP1DUS22lEdlVm1PDDG0M+DN6
j3z4HYyqTBYo06Nu2v5gQs2KNzvE2EmfRlSmtFj784qfv/hbCjRwM1BgSi9pEpRb1fsUXbi2TgrD
QdHcVyRTJGmyva1IFxM6fw0kV59++vjpI8Sv/3nYnkTu4fTFTyXJbpbxlavxYFh7EiLpwnsd3254
xio+kbN3pFIrRdBfD0hk41SQW4Wv69/PSD7vVZ1FlVdcf4z/a7YBNFxpE22bZrKmmfaZOy2H7HSC
PwSIe+298Q8AGwn8ua/D0TLVLS62+/vv8+vpaQ==

`pragma protect data_method = "AES128-CBC"
`pragma protect encoding = (enctype = "BASE64", line_length = 76, bytes = 10944)
`pragma protect data_block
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
`pragma protect end_protected
`ifndef GLBL
`define GLBL
`timescale  1 ps / 1 ps

module glbl ();

    parameter ROC_WIDTH = 100000;
    parameter TOC_WIDTH = 0;
    parameter GRES_WIDTH = 10000;
    parameter GRES_START = 10000;

//--------   STARTUP Globals --------------
    wire GSR;
    wire GTS;
    wire GWE;
    wire PRLD;
    wire GRESTORE;
    tri1 p_up_tmp;
    tri (weak1, strong0) PLL_LOCKG = p_up_tmp;

    wire PROGB_GLBL;
    wire CCLKO_GLBL;
    wire FCSBO_GLBL;
    wire [3:0] DO_GLBL;
    wire [3:0] DI_GLBL;
   
    reg GSR_int;
    reg GTS_int;
    reg PRLD_int;
    reg GRESTORE_int;

//--------   JTAG Globals --------------
    wire JTAG_TDO_GLBL;
    wire JTAG_TCK_GLBL;
    wire JTAG_TDI_GLBL;
    wire JTAG_TMS_GLBL;
    wire JTAG_TRST_GLBL;

    reg JTAG_CAPTURE_GLBL;
    reg JTAG_RESET_GLBL;
    reg JTAG_SHIFT_GLBL;
    reg JTAG_UPDATE_GLBL;
    reg JTAG_RUNTEST_GLBL;

    reg JTAG_SEL1_GLBL = 0;
    reg JTAG_SEL2_GLBL = 0 ;
    reg JTAG_SEL3_GLBL = 0;
    reg JTAG_SEL4_GLBL = 0;

    reg JTAG_USER_TDO1_GLBL = 1'bz;
    reg JTAG_USER_TDO2_GLBL = 1'bz;
    reg JTAG_USER_TDO3_GLBL = 1'bz;
    reg JTAG_USER_TDO4_GLBL = 1'bz;

    assign (strong1, weak0) GSR = GSR_int;
    assign (strong1, weak0) GTS = GTS_int;
    assign (weak1, weak0) PRLD = PRLD_int;
    assign (strong1, weak0) GRESTORE = GRESTORE_int;

    initial begin
	GSR_int = 1'b1;
	PRLD_int = 1'b1;
	#(ROC_WIDTH)
	GSR_int = 1'b0;
	PRLD_int = 1'b0;
    end

    initial begin
	GTS_int = 1'b1;
	#(TOC_WIDTH)
	GTS_int = 1'b0;
    end

    initial begin 
	GRESTORE_int = 1'b0;
	#(GRES_START);
	GRESTORE_int = 1'b1;
	#(GRES_WIDTH);
	GRESTORE_int = 1'b0;
    end

endmodule
`endif
