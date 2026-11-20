// Copyright 1986-2022 Xilinx, Inc. All Rights Reserved.
// Copyright 2022-2026 Advanced Micro Devices, Inc. All Rights Reserved.
// --------------------------------------------------------------------------------
// Tool Version: Vivado v.2026.1 (lin64) Build 6511674 Tue Jun 16 11:01:26 MDT 2026
// Date        : Fri Nov 20 13:30:13 2026
// Host        : lad-09 running 64-bit Rocky Linux release 8.10 (Green Obsidian)
// Command     : write_verilog -mode timesim -nolib -sdf_anno true -force -file
//               /home/aluno/njr/CI-inovador/intro-hdl/neander-v3/vivado/NEANDER/NEANDER.sim/sim_1/impl/timing/xsim/tb_top_level_time_impl.v
// Design      : top_level
// Purpose     : This verilog netlist is a timing simulation representation of the design and should not be modified or
//               synthesized. Please ensure that this netlist is used with the corresponding SDF file.
// Device      : xc7a100tcsg324-1
// --------------------------------------------------------------------------------
`timescale 1 ps / 1 ps
`define XIL_TIMING

module AC
   (AC_out,
    \data_out_AC_reg[5]_0 ,
    S,
    \data_out_AC_reg[3]_0 ,
    SR,
    E,
    p_0_in,
    clk_IBUF_BUFG,
    Q,
    D);
  output [7:0]AC_out;
  output \data_out_AC_reg[5]_0 ;
  output [3:0]S;
  output [3:0]\data_out_AC_reg[3]_0 ;
  input [0:0]SR;
  input [0:0]E;
  input p_0_in;
  input clk_IBUF_BUFG;
  input [7:0]Q;
  input [6:0]D;

  wire [7:0]AC_out;
  wire [6:0]D;
  wire [0:0]E;
  wire [7:0]Q;
  wire [3:0]S;
  wire [0:0]SR;
  wire clk_IBUF_BUFG;
  wire [3:0]\data_out_AC_reg[3]_0 ;
  wire \data_out_AC_reg[5]_0 ;
  wire led_i_2_n_0;
  wire p_0_in;

  LUT2 #(
    .INIT(4'h6)) 
    ULA_out0_carry__0_i_1
       (.I0(AC_out[7]),
        .I1(Q[7]),
        .O(S[3]));
  LUT2 #(
    .INIT(4'h6)) 
    ULA_out0_carry__0_i_2
       (.I0(AC_out[6]),
        .I1(Q[6]),
        .O(S[2]));
  LUT2 #(
    .INIT(4'h6)) 
    ULA_out0_carry__0_i_3
       (.I0(AC_out[5]),
        .I1(Q[5]),
        .O(S[1]));
  LUT2 #(
    .INIT(4'h6)) 
    ULA_out0_carry__0_i_4
       (.I0(AC_out[4]),
        .I1(Q[4]),
        .O(S[0]));
  LUT2 #(
    .INIT(4'h6)) 
    ULA_out0_carry_i_1
       (.I0(AC_out[3]),
        .I1(Q[3]),
        .O(\data_out_AC_reg[3]_0 [3]));
  LUT2 #(
    .INIT(4'h6)) 
    ULA_out0_carry_i_2
       (.I0(AC_out[2]),
        .I1(Q[2]),
        .O(\data_out_AC_reg[3]_0 [2]));
  LUT2 #(
    .INIT(4'h6)) 
    ULA_out0_carry_i_3
       (.I0(AC_out[1]),
        .I1(Q[1]),
        .O(\data_out_AC_reg[3]_0 [1]));
  LUT2 #(
    .INIT(4'h6)) 
    ULA_out0_carry_i_4
       (.I0(AC_out[0]),
        .I1(Q[0]),
        .O(\data_out_AC_reg[3]_0 [0]));
  FDRE #(
    .INIT(1'b0)) 
    \data_out_AC_reg[0] 
       (.C(clk_IBUF_BUFG),
        .CE(E),
        .D(D[0]),
        .Q(AC_out[0]),
        .R(SR));
  FDRE #(
    .INIT(1'b0)) 
    \data_out_AC_reg[1] 
       (.C(clk_IBUF_BUFG),
        .CE(E),
        .D(D[1]),
        .Q(AC_out[1]),
        .R(SR));
  FDRE #(
    .INIT(1'b0)) 
    \data_out_AC_reg[2] 
       (.C(clk_IBUF_BUFG),
        .CE(E),
        .D(D[2]),
        .Q(AC_out[2]),
        .R(SR));
  FDRE #(
    .INIT(1'b0)) 
    \data_out_AC_reg[3] 
       (.C(clk_IBUF_BUFG),
        .CE(E),
        .D(D[3]),
        .Q(AC_out[3]),
        .R(SR));
  FDRE #(
    .INIT(1'b0)) 
    \data_out_AC_reg[4] 
       (.C(clk_IBUF_BUFG),
        .CE(E),
        .D(D[4]),
        .Q(AC_out[4]),
        .R(SR));
  FDRE #(
    .INIT(1'b0)) 
    \data_out_AC_reg[5] 
       (.C(clk_IBUF_BUFG),
        .CE(E),
        .D(D[5]),
        .Q(AC_out[5]),
        .R(SR));
  FDRE #(
    .INIT(1'b0)) 
    \data_out_AC_reg[6] 
       (.C(clk_IBUF_BUFG),
        .CE(E),
        .D(D[6]),
        .Q(AC_out[6]),
        .R(SR));
  FDRE #(
    .INIT(1'b0)) 
    \data_out_AC_reg[7] 
       (.C(clk_IBUF_BUFG),
        .CE(E),
        .D(p_0_in),
        .Q(AC_out[7]),
        .R(SR));
  LUT5 #(
    .INIT(32'h00000001)) 
    led_i_1
       (.I0(AC_out[5]),
        .I1(AC_out[4]),
        .I2(AC_out[6]),
        .I3(AC_out[7]),
        .I4(led_i_2_n_0),
        .O(\data_out_AC_reg[5]_0 ));
  LUT4 #(
    .INIT(16'hFFEF)) 
    led_i_2
       (.I0(AC_out[2]),
        .I1(AC_out[0]),
        .I2(AC_out[3]),
        .I3(AC_out[1]),
        .O(led_i_2_n_0));
endmodule

module RDM
   (\data_out_AC_reg[4] ,
    Q,
    \data_out_AC_reg[5] ,
    \data_out_AC_reg[6] ,
    \data_out_AC_reg[7] ,
    D,
    \RDM_reg[0]_0 ,
    S,
    \RDM_reg[7]_0 ,
    O,
    ULAop,
    AC_out,
    \address_out_reg[7] ,
    sel,
    carga_PC,
    SR,
    E,
    \RDM_reg[7]_1 ,
    clk_IBUF_BUFG);
  output \data_out_AC_reg[4] ;
  output [7:0]Q;
  output \data_out_AC_reg[5] ;
  output \data_out_AC_reg[6] ;
  output \data_out_AC_reg[7] ;
  output [7:0]D;
  output [0:0]\RDM_reg[0]_0 ;
  output [3:0]S;
  output [3:0]\RDM_reg[7]_0 ;
  input [3:0]O;
  input [1:0]ULAop;
  input [7:0]AC_out;
  input [7:0]\address_out_reg[7] ;
  input sel;
  input carga_PC;
  input [0:0]SR;
  input [0:0]E;
  input [7:0]\RDM_reg[7]_1 ;
  input clk_IBUF_BUFG;

  wire [7:0]AC_out;
  wire [7:0]D;
  wire [0:0]E;
  wire [3:0]O;
  wire [7:0]Q;
  wire [0:0]\RDM_reg[0]_0 ;
  wire [3:0]\RDM_reg[7]_0 ;
  wire [7:0]\RDM_reg[7]_1 ;
  wire [3:0]S;
  wire [0:0]SR;
  wire [1:0]ULAop;
  wire [7:0]\address_out_reg[7] ;
  wire carga_PC;
  wire clk_IBUF_BUFG;
  wire \data_out_AC_reg[4] ;
  wire \data_out_AC_reg[5] ;
  wire \data_out_AC_reg[6] ;
  wire \data_out_AC_reg[7] ;
  wire sel;

  FDRE #(
    .INIT(1'b0)) 
    \RDM_reg[0] 
       (.C(clk_IBUF_BUFG),
        .CE(E),
        .D(\RDM_reg[7]_1 [0]),
        .Q(Q[0]),
        .R(SR));
  FDRE #(
    .INIT(1'b0)) 
    \RDM_reg[1] 
       (.C(clk_IBUF_BUFG),
        .CE(E),
        .D(\RDM_reg[7]_1 [1]),
        .Q(Q[1]),
        .R(SR));
  FDRE #(
    .INIT(1'b0)) 
    \RDM_reg[2] 
       (.C(clk_IBUF_BUFG),
        .CE(E),
        .D(\RDM_reg[7]_1 [2]),
        .Q(Q[2]),
        .R(SR));
  FDRE #(
    .INIT(1'b0)) 
    \RDM_reg[3] 
       (.C(clk_IBUF_BUFG),
        .CE(E),
        .D(\RDM_reg[7]_1 [3]),
        .Q(Q[3]),
        .R(SR));
  FDRE #(
    .INIT(1'b0)) 
    \RDM_reg[4] 
       (.C(clk_IBUF_BUFG),
        .CE(E),
        .D(\RDM_reg[7]_1 [4]),
        .Q(Q[4]),
        .R(SR));
  FDRE #(
    .INIT(1'b0)) 
    \RDM_reg[5] 
       (.C(clk_IBUF_BUFG),
        .CE(E),
        .D(\RDM_reg[7]_1 [5]),
        .Q(Q[5]),
        .R(SR));
  FDRE #(
    .INIT(1'b0)) 
    \RDM_reg[6] 
       (.C(clk_IBUF_BUFG),
        .CE(E),
        .D(\RDM_reg[7]_1 [6]),
        .Q(Q[6]),
        .R(SR));
  FDRE #(
    .INIT(1'b0)) 
    \RDM_reg[7] 
       (.C(clk_IBUF_BUFG),
        .CE(E),
        .D(\RDM_reg[7]_1 [7]),
        .Q(Q[7]),
        .R(SR));
  (* SOFT_HLUTNM = "soft_lutpair0" *) 
  LUT3 #(
    .INIT(8'hAC)) 
    \address_out[0]_i_1 
       (.I0(Q[0]),
        .I1(\address_out_reg[7] [0]),
        .I2(sel),
        .O(D[0]));
  (* SOFT_HLUTNM = "soft_lutpair1" *) 
  LUT3 #(
    .INIT(8'hAC)) 
    \address_out[1]_i_1 
       (.I0(Q[1]),
        .I1(\address_out_reg[7] [1]),
        .I2(sel),
        .O(D[1]));
  (* SOFT_HLUTNM = "soft_lutpair1" *) 
  LUT3 #(
    .INIT(8'hAC)) 
    \address_out[2]_i_1 
       (.I0(Q[2]),
        .I1(\address_out_reg[7] [2]),
        .I2(sel),
        .O(D[2]));
  (* SOFT_HLUTNM = "soft_lutpair2" *) 
  LUT3 #(
    .INIT(8'hAC)) 
    \address_out[3]_i_1 
       (.I0(Q[3]),
        .I1(\address_out_reg[7] [3]),
        .I2(sel),
        .O(D[3]));
  (* SOFT_HLUTNM = "soft_lutpair2" *) 
  LUT3 #(
    .INIT(8'hAC)) 
    \address_out[4]_i_1 
       (.I0(Q[4]),
        .I1(\address_out_reg[7] [4]),
        .I2(sel),
        .O(D[4]));
  (* SOFT_HLUTNM = "soft_lutpair3" *) 
  LUT3 #(
    .INIT(8'hAC)) 
    \address_out[5]_i_1 
       (.I0(Q[5]),
        .I1(\address_out_reg[7] [5]),
        .I2(sel),
        .O(D[5]));
  (* SOFT_HLUTNM = "soft_lutpair3" *) 
  LUT3 #(
    .INIT(8'hAC)) 
    \address_out[6]_i_1 
       (.I0(Q[6]),
        .I1(\address_out_reg[7] [6]),
        .I2(sel),
        .O(D[6]));
  LUT3 #(
    .INIT(8'hAC)) 
    \address_out[7]_i_2 
       (.I0(Q[7]),
        .I1(\address_out_reg[7] [7]),
        .I2(sel),
        .O(D[7]));
  (* SOFT_HLUTNM = "soft_lutpair0" *) 
  LUT3 #(
    .INIT(8'h8B)) 
    \address_out_PC[0]_i_1 
       (.I0(Q[0]),
        .I1(carga_PC),
        .I2(\address_out_reg[7] [0]),
        .O(\RDM_reg[0]_0 ));
  LUT5 #(
    .INIT(32'hBB3FB80C)) 
    \data_out_AC[4]_i_3 
       (.I0(O[0]),
        .I1(ULAop[1]),
        .I2(AC_out[4]),
        .I3(ULAop[0]),
        .I4(Q[4]),
        .O(\data_out_AC_reg[4] ));
  LUT5 #(
    .INIT(32'hBB3FB80C)) 
    \data_out_AC[5]_i_3 
       (.I0(O[1]),
        .I1(ULAop[1]),
        .I2(AC_out[5]),
        .I3(ULAop[0]),
        .I4(Q[5]),
        .O(\data_out_AC_reg[5] ));
  LUT5 #(
    .INIT(32'hBB3FB80C)) 
    \data_out_AC[6]_i_6 
       (.I0(O[2]),
        .I1(ULAop[1]),
        .I2(AC_out[6]),
        .I3(ULAop[0]),
        .I4(Q[6]),
        .O(\data_out_AC_reg[6] ));
  LUT5 #(
    .INIT(32'hBB3FB80C)) 
    \data_out_AC[7]_i_3 
       (.I0(O[3]),
        .I1(ULAop[1]),
        .I2(AC_out[7]),
        .I3(ULAop[0]),
        .I4(Q[7]),
        .O(\data_out_AC_reg[7] ));
  LUT2 #(
    .INIT(4'h9)) 
    i__carry__0_i_1
       (.I0(Q[7]),
        .I1(AC_out[7]),
        .O(\RDM_reg[7]_0 [3]));
  LUT2 #(
    .INIT(4'h9)) 
    i__carry__0_i_2
       (.I0(Q[6]),
        .I1(AC_out[6]),
        .O(\RDM_reg[7]_0 [2]));
  LUT2 #(
    .INIT(4'h9)) 
    i__carry__0_i_3
       (.I0(Q[5]),
        .I1(AC_out[5]),
        .O(\RDM_reg[7]_0 [1]));
  LUT2 #(
    .INIT(4'h9)) 
    i__carry__0_i_4
       (.I0(Q[4]),
        .I1(AC_out[4]),
        .O(\RDM_reg[7]_0 [0]));
  LUT2 #(
    .INIT(4'h9)) 
    i__carry_i_1
       (.I0(Q[3]),
        .I1(AC_out[3]),
        .O(S[3]));
  LUT2 #(
    .INIT(4'h9)) 
    i__carry_i_2
       (.I0(Q[2]),
        .I1(AC_out[2]),
        .O(S[2]));
  LUT2 #(
    .INIT(4'h9)) 
    i__carry_i_3
       (.I0(Q[1]),
        .I1(AC_out[1]),
        .O(S[1]));
  LUT2 #(
    .INIT(4'h9)) 
    i__carry_i_4
       (.I0(Q[0]),
        .I1(AC_out[0]),
        .O(S[0]));
endmodule

module REM
   (SR,
    Q,
    rst_n_IBUF,
    E,
    D,
    clk_IBUF_BUFG);
  output [0:0]SR;
  output [7:0]Q;
  input rst_n_IBUF;
  input [0:0]E;
  input [7:0]D;
  input clk_IBUF_BUFG;

  wire [7:0]D;
  wire [0:0]E;
  wire [7:0]Q;
  wire [0:0]SR;
  wire clk_IBUF_BUFG;
  wire rst_n_IBUF;

  FDRE #(
    .INIT(1'b0)) 
    \address_out_reg[0] 
       (.C(clk_IBUF_BUFG),
        .CE(E),
        .D(D[0]),
        .Q(Q[0]),
        .R(SR));
  FDRE #(
    .INIT(1'b0)) 
    \address_out_reg[1] 
       (.C(clk_IBUF_BUFG),
        .CE(E),
        .D(D[1]),
        .Q(Q[1]),
        .R(SR));
  FDRE #(
    .INIT(1'b0)) 
    \address_out_reg[2] 
       (.C(clk_IBUF_BUFG),
        .CE(E),
        .D(D[2]),
        .Q(Q[2]),
        .R(SR));
  FDRE #(
    .INIT(1'b0)) 
    \address_out_reg[3] 
       (.C(clk_IBUF_BUFG),
        .CE(E),
        .D(D[3]),
        .Q(Q[3]),
        .R(SR));
  FDRE #(
    .INIT(1'b0)) 
    \address_out_reg[4] 
       (.C(clk_IBUF_BUFG),
        .CE(E),
        .D(D[4]),
        .Q(Q[4]),
        .R(SR));
  FDRE #(
    .INIT(1'b0)) 
    \address_out_reg[5] 
       (.C(clk_IBUF_BUFG),
        .CE(E),
        .D(D[5]),
        .Q(Q[5]),
        .R(SR));
  FDRE #(
    .INIT(1'b0)) 
    \address_out_reg[6] 
       (.C(clk_IBUF_BUFG),
        .CE(E),
        .D(D[6]),
        .Q(Q[6]),
        .R(SR));
  FDRE #(
    .INIT(1'b0)) 
    \address_out_reg[7] 
       (.C(clk_IBUF_BUFG),
        .CE(E),
        .D(D[7]),
        .Q(Q[7]),
        .R(SR));
  LUT1 #(
    .INIT(2'h1)) 
    \data_out_AC[6]_i_1 
       (.I0(rst_n_IBUF),
        .O(SR));
endmodule

(* CHECK_LICENSE_TYPE = "blk_mem_gen_0,blk_mem_gen_v8_4_13,{}" *) (* downgradeipidentifiedwarnings = "yes" *) (* x_core_info = "blk_mem_gen_v8_4_13,Vivado 2026.1" *) 
module blk_mem_gen_0
   (clka,
    wea,
    addra,
    dina,
    douta);
  (* x_interface_info = "xilinx.com:interface:bram:1.0 BRAM_PORTA CLK" *) (* x_interface_mode = "slave BRAM_PORTA" *) (* x_interface_parameter = "XIL_INTERFACENAME BRAM_PORTA, MEM_ADDRESS_MODE BYTE_ADDRESS, MEM_SIZE 8192, MEM_WIDTH 32, MEM_ECC NONE, MASTER_TYPE OTHER, READ_LATENCY 1" *) input clka;
  (* x_interface_info = "xilinx.com:interface:bram:1.0 BRAM_PORTA WE" *) input [0:0]wea;
  (* x_interface_info = "xilinx.com:interface:bram:1.0 BRAM_PORTA ADDR" *) input [7:0]addra;
  (* x_interface_info = "xilinx.com:interface:bram:1.0 BRAM_PORTA DIN" *) input [7:0]dina;
  (* x_interface_info = "xilinx.com:interface:bram:1.0 BRAM_PORTA DOUT" *) output [7:0]douta;

  wire [7:0]addra;
  wire clka;
  wire [7:0]dina;
  wire [7:0]douta;
  wire [0:0]wea;
  wire NLW_U0_clkb_UNCONNECTED;
  wire NLW_U0_dbiterr_UNCONNECTED;
  wire NLW_U0_deepsleep_UNCONNECTED;
  wire NLW_U0_eccpipece_UNCONNECTED;
  wire NLW_U0_ena_UNCONNECTED;
  wire NLW_U0_enb_UNCONNECTED;
  wire NLW_U0_injectdbiterr_UNCONNECTED;
  wire NLW_U0_injectsbiterr_UNCONNECTED;
  wire NLW_U0_regcea_UNCONNECTED;
  wire NLW_U0_regceb_UNCONNECTED;
  wire NLW_U0_rsta_UNCONNECTED;
  wire NLW_U0_rsta_busy_UNCONNECTED;
  wire NLW_U0_rstb_UNCONNECTED;
  wire NLW_U0_rstb_busy_UNCONNECTED;
  wire NLW_U0_s_aclk_UNCONNECTED;
  wire NLW_U0_s_aresetn_UNCONNECTED;
  wire NLW_U0_s_axi_arready_UNCONNECTED;
  wire NLW_U0_s_axi_arvalid_UNCONNECTED;
  wire NLW_U0_s_axi_awready_UNCONNECTED;
  wire NLW_U0_s_axi_awvalid_UNCONNECTED;
  wire NLW_U0_s_axi_bready_UNCONNECTED;
  wire NLW_U0_s_axi_bvalid_UNCONNECTED;
  wire NLW_U0_s_axi_dbiterr_UNCONNECTED;
  wire NLW_U0_s_axi_injectdbiterr_UNCONNECTED;
  wire NLW_U0_s_axi_injectsbiterr_UNCONNECTED;
  wire NLW_U0_s_axi_rlast_UNCONNECTED;
  wire NLW_U0_s_axi_rready_UNCONNECTED;
  wire NLW_U0_s_axi_rvalid_UNCONNECTED;
  wire NLW_U0_s_axi_sbiterr_UNCONNECTED;
  wire NLW_U0_s_axi_wlast_UNCONNECTED;
  wire NLW_U0_s_axi_wready_UNCONNECTED;
  wire NLW_U0_s_axi_wvalid_UNCONNECTED;
  wire NLW_U0_sbiterr_UNCONNECTED;
  wire NLW_U0_shutdown_UNCONNECTED;
  wire NLW_U0_sleep_UNCONNECTED;
  wire [7:0]NLW_U0_addrb_UNCONNECTED;
  wire [7:0]NLW_U0_dinb_UNCONNECTED;
  wire [7:0]NLW_U0_doutb_UNCONNECTED;
  wire [7:0]NLW_U0_rdaddrecc_UNCONNECTED;
  wire [31:0]NLW_U0_s_axi_araddr_UNCONNECTED;
  wire [1:0]NLW_U0_s_axi_arburst_UNCONNECTED;
  wire [3:0]NLW_U0_s_axi_arid_UNCONNECTED;
  wire [7:0]NLW_U0_s_axi_arlen_UNCONNECTED;
  wire [2:0]NLW_U0_s_axi_arsize_UNCONNECTED;
  wire [31:0]NLW_U0_s_axi_awaddr_UNCONNECTED;
  wire [1:0]NLW_U0_s_axi_awburst_UNCONNECTED;
  wire [3:0]NLW_U0_s_axi_awid_UNCONNECTED;
  wire [7:0]NLW_U0_s_axi_awlen_UNCONNECTED;
  wire [2:0]NLW_U0_s_axi_awsize_UNCONNECTED;
  wire [3:0]NLW_U0_s_axi_bid_UNCONNECTED;
  wire [1:0]NLW_U0_s_axi_bresp_UNCONNECTED;
  wire [7:0]NLW_U0_s_axi_rdaddrecc_UNCONNECTED;
  wire [7:0]NLW_U0_s_axi_rdata_UNCONNECTED;
  wire [3:0]NLW_U0_s_axi_rid_UNCONNECTED;
  wire [1:0]NLW_U0_s_axi_rresp_UNCONNECTED;
  wire [7:0]NLW_U0_s_axi_wdata_UNCONNECTED;
  wire [0:0]NLW_U0_s_axi_wstrb_UNCONNECTED;
  wire [0:0]NLW_U0_web_UNCONNECTED;

  (* C_ADDRA_WIDTH = "8" *) 
  (* C_ADDRB_WIDTH = "8" *) 
  (* C_ALGORITHM = "1" *) 
  (* C_AXI_ID_WIDTH = "4" *) 
  (* C_AXI_SLAVE_TYPE = "0" *) 
  (* C_AXI_TYPE = "1" *) 
  (* C_BYTE_SIZE = "9" *) 
  (* C_COMMON_CLK = "0" *) 
  (* C_COUNT_18K_BRAM = "1" *) 
  (* C_COUNT_36K_BRAM = "0" *) 
  (* C_CTRL_ECC_ALGO = "NONE" *) 
  (* C_DEFAULT_DATA = "0" *) 
  (* C_DISABLE_WARN_BHV_COLL = "0" *) 
  (* C_DISABLE_WARN_BHV_RANGE = "0" *) 
  (* C_ELABORATION_DIR = "./" *) 
  (* C_ENABLE_32BIT_ADDRESS = "0" *) 
  (* C_EN_DEEPSLEEP_PIN = "0" *) 
  (* C_EN_ECC_PIPE = "0" *) 
  (* C_EN_RDADDRA_CHG = "0" *) 
  (* C_EN_RDADDRB_CHG = "0" *) 
  (* C_EN_SAFETY_CKT = "0" *) 
  (* C_EN_SHUTDOWN_PIN = "0" *) 
  (* C_EN_SLEEP_PIN = "0" *) 
  (* C_EST_POWER_SUMMARY = "Estimated Power for IP     :     2.54005 mW" *) 
  (* C_FAMILY = "artix7" *) 
  (* C_HAS_AXI_ID = "0" *) 
  (* C_HAS_ENA = "0" *) 
  (* C_HAS_ENB = "0" *) 
  (* C_HAS_INJECTERR = "0" *) 
  (* C_HAS_MEM_OUTPUT_REGS_A = "0" *) 
  (* C_HAS_MEM_OUTPUT_REGS_B = "0" *) 
  (* C_HAS_MUX_OUTPUT_REGS_A = "0" *) 
  (* C_HAS_MUX_OUTPUT_REGS_B = "0" *) 
  (* C_HAS_REGCEA = "0" *) 
  (* C_HAS_REGCEB = "0" *) 
  (* C_HAS_RSTA = "0" *) 
  (* C_HAS_RSTB = "0" *) 
  (* C_HAS_SOFTECC_INPUT_REGS_A = "0" *) 
  (* C_HAS_SOFTECC_OUTPUT_REGS_B = "0" *) 
  (* C_INITA_VAL = "0" *) 
  (* C_INITB_VAL = "0" *) 
  (* C_INIT_FILE = "blk_mem_gen_0.mem" *) 
  (* C_INIT_FILE_NAME = "blk_mem_gen_0.mif" *) 
  (* C_INTERFACE_TYPE = "0" *) 
  (* C_LOAD_INIT_FILE = "1" *) 
  (* C_MEMORY_OPTIMIZATION = "1" *) 
  (* C_MEM_TYPE = "0" *) 
  (* C_MUX_PIPELINE_STAGES = "0" *) 
  (* C_PRIM_TYPE = "1" *) 
  (* C_READ_DEPTH_A = "256" *) 
  (* C_READ_DEPTH_B = "256" *) 
  (* C_READ_LATENCY_A = "1" *) 
  (* C_READ_LATENCY_B = "1" *) 
  (* C_READ_WIDTH_A = "8" *) 
  (* C_READ_WIDTH_B = "8" *) 
  (* C_RSTRAM_A = "0" *) 
  (* C_RSTRAM_B = "0" *) 
  (* C_RST_PRIORITY_A = "CE" *) 
  (* C_RST_PRIORITY_B = "CE" *) 
  (* C_SIM_COLLISION_CHECK = "ALL" *) 
  (* C_USE_BRAM_BLOCK = "0" *) 
  (* C_USE_BYTE_WEA = "0" *) 
  (* C_USE_BYTE_WEB = "0" *) 
  (* C_USE_DEFAULT_DATA = "0" *) 
  (* C_USE_ECC = "0" *) 
  (* C_USE_SOFTECC = "0" *) 
  (* C_USE_URAM = "0" *) 
  (* C_WEA_WIDTH = "1" *) 
  (* C_WEB_WIDTH = "1" *) 
  (* C_WRITE_DEPTH_A = "256" *) 
  (* C_WRITE_DEPTH_B = "256" *) 
  (* C_WRITE_MODE_A = "WRITE_FIRST" *) 
  (* C_WRITE_MODE_B = "WRITE_FIRST" *) 
  (* C_WRITE_WIDTH_A = "8" *) 
  (* C_WRITE_WIDTH_B = "8" *) 
  (* C_XDEVICEFAMILY = "artix7" *) 
  (* downgradeipidentifiedwarnings = "yes" *) 
  (* is_du_within_envelope = "true" *) 
  blk_mem_gen_0_blk_mem_gen_v8_4_13 U0
       (.addra(addra),
        .addrb(NLW_U0_addrb_UNCONNECTED[7:0]),
        .clka(clka),
        .clkb(NLW_U0_clkb_UNCONNECTED),
        .dbiterr(NLW_U0_dbiterr_UNCONNECTED),
        .deepsleep(NLW_U0_deepsleep_UNCONNECTED),
        .dina(dina),
        .dinb(NLW_U0_dinb_UNCONNECTED[7:0]),
        .douta(douta),
        .doutb(NLW_U0_doutb_UNCONNECTED[7:0]),
        .eccpipece(NLW_U0_eccpipece_UNCONNECTED),
        .ena(NLW_U0_ena_UNCONNECTED),
        .enb(NLW_U0_enb_UNCONNECTED),
        .injectdbiterr(NLW_U0_injectdbiterr_UNCONNECTED),
        .injectsbiterr(NLW_U0_injectsbiterr_UNCONNECTED),
        .rdaddrecc(NLW_U0_rdaddrecc_UNCONNECTED[7:0]),
        .regcea(NLW_U0_regcea_UNCONNECTED),
        .regceb(NLW_U0_regceb_UNCONNECTED),
        .rsta(NLW_U0_rsta_UNCONNECTED),
        .rsta_busy(NLW_U0_rsta_busy_UNCONNECTED),
        .rstb(NLW_U0_rstb_UNCONNECTED),
        .rstb_busy(NLW_U0_rstb_busy_UNCONNECTED),
        .s_aclk(NLW_U0_s_aclk_UNCONNECTED),
        .s_aresetn(NLW_U0_s_aresetn_UNCONNECTED),
        .s_axi_araddr(NLW_U0_s_axi_araddr_UNCONNECTED[31:0]),
        .s_axi_arburst(NLW_U0_s_axi_arburst_UNCONNECTED[1:0]),
        .s_axi_arid(NLW_U0_s_axi_arid_UNCONNECTED[3:0]),
        .s_axi_arlen(NLW_U0_s_axi_arlen_UNCONNECTED[7:0]),
        .s_axi_arready(NLW_U0_s_axi_arready_UNCONNECTED),
        .s_axi_arsize(NLW_U0_s_axi_arsize_UNCONNECTED[2:0]),
        .s_axi_arvalid(NLW_U0_s_axi_arvalid_UNCONNECTED),
        .s_axi_awaddr(NLW_U0_s_axi_awaddr_UNCONNECTED[31:0]),
        .s_axi_awburst(NLW_U0_s_axi_awburst_UNCONNECTED[1:0]),
        .s_axi_awid(NLW_U0_s_axi_awid_UNCONNECTED[3:0]),
        .s_axi_awlen(NLW_U0_s_axi_awlen_UNCONNECTED[7:0]),
        .s_axi_awready(NLW_U0_s_axi_awready_UNCONNECTED),
        .s_axi_awsize(NLW_U0_s_axi_awsize_UNCONNECTED[2:0]),
        .s_axi_awvalid(NLW_U0_s_axi_awvalid_UNCONNECTED),
        .s_axi_bid(NLW_U0_s_axi_bid_UNCONNECTED[3:0]),
        .s_axi_bready(NLW_U0_s_axi_bready_UNCONNECTED),
        .s_axi_bresp(NLW_U0_s_axi_bresp_UNCONNECTED[1:0]),
        .s_axi_bvalid(NLW_U0_s_axi_bvalid_UNCONNECTED),
        .s_axi_dbiterr(NLW_U0_s_axi_dbiterr_UNCONNECTED),
        .s_axi_injectdbiterr(NLW_U0_s_axi_injectdbiterr_UNCONNECTED),
        .s_axi_injectsbiterr(NLW_U0_s_axi_injectsbiterr_UNCONNECTED),
        .s_axi_rdaddrecc(NLW_U0_s_axi_rdaddrecc_UNCONNECTED[7:0]),
        .s_axi_rdata(NLW_U0_s_axi_rdata_UNCONNECTED[7:0]),
        .s_axi_rid(NLW_U0_s_axi_rid_UNCONNECTED[3:0]),
        .s_axi_rlast(NLW_U0_s_axi_rlast_UNCONNECTED),
        .s_axi_rready(NLW_U0_s_axi_rready_UNCONNECTED),
        .s_axi_rresp(NLW_U0_s_axi_rresp_UNCONNECTED[1:0]),
        .s_axi_rvalid(NLW_U0_s_axi_rvalid_UNCONNECTED),
        .s_axi_sbiterr(NLW_U0_s_axi_sbiterr_UNCONNECTED),
        .s_axi_wdata(NLW_U0_s_axi_wdata_UNCONNECTED[7:0]),
        .s_axi_wlast(NLW_U0_s_axi_wlast_UNCONNECTED),
        .s_axi_wready(NLW_U0_s_axi_wready_UNCONNECTED),
        .s_axi_wstrb(NLW_U0_s_axi_wstrb_UNCONNECTED[0]),
        .s_axi_wvalid(NLW_U0_s_axi_wvalid_UNCONNECTED),
        .sbiterr(NLW_U0_sbiterr_UNCONNECTED),
        .shutdown(NLW_U0_shutdown_UNCONNECTED),
        .sleep(NLW_U0_sleep_UNCONNECTED),
        .wea(wea),
        .web(NLW_U0_web_UNCONNECTED[0]));
endmodule

module controler
   (Z_i_3,
    D,
    \reg_out_reg[3] ,
    p_0_in,
    E,
    carga_PC,
    \reg_out_reg[3]_0 ,
    \reg_out_reg[3]_1 ,
    sel,
    \instruction_reg_reg[0]_0 ,
    read,
    wea,
    \data_out_AC_reg[4] ,
    \data_out_AC_reg[5] ,
    \data_out_AC_reg[6] ,
    \data_out_AC_reg[7] ,
    O,
    AC_out,
    Q,
    data1,
    rst_n_IBUF,
    Z,
    clk_IBUF_BUFG,
    SR);
  output Z_i_3;
  output [6:0]D;
  output [1:0]\reg_out_reg[3] ;
  output p_0_in;
  output [0:0]E;
  output carga_PC;
  output [0:0]\reg_out_reg[3]_0 ;
  output [0:0]\reg_out_reg[3]_1 ;
  output sel;
  output [0:0]\instruction_reg_reg[0]_0 ;
  output read;
  output [0:0]wea;
  input \data_out_AC_reg[4] ;
  input \data_out_AC_reg[5] ;
  input \data_out_AC_reg[6] ;
  input \data_out_AC_reg[7] ;
  input [3:0]O;
  input [7:0]AC_out;
  input [7:0]Q;
  input [7:0]data1;
  input rst_n_IBUF;
  input Z;
  input clk_IBUF_BUFG;
  input [0:0]SR;

  wire [7:0]AC_out;
  wire [6:0]D;
  wire [0:0]E;
  wire JUMP__3;
  wire MEM__0;
  wire [3:0]O;
  wire [7:0]Q;
  wire [0:0]SR;
  wire Z;
  wire Z_i_3;
  wire carga_PC;
  wire carga_REM2__0;
  wire clk_IBUF_BUFG;
  wire [7:0]data1;
  wire \data_out_AC_reg[4] ;
  wire \data_out_AC_reg[5] ;
  wire \data_out_AC_reg[6] ;
  wire \data_out_AC_reg[7] ;
  wire incre_PC1__2;
  wire [3:0]instruction_reg;
  wire [0:0]\instruction_reg_reg[0]_0 ;
  wire p_0_in;
  wire read;
  wire read1__3;
  wire [1:0]\reg_out_reg[3] ;
  wire [0:0]\reg_out_reg[3]_0 ;
  wire [0:0]\reg_out_reg[3]_1 ;
  wire rst_n_IBUF;
  wire sel;
  wire [2:2]time_reg_;
  wire [0:0]wea;

  LUT4 #(
    .INIT(16'h3212)) 
    \RDM[7]_i_4 
       (.I0(instruction_reg[1]),
        .I1(instruction_reg[3]),
        .I2(instruction_reg[2]),
        .I3(instruction_reg[0]),
        .O(read1__3));
  LUT6 #(
    .INIT(64'h00F00AFF00FFCFF0)) 
    \address_out[7]_i_3 
       (.I0(Z),
        .I1(AC_out[7]),
        .I2(instruction_reg[0]),
        .I3(instruction_reg[3]),
        .I4(instruction_reg[2]),
        .I5(instruction_reg[1]),
        .O(carga_REM2__0));
  LUT6 #(
    .INIT(64'h0000050003000000)) 
    \address_out_PC[7]_i_4 
       (.I0(AC_out[7]),
        .I1(Z),
        .I2(instruction_reg[2]),
        .I3(instruction_reg[3]),
        .I4(instruction_reg[1]),
        .I5(instruction_reg[0]),
        .O(incre_PC1__2));
  LUT4 #(
    .INIT(16'h0F06)) 
    \address_out_PC[7]_i_5 
       (.I0(instruction_reg[1]),
        .I1(instruction_reg[2]),
        .I2(instruction_reg[3]),
        .I3(instruction_reg[0]),
        .O(MEM__0));
  LUT6 #(
    .INIT(64'h002000F000200030)) 
    \address_out_PC[7]_i_7 
       (.I0(AC_out[7]),
        .I1(instruction_reg[1]),
        .I2(instruction_reg[3]),
        .I3(instruction_reg[2]),
        .I4(instruction_reg[0]),
        .I5(Z),
        .O(JUMP__3));
  FDRE #(
    .INIT(1'b0)) 
    \instruction_reg_reg[0] 
       (.C(clk_IBUF_BUFG),
        .CE(time_reg_),
        .D(Q[4]),
        .Q(instruction_reg[0]),
        .R(SR));
  FDRE #(
    .INIT(1'b0)) 
    \instruction_reg_reg[1] 
       (.C(clk_IBUF_BUFG),
        .CE(time_reg_),
        .D(Q[5]),
        .Q(instruction_reg[1]),
        .R(SR));
  FDRE #(
    .INIT(1'b0)) 
    \instruction_reg_reg[2] 
       (.C(clk_IBUF_BUFG),
        .CE(time_reg_),
        .D(Q[6]),
        .Q(instruction_reg[2]),
        .R(SR));
  FDRE #(
    .INIT(1'b0)) 
    \instruction_reg_reg[3] 
       (.C(clk_IBUF_BUFG),
        .CE(time_reg_),
        .D(Q[7]),
        .Q(instruction_reg[3]),
        .R(SR));
  time_reg time_reg_inst
       (.AC_out(AC_out),
        .D(D),
        .E(time_reg_),
        .JUMP__3(JUMP__3),
        .MEM__0(MEM__0),
        .O(O),
        .Q(instruction_reg),
        .Z(Z),
        .Z_i_3_0(Z_i_3),
        .carga_PC(carga_PC),
        .carga_REM2__0(carga_REM2__0),
        .clk_IBUF_BUFG(clk_IBUF_BUFG),
        .data1(data1),
        .\data_out_AC_reg[4] (\data_out_AC_reg[4] ),
        .\data_out_AC_reg[5] (\data_out_AC_reg[5] ),
        .\data_out_AC_reg[6] (\data_out_AC_reg[6] ),
        .\data_out_AC_reg[7] (\data_out_AC_reg[7] ),
        .\data_out_AC_reg[7]_0 (Q),
        .incre_PC1__2(incre_PC1__2),
        .\instruction_reg_reg[0] (\reg_out_reg[3] [0]),
        .\instruction_reg_reg[0]_0 (\instruction_reg_reg[0]_0 ),
        .p_0_in(p_0_in),
        .read(read),
        .read1__3(read1__3),
        .\reg_out_reg[3]_0 (\reg_out_reg[3] [1]),
        .\reg_out_reg[3]_1 (E),
        .\reg_out_reg[3]_2 (\reg_out_reg[3]_0 ),
        .\reg_out_reg[3]_3 (\reg_out_reg[3]_1 ),
        .rst_n_IBUF(rst_n_IBUF),
        .sel(sel),
        .wea(wea));
endmodule

module memory
   (\data_out_AC_reg[7] ,
    wea,
    Q,
    \RDM_reg[7] ,
    AC_out,
    read,
    clk_IBUF_BUFG);
  output [7:0]\data_out_AC_reg[7] ;
  input [0:0]wea;
  input [7:0]Q;
  input [7:0]\RDM_reg[7] ;
  input [7:0]AC_out;
  input read;
  input clk_IBUF_BUFG;

  wire [7:0]AC_out;
  wire [7:0]Q;
  wire [7:0]\RDM_reg[7] ;
  wire clk_IBUF_BUFG;
  wire [7:0]\data_out_AC_reg[7] ;
  wire [7:0]mem_data_out;
  wire read;
  wire [0:0]wea;

  (* SOFT_HLUTNM = "soft_lutpair6" *) 
  LUT3 #(
    .INIT(8'hAC)) 
    \RDM[0]_i_1 
       (.I0(mem_data_out[0]),
        .I1(AC_out[0]),
        .I2(read),
        .O(\data_out_AC_reg[7] [0]));
  (* SOFT_HLUTNM = "soft_lutpair6" *) 
  LUT3 #(
    .INIT(8'hAC)) 
    \RDM[1]_i_1 
       (.I0(mem_data_out[1]),
        .I1(AC_out[1]),
        .I2(read),
        .O(\data_out_AC_reg[7] [1]));
  (* SOFT_HLUTNM = "soft_lutpair7" *) 
  LUT3 #(
    .INIT(8'hAC)) 
    \RDM[2]_i_1 
       (.I0(mem_data_out[2]),
        .I1(AC_out[2]),
        .I2(read),
        .O(\data_out_AC_reg[7] [2]));
  (* SOFT_HLUTNM = "soft_lutpair7" *) 
  LUT3 #(
    .INIT(8'hAC)) 
    \RDM[3]_i_1 
       (.I0(mem_data_out[3]),
        .I1(AC_out[3]),
        .I2(read),
        .O(\data_out_AC_reg[7] [3]));
  (* SOFT_HLUTNM = "soft_lutpair8" *) 
  LUT3 #(
    .INIT(8'hAC)) 
    \RDM[4]_i_1 
       (.I0(mem_data_out[4]),
        .I1(AC_out[4]),
        .I2(read),
        .O(\data_out_AC_reg[7] [4]));
  (* SOFT_HLUTNM = "soft_lutpair8" *) 
  LUT3 #(
    .INIT(8'hAC)) 
    \RDM[5]_i_1 
       (.I0(mem_data_out[5]),
        .I1(AC_out[5]),
        .I2(read),
        .O(\data_out_AC_reg[7] [5]));
  (* SOFT_HLUTNM = "soft_lutpair9" *) 
  LUT3 #(
    .INIT(8'hAC)) 
    \RDM[6]_i_1 
       (.I0(mem_data_out[6]),
        .I1(AC_out[6]),
        .I2(read),
        .O(\data_out_AC_reg[7] [6]));
  (* SOFT_HLUTNM = "soft_lutpair9" *) 
  LUT3 #(
    .INIT(8'hAC)) 
    \RDM[7]_i_2 
       (.I0(mem_data_out[7]),
        .I1(AC_out[7]),
        .I2(read),
        .O(\data_out_AC_reg[7] [7]));
  (* CHECK_LICENSE_TYPE = "blk_mem_gen_0,blk_mem_gen_v8_4_13,{}" *) 
  (* IMPORTED_FROM = "/home/aluno/njr/CI-inovador/intro-hdl/neander-v3/vivado/NEANDER/NEANDER.gen/sources_1/ip/blk_mem_gen_0/blk_mem_gen_0.dcp" *) 
  (* IMPORTED_TYPE = "CHECKPOINT" *) 
  (* IS_IMPORTED *) 
  (* downgradeipidentifiedwarnings = "yes" *) 
  (* x_core_info = "blk_mem_gen_v8_4_13,Vivado 2026.1" *) 
  blk_mem_gen_0 bram_inst
       (.addra(Q),
        .clka(clk_IBUF_BUFG),
        .dina(\RDM_reg[7] ),
        .douta(mem_data_out),
        .wea(wea));
endmodule

module pc
   (\address_out_PC_reg[7]_0 ,
    D,
    Q,
    carga_PC,
    SR,
    E,
    clk_IBUF_BUFG);
  output [7:0]\address_out_PC_reg[7]_0 ;
  input [0:0]D;
  input [6:0]Q;
  input carga_PC;
  input [0:0]SR;
  input [0:0]E;
  input clk_IBUF_BUFG;

  wire [0:0]D;
  wire [0:0]E;
  wire [6:0]Q;
  wire [0:0]SR;
  wire \address_out_PC[4]_i_2_n_0 ;
  wire \address_out_PC[5]_i_2_n_0 ;
  wire \address_out_PC[7]_i_6_n_0 ;
  wire [7:0]\address_out_PC_reg[7]_0 ;
  wire carga_PC;
  wire clk_IBUF_BUFG;
  wire [7:1]p_0_in__0;

  LUT4 #(
    .INIT(16'h8BB8)) 
    \address_out_PC[1]_i_1 
       (.I0(Q[0]),
        .I1(carga_PC),
        .I2(\address_out_PC_reg[7]_0 [0]),
        .I3(\address_out_PC_reg[7]_0 [1]),
        .O(p_0_in__0[1]));
  LUT5 #(
    .INIT(32'h8BBBB888)) 
    \address_out_PC[2]_i_1 
       (.I0(Q[1]),
        .I1(carga_PC),
        .I2(\address_out_PC_reg[7]_0 [0]),
        .I3(\address_out_PC_reg[7]_0 [1]),
        .I4(\address_out_PC_reg[7]_0 [2]),
        .O(p_0_in__0[2]));
  (* \PinAttr:I3:HOLD_DETOUR  = "149" *) 
  LUT6 #(
    .INIT(64'h8BBBBBBBB8888888)) 
    \address_out_PC[3]_i_1 
       (.I0(Q[2]),
        .I1(carga_PC),
        .I2(\address_out_PC_reg[7]_0 [1]),
        .I3(\address_out_PC_reg[7]_0 [0]),
        .I4(\address_out_PC_reg[7]_0 [2]),
        .I5(\address_out_PC_reg[7]_0 [3]),
        .O(p_0_in__0[3]));
  LUT4 #(
    .INIT(16'h8BB8)) 
    \address_out_PC[4]_i_1 
       (.I0(Q[3]),
        .I1(carga_PC),
        .I2(\address_out_PC[4]_i_2_n_0 ),
        .I3(\address_out_PC_reg[7]_0 [4]),
        .O(p_0_in__0[4]));
  LUT4 #(
    .INIT(16'h8000)) 
    \address_out_PC[4]_i_2 
       (.I0(\address_out_PC_reg[7]_0 [3]),
        .I1(\address_out_PC_reg[7]_0 [1]),
        .I2(\address_out_PC_reg[7]_0 [0]),
        .I3(\address_out_PC_reg[7]_0 [2]),
        .O(\address_out_PC[4]_i_2_n_0 ));
  LUT4 #(
    .INIT(16'h8BB8)) 
    \address_out_PC[5]_i_1 
       (.I0(Q[4]),
        .I1(carga_PC),
        .I2(\address_out_PC[5]_i_2_n_0 ),
        .I3(\address_out_PC_reg[7]_0 [5]),
        .O(p_0_in__0[5]));
  LUT5 #(
    .INIT(32'h80000000)) 
    \address_out_PC[5]_i_2 
       (.I0(\address_out_PC_reg[7]_0 [4]),
        .I1(\address_out_PC_reg[7]_0 [2]),
        .I2(\address_out_PC_reg[7]_0 [0]),
        .I3(\address_out_PC_reg[7]_0 [1]),
        .I4(\address_out_PC_reg[7]_0 [3]),
        .O(\address_out_PC[5]_i_2_n_0 ));
  LUT4 #(
    .INIT(16'h8BB8)) 
    \address_out_PC[6]_i_1 
       (.I0(Q[5]),
        .I1(carga_PC),
        .I2(\address_out_PC[7]_i_6_n_0 ),
        .I3(\address_out_PC_reg[7]_0 [6]),
        .O(p_0_in__0[6]));
  LUT5 #(
    .INIT(32'h8BBBB888)) 
    \address_out_PC[7]_i_2 
       (.I0(Q[6]),
        .I1(carga_PC),
        .I2(\address_out_PC[7]_i_6_n_0 ),
        .I3(\address_out_PC_reg[7]_0 [6]),
        .I4(\address_out_PC_reg[7]_0 [7]),
        .O(p_0_in__0[7]));
  LUT6 #(
    .INIT(64'h8000000000000000)) 
    \address_out_PC[7]_i_6 
       (.I0(\address_out_PC_reg[7]_0 [5]),
        .I1(\address_out_PC_reg[7]_0 [3]),
        .I2(\address_out_PC_reg[7]_0 [1]),
        .I3(\address_out_PC_reg[7]_0 [0]),
        .I4(\address_out_PC_reg[7]_0 [2]),
        .I5(\address_out_PC_reg[7]_0 [4]),
        .O(\address_out_PC[7]_i_6_n_0 ));
  FDRE #(
    .INIT(1'b0)) 
    \address_out_PC_reg[0] 
       (.C(clk_IBUF_BUFG),
        .CE(E),
        .D(D),
        .Q(\address_out_PC_reg[7]_0 [0]),
        .R(SR));
  FDRE #(
    .INIT(1'b0)) 
    \address_out_PC_reg[1] 
       (.C(clk_IBUF_BUFG),
        .CE(E),
        .D(p_0_in__0[1]),
        .Q(\address_out_PC_reg[7]_0 [1]),
        .R(SR));
  FDRE #(
    .INIT(1'b0)) 
    \address_out_PC_reg[2] 
       (.C(clk_IBUF_BUFG),
        .CE(E),
        .D(p_0_in__0[2]),
        .Q(\address_out_PC_reg[7]_0 [2]),
        .R(SR));
  FDRE #(
    .INIT(1'b0)) 
    \address_out_PC_reg[3] 
       (.C(clk_IBUF_BUFG),
        .CE(E),
        .D(p_0_in__0[3]),
        .Q(\address_out_PC_reg[7]_0 [3]),
        .R(SR));
  FDRE #(
    .INIT(1'b0)) 
    \address_out_PC_reg[4] 
       (.C(clk_IBUF_BUFG),
        .CE(E),
        .D(p_0_in__0[4]),
        .Q(\address_out_PC_reg[7]_0 [4]),
        .R(SR));
  FDRE #(
    .INIT(1'b0)) 
    \address_out_PC_reg[5] 
       (.C(clk_IBUF_BUFG),
        .CE(E),
        .D(p_0_in__0[5]),
        .Q(\address_out_PC_reg[7]_0 [5]),
        .R(SR));
  FDRE #(
    .INIT(1'b0)) 
    \address_out_PC_reg[6] 
       (.C(clk_IBUF_BUFG),
        .CE(E),
        .D(p_0_in__0[6]),
        .Q(\address_out_PC_reg[7]_0 [6]),
        .R(SR));
  FDRE #(
    .INIT(1'b0)) 
    \address_out_PC_reg[7] 
       (.C(clk_IBUF_BUFG),
        .CE(E),
        .D(p_0_in__0[7]),
        .Q(\address_out_PC_reg[7]_0 [7]),
        .R(SR));
endmodule

module time_reg
   (Z_i_3_0,
    D,
    p_0_in,
    E,
    \reg_out_reg[3]_0 ,
    \instruction_reg_reg[0] ,
    \reg_out_reg[3]_1 ,
    carga_PC,
    \reg_out_reg[3]_2 ,
    \reg_out_reg[3]_3 ,
    sel,
    \instruction_reg_reg[0]_0 ,
    read,
    wea,
    \data_out_AC_reg[4] ,
    \data_out_AC_reg[5] ,
    \data_out_AC_reg[6] ,
    \data_out_AC_reg[7] ,
    Q,
    O,
    AC_out,
    \data_out_AC_reg[7]_0 ,
    data1,
    rst_n_IBUF,
    MEM__0,
    incre_PC1__2,
    carga_REM2__0,
    read1__3,
    JUMP__3,
    Z,
    clk_IBUF_BUFG);
  output Z_i_3_0;
  output [6:0]D;
  output p_0_in;
  output [0:0]E;
  output \reg_out_reg[3]_0 ;
  output \instruction_reg_reg[0] ;
  output [0:0]\reg_out_reg[3]_1 ;
  output carga_PC;
  output [0:0]\reg_out_reg[3]_2 ;
  output [0:0]\reg_out_reg[3]_3 ;
  output sel;
  output [0:0]\instruction_reg_reg[0]_0 ;
  output read;
  output [0:0]wea;
  input \data_out_AC_reg[4] ;
  input \data_out_AC_reg[5] ;
  input \data_out_AC_reg[6] ;
  input \data_out_AC_reg[7] ;
  input [3:0]Q;
  input [3:0]O;
  input [7:0]AC_out;
  input [7:0]\data_out_AC_reg[7]_0 ;
  input [7:0]data1;
  input rst_n_IBUF;
  input MEM__0;
  input incre_PC1__2;
  input carga_REM2__0;
  input read1__3;
  input JUMP__3;
  input Z;
  input clk_IBUF_BUFG;

  wire [7:0]AC_out;
  wire [6:0]D;
  wire [0:0]E;
  wire JUMP__3;
  wire MEM__0;
  wire [3:0]O;
  wire [3:0]Q;
  wire [0:0]ULAop;
  wire Z;
  wire Z_i_2_n_0;
  wire Z_i_3_0;
  wire Z_i_3_n_0;
  wire carga_PC;
  wire carga_REM2__0;
  wire clk_IBUF_BUFG;
  wire [7:0]data1;
  wire \data_out_AC[0]_i_2_n_0 ;
  wire \data_out_AC[0]_i_3_n_0 ;
  wire \data_out_AC[1]_i_2_n_0 ;
  wire \data_out_AC[1]_i_3_n_0 ;
  wire \data_out_AC[2]_i_2_n_0 ;
  wire \data_out_AC[2]_i_3_n_0 ;
  wire \data_out_AC[3]_i_2_n_0 ;
  wire \data_out_AC[3]_i_3_n_0 ;
  wire \data_out_AC[4]_i_2_n_0 ;
  wire \data_out_AC[5]_i_2_n_0 ;
  wire \data_out_AC[6]_i_5_n_0 ;
  wire \data_out_AC[7]_i_2_n_0 ;
  wire \data_out_AC_reg[4] ;
  wire \data_out_AC_reg[5] ;
  wire \data_out_AC_reg[6] ;
  wire \data_out_AC_reg[7] ;
  wire [7:0]\data_out_AC_reg[7]_0 ;
  wire goto3;
  wire goto__6;
  wire incre_PC1__2;
  wire \instruction_reg_reg[0] ;
  wire [0:0]\instruction_reg_reg[0]_0 ;
  wire p_0_in;
  wire read;
  wire read1__3;
  wire \reg_out[0]_i_1_n_0 ;
  wire \reg_out[7]_i_1_n_0 ;
  wire \reg_out[7]_i_2_n_0 ;
  wire \reg_out_reg[3]_0 ;
  wire [0:0]\reg_out_reg[3]_1 ;
  wire [0:0]\reg_out_reg[3]_2 ;
  wire [0:0]\reg_out_reg[3]_3 ;
  wire rst_n_IBUF;
  wire sel;
  wire [7:0]time_reg_;
  wire [0:0]wea;

  LUT6 #(
    .INIT(64'hAAAAAAAEAAAAAAAA)) 
    \RDM[7]_i_1 
       (.I0(read),
        .I1(Q[0]),
        .I2(Q[3]),
        .I3(Q[2]),
        .I4(Q[1]),
        .I5(time_reg_[6]),
        .O(\instruction_reg_reg[0]_0 ));
  LUT5 #(
    .INIT(32'hFFF8F8F8)) 
    \RDM[7]_i_3 
       (.I0(read1__3),
        .I1(time_reg_[6]),
        .I2(time_reg_[1]),
        .I3(time_reg_[4]),
        .I4(carga_REM2__0),
        .O(read));
  LUT6 #(
    .INIT(64'h0000000000000001)) 
    Z_i_1
       (.I0(D[2]),
        .I1(D[3]),
        .I2(D[0]),
        .I3(D[1]),
        .I4(Z_i_2_n_0),
        .I5(Z_i_3_n_0),
        .O(Z_i_3_0));
  LUT5 #(
    .INIT(32'hFFFACCFA)) 
    Z_i_2
       (.I0(\data_out_AC[6]_i_5_n_0 ),
        .I1(\data_out_AC_reg[6] ),
        .I2(\data_out_AC[7]_i_2_n_0 ),
        .I3(ULAop),
        .I4(\data_out_AC_reg[7] ),
        .O(Z_i_2_n_0));
  LUT5 #(
    .INIT(32'hFFFACCFA)) 
    Z_i_3
       (.I0(\data_out_AC[4]_i_2_n_0 ),
        .I1(\data_out_AC_reg[4] ),
        .I2(\data_out_AC[5]_i_2_n_0 ),
        .I3(ULAop),
        .I4(\data_out_AC_reg[5] ),
        .O(Z_i_3_n_0));
  LUT4 #(
    .INIT(16'hFFF8)) 
    \address_out[7]_i_1 
       (.I0(carga_REM2__0),
        .I1(time_reg_[3]),
        .I2(sel),
        .I3(time_reg_[0]),
        .O(\reg_out_reg[3]_3 ));
  LUT5 #(
    .INIT(32'h080A0A08)) 
    \address_out[7]_i_4 
       (.I0(time_reg_[5]),
        .I1(Q[0]),
        .I2(Q[3]),
        .I3(Q[2]),
        .I4(Q[1]),
        .O(sel));
  LUT6 #(
    .INIT(64'hFFFFFFEAFFEAFFEA)) 
    \address_out_PC[7]_i_1 
       (.I0(carga_PC),
        .I1(incre_PC1__2),
        .I2(time_reg_[3]),
        .I3(time_reg_[1]),
        .I4(time_reg_[4]),
        .I5(MEM__0),
        .O(\reg_out_reg[3]_2 ));
  LUT2 #(
    .INIT(4'h8)) 
    \address_out_PC[7]_i_3 
       (.I0(time_reg_[5]),
        .I1(JUMP__3),
        .O(carga_PC));
  LUT5 #(
    .INIT(32'h00020000)) 
    bram_inst_i_2
       (.I0(time_reg_[7]),
        .I1(Q[1]),
        .I2(Q[2]),
        .I3(Q[3]),
        .I4(Q[0]),
        .O(wea));
  LUT5 #(
    .INIT(32'hFCBB3000)) 
    \data_out_AC[0]_i_2 
       (.I0(\data_out_AC_reg[7]_0 [0]),
        .I1(\reg_out_reg[3]_0 ),
        .I2(data1[0]),
        .I3(\instruction_reg_reg[0] ),
        .I4(AC_out[0]),
        .O(\data_out_AC[0]_i_2_n_0 ));
  LUT5 #(
    .INIT(32'hBB3FB80C)) 
    \data_out_AC[0]_i_3 
       (.I0(O[0]),
        .I1(\reg_out_reg[3]_0 ),
        .I2(AC_out[0]),
        .I3(\instruction_reg_reg[0] ),
        .I4(\data_out_AC_reg[7]_0 [0]),
        .O(\data_out_AC[0]_i_3_n_0 ));
  LUT5 #(
    .INIT(32'hFCBB3000)) 
    \data_out_AC[1]_i_2 
       (.I0(\data_out_AC_reg[7]_0 [1]),
        .I1(\reg_out_reg[3]_0 ),
        .I2(data1[1]),
        .I3(\instruction_reg_reg[0] ),
        .I4(AC_out[1]),
        .O(\data_out_AC[1]_i_2_n_0 ));
  LUT5 #(
    .INIT(32'hBB3FB80C)) 
    \data_out_AC[1]_i_3 
       (.I0(O[1]),
        .I1(\reg_out_reg[3]_0 ),
        .I2(AC_out[1]),
        .I3(\instruction_reg_reg[0] ),
        .I4(\data_out_AC_reg[7]_0 [1]),
        .O(\data_out_AC[1]_i_3_n_0 ));
  LUT5 #(
    .INIT(32'hFCBB3000)) 
    \data_out_AC[2]_i_2 
       (.I0(\data_out_AC_reg[7]_0 [2]),
        .I1(\reg_out_reg[3]_0 ),
        .I2(data1[2]),
        .I3(\instruction_reg_reg[0] ),
        .I4(AC_out[2]),
        .O(\data_out_AC[2]_i_2_n_0 ));
  LUT5 #(
    .INIT(32'hBB3FB80C)) 
    \data_out_AC[2]_i_3 
       (.I0(O[2]),
        .I1(\reg_out_reg[3]_0 ),
        .I2(AC_out[2]),
        .I3(\instruction_reg_reg[0] ),
        .I4(\data_out_AC_reg[7]_0 [2]),
        .O(\data_out_AC[2]_i_3_n_0 ));
  LUT5 #(
    .INIT(32'hFCBB3000)) 
    \data_out_AC[3]_i_2 
       (.I0(\data_out_AC_reg[7]_0 [3]),
        .I1(\reg_out_reg[3]_0 ),
        .I2(data1[3]),
        .I3(\instruction_reg_reg[0] ),
        .I4(AC_out[3]),
        .O(\data_out_AC[3]_i_2_n_0 ));
  LUT5 #(
    .INIT(32'hBB3FB80C)) 
    \data_out_AC[3]_i_3 
       (.I0(O[3]),
        .I1(\reg_out_reg[3]_0 ),
        .I2(AC_out[3]),
        .I3(\instruction_reg_reg[0] ),
        .I4(\data_out_AC_reg[7]_0 [3]),
        .O(\data_out_AC[3]_i_3_n_0 ));
  LUT5 #(
    .INIT(32'hFCBB3000)) 
    \data_out_AC[4]_i_2 
       (.I0(\data_out_AC_reg[7]_0 [4]),
        .I1(\reg_out_reg[3]_0 ),
        .I2(data1[4]),
        .I3(\instruction_reg_reg[0] ),
        .I4(AC_out[4]),
        .O(\data_out_AC[4]_i_2_n_0 ));
  LUT5 #(
    .INIT(32'hFCBB3000)) 
    \data_out_AC[5]_i_2 
       (.I0(\data_out_AC_reg[7]_0 [5]),
        .I1(\reg_out_reg[3]_0 ),
        .I2(data1[5]),
        .I3(\instruction_reg_reg[0] ),
        .I4(AC_out[5]),
        .O(\data_out_AC[5]_i_2_n_0 ));
  LUT6 #(
    .INIT(64'h0F0C0B0C00000800)) 
    \data_out_AC[6]_i_2 
       (.I0(time_reg_[3]),
        .I1(Q[1]),
        .I2(Q[3]),
        .I3(Q[2]),
        .I4(Q[0]),
        .I5(time_reg_[7]),
        .O(\reg_out_reg[3]_1 ));
  LUT6 #(
    .INIT(64'h00E3003000200000)) 
    \data_out_AC[6]_i_4 
       (.I0(time_reg_[3]),
        .I1(Q[0]),
        .I2(Q[2]),
        .I3(Q[3]),
        .I4(Q[1]),
        .I5(time_reg_[7]),
        .O(ULAop));
  LUT5 #(
    .INIT(32'hFCBB3000)) 
    \data_out_AC[6]_i_5 
       (.I0(\data_out_AC_reg[7]_0 [6]),
        .I1(\reg_out_reg[3]_0 ),
        .I2(data1[6]),
        .I3(\instruction_reg_reg[0] ),
        .I4(AC_out[6]),
        .O(\data_out_AC[6]_i_5_n_0 ));
  LUT6 #(
    .INIT(64'h0C000C000A000000)) 
    \data_out_AC[6]_i_7 
       (.I0(time_reg_[3]),
        .I1(time_reg_[7]),
        .I2(Q[3]),
        .I3(Q[2]),
        .I4(Q[1]),
        .I5(Q[0]),
        .O(\reg_out_reg[3]_0 ));
  LUT5 #(
    .INIT(32'h00980000)) 
    \data_out_AC[6]_i_8 
       (.I0(Q[0]),
        .I1(Q[1]),
        .I2(Q[2]),
        .I3(Q[3]),
        .I4(time_reg_[7]),
        .O(\instruction_reg_reg[0] ));
  LUT5 #(
    .INIT(32'hFCBB3000)) 
    \data_out_AC[7]_i_2 
       (.I0(\data_out_AC_reg[7]_0 [7]),
        .I1(\reg_out_reg[3]_0 ),
        .I2(data1[7]),
        .I3(\instruction_reg_reg[0] ),
        .I4(AC_out[7]),
        .O(\data_out_AC[7]_i_2_n_0 ));
  MUXF7 \data_out_AC_reg[0]_i_1 
       (.I0(\data_out_AC[0]_i_2_n_0 ),
        .I1(\data_out_AC[0]_i_3_n_0 ),
        .O(D[0]),
        .S(ULAop));
  MUXF7 \data_out_AC_reg[1]_i_1 
       (.I0(\data_out_AC[1]_i_2_n_0 ),
        .I1(\data_out_AC[1]_i_3_n_0 ),
        .O(D[1]),
        .S(ULAop));
  MUXF7 \data_out_AC_reg[2]_i_1 
       (.I0(\data_out_AC[2]_i_2_n_0 ),
        .I1(\data_out_AC[2]_i_3_n_0 ),
        .O(D[2]),
        .S(ULAop));
  MUXF7 \data_out_AC_reg[3]_i_1 
       (.I0(\data_out_AC[3]_i_2_n_0 ),
        .I1(\data_out_AC[3]_i_3_n_0 ),
        .O(D[3]),
        .S(ULAop));
  MUXF7 \data_out_AC_reg[4]_i_1 
       (.I0(\data_out_AC[4]_i_2_n_0 ),
        .I1(\data_out_AC_reg[4] ),
        .O(D[4]),
        .S(ULAop));
  MUXF7 \data_out_AC_reg[5]_i_1 
       (.I0(\data_out_AC[5]_i_2_n_0 ),
        .I1(\data_out_AC_reg[5] ),
        .O(D[5]),
        .S(ULAop));
  MUXF7 \data_out_AC_reg[6]_i_3 
       (.I0(\data_out_AC[6]_i_5_n_0 ),
        .I1(\data_out_AC_reg[6] ),
        .O(D[6]),
        .S(ULAop));
  MUXF7 \data_out_AC_reg[7]_i_1 
       (.I0(\data_out_AC[7]_i_2_n_0 ),
        .I1(\data_out_AC_reg[7] ),
        .O(p_0_in),
        .S(ULAop));
  LUT4 #(
    .INIT(16'hEFE0)) 
    \reg_out[0]_i_1 
       (.I0(goto__6),
        .I1(time_reg_[7]),
        .I2(\reg_out[7]_i_2_n_0 ),
        .I3(time_reg_[0]),
        .O(\reg_out[0]_i_1_n_0 ));
  LUT2 #(
    .INIT(4'h8)) 
    \reg_out[7]_i_1 
       (.I0(goto__6),
        .I1(\reg_out[7]_i_2_n_0 ),
        .O(\reg_out[7]_i_1_n_0 ));
  LUT6 #(
    .INIT(64'h7FFFFFFFFFFFFFFF)) 
    \reg_out[7]_i_2 
       (.I0(time_reg_[3]),
        .I1(Q[1]),
        .I2(Q[0]),
        .I3(Q[2]),
        .I4(Q[3]),
        .I5(rst_n_IBUF),
        .O(\reg_out[7]_i_2_n_0 ));
  LUT6 #(
    .INIT(64'hFFFFEAFFEAFFEAFF)) 
    \reg_out[7]_i_3 
       (.I0(carga_PC),
        .I1(time_reg_[3]),
        .I2(goto3),
        .I3(rst_n_IBUF),
        .I4(time_reg_[7]),
        .I5(MEM__0),
        .O(goto__6));
  LUT6 #(
    .INIT(64'h0000030000F0500F)) 
    \reg_out[7]_i_4 
       (.I0(Z),
        .I1(AC_out[7]),
        .I2(Q[1]),
        .I3(Q[3]),
        .I4(Q[2]),
        .I5(Q[0]),
        .O(goto3));
  FDRE #(
    .INIT(1'b0)) 
    \reg_out_reg[0] 
       (.C(clk_IBUF_BUFG),
        .CE(1'b1),
        .D(\reg_out[0]_i_1_n_0 ),
        .Q(time_reg_[0]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \reg_out_reg[1] 
       (.C(clk_IBUF_BUFG),
        .CE(\reg_out[7]_i_2_n_0 ),
        .D(time_reg_[0]),
        .Q(time_reg_[1]),
        .R(\reg_out[7]_i_1_n_0 ));
  FDRE #(
    .INIT(1'b0)) 
    \reg_out_reg[2] 
       (.C(clk_IBUF_BUFG),
        .CE(\reg_out[7]_i_2_n_0 ),
        .D(time_reg_[1]),
        .Q(E),
        .R(\reg_out[7]_i_1_n_0 ));
  FDRE #(
    .INIT(1'b0)) 
    \reg_out_reg[3] 
       (.C(clk_IBUF_BUFG),
        .CE(\reg_out[7]_i_2_n_0 ),
        .D(E),
        .Q(time_reg_[3]),
        .R(\reg_out[7]_i_1_n_0 ));
  FDRE #(
    .INIT(1'b0)) 
    \reg_out_reg[4] 
       (.C(clk_IBUF_BUFG),
        .CE(\reg_out[7]_i_2_n_0 ),
        .D(time_reg_[3]),
        .Q(time_reg_[4]),
        .R(\reg_out[7]_i_1_n_0 ));
  FDRE #(
    .INIT(1'b0)) 
    \reg_out_reg[5] 
       (.C(clk_IBUF_BUFG),
        .CE(\reg_out[7]_i_2_n_0 ),
        .D(time_reg_[4]),
        .Q(time_reg_[5]),
        .R(\reg_out[7]_i_1_n_0 ));
  FDRE #(
    .INIT(1'b0)) 
    \reg_out_reg[6] 
       (.C(clk_IBUF_BUFG),
        .CE(\reg_out[7]_i_2_n_0 ),
        .D(time_reg_[5]),
        .Q(time_reg_[6]),
        .R(\reg_out[7]_i_1_n_0 ));
  FDRE #(
    .INIT(1'b0)) 
    \reg_out_reg[7] 
       (.C(clk_IBUF_BUFG),
        .CE(\reg_out[7]_i_2_n_0 ),
        .D(time_reg_[6]),
        .Q(time_reg_[7]),
        .R(\reg_out[7]_i_1_n_0 ));
endmodule

(* ECO_CHECKSUM = "3564bc24" *) (* POWER_OPT_BRAM_CDC = "2" *) (* POWER_OPT_BRAM_SR_ADDR = "0" *) 
(* POWER_OPT_LOOPED_NET_PERCENTAGE = "0" *) 
(* NotValidForBitStream *)
(* \DesignAttr:TELEMETRY_DATA  = "{\n  \"Design Characteristics Data\": {\n    \"Power Summary\": {\n      \"Dynamic Power\": {\n        \"Value\": \"0.004\"\n      },\n      \"Static Power\": {\n        \"Value\": \"0.084\"\n      },\n      \"Total Power\": {\n        \"Value\": \"0.088\"\n      }\n    },\n    \"Simulation\": {\n      \"Target Simulator\": \"XSim\",\n      \"Run Time\": {\n        \"behavioral \": \"6.970000\",\n        \"post-implementation timing\": \"7.960000\"\n      }\n    },\n    \"Timing Summary\": {\n      \"Status\": \"All user specified timing constraints are met.\",\n      \"Timing requirement\": \"5.000000\",\n      \"Total Hold Slack (THS)\": \"0.000000\",\n      \"Total Negative Slack (TNS)\": \"0.000000\",\n      \"Worst Hold Slack (WHS)\": \"0.187637\",\n      \"Worst Negative Slack (WNS)\": \"1.388176\"\n    },\n    \"Utilization Report\": {\n      \"BRAM\": {\n        \"Available\": \"135\",\n        \"Utilization\": \"0\"\n      },\n      \"BUFGCTRL\": {\n        \"Available\": \"32\",\n        \"Utilization\": \"1\"\n      },\n      \"DSP\": {\n        \"Available\": \"240\",\n        \"Utilization\": \"0\"\n      },\n      \"F7MUX\": {\n        \"Available\": \"31700\",\n        \"Utilization\": \"8\"\n      },\n      \"F8MUX\": {\n        \"Available\": \"15850\",\n        \"Utilization\": \"0\"\n      },\n      \"LUT\": {\n        \"Available\": \"63400\",\n        \"Utilization\": \"75\"\n      },\n      \"LUTAsLogic\": {\n        \"Available\": \"63400\",\n        \"Utilization\": \"75\"\n      },\n      \"LUTAsMem\": {\n        \"Available\": \"19000\",\n        \"Utilization\": \"0\"\n      },\n      \"MMCM\": {\n        \"Available\": \"6\",\n        \"Utilization\": \"0\"\n      },\n      \"PLL\": {\n        \"Available\": \"6\",\n        \"Utilization\": \"0\"\n      },\n      \"REG\": {\n        \"Available\": \"126800\",\n        \"Utilization\": \"46\"\n      }\n    }\n  },\n  \"Design Flow Data\": {\n    \"Design Data\": {\n      \"Design Mode\": \"Project flow\",\n      \"Top Methodology\": \"SystemVerilog\"\n    },\n    \"Implementation\": {\n      \"Opt Design\": {\n        \"Run Time\": \"4 seconds\"\n      },\n      \"Place Design\": {\n        \"Run Time\": \"1.140000 seconds\"\n      },\n      \"Route Design\": {\n        \"Run Time\": \"12.760000 seconds\"\n      }\n    },\n    \"Synthesis\": {\n      \"Run Time\": \"19.090000 seconds\"\n    }\n  }\n}" *) 
(* \DesignAttr:ENABLE_NOC_NETLIST_VIEW  *) 
(* \DesignAttr:ENABLE_AIE_NETLIST_VIEW  *) 
module top_level
   (clk,
    rst_n,
    led);
  input clk;
  input rst_n;
  output led;

  wire AC_inst_n_10;
  wire AC_inst_n_11;
  wire AC_inst_n_12;
  wire AC_inst_n_13;
  wire AC_inst_n_14;
  wire AC_inst_n_15;
  wire AC_inst_n_16;
  wire AC_inst_n_8;
  wire AC_inst_n_9;
  wire [7:0]AC_out;
  wire RDM_inst_n_0;
  wire RDM_inst_n_10;
  wire RDM_inst_n_11;
  wire RDM_inst_n_21;
  wire RDM_inst_n_22;
  wire RDM_inst_n_23;
  wire RDM_inst_n_24;
  wire RDM_inst_n_25;
  wire RDM_inst_n_26;
  wire RDM_inst_n_27;
  wire RDM_inst_n_28;
  wire RDM_inst_n_9;
  wire REM_inst_n_0;
  wire [2:1]ULAop;
  wire Z;
  wire [7:0]address_in;
  wire [7:0]address_out_PC_reg;
  wire carga_NZ;
  wire carga_PC;
  wire carga_REM;
  wire clk;
  wire clk_IBUF;
  wire clk_IBUF_BUFG;
  wire controler_inst_n_0;
  wire controler_inst_n_1;
  wire controler_inst_n_13;
  wire controler_inst_n_16;
  wire controler_inst_n_2;
  wire controler_inst_n_3;
  wire controler_inst_n_4;
  wire controler_inst_n_5;
  wire controler_inst_n_6;
  wire controler_inst_n_7;
  wire [7:0]data1;
  wire [7:0]data5;
  wire [7:0]data_RDM;
  wire led;
  wire led_OBUF;
  wire [7:0]mem_address;
  wire memory_inst_n_0;
  wire memory_inst_n_1;
  wire memory_inst_n_2;
  wire memory_inst_n_3;
  wire memory_inst_n_4;
  wire memory_inst_n_5;
  wire memory_inst_n_6;
  wire memory_inst_n_7;
  wire p_0_in;
  wire [0:0]p_0_in__0;
  wire read;
  wire rst_n;
  wire rst_n_IBUF;
  wire sel;
  wire write;

initial begin
 $sdf_annotate("tb_top_level_time_impl.sdf",,,,"tool_control");
end
  AC AC_inst
       (.AC_out(AC_out),
        .D({controler_inst_n_1,controler_inst_n_2,controler_inst_n_3,controler_inst_n_4,controler_inst_n_5,controler_inst_n_6,controler_inst_n_7}),
        .E(carga_NZ),
        .Q(data_RDM),
        .S({AC_inst_n_9,AC_inst_n_10,AC_inst_n_11,AC_inst_n_12}),
        .SR(REM_inst_n_0),
        .clk_IBUF_BUFG(clk_IBUF_BUFG),
        .\data_out_AC_reg[3]_0 ({AC_inst_n_13,AC_inst_n_14,AC_inst_n_15,AC_inst_n_16}),
        .\data_out_AC_reg[5]_0 (AC_inst_n_8),
        .p_0_in(p_0_in));
  RDM RDM_inst
       (.AC_out(AC_out),
        .D(address_in),
        .E(controler_inst_n_16),
        .O(data5[7:4]),
        .Q(data_RDM),
        .\RDM_reg[0]_0 (p_0_in__0),
        .\RDM_reg[7]_0 ({RDM_inst_n_25,RDM_inst_n_26,RDM_inst_n_27,RDM_inst_n_28}),
        .\RDM_reg[7]_1 ({memory_inst_n_0,memory_inst_n_1,memory_inst_n_2,memory_inst_n_3,memory_inst_n_4,memory_inst_n_5,memory_inst_n_6,memory_inst_n_7}),
        .S({RDM_inst_n_21,RDM_inst_n_22,RDM_inst_n_23,RDM_inst_n_24}),
        .SR(REM_inst_n_0),
        .ULAop(ULAop),
        .\address_out_reg[7] (address_out_PC_reg),
        .carga_PC(carga_PC),
        .clk_IBUF_BUFG(clk_IBUF_BUFG),
        .\data_out_AC_reg[4] (RDM_inst_n_0),
        .\data_out_AC_reg[5] (RDM_inst_n_9),
        .\data_out_AC_reg[6] (RDM_inst_n_10),
        .\data_out_AC_reg[7] (RDM_inst_n_11),
        .sel(sel));
  REM REM_inst
       (.D(address_in),
        .E(carga_REM),
        .Q(mem_address),
        .SR(REM_inst_n_0),
        .clk_IBUF_BUFG(clk_IBUF_BUFG),
        .rst_n_IBUF(rst_n_IBUF));
  BUFG clk_IBUF_BUFG_inst
       (.I(clk_IBUF),
        .O(clk_IBUF_BUFG));
  IBUF clk_IBUF_inst
       (.I(clk),
        .O(clk_IBUF));
  controler controler_inst
       (.AC_out(AC_out),
        .D({controler_inst_n_1,controler_inst_n_2,controler_inst_n_3,controler_inst_n_4,controler_inst_n_5,controler_inst_n_6,controler_inst_n_7}),
        .E(carga_NZ),
        .O(data5[3:0]),
        .Q(data_RDM),
        .SR(REM_inst_n_0),
        .Z(Z),
        .Z_i_3(controler_inst_n_0),
        .carga_PC(carga_PC),
        .clk_IBUF_BUFG(clk_IBUF_BUFG),
        .data1(data1),
        .\data_out_AC_reg[4] (RDM_inst_n_0),
        .\data_out_AC_reg[5] (RDM_inst_n_9),
        .\data_out_AC_reg[6] (RDM_inst_n_10),
        .\data_out_AC_reg[7] (RDM_inst_n_11),
        .\instruction_reg_reg[0]_0 (controler_inst_n_16),
        .p_0_in(p_0_in),
        .read(read),
        .\reg_out_reg[3] (ULAop),
        .\reg_out_reg[3]_0 (controler_inst_n_13),
        .\reg_out_reg[3]_1 (carga_REM),
        .rst_n_IBUF(rst_n_IBUF),
        .sel(sel),
        .wea(write));
  OBUF led_OBUF_inst
       (.I(led_OBUF),
        .O(led));
  FDCE #(
    .INIT(1'b0)) 
    led_reg
       (.C(clk_IBUF_BUFG),
        .CE(AC_inst_n_8),
        .CLR(REM_inst_n_0),
        .D(1'b1),
        .Q(led_OBUF));
  memory memory_inst
       (.AC_out(AC_out),
        .Q(mem_address),
        .\RDM_reg[7] (data_RDM),
        .clk_IBUF_BUFG(clk_IBUF_BUFG),
        .\data_out_AC_reg[7] ({memory_inst_n_0,memory_inst_n_1,memory_inst_n_2,memory_inst_n_3,memory_inst_n_4,memory_inst_n_5,memory_inst_n_6,memory_inst_n_7}),
        .read(read),
        .wea(write));
  pc pc_inst
       (.D(p_0_in__0),
        .E(controler_inst_n_13),
        .Q(data_RDM[7:1]),
        .SR(REM_inst_n_0),
        .\address_out_PC_reg[7]_0 (address_out_PC_reg),
        .carga_PC(carga_PC),
        .clk_IBUF_BUFG(clk_IBUF_BUFG));
  IBUF rst_n_IBUF_inst
       (.I(rst_n),
        .O(rst_n_IBUF));
  ula ula_inst
       (.AC_out(AC_out[6:0]),
        .E(carga_NZ),
        .S({AC_inst_n_9,AC_inst_n_10,AC_inst_n_11,AC_inst_n_12}),
        .SR(REM_inst_n_0),
        .Z(Z),
        .Z_reg_0(controler_inst_n_0),
        .clk_IBUF_BUFG(clk_IBUF_BUFG),
        .data1(data1),
        .data5(data5),
        .\data_out_AC[0]_i_2 ({AC_inst_n_13,AC_inst_n_14,AC_inst_n_15,AC_inst_n_16}),
        .\data_out_AC[0]_i_3 ({RDM_inst_n_21,RDM_inst_n_22,RDM_inst_n_23,RDM_inst_n_24}),
        .\data_out_AC[4]_i_3 ({RDM_inst_n_25,RDM_inst_n_26,RDM_inst_n_27,RDM_inst_n_28}));
endmodule

module ula
   (Z,
    data1,
    data5,
    SR,
    E,
    Z_reg_0,
    clk_IBUF_BUFG,
    AC_out,
    \data_out_AC[0]_i_2 ,
    S,
    \data_out_AC[0]_i_3 ,
    \data_out_AC[4]_i_3 );
  output Z;
  output [7:0]data1;
  output [7:0]data5;
  input [0:0]SR;
  input [0:0]E;
  input Z_reg_0;
  input clk_IBUF_BUFG;
  input [6:0]AC_out;
  input [3:0]\data_out_AC[0]_i_2 ;
  input [3:0]S;
  input [3:0]\data_out_AC[0]_i_3 ;
  input [3:0]\data_out_AC[4]_i_3 ;

  wire [6:0]AC_out;
  wire [0:0]E;
  wire [3:0]S;
  wire [0:0]SR;
  wire ULA_out0_carry_n_0;
  wire \ULA_out0_inferred__3/i__carry_n_0 ;
  wire Z;
  wire Z_reg_0;
  wire clk_IBUF_BUFG;
  wire [7:0]data1;
  wire [7:0]data5;
  wire [3:0]\data_out_AC[0]_i_2 ;
  wire [3:0]\data_out_AC[0]_i_3 ;
  wire [3:0]\data_out_AC[4]_i_3 ;
  wire [2:0]NLW_ULA_out0_carry_CO_UNCONNECTED;
  wire [3:0]NLW_ULA_out0_carry__0_CO_UNCONNECTED;
  wire [2:0]\NLW_ULA_out0_inferred__3/i__carry_CO_UNCONNECTED ;
  wire [3:0]\NLW_ULA_out0_inferred__3/i__carry__0_CO_UNCONNECTED ;

  (* ADDER_THRESHOLD = "35" *) 
  CARRY4 ULA_out0_carry
       (.CI(1'b0),
        .CO({ULA_out0_carry_n_0,NLW_ULA_out0_carry_CO_UNCONNECTED[2:0]}),
        .CYINIT(1'b0),
        .DI(AC_out[3:0]),
        .O(data1[3:0]),
        .S(\data_out_AC[0]_i_2 ));
  (* ADDER_THRESHOLD = "35" *) 
  CARRY4 ULA_out0_carry__0
       (.CI(ULA_out0_carry_n_0),
        .CO(NLW_ULA_out0_carry__0_CO_UNCONNECTED[3:0]),
        .CYINIT(1'b0),
        .DI({1'b0,AC_out[6:4]}),
        .O(data1[7:4]),
        .S(S));
  (* ADDER_THRESHOLD = "35" *) 
  CARRY4 \ULA_out0_inferred__3/i__carry 
       (.CI(1'b0),
        .CO({\ULA_out0_inferred__3/i__carry_n_0 ,\NLW_ULA_out0_inferred__3/i__carry_CO_UNCONNECTED [2:0]}),
        .CYINIT(1'b1),
        .DI(AC_out[3:0]),
        .O(data5[3:0]),
        .S(\data_out_AC[0]_i_3 ));
  (* ADDER_THRESHOLD = "35" *) 
  CARRY4 \ULA_out0_inferred__3/i__carry__0 
       (.CI(\ULA_out0_inferred__3/i__carry_n_0 ),
        .CO(\NLW_ULA_out0_inferred__3/i__carry__0_CO_UNCONNECTED [3:0]),
        .CYINIT(1'b0),
        .DI({1'b0,AC_out[6:4]}),
        .O(data5[7:4]),
        .S(\data_out_AC[4]_i_3 ));
  FDRE #(
    .INIT(1'b0)) 
    Z_reg
       (.C(clk_IBUF_BUFG),
        .CE(E),
        .D(Z_reg_0),
        .Q(Z),
        .R(SR));
endmodule
`pragma protect begin_protected
`pragma protect version = 1
`pragma protect encrypt_agent = "XILINX"
`pragma protect encrypt_agent_info = "Xilinx Encryption Tool 2026.1"
`pragma protect key_keyowner="Synopsys", key_keyname="SNPS-VCS-RSA-2", key_method="rsa"
`pragma protect encoding = (enctype="BASE64", line_length=76, bytes=128)
`pragma protect key_block
kZgFhM2d/jlaPzxpf6XHBAvY3udA2n90sVrL5ios3dCU6DHMG01BptGv7AEkMGv1nBWc9wOv8Ao5
MO+RYUWfJloAgvE9oz3EJHrmhQHk1oDdQ/EpnejIRbEZCjmfHUEI21gyKS6oLdkyx2gHs3HX+wks
75MnE8jDP5XEe0wRk70=

`pragma protect key_keyowner="Aldec", key_keyname="ALDEC15_001", key_method="rsa"
`pragma protect encoding = (enctype="BASE64", line_length=76, bytes=256)
`pragma protect key_block
CotVlRfEkpF8whBUKgocdcjhKyrcMEGPZvHkGVHISj+GCXwa3Gdeme07eFJpz/ZotBRm0H+nvk9U
c+cu76zAYcGZA4BB8k5S5CN9te+cdcMud4cLzxM3NWHdGuMLRnzIf+YH7ADhhyN/3GRT3GlBC9un
8gg46/rnawNHyJnmhY8sUwhYJFSC6Zp+YpCreJEMMsSSR0D4CM0VZx3eT8IWhFsOz6ekLOhifcRk
JdWdOdywGnTqpOq97/LmRPbfEGBiYB5YDEex+rP8S+WkdfZSRXRcMfIMDifCL2F9vyvALaXXU/HK
kczWE+R+OoMRMGX7ipHLpx7Q08Lk2uu9pJiE9Q==

`pragma protect key_keyowner="Mentor Graphics Corporation", key_keyname="MGC-VELOCE-RSA", key_method="rsa"
`pragma protect encoding = (enctype="BASE64", line_length=76, bytes=128)
`pragma protect key_block
tZnJNN2Qmv8npxJcsUh1oNo5AcwWv4Go3b6+WqtB8cYERd3tAiuYpzM9E8x0/NSOgU2lO+XGGWqL
PXOFRGE6+vT9Uw+MMZ7IhiFhNUxakIUv/kmA/Kpo9+5Y8aWN581krtWN9KT8/ccdMg7//qZ5aT8D
c323EB+407vCn2c62Ug=

`pragma protect key_keyowner="Mentor Graphics Corporation", key_keyname="MGC-VERIF-SIM-RSA-2", key_method="rsa"
`pragma protect encoding = (enctype="BASE64", line_length=76, bytes=256)
`pragma protect key_block
KKZGVVr56cxydgpa10+BIppw9vsPylE78OMiTW7WTk1ML6QnGGk6Ufm83Q5BYCGjf79wKt+EDVr2
Faz5O4p7NqDjYc+6UH+r3tYhzg8ax3QQ/lL0h4ROXjjznYZN4GT3jpmEVd5M9uz0VZRUklNggvzs
aHgFve9gt7F5cG1cwxr+CFWUfKcsH6XCTrNM3UP1/Ye33LxT6qzhZVuCb4w1zybXO9K1HZRARNeE
XmaMeB1MHLiswqCVSWCi3ahqMoTIL8Nkwb7LISvYxN88qxMca/sR/Y59W48DrGDRBBzZ48hIpVXK
9wpPb6wF5zA03FsVqRSc5JxQzfKhTSxAnXSVMA==

`pragma protect key_keyowner="Real Intent", key_keyname="RI-RSA-KEY-1", key_method="rsa"
`pragma protect encoding = (enctype="BASE64", line_length=76, bytes=256)
`pragma protect key_block
ywVnQUL8hRlFZUGP9Kpsx7UfX2m6K2oMp1dIrzsl1e7ahG0jDMr0uZjciYiQvVpl++f7jBR3qTGo
/E63+MEs3aH3oSmrd0H/Etz+j2FU3ASZNwvS98uACXUBPzAeEwFUuJ9/8jqLJsiNybXigf8spDDy
xB/JnUfJl4/mmyClxySXyscK3aOnErzAZ9B9i8PeHPttmRn6onzR+wukt29Z0ETtVcyKKb9JQeO5
4ipDn79/o1IPYLzFyyiP5/oKUP/4zmX/6pbiO6bdzi2kdrhBtRE6ztlUGTI0WBHPOO+nZcIlF5S4
jckQo17l4fcqBJC8p6S7fb4eyfp+IU8PFj6wDQ==

`pragma protect key_keyowner="Xilinx", key_keyname="xilinxt_2026.1-2030.x", key_method="rsa"
`pragma protect encoding = (enctype="BASE64", line_length=76, bytes=256)
`pragma protect key_block
GUQu/hEzrCx6whrKX9cnRKGYwu/EkGwKC+5ZIAahvY/upngQfvNVWyz4hLS5Q+jQdoupTTPWruY8
5QnccTfRLO/UNkPmbg8atB4asCjrKgLIhzPG1pqhoH9BtKKby74jLu4vyRH0Hk9XOXkAXLos7eBX
Nudw/vzxy74RzWXjstE5NRhMqfXi+jrP7VLV+NT9AN7PZQ8SsVifNwD2P2HwGzqQT/beYW8LvNbr
bRbtDAwcCcJomfkUvNb4pYE7MuJK22aox2ar8nUAviLnxnmy/ASVSGou0mCxgkZKW88UP70HDIhl
aueFj0IyK2H6IPJM9GCgGAwEeA0w0rzI7faPlg==

`pragma protect key_keyowner="Metrics Technologies Inc.", key_keyname="DSim", key_method="rsa"
`pragma protect encoding = (enctype="BASE64", line_length=76, bytes=256)
`pragma protect key_block
YHSFaIRKyhIVU+ZO/EyZESP/nTM928AcWJGbKx6Nxkm8PEl7yBr3z8S8G0MbToKUpAO14Ei843y2
QSES26grec+g5bQHTjG1w5mR0gi3IRbGAT8ctIbI6qe8HxLmMViuDiYNb2JRHPBhpGjx1o9s0K53
1FVtSLcIMPdvZ6vGzYYlswxXiOA7D0qdnIFeJXb/6BzeYM/ZSO3kXFNYZVuhaNU0AcFxQzxAe/sK
lx5QdNGpyfexd+UnTCdHIul+eFr91+gTUaOVHDR7qvAiX+c3k+nbn4d1gBOExbPG5xXxO9QzpWZH
pkGcv5/2mmPVGGa6bx1rd+/wxxqJYs2r4GBQhQ==

`pragma protect key_keyowner="Atrenta", key_keyname="ATR-SG-RSA-1", key_method="rsa"
`pragma protect encoding = (enctype="BASE64", line_length=76, bytes=384)
`pragma protect key_block
SuOFRD2tIt83R5vOz6fwY9Uj1WJom9jlw00FrgpAa9zzHh8NDaN1pvHliEpw0RI/EXGai+RqFTtv
ODI2Qchq2R+Ohalo8v9B//WzHrQEoZOqY8ExEpKNbhp2IJiwsZKz4enjUze+QgFiZFFBQSuEtvRx
6PvI0tTjXp4d4nJZP6HbKHFzj2SEggoTEvkYm2QqrEIRu3HQ9cXOaM9B77eWbQvHHj8yGYRw4A5u
Grwq5j0VzH8/eaysSLlB32jy65hpz1XiigFMnu01jNTA/Fh2qkMYpJeiiityiftiHDGBeEi78AUU
DCNlSbHo0NgXbyxwgV82OqxM0bTJUXK6Gh6/8xgla6TEAub1vTzQH5Uche+S6QnV24o6ll5HwYyV
RoBr27Aj0mceN3MNqSTnsoEMthFh1MLmp0imxgG/6NjNFKABJTDuaGPLE9XjU59knvKP1VKk9Fp5
rI7Y3IvGFhu0bHKEhV60LLTosXWr9gzS3uKCMCb0T38cAx5GX6FcChb0

`pragma protect key_keyowner="Cadence Design Systems.", key_keyname="CDS_RSA_KEY_VER_1", key_method="rsa"
`pragma protect encoding = (enctype="BASE64", line_length=76, bytes=256)
`pragma protect key_block
WC3gV9hDsJlJGDWXD9/OXXBzEn6vsr7+oOdKz7gm4Rk/FFR50y93jhYmcWd1K2InGg42AOhIHo2Z
TvhSjky9Smc6kaftDv0qbAD/y3awUgVWMhvanfJnlEuAZfoFEJGwGr9jYg55AvfvuX1rQTtKoUFi
ACZ7pJVaLnkCKFVPNuhRAQxCs7KLW7cG1ALcdtOdnRrcG3bh4dHzct2JzL2/VK03C8gPKr3uM6DE
9O0lltoTf/AzP3jfV2LZekZChJx+UY4WWMhnVCiQKoa9voReSAKbrxHl/hqJvWQiYa6CFpABdUpX
fjEHVkVIdpnVpslTz0sOxXMvpxX7F8T6O5KvOA==

`pragma protect key_keyowner="Synplicity", key_keyname="SYNP15_1", key_method="rsa"
`pragma protect encoding = (enctype="BASE64", line_length=76, bytes=256)
`pragma protect key_block
Iqc6J3NDm5J0Ukvjev1H/S4Q4RmJahnBq0A8nClyXeu33t4xanh+aGq3+WcR0KQRtSZvQDrbXWvy
VpRaHzQu/lgwraB5780gv5qhqt1D3uYyerl5fx6fl2ozWlr8yZKs/qaDlktEWGF0MPUsJuYE6ZcM
72yOpO5/ynMUgwJs9FVcK5pRasgkXgOUeN1tA6mmLAiYCor4CtxoB2CGVa0z1Xsrai6cNrXCDd8I
D1f10kYi4ICIsU7uhC3hLMQ66OSpgzGDdHUq52hVB7ESc7B/fk4nrcm0mSK0cPc0un7O8vvvykdb
kA7qDovHJqWd0VWle0m3J0DvA2pKJUU4AmG51A==

`pragma protect key_keyowner="Mentor Graphics Corporation", key_keyname="MGC-PREC-RSA", key_method="rsa"
`pragma protect encoding = (enctype="BASE64", line_length=76, bytes=256)
`pragma protect key_block
Y+N5GKAwdOuN9nS/lU52Y4ZNhFpP5Eg6jiLvP1rQk7jt7v332HLd3dDgIcKOvTZ+cT2qc/fEH3km
qRW6R6MDwiTEv5NDgR96180FbWhHKmyQ/AZmvgAhcSnKARj27eDEkTFcUfN+RgRNycooCPjQ2LvE
RAHSYS+ob7G8GxymUfgoG2pJ1BZF8n98Yv+Aj+fx3pPWyFx63XYQu0VIla5KV1WkhDxakW9v4pJh
kWzHMGwdhrs9q2KAQjFgZaDXVv5oFd/wcJWXkvkbsRdm3Ok9s3OwuaW9LsKnBGReVg6ii5BR+7Za
9w0kFZHcWjmf5ns8L/rFEzHcIGqE15ZlLKYekg==

`pragma protect data_method = "AES128-CBC"
`pragma protect encoding = (enctype = "BASE64", line_length = 76, bytes = 16224)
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
