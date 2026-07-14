// Copyright 1986-2022 Xilinx, Inc. All Rights Reserved.
// Copyright 2022-2024 Advanced Micro Devices, Inc. All Rights Reserved.
// --------------------------------------------------------------------------------
// Tool Version: Vivado v.2024.2 (win64) Build 5239630 Fri Nov 08 22:35:27 MST 2024
// Date        : Mon May 11 14:42:07 2026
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
`pragma protect encoding = (enctype = "BASE64", line_length = 76, bytes = 11120)
`pragma protect data_block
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
EjtAiSI=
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
