// Copyright 1986-2022 Xilinx, Inc. All Rights Reserved.
// Copyright 2022-2026 Advanced Micro Devices, Inc. All Rights Reserved.
// --------------------------------------------------------------------------------
// Tool Version: Vivado v.2026.1 (win64) Build 6511674 Tue Jun 16 11:02:23 MDT 2026
// Date        : Sat Nov 14 14:30:49 2026
// Host        : LAPTOP-ELOS00HQ running 64-bit major release  (build 9200)
// Command     : write_verilog -mode timesim -nolib -sdf_anno true -force -file
//               C:/Users/ASUS/Desktop/Shreya/IIIT/2-1/VLSI/Project/final4bit/final4bit.sim/sim_1/synth/timing/xsim/cla_tb_time_synth.v
// Design      : cla
// Purpose     : This verilog netlist is a timing simulation representation of the design and should not be modified or
//               synthesized. Please ensure that this netlist is used with the corresponding SDF file.
// Device      : xc7s50csga324-1
// --------------------------------------------------------------------------------
`timescale 1 ps / 1 ps
`define XIL_TIMING

(* NotValidForBitStream *)
(* \DesignAttr:TELEMETRY_DATA  = "{\n  \"Design Flow Data\": {\n    \"Design Data\": {\n      \"Design Mode\": \"Project flow\",\n      \"Top Methodology\": \"Verilog\"\n    },\n    \"Synthesis\": {\n      \"Run Time\": \"81.907000 seconds\"\n    }\n  }\n}" *) 
module cla
   (a,
    b,
    cin,
    clk,
    Sum,
    Cout);
  input [3:0]a;
  input [3:0]b;
  input cin;
  input clk;
  output [3:0]Sum;
  output Cout;

  wire [3:0]A;
  wire [1:0]B;
  wire C4;
  wire Cout;
  wire Cout_OBUF;
  wire [3:0]S;
  wire [3:0]Sum;
  wire [3:0]Sum_OBUF;
  wire [3:0]a;
  wire [3:0]a_IBUF;
  wire [3:0]b;
  wire [3:0]b_IBUF;
  wire cin;
  wire cin_IBUF;
  wire clk;
  wire clk_IBUF;
  wire clk_IBUF_BUFG;

initial begin
 $sdf_annotate("cla_tb_time_synth.sdf",,,,"tool_control");
end
  OBUF Cout_OBUF_inst
       (.I(Cout_OBUF),
        .O(Cout));
  OBUF \Sum_OBUF[0]_inst 
       (.I(Sum_OBUF[0]),
        .O(Sum[0]));
  OBUF \Sum_OBUF[1]_inst 
       (.I(Sum_OBUF[1]),
        .O(Sum[1]));
  OBUF \Sum_OBUF[2]_inst 
       (.I(Sum_OBUF[2]),
        .O(Sum[2]));
  OBUF \Sum_OBUF[3]_inst 
       (.I(Sum_OBUF[3]),
        .O(Sum[3]));
  IBUF \a_IBUF[0]_inst 
       (.I(a[0]),
        .O(a_IBUF[0]));
  IBUF \a_IBUF[1]_inst 
       (.I(a[1]),
        .O(a_IBUF[1]));
  IBUF \a_IBUF[2]_inst 
       (.I(a[2]),
        .O(a_IBUF[2]));
  IBUF \a_IBUF[3]_inst 
       (.I(a[3]),
        .O(a_IBUF[3]));
  IBUF \b_IBUF[0]_inst 
       (.I(b[0]),
        .O(b_IBUF[0]));
  IBUF \b_IBUF[1]_inst 
       (.I(b[1]),
        .O(b_IBUF[1]));
  IBUF \b_IBUF[2]_inst 
       (.I(b[2]),
        .O(b_IBUF[2]));
  IBUF \b_IBUF[3]_inst 
       (.I(b[3]),
        .O(b_IBUF[3]));
  IBUF cin_IBUF_inst
       (.I(cin),
        .O(cin_IBUF));
  BUFG clk_IBUF_BUFG_inst
       (.I(clk_IBUF),
        .O(clk_IBUF_BUFG));
  IBUF clk_IBUF_inst
       (.I(clk),
        .O(clk_IBUF));
  flipflop f4
       (.C4(C4),
        .CLK(clk_IBUF_BUFG),
        .Cout(Cout_OBUF));
  register r1
       (.CLK(clk_IBUF_BUFG),
        .D(S[1:0]),
        .Q(A),
        .cin_IBUF(cin_IBUF),
        .\q_reg[1]_0 (B),
        .\q_reg[3]_0 (a_IBUF));
  register_0 r2
       (.C4(C4),
        .CLK(clk_IBUF_BUFG),
        .D(S[3:2]),
        .Q(A),
        .cin_IBUF(cin_IBUF),
        .\q_reg[1]_0 (B),
        .\q_reg[3]_0 (b_IBUF));
  register_1 r3
       (.CLK(clk_IBUF_BUFG),
        .D(S),
        .Q(Sum_OBUF));
endmodule

module flipflop
   (Cout,
    C4,
    CLK);
  output Cout;
  input C4;
  input CLK;

  wire C4;
  wire CLK;
  wire Cout;

  FDRE #(
    .INIT(1'b0)) 
    q_reg
       (.C(CLK),
        .CE(1'b1),
        .D(C4),
        .Q(Cout),
        .R(1'b0));
endmodule

module register
   (D,
    Q,
    cin_IBUF,
    \q_reg[1]_0 ,
    \q_reg[3]_0 ,
    CLK);
  output [1:0]D;
  output [3:0]Q;
  input cin_IBUF;
  input [1:0]\q_reg[1]_0 ;
  input [3:0]\q_reg[3]_0 ;
  input CLK;

  wire CLK;
  wire [1:0]D;
  wire [3:0]Q;
  wire cin_IBUF;
  wire [1:0]\q_reg[1]_0 ;
  wire [3:0]\q_reg[3]_0 ;

  (* SOFT_HLUTNM = "soft_lutpair0" *) 
  LUT3 #(
    .INIT(8'h96)) 
    \q[0]_i_1 
       (.I0(cin_IBUF),
        .I1(Q[0]),
        .I2(\q_reg[1]_0 [0]),
        .O(D[0]));
  (* SOFT_HLUTNM = "soft_lutpair0" *) 
  LUT5 #(
    .INIT(32'hE81717E8)) 
    \q[1]_i_1 
       (.I0(cin_IBUF),
        .I1(Q[0]),
        .I2(\q_reg[1]_0 [0]),
        .I3(Q[1]),
        .I4(\q_reg[1]_0 [1]),
        .O(D[1]));
  FDRE #(
    .INIT(1'b0)) 
    \q_reg[0] 
       (.C(CLK),
        .CE(1'b1),
        .D(\q_reg[3]_0 [0]),
        .Q(Q[0]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \q_reg[1] 
       (.C(CLK),
        .CE(1'b1),
        .D(\q_reg[3]_0 [1]),
        .Q(Q[1]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \q_reg[2] 
       (.C(CLK),
        .CE(1'b1),
        .D(\q_reg[3]_0 [2]),
        .Q(Q[2]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \q_reg[3] 
       (.C(CLK),
        .CE(1'b1),
        .D(\q_reg[3]_0 [3]),
        .Q(Q[3]),
        .R(1'b0));
endmodule

(* ORIG_REF_NAME = "register" *) 
module register_0
   (C4,
    \q_reg[1]_0 ,
    D,
    Q,
    cin_IBUF,
    \q_reg[3]_0 ,
    CLK);
  output C4;
  output [1:0]\q_reg[1]_0 ;
  output [1:0]D;
  input [3:0]Q;
  input cin_IBUF;
  input [3:0]\q_reg[3]_0 ;
  input CLK;

  wire [3:2]B;
  wire C4;
  wire CLK;
  wire [1:0]D;
  wire [3:0]Q;
  wire cin_IBUF;
  wire \q[3]_i_2_n_0 ;
  wire [1:0]\q_reg[1]_0 ;
  wire [3:0]\q_reg[3]_0 ;

  LUT3 #(
    .INIT(8'h96)) 
    \q[2]_i_1 
       (.I0(\q[3]_i_2_n_0 ),
        .I1(Q[2]),
        .I2(B[2]),
        .O(D[0]));
  (* SOFT_HLUTNM = "soft_lutpair1" *) 
  LUT5 #(
    .INIT(32'hE81717E8)) 
    \q[3]_i_1 
       (.I0(B[2]),
        .I1(\q[3]_i_2_n_0 ),
        .I2(Q[2]),
        .I3(Q[3]),
        .I4(B[3]),
        .O(D[1]));
  LUT5 #(
    .INIT(32'hFEEAA880)) 
    \q[3]_i_2 
       (.I0(\q_reg[1]_0 [1]),
        .I1(cin_IBUF),
        .I2(Q[0]),
        .I3(\q_reg[1]_0 [0]),
        .I4(Q[1]),
        .O(\q[3]_i_2_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair1" *) 
  LUT5 #(
    .INIT(32'hFEEAA880)) 
    q_i_1
       (.I0(Q[3]),
        .I1(B[2]),
        .I2(\q[3]_i_2_n_0 ),
        .I3(Q[2]),
        .I4(B[3]),
        .O(C4));
  FDRE #(
    .INIT(1'b0)) 
    \q_reg[0] 
       (.C(CLK),
        .CE(1'b1),
        .D(\q_reg[3]_0 [0]),
        .Q(\q_reg[1]_0 [0]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \q_reg[1] 
       (.C(CLK),
        .CE(1'b1),
        .D(\q_reg[3]_0 [1]),
        .Q(\q_reg[1]_0 [1]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \q_reg[2] 
       (.C(CLK),
        .CE(1'b1),
        .D(\q_reg[3]_0 [2]),
        .Q(B[2]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \q_reg[3] 
       (.C(CLK),
        .CE(1'b1),
        .D(\q_reg[3]_0 [3]),
        .Q(B[3]),
        .R(1'b0));
endmodule

(* ORIG_REF_NAME = "register" *) 
module register_1
   (Q,
    D,
    CLK);
  output [3:0]Q;
  input [3:0]D;
  input CLK;

  wire CLK;
  wire [3:0]D;
  wire [3:0]Q;

  FDRE #(
    .INIT(1'b0)) 
    \q_reg[0] 
       (.C(CLK),
        .CE(1'b1),
        .D(D[0]),
        .Q(Q[0]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \q_reg[1] 
       (.C(CLK),
        .CE(1'b1),
        .D(D[1]),
        .Q(Q[1]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \q_reg[2] 
       (.C(CLK),
        .CE(1'b1),
        .D(D[2]),
        .Q(Q[2]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \q_reg[3] 
       (.C(CLK),
        .CE(1'b1),
        .D(D[3]),
        .Q(Q[3]),
        .R(1'b0));
endmodule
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
