// Copyright 1986-2022 Xilinx, Inc. All Rights Reserved.
// Copyright 2022-2024 Advanced Micro Devices, Inc. All Rights Reserved.
// --------------------------------------------------------------------------------
// Tool Version: Vivado v.2024.2 (win64) Build 5239630 Fri Nov 08 22:35:27 MST 2024
// Date        : Sat May 16 11:48:07 2026
// Host        : LAPTOP-6I7OJEUU running 64-bit major release  (build 9200)
// Command     : write_verilog -force -mode funcsim -rename_top decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix -prefix
//               decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_ ROM_D_sim_netlist.v
// Design      : ROM_D
// Purpose     : This verilog netlist is a functional simulation representation of the design and should not be modified
//               or synthesized. This netlist cannot be used for SDF annotated simulation.
// Device      : xc7k325tffg676-2L
// --------------------------------------------------------------------------------
`timescale 1 ps / 1 ps

(* CHECK_LICENSE_TYPE = "ROM_D,dist_mem_gen_v8_0_15,{}" *) (* downgradeipidentifiedwarnings = "yes" *) (* x_core_info = "dist_mem_gen_v8_0_15,Vivado 2024.2" *) 
(* NotValidForBitStream *)
module decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix
   (a,
    spo);
  input [9:0]a;
  output [31:0]spo;

  wire [9:0]a;
  wire [31:0]spo;
  wire [31:0]NLW_U0_dpo_UNCONNECTED;
  wire [31:0]NLW_U0_qdpo_UNCONNECTED;
  wire [31:0]NLW_U0_qspo_UNCONNECTED;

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
  decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_dist_mem_gen_v8_0_15 U0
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
        .spo(spo),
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
`pragma protect encoding = (enctype = "BASE64", line_length = 76, bytes = 11536)
`pragma protect data_block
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
V4cfMtjHZMlR8mw/WgSA3SSq2GrAyg==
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
