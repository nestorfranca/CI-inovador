// Copyright 1986-2022 Xilinx, Inc. All Rights Reserved.
// Copyright 2022-2026 Advanced Micro Devices, Inc. All Rights Reserved.
// --------------------------------------------------------------------------------
// Tool Version: Vivado v.2026.1 (lin64) Build 6511674 Tue Jun 16 11:01:26 MDT 2026
// Date        : Mon Nov 16 10:53:34 2026
// Host        : lad-09 running 64-bit Rocky Linux release 8.10 (Green Obsidian)
// Command     : write_verilog -mode timesim -nolib -sdf_anno true -force -file
//               /home/aluno/njr/CI-inovador/intro-hdl/neander-v2/vivado/NEANDER/NEANDER.sim/sim_1/impl/timing/xsim/tb_top_level_time_impl.v
// Design      : top_level
// Purpose     : This verilog netlist is a timing simulation representation of the design and should not be modified or
//               synthesized. Please ensure that this netlist is used with the corresponding SDF file.
// Device      : xc7a100tcsg324-1
// --------------------------------------------------------------------------------
`timescale 1 ps / 1 ps
`define XIL_TIMING

module AC
   (ac_out_OBUF,
    led_OBUF,
    S,
    \data_out_AC_reg[3]_0 ,
    SR,
    E,
    p_0_in,
    clk_IBUF_BUFG,
    Q,
    D);
  output [7:0]ac_out_OBUF;
  output led_OBUF;
  output [3:0]S;
  output [3:0]\data_out_AC_reg[3]_0 ;
  input [0:0]SR;
  input [0:0]E;
  input p_0_in;
  input clk_IBUF_BUFG;
  input [7:0]Q;
  input [6:0]D;

  wire [6:0]D;
  wire [0:0]E;
  wire [7:0]Q;
  wire [3:0]S;
  wire [0:0]SR;
  wire [7:0]ac_out_OBUF;
  wire clk_IBUF_BUFG;
  wire [3:0]\data_out_AC_reg[3]_0 ;
  wire led_OBUF;
  wire led_OBUF_inst_i_2_n_0;
  wire p_0_in;

  LUT2 #(
    .INIT(4'h6)) 
    ULA_out0_carry__0_i_1
       (.I0(ac_out_OBUF[7]),
        .I1(Q[7]),
        .O(S[3]));
  LUT2 #(
    .INIT(4'h6)) 
    ULA_out0_carry__0_i_2
       (.I0(ac_out_OBUF[6]),
        .I1(Q[6]),
        .O(S[2]));
  LUT2 #(
    .INIT(4'h6)) 
    ULA_out0_carry__0_i_3
       (.I0(ac_out_OBUF[5]),
        .I1(Q[5]),
        .O(S[1]));
  LUT2 #(
    .INIT(4'h6)) 
    ULA_out0_carry__0_i_4
       (.I0(ac_out_OBUF[4]),
        .I1(Q[4]),
        .O(S[0]));
  LUT2 #(
    .INIT(4'h6)) 
    ULA_out0_carry_i_1
       (.I0(ac_out_OBUF[3]),
        .I1(Q[3]),
        .O(\data_out_AC_reg[3]_0 [3]));
  LUT2 #(
    .INIT(4'h6)) 
    ULA_out0_carry_i_2
       (.I0(ac_out_OBUF[2]),
        .I1(Q[2]),
        .O(\data_out_AC_reg[3]_0 [2]));
  LUT2 #(
    .INIT(4'h6)) 
    ULA_out0_carry_i_3
       (.I0(ac_out_OBUF[1]),
        .I1(Q[1]),
        .O(\data_out_AC_reg[3]_0 [1]));
  LUT2 #(
    .INIT(4'h6)) 
    ULA_out0_carry_i_4
       (.I0(ac_out_OBUF[0]),
        .I1(Q[0]),
        .O(\data_out_AC_reg[3]_0 [0]));
  FDRE #(
    .INIT(1'b0)) 
    \data_out_AC_reg[0] 
       (.C(clk_IBUF_BUFG),
        .CE(E),
        .D(D[0]),
        .Q(ac_out_OBUF[0]),
        .R(SR));
  FDRE #(
    .INIT(1'b0)) 
    \data_out_AC_reg[1] 
       (.C(clk_IBUF_BUFG),
        .CE(E),
        .D(D[1]),
        .Q(ac_out_OBUF[1]),
        .R(SR));
  FDRE #(
    .INIT(1'b0)) 
    \data_out_AC_reg[2] 
       (.C(clk_IBUF_BUFG),
        .CE(E),
        .D(D[2]),
        .Q(ac_out_OBUF[2]),
        .R(SR));
  FDRE #(
    .INIT(1'b0)) 
    \data_out_AC_reg[3] 
       (.C(clk_IBUF_BUFG),
        .CE(E),
        .D(D[3]),
        .Q(ac_out_OBUF[3]),
        .R(SR));
  FDRE #(
    .INIT(1'b0)) 
    \data_out_AC_reg[4] 
       (.C(clk_IBUF_BUFG),
        .CE(E),
        .D(D[4]),
        .Q(ac_out_OBUF[4]),
        .R(SR));
  FDRE #(
    .INIT(1'b0)) 
    \data_out_AC_reg[5] 
       (.C(clk_IBUF_BUFG),
        .CE(E),
        .D(D[5]),
        .Q(ac_out_OBUF[5]),
        .R(SR));
  FDRE #(
    .INIT(1'b0)) 
    \data_out_AC_reg[6] 
       (.C(clk_IBUF_BUFG),
        .CE(E),
        .D(D[6]),
        .Q(ac_out_OBUF[6]),
        .R(SR));
  FDRE #(
    .INIT(1'b0)) 
    \data_out_AC_reg[7] 
       (.C(clk_IBUF_BUFG),
        .CE(E),
        .D(p_0_in),
        .Q(ac_out_OBUF[7]),
        .R(SR));
  LUT5 #(
    .INIT(32'h00000001)) 
    led_OBUF_inst_i_1
       (.I0(ac_out_OBUF[4]),
        .I1(ac_out_OBUF[5]),
        .I2(ac_out_OBUF[7]),
        .I3(ac_out_OBUF[6]),
        .I4(led_OBUF_inst_i_2_n_0),
        .O(led_OBUF));
  LUT4 #(
    .INIT(16'hFFFB)) 
    led_OBUF_inst_i_2
       (.I0(ac_out_OBUF[0]),
        .I1(ac_out_OBUF[3]),
        .I2(ac_out_OBUF[2]),
        .I3(ac_out_OBUF[1]),
        .O(led_OBUF_inst_i_2_n_0));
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
    ac_out_OBUF,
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
  input [7:0]ac_out_OBUF;
  input [7:0]\address_out_reg[7] ;
  input sel;
  input carga_PC;
  input [0:0]SR;
  input [0:0]E;
  input [7:0]\RDM_reg[7]_1 ;
  input clk_IBUF_BUFG;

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
  wire [7:0]ac_out_OBUF;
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
        .I2(ac_out_OBUF[4]),
        .I3(ULAop[0]),
        .I4(Q[4]),
        .O(\data_out_AC_reg[4] ));
  LUT5 #(
    .INIT(32'hBB3FB80C)) 
    \data_out_AC[5]_i_3 
       (.I0(O[1]),
        .I1(ULAop[1]),
        .I2(ac_out_OBUF[5]),
        .I3(ULAop[0]),
        .I4(Q[5]),
        .O(\data_out_AC_reg[5] ));
  LUT5 #(
    .INIT(32'hBB3FB80C)) 
    \data_out_AC[6]_i_6 
       (.I0(O[2]),
        .I1(ULAop[1]),
        .I2(ac_out_OBUF[6]),
        .I3(ULAop[0]),
        .I4(Q[6]),
        .O(\data_out_AC_reg[6] ));
  LUT5 #(
    .INIT(32'hBB3FB80C)) 
    \data_out_AC[7]_i_3 
       (.I0(O[3]),
        .I1(ULAop[1]),
        .I2(ac_out_OBUF[7]),
        .I3(ULAop[0]),
        .I4(Q[7]),
        .O(\data_out_AC_reg[7] ));
  LUT2 #(
    .INIT(4'h9)) 
    i__carry__0_i_1
       (.I0(Q[7]),
        .I1(ac_out_OBUF[7]),
        .O(\RDM_reg[7]_0 [3]));
  LUT2 #(
    .INIT(4'h9)) 
    i__carry__0_i_2
       (.I0(Q[6]),
        .I1(ac_out_OBUF[6]),
        .O(\RDM_reg[7]_0 [2]));
  LUT2 #(
    .INIT(4'h9)) 
    i__carry__0_i_3
       (.I0(Q[5]),
        .I1(ac_out_OBUF[5]),
        .O(\RDM_reg[7]_0 [1]));
  LUT2 #(
    .INIT(4'h9)) 
    i__carry__0_i_4
       (.I0(Q[4]),
        .I1(ac_out_OBUF[4]),
        .O(\RDM_reg[7]_0 [0]));
  LUT2 #(
    .INIT(4'h9)) 
    i__carry_i_1
       (.I0(Q[3]),
        .I1(ac_out_OBUF[3]),
        .O(S[3]));
  LUT2 #(
    .INIT(4'h9)) 
    i__carry_i_2
       (.I0(Q[2]),
        .I1(ac_out_OBUF[2]),
        .O(S[2]));
  LUT2 #(
    .INIT(4'h9)) 
    i__carry_i_3
       (.I0(Q[1]),
        .I1(ac_out_OBUF[1]),
        .O(S[1]));
  LUT2 #(
    .INIT(4'h9)) 
    i__carry_i_4
       (.I0(Q[0]),
        .I1(ac_out_OBUF[0]),
        .O(S[0]));
endmodule

module REM
   (Q,
    SR,
    carga_REM,
    D,
    clk_IBUF_BUFG);
  output [7:0]Q;
  input [0:0]SR;
  input carga_REM;
  input [7:0]D;
  input clk_IBUF_BUFG;

  wire [7:0]D;
  wire [7:0]Q;
  wire [0:0]SR;
  wire carga_REM;
  wire clk_IBUF_BUFG;

  FDRE #(
    .INIT(1'b0)) 
    \address_out_reg[0] 
       (.C(clk_IBUF_BUFG),
        .CE(carga_REM),
        .D(D[0]),
        .Q(Q[0]),
        .R(SR));
  FDRE #(
    .INIT(1'b0)) 
    \address_out_reg[1] 
       (.C(clk_IBUF_BUFG),
        .CE(carga_REM),
        .D(D[1]),
        .Q(Q[1]),
        .R(SR));
  FDRE #(
    .INIT(1'b0)) 
    \address_out_reg[2] 
       (.C(clk_IBUF_BUFG),
        .CE(carga_REM),
        .D(D[2]),
        .Q(Q[2]),
        .R(SR));
  FDRE #(
    .INIT(1'b0)) 
    \address_out_reg[3] 
       (.C(clk_IBUF_BUFG),
        .CE(carga_REM),
        .D(D[3]),
        .Q(Q[3]),
        .R(SR));
  FDRE #(
    .INIT(1'b0)) 
    \address_out_reg[4] 
       (.C(clk_IBUF_BUFG),
        .CE(carga_REM),
        .D(D[4]),
        .Q(Q[4]),
        .R(SR));
  FDRE #(
    .INIT(1'b0)) 
    \address_out_reg[5] 
       (.C(clk_IBUF_BUFG),
        .CE(carga_REM),
        .D(D[5]),
        .Q(Q[5]),
        .R(SR));
  FDRE #(
    .INIT(1'b0)) 
    \address_out_reg[6] 
       (.C(clk_IBUF_BUFG),
        .CE(carga_REM),
        .D(D[6]),
        .Q(Q[6]),
        .R(SR));
  FDRE #(
    .INIT(1'b0)) 
    \address_out_reg[7] 
       (.C(clk_IBUF_BUFG),
        .CE(carga_REM),
        .D(D[7]),
        .Q(Q[7]),
        .R(SR));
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
    addra,
    sel,
    carga_REM,
    \instruction_reg_reg[0]_0 ,
    read,
    wea,
    \data_out_AC_reg[4] ,
    \data_out_AC_reg[5] ,
    \data_out_AC_reg[6] ,
    \data_out_AC_reg[7] ,
    O,
    ac_out_OBUF,
    Q,
    data1,
    rst_n_IBUF,
    bram_inst,
    bram_inst_0,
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
  output [7:0]addra;
  output sel;
  output carga_REM;
  output [0:0]\instruction_reg_reg[0]_0 ;
  output read;
  output [0:0]wea;
  input \data_out_AC_reg[4] ;
  input \data_out_AC_reg[5] ;
  input \data_out_AC_reg[6] ;
  input \data_out_AC_reg[7] ;
  input [3:0]O;
  input [7:0]ac_out_OBUF;
  input [7:0]Q;
  input [7:0]data1;
  input rst_n_IBUF;
  input [7:0]bram_inst;
  input [7:0]bram_inst_0;
  input Z;
  input clk_IBUF_BUFG;
  input [0:0]SR;

  wire [6:0]D;
  wire [0:0]E;
  wire JUMP__3;
  wire MEM__0;
  wire [3:0]O;
  wire [7:0]Q;
  wire [0:0]SR;
  wire Z;
  wire Z_i_3;
  wire [7:0]ac_out_OBUF;
  wire [7:0]addra;
  wire [7:0]bram_inst;
  wire [7:0]bram_inst_0;
  wire carga_PC;
  wire carga_REM;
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
        .I1(ac_out_OBUF[7]),
        .I2(instruction_reg[0]),
        .I3(instruction_reg[3]),
        .I4(instruction_reg[2]),
        .I5(instruction_reg[1]),
        .O(carga_REM2__0));
  LUT6 #(
    .INIT(64'h0000050003000000)) 
    \address_out_PC[7]_i_4 
       (.I0(ac_out_OBUF[7]),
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
    .INIT(64'h00080C0C0008000C)) 
    \address_out_PC[7]_i_7 
       (.I0(ac_out_OBUF[7]),
        .I1(instruction_reg[3]),
        .I2(instruction_reg[2]),
        .I3(instruction_reg[1]),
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
       (.D(D),
        .E(time_reg_),
        .JUMP__3(JUMP__3),
        .MEM__0(MEM__0),
        .O(O),
        .Q(instruction_reg),
        .Z(Z),
        .Z_i_3_0(Z_i_3),
        .ac_out_OBUF(ac_out_OBUF),
        .addra(addra),
        .bram_inst(bram_inst),
        .bram_inst_0(bram_inst_0),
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
        .\reg_out_reg[3]_3 (carga_REM),
        .\reg_out_reg[5]_0 (sel),
        .rst_n_IBUF(rst_n_IBUF),
        .wea(wea));
endmodule

module memory
   (\data_out_AC_reg[7] ,
    clk_IBUF_BUFG,
    wea,
    addra,
    Q,
    ac_out_OBUF,
    read);
  output [7:0]\data_out_AC_reg[7] ;
  input clk_IBUF_BUFG;
  input [0:0]wea;
  input [7:0]addra;
  input [7:0]Q;
  input [7:0]ac_out_OBUF;
  input read;

  wire [7:0]Q;
  wire [7:0]ac_out_OBUF;
  wire [7:0]addra;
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
        .I1(ac_out_OBUF[0]),
        .I2(read),
        .O(\data_out_AC_reg[7] [0]));
  (* SOFT_HLUTNM = "soft_lutpair6" *) 
  LUT3 #(
    .INIT(8'hAC)) 
    \RDM[1]_i_1 
       (.I0(mem_data_out[1]),
        .I1(ac_out_OBUF[1]),
        .I2(read),
        .O(\data_out_AC_reg[7] [1]));
  (* SOFT_HLUTNM = "soft_lutpair7" *) 
  LUT3 #(
    .INIT(8'hAC)) 
    \RDM[2]_i_1 
       (.I0(mem_data_out[2]),
        .I1(ac_out_OBUF[2]),
        .I2(read),
        .O(\data_out_AC_reg[7] [2]));
  (* SOFT_HLUTNM = "soft_lutpair7" *) 
  LUT3 #(
    .INIT(8'hAC)) 
    \RDM[3]_i_1 
       (.I0(mem_data_out[3]),
        .I1(ac_out_OBUF[3]),
        .I2(read),
        .O(\data_out_AC_reg[7] [3]));
  (* SOFT_HLUTNM = "soft_lutpair8" *) 
  LUT3 #(
    .INIT(8'hAC)) 
    \RDM[4]_i_1 
       (.I0(mem_data_out[4]),
        .I1(ac_out_OBUF[4]),
        .I2(read),
        .O(\data_out_AC_reg[7] [4]));
  (* SOFT_HLUTNM = "soft_lutpair8" *) 
  LUT3 #(
    .INIT(8'hAC)) 
    \RDM[5]_i_1 
       (.I0(mem_data_out[5]),
        .I1(ac_out_OBUF[5]),
        .I2(read),
        .O(\data_out_AC_reg[7] [5]));
  (* SOFT_HLUTNM = "soft_lutpair9" *) 
  LUT3 #(
    .INIT(8'hAC)) 
    \RDM[6]_i_1 
       (.I0(mem_data_out[6]),
        .I1(ac_out_OBUF[6]),
        .I2(read),
        .O(\data_out_AC_reg[7] [6]));
  (* SOFT_HLUTNM = "soft_lutpair9" *) 
  LUT3 #(
    .INIT(8'hAC)) 
    \RDM[7]_i_2 
       (.I0(mem_data_out[7]),
        .I1(ac_out_OBUF[7]),
        .I2(read),
        .O(\data_out_AC_reg[7] [7]));
  (* CHECK_LICENSE_TYPE = "blk_mem_gen_0,blk_mem_gen_v8_4_13,{}" *) 
  (* IMPORTED_FROM = "/home/aluno/njr/CI-inovador/intro-hdl/neander-v2/vivado/NEANDER/NEANDER.gen/sources_1/ip/blk_mem_gen_0/blk_mem_gen_0.dcp" *) 
  (* IMPORTED_TYPE = "CHECKPOINT" *) 
  (* IS_IMPORTED *) 
  (* downgradeipidentifiedwarnings = "yes" *) 
  (* x_core_info = "blk_mem_gen_v8_4_13,Vivado 2026.1" *) 
  blk_mem_gen_0 bram_inst
       (.addra(addra),
        .clka(clk_IBUF_BUFG),
        .dina(Q),
        .douta(mem_data_out),
        .wea(wea));
endmodule

module pc
   (\address_out_PC_reg[7]_0 ,
    SR,
    D,
    Q,
    carga_PC,
    rst_n_IBUF,
    E,
    clk_IBUF_BUFG);
  output [7:0]\address_out_PC_reg[7]_0 ;
  output [0:0]SR;
  input [0:0]D;
  input [6:0]Q;
  input carga_PC;
  input rst_n_IBUF;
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
  wire rst_n_IBUF;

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
  LUT1 #(
    .INIT(2'h1)) 
    \data_out_AC[6]_i_1 
       (.I0(rst_n_IBUF),
        .O(SR));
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
    addra,
    \reg_out_reg[5]_0 ,
    \reg_out_reg[3]_3 ,
    \instruction_reg_reg[0]_0 ,
    read,
    wea,
    \data_out_AC_reg[4] ,
    \data_out_AC_reg[5] ,
    \data_out_AC_reg[6] ,
    \data_out_AC_reg[7] ,
    Q,
    O,
    ac_out_OBUF,
    \data_out_AC_reg[7]_0 ,
    data1,
    rst_n_IBUF,
    MEM__0,
    incre_PC1__2,
    bram_inst,
    bram_inst_0,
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
  output [7:0]addra;
  output \reg_out_reg[5]_0 ;
  output \reg_out_reg[3]_3 ;
  output [0:0]\instruction_reg_reg[0]_0 ;
  output read;
  output [0:0]wea;
  input \data_out_AC_reg[4] ;
  input \data_out_AC_reg[5] ;
  input \data_out_AC_reg[6] ;
  input \data_out_AC_reg[7] ;
  input [3:0]Q;
  input [3:0]O;
  input [7:0]ac_out_OBUF;
  input [7:0]\data_out_AC_reg[7]_0 ;
  input [7:0]data1;
  input rst_n_IBUF;
  input MEM__0;
  input incre_PC1__2;
  input [7:0]bram_inst;
  input [7:0]bram_inst_0;
  input carga_REM2__0;
  input read1__3;
  input JUMP__3;
  input Z;
  input clk_IBUF_BUFG;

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
  wire [7:0]ac_out_OBUF;
  wire [7:0]addra;
  wire [7:0]bram_inst;
  wire [7:0]bram_inst_0;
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
  wire \reg_out_reg[3]_3 ;
  wire \reg_out_reg[5]_0 ;
  wire rst_n_IBUF;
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
        .I2(\reg_out_reg[5]_0 ),
        .I3(time_reg_[0]),
        .O(\reg_out_reg[3]_3 ));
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
    bram_inst_i_1
       (.I0(time_reg_[7]),
        .I1(Q[1]),
        .I2(Q[2]),
        .I3(Q[3]),
        .I4(Q[0]),
        .O(wea));
  LUT5 #(
    .INIT(32'h080A0A08)) 
    bram_inst_i_10
       (.I0(time_reg_[5]),
        .I1(Q[0]),
        .I2(Q[3]),
        .I3(Q[2]),
        .I4(Q[1]),
        .O(\reg_out_reg[5]_0 ));
  LUT5 #(
    .INIT(32'hACACFF00)) 
    bram_inst_i_2
       (.I0(\data_out_AC_reg[7]_0 [7]),
        .I1(bram_inst[7]),
        .I2(\reg_out_reg[5]_0 ),
        .I3(bram_inst_0[7]),
        .I4(\reg_out_reg[3]_3 ),
        .O(addra[7]));
  LUT5 #(
    .INIT(32'hACACFF00)) 
    bram_inst_i_3
       (.I0(\data_out_AC_reg[7]_0 [6]),
        .I1(bram_inst[6]),
        .I2(\reg_out_reg[5]_0 ),
        .I3(bram_inst_0[6]),
        .I4(\reg_out_reg[3]_3 ),
        .O(addra[6]));
  LUT5 #(
    .INIT(32'hACACFF00)) 
    bram_inst_i_4
       (.I0(\data_out_AC_reg[7]_0 [5]),
        .I1(bram_inst[5]),
        .I2(\reg_out_reg[5]_0 ),
        .I3(bram_inst_0[5]),
        .I4(\reg_out_reg[3]_3 ),
        .O(addra[5]));
  LUT5 #(
    .INIT(32'hACACFF00)) 
    bram_inst_i_5
       (.I0(\data_out_AC_reg[7]_0 [4]),
        .I1(bram_inst[4]),
        .I2(\reg_out_reg[5]_0 ),
        .I3(bram_inst_0[4]),
        .I4(\reg_out_reg[3]_3 ),
        .O(addra[4]));
  LUT5 #(
    .INIT(32'hACACFF00)) 
    bram_inst_i_6
       (.I0(\data_out_AC_reg[7]_0 [3]),
        .I1(bram_inst[3]),
        .I2(\reg_out_reg[5]_0 ),
        .I3(bram_inst_0[3]),
        .I4(\reg_out_reg[3]_3 ),
        .O(addra[3]));
  LUT5 #(
    .INIT(32'hACACFF00)) 
    bram_inst_i_7
       (.I0(\data_out_AC_reg[7]_0 [2]),
        .I1(bram_inst[2]),
        .I2(\reg_out_reg[5]_0 ),
        .I3(bram_inst_0[2]),
        .I4(\reg_out_reg[3]_3 ),
        .O(addra[2]));
  LUT5 #(
    .INIT(32'hACACFF00)) 
    bram_inst_i_8
       (.I0(\data_out_AC_reg[7]_0 [1]),
        .I1(bram_inst[1]),
        .I2(\reg_out_reg[5]_0 ),
        .I3(bram_inst_0[1]),
        .I4(\reg_out_reg[3]_3 ),
        .O(addra[1]));
  LUT5 #(
    .INIT(32'hACACFF00)) 
    bram_inst_i_9
       (.I0(\data_out_AC_reg[7]_0 [0]),
        .I1(bram_inst[0]),
        .I2(\reg_out_reg[5]_0 ),
        .I3(bram_inst_0[0]),
        .I4(\reg_out_reg[3]_3 ),
        .O(addra[0]));
  LUT5 #(
    .INIT(32'hFCBB3000)) 
    \data_out_AC[0]_i_2 
       (.I0(\data_out_AC_reg[7]_0 [0]),
        .I1(\reg_out_reg[3]_0 ),
        .I2(data1[0]),
        .I3(\instruction_reg_reg[0] ),
        .I4(ac_out_OBUF[0]),
        .O(\data_out_AC[0]_i_2_n_0 ));
  LUT5 #(
    .INIT(32'hBB3FB80C)) 
    \data_out_AC[0]_i_3 
       (.I0(O[0]),
        .I1(\reg_out_reg[3]_0 ),
        .I2(ac_out_OBUF[0]),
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
        .I4(ac_out_OBUF[1]),
        .O(\data_out_AC[1]_i_2_n_0 ));
  LUT5 #(
    .INIT(32'hBB3FB80C)) 
    \data_out_AC[1]_i_3 
       (.I0(O[1]),
        .I1(\reg_out_reg[3]_0 ),
        .I2(ac_out_OBUF[1]),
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
        .I4(ac_out_OBUF[2]),
        .O(\data_out_AC[2]_i_2_n_0 ));
  LUT5 #(
    .INIT(32'hBB3FB80C)) 
    \data_out_AC[2]_i_3 
       (.I0(O[2]),
        .I1(\reg_out_reg[3]_0 ),
        .I2(ac_out_OBUF[2]),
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
        .I4(ac_out_OBUF[3]),
        .O(\data_out_AC[3]_i_2_n_0 ));
  LUT5 #(
    .INIT(32'hBB3FB80C)) 
    \data_out_AC[3]_i_3 
       (.I0(O[3]),
        .I1(\reg_out_reg[3]_0 ),
        .I2(ac_out_OBUF[3]),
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
        .I4(ac_out_OBUF[4]),
        .O(\data_out_AC[4]_i_2_n_0 ));
  LUT5 #(
    .INIT(32'hFCBB3000)) 
    \data_out_AC[5]_i_2 
       (.I0(\data_out_AC_reg[7]_0 [5]),
        .I1(\reg_out_reg[3]_0 ),
        .I2(data1[5]),
        .I3(\instruction_reg_reg[0] ),
        .I4(ac_out_OBUF[5]),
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
        .I4(ac_out_OBUF[6]),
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
        .I4(ac_out_OBUF[7]),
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
        .I1(ac_out_OBUF[7]),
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

(* ECO_CHECKSUM = "d81b14b8" *) (* POWER_OPT_BRAM_CDC = "0" *) (* POWER_OPT_BRAM_SR_ADDR = "0" *) 
(* POWER_OPT_LOOPED_NET_PERCENTAGE = "0" *) 
(* NotValidForBitStream *)
(* \DesignAttr:TELEMETRY_DATA  = "{\n  \"Design Characteristics Data\": {\n    \"Power Summary\": {\n      \"Dynamic Power\": {\n        \"Value\": \"0.033\"\n      },\n      \"Static Power\": {\n        \"Value\": \"0.097\"\n      },\n      \"Total Power\": {\n        \"Value\": \"0.130\"\n      }\n    },\n    \"Timing Summary\": {\n      \"Status\": \"All user specified timing constraints are met.\",\n      \"Timing requirement\": \"10.000000\",\n      \"Total Hold Slack (THS)\": \"0.000000\",\n      \"Total Negative Slack (TNS)\": \"0.000000\",\n      \"Worst Hold Slack (WHS)\": \"0.152874\",\n      \"Worst Negative Slack (WNS)\": \"5.017568\"\n    },\n    \"Utilization Report\": {\n      \"BRAM\": {\n        \"Available\": \"135\",\n        \"Utilization\": \"0\"\n      },\n      \"BUFGCTRL\": {\n        \"Available\": \"32\",\n        \"Utilization\": \"1\"\n      },\n      \"DSP\": {\n        \"Available\": \"240\",\n        \"Utilization\": \"0\"\n      },\n      \"F7MUX\": {\n        \"Available\": \"31700\",\n        \"Utilization\": \"8\"\n      },\n      \"F8MUX\": {\n        \"Available\": \"15850\",\n        \"Utilization\": \"0\"\n      },\n      \"LUT\": {\n        \"Available\": \"63400\",\n        \"Utilization\": \"82\"\n      },\n      \"LUTAsLogic\": {\n        \"Available\": \"63400\",\n        \"Utilization\": \"82\"\n      },\n      \"LUTAsMem\": {\n        \"Available\": \"19000\",\n        \"Utilization\": \"0\"\n      },\n      \"MMCM\": {\n        \"Available\": \"6\",\n        \"Utilization\": \"0\"\n      },\n      \"PLL\": {\n        \"Available\": \"6\",\n        \"Utilization\": \"0\"\n      },\n      \"REG\": {\n        \"Available\": \"126800\",\n        \"Utilization\": \"45\"\n      }\n    }\n  },\n  \"Design Flow Data\": {\n    \"Design Data\": {\n      \"Design Mode\": \"Project flow\",\n      \"Top Methodology\": \"SystemVerilog\"\n    },\n    \"Implementation\": {\n      \"Opt Design\": {\n        \"Run Time\": \"5 seconds\"\n      },\n      \"Place Design\": {\n        \"Run Time\": \"1.050000 seconds\"\n      },\n      \"Route Design\": {\n        \"Run Time\": \"13.550000 seconds\"\n      }\n    },\n    \"Synthesis\": {\n      \"Run Time\": \"16.629999 seconds\"\n    }\n  }\n}" *) 
(* \DesignAttr:ENABLE_NOC_NETLIST_VIEW  *) 
(* \DesignAttr:ENABLE_AIE_NETLIST_VIEW  *) 
module top_level
   (clk,
    rst_n,
    led,
    ac_out,
    pc_out);
  input clk;
  input rst_n;
  output led;
  output [7:0]ac_out;
  output [6:0]pc_out;

  wire AC_inst_n_10;
  wire AC_inst_n_11;
  wire AC_inst_n_12;
  wire AC_inst_n_13;
  wire AC_inst_n_14;
  wire AC_inst_n_15;
  wire AC_inst_n_16;
  wire AC_inst_n_9;
  wire RDM_inst_n_0;
  wire RDM_inst_n_10;
  wire RDM_inst_n_11;
  wire RDM_inst_n_12;
  wire RDM_inst_n_13;
  wire RDM_inst_n_14;
  wire RDM_inst_n_15;
  wire RDM_inst_n_16;
  wire RDM_inst_n_17;
  wire RDM_inst_n_18;
  wire RDM_inst_n_19;
  wire RDM_inst_n_21;
  wire RDM_inst_n_22;
  wire RDM_inst_n_23;
  wire RDM_inst_n_24;
  wire RDM_inst_n_25;
  wire RDM_inst_n_26;
  wire RDM_inst_n_27;
  wire RDM_inst_n_28;
  wire RDM_inst_n_9;
  wire [2:1]ULAop;
  wire Z;
  wire [7:0]ac_out;
  wire [7:0]ac_out_OBUF;
  wire [7:0]address_out;
  wire [7:7]address_out_PC_reg;
  wire [7:0]bram_addr;
  wire carga_NZ;
  wire carga_PC;
  wire carga_REM;
  wire clk;
  wire clk_IBUF;
  wire clk_IBUF_BUFG;
  wire controler_inst_n_0;
  wire controler_inst_n_1;
  wire controler_inst_n_13;
  wire controler_inst_n_2;
  wire controler_inst_n_24;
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
  wire [6:0]pc_out;
  wire [6:0]pc_out_OBUF;
  wire read;
  wire rst;
  wire rst_n;
  wire rst_n_IBUF;
  wire sel;
  wire write;

initial begin
 $sdf_annotate("tb_top_level_time_impl.sdf",,,,"tool_control");
end
  AC AC_inst
       (.D({controler_inst_n_1,controler_inst_n_2,controler_inst_n_3,controler_inst_n_4,controler_inst_n_5,controler_inst_n_6,controler_inst_n_7}),
        .E(carga_NZ),
        .Q(data_RDM),
        .S({AC_inst_n_9,AC_inst_n_10,AC_inst_n_11,AC_inst_n_12}),
        .SR(rst),
        .ac_out_OBUF(ac_out_OBUF),
        .clk_IBUF_BUFG(clk_IBUF_BUFG),
        .\data_out_AC_reg[3]_0 ({AC_inst_n_13,AC_inst_n_14,AC_inst_n_15,AC_inst_n_16}),
        .led_OBUF(led_OBUF),
        .p_0_in(p_0_in));
  RDM RDM_inst
       (.D({RDM_inst_n_12,RDM_inst_n_13,RDM_inst_n_14,RDM_inst_n_15,RDM_inst_n_16,RDM_inst_n_17,RDM_inst_n_18,RDM_inst_n_19}),
        .E(controler_inst_n_24),
        .O(data5[7:4]),
        .Q(data_RDM),
        .\RDM_reg[0]_0 (p_0_in__0),
        .\RDM_reg[7]_0 ({RDM_inst_n_25,RDM_inst_n_26,RDM_inst_n_27,RDM_inst_n_28}),
        .\RDM_reg[7]_1 ({memory_inst_n_0,memory_inst_n_1,memory_inst_n_2,memory_inst_n_3,memory_inst_n_4,memory_inst_n_5,memory_inst_n_6,memory_inst_n_7}),
        .S({RDM_inst_n_21,RDM_inst_n_22,RDM_inst_n_23,RDM_inst_n_24}),
        .SR(rst),
        .ULAop(ULAop),
        .ac_out_OBUF(ac_out_OBUF),
        .\address_out_reg[7] ({address_out_PC_reg,pc_out_OBUF}),
        .carga_PC(carga_PC),
        .clk_IBUF_BUFG(clk_IBUF_BUFG),
        .\data_out_AC_reg[4] (RDM_inst_n_0),
        .\data_out_AC_reg[5] (RDM_inst_n_9),
        .\data_out_AC_reg[6] (RDM_inst_n_10),
        .\data_out_AC_reg[7] (RDM_inst_n_11),
        .sel(sel));
  REM REM_inst
       (.D({RDM_inst_n_12,RDM_inst_n_13,RDM_inst_n_14,RDM_inst_n_15,RDM_inst_n_16,RDM_inst_n_17,RDM_inst_n_18,RDM_inst_n_19}),
        .Q(address_out),
        .SR(rst),
        .carga_REM(carga_REM),
        .clk_IBUF_BUFG(clk_IBUF_BUFG));
  OBUF \ac_out_OBUF[0]_inst 
       (.I(ac_out_OBUF[0]),
        .O(ac_out[0]));
  OBUF \ac_out_OBUF[1]_inst 
       (.I(ac_out_OBUF[1]),
        .O(ac_out[1]));
  OBUF \ac_out_OBUF[2]_inst 
       (.I(ac_out_OBUF[2]),
        .O(ac_out[2]));
  OBUF \ac_out_OBUF[3]_inst 
       (.I(ac_out_OBUF[3]),
        .O(ac_out[3]));
  OBUF \ac_out_OBUF[4]_inst 
       (.I(ac_out_OBUF[4]),
        .O(ac_out[4]));
  OBUF \ac_out_OBUF[5]_inst 
       (.I(ac_out_OBUF[5]),
        .O(ac_out[5]));
  OBUF \ac_out_OBUF[6]_inst 
       (.I(ac_out_OBUF[6]),
        .O(ac_out[6]));
  OBUF \ac_out_OBUF[7]_inst 
       (.I(ac_out_OBUF[7]),
        .O(ac_out[7]));
  BUFG clk_IBUF_BUFG_inst
       (.I(clk_IBUF),
        .O(clk_IBUF_BUFG));
  IBUF clk_IBUF_inst
       (.I(clk),
        .O(clk_IBUF));
  controler controler_inst
       (.D({controler_inst_n_1,controler_inst_n_2,controler_inst_n_3,controler_inst_n_4,controler_inst_n_5,controler_inst_n_6,controler_inst_n_7}),
        .E(carga_NZ),
        .O(data5[3:0]),
        .Q(data_RDM),
        .SR(rst),
        .Z(Z),
        .Z_i_3(controler_inst_n_0),
        .ac_out_OBUF(ac_out_OBUF),
        .addra(bram_addr),
        .bram_inst({address_out_PC_reg,pc_out_OBUF}),
        .bram_inst_0(address_out),
        .carga_PC(carga_PC),
        .carga_REM(carga_REM),
        .clk_IBUF_BUFG(clk_IBUF_BUFG),
        .data1(data1),
        .\data_out_AC_reg[4] (RDM_inst_n_0),
        .\data_out_AC_reg[5] (RDM_inst_n_9),
        .\data_out_AC_reg[6] (RDM_inst_n_10),
        .\data_out_AC_reg[7] (RDM_inst_n_11),
        .\instruction_reg_reg[0]_0 (controler_inst_n_24),
        .p_0_in(p_0_in),
        .read(read),
        .\reg_out_reg[3] (ULAop),
        .\reg_out_reg[3]_0 (controler_inst_n_13),
        .rst_n_IBUF(rst_n_IBUF),
        .sel(sel),
        .wea(write));
  OBUF led_OBUF_inst
       (.I(led_OBUF),
        .O(led));
  memory memory_inst
       (.Q(data_RDM),
        .ac_out_OBUF(ac_out_OBUF),
        .addra(bram_addr),
        .clk_IBUF_BUFG(clk_IBUF_BUFG),
        .\data_out_AC_reg[7] ({memory_inst_n_0,memory_inst_n_1,memory_inst_n_2,memory_inst_n_3,memory_inst_n_4,memory_inst_n_5,memory_inst_n_6,memory_inst_n_7}),
        .read(read),
        .wea(write));
  pc pc_inst
       (.D(p_0_in__0),
        .E(controler_inst_n_13),
        .Q(data_RDM[7:1]),
        .SR(rst),
        .\address_out_PC_reg[7]_0 ({address_out_PC_reg,pc_out_OBUF}),
        .carga_PC(carga_PC),
        .clk_IBUF_BUFG(clk_IBUF_BUFG),
        .rst_n_IBUF(rst_n_IBUF));
  OBUF \pc_out_OBUF[0]_inst 
       (.I(pc_out_OBUF[0]),
        .O(pc_out[0]));
  OBUF \pc_out_OBUF[1]_inst 
       (.I(pc_out_OBUF[1]),
        .O(pc_out[1]));
  OBUF \pc_out_OBUF[2]_inst 
       (.I(pc_out_OBUF[2]),
        .O(pc_out[2]));
  OBUF \pc_out_OBUF[3]_inst 
       (.I(pc_out_OBUF[3]),
        .O(pc_out[3]));
  OBUF \pc_out_OBUF[4]_inst 
       (.I(pc_out_OBUF[4]),
        .O(pc_out[4]));
  OBUF \pc_out_OBUF[5]_inst 
       (.I(pc_out_OBUF[5]),
        .O(pc_out[5]));
  OBUF \pc_out_OBUF[6]_inst 
       (.I(pc_out_OBUF[6]),
        .O(pc_out[6]));
  IBUF rst_n_IBUF_inst
       (.I(rst_n),
        .O(rst_n_IBUF));
  ula ula_inst
       (.E(carga_NZ),
        .S({AC_inst_n_9,AC_inst_n_10,AC_inst_n_11,AC_inst_n_12}),
        .SR(rst),
        .Z(Z),
        .Z_reg_0(controler_inst_n_0),
        .ac_out_OBUF(ac_out_OBUF[6:0]),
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
    ac_out_OBUF,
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
  input [6:0]ac_out_OBUF;
  input [3:0]\data_out_AC[0]_i_2 ;
  input [3:0]S;
  input [3:0]\data_out_AC[0]_i_3 ;
  input [3:0]\data_out_AC[4]_i_3 ;

  wire [0:0]E;
  wire [3:0]S;
  wire [0:0]SR;
  wire ULA_out0_carry_n_0;
  wire \ULA_out0_inferred__3/i__carry_n_0 ;
  wire Z;
  wire Z_reg_0;
  wire [6:0]ac_out_OBUF;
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
        .DI(ac_out_OBUF[3:0]),
        .O(data1[3:0]),
        .S(\data_out_AC[0]_i_2 ));
  (* ADDER_THRESHOLD = "35" *) 
  CARRY4 ULA_out0_carry__0
       (.CI(ULA_out0_carry_n_0),
        .CO(NLW_ULA_out0_carry__0_CO_UNCONNECTED[3:0]),
        .CYINIT(1'b0),
        .DI({1'b0,ac_out_OBUF[6:4]}),
        .O(data1[7:4]),
        .S(S));
  (* ADDER_THRESHOLD = "35" *) 
  CARRY4 \ULA_out0_inferred__3/i__carry 
       (.CI(1'b0),
        .CO({\ULA_out0_inferred__3/i__carry_n_0 ,\NLW_ULA_out0_inferred__3/i__carry_CO_UNCONNECTED [2:0]}),
        .CYINIT(1'b1),
        .DI(ac_out_OBUF[3:0]),
        .O(data5[3:0]),
        .S(\data_out_AC[0]_i_3 ));
  (* ADDER_THRESHOLD = "35" *) 
  CARRY4 \ULA_out0_inferred__3/i__carry__0 
       (.CI(\ULA_out0_inferred__3/i__carry_n_0 ),
        .CO(\NLW_ULA_out0_inferred__3/i__carry__0_CO_UNCONNECTED [3:0]),
        .CYINIT(1'b0),
        .DI({1'b0,ac_out_OBUF[6:4]}),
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
`pragma protect encoding = (enctype = "BASE64", line_length = 76, bytes = 16192)
`pragma protect data_block
Yyc/oI28eM5lfLRog+AiBZArKFCcH0Y3VHL1Vle9H1BW/sIOQMKIDjmk7PskdfTr0AZOus5ZyEEh
oVTSRK6q63wCwj3tI0SZ0SToaSB2p6eruo+cc+JTn0wxK3IKL8CyT+uQ17xveDbxCVqj6HaU6lFm
lcorfnm8qRz8GqanL4JjKCeJHXmmgQzHRLbPUWHVDDdcCemMsbJOjOUraIWvsAt9K+TjiCzxL7jm
5BGWyi1gTBiOHZBaOcXEEDGRqqbWVpsPhWnkPxqyrv3tQ7rBzOmSiFafBr+qwrMswypbWu+FIcQf
OAyGzLCXl3lPLQqXYD9dbwSHRtghlIIHw8IQHzbmOnYfOz81mJjfsjtLm3qAXEXiZDyzAvZHan2V
DnwGQmTM35N7kC/njwro3bXW9ndmG+sZNAHi9sJJI5Yd69oFYJ5hmXBAEvRMeWVt5s0atd+fDdKA
yj8kyzcCP4bwbImylFgG2Godf4mdRBL2+F7cyeuB3BRtqevzIVQauyXhE17gTXhrbT8LKlEZtIAi
QWmZ8D7KvLbTzN7SFC+xqQkeh52Wan/CB7Bn0gWBUVr9cLjMlkHR0IumeoM7xmokIBPJzx6XIJv1
CYNhLa8MU5xQxvWQe+IYkgJko9Fw5scHc+aDu3xZufGc6GqljCIKZ11Ymr20M5lA80YTZPk9/H2N
kFQ90iVWYUvSAD/kq8vcwzeE/G8HSzboZcIjhVlObVOBqm7VdlDjpAqTt2cgOeyuIjnTESBbnedd
zoV6zq6C69JtjX4a4KhAifM45umHRIqK62iRBRQOSgLbKR29S5ekIzZ9heq+v31FEcp6OsX4OM8R
X8h8zweXjB4nhgpALY/hgJgviaYkZjU9aIHZ4t5s1TSA/33xKssWtf6GoyPM+aiYnd4w8JGoJx4m
AVQbr/fhHZBwu0PqVHcUvrPjAq1kF2oS58FT/pz/GspRDdFr2kVyzpfWls0HZhGf3jd44N9vfNcp
7gA6bTO6ZDcusy5sWtPJ7yJLRbt03O99CyzmMiqIVEri/2UUChYo7VPNq6fF2AWONXbXeENGFHLj
wZdFuzRtOk+0VqVbby+I07sIAw8tulcgLCaZhmLjGmTV+QvjuXahemtUx09Shk2V1KfsBjXc2jUC
EiSmEfTabhBZB25zxH3mDj2a6NGhJ6dbEK3LAv7zpBL5UFjNKZrhWBZ1XNEm42I/HQsjjpRW9M0C
fLossfLbAa39VfPOvg74PdRzOjD7P/Ok0yfjLxA3yfERp3kdJyCDNtWQuzLqOCeNaSX2Oq66PZGF
6hE7MkMKN6lqWR16zZ3CYF3+Qb9FwyKymlHuI1l8PZSiONBhTerfNyeb4BP8Pc+IjBesFXcJ8/tB
vjr227nysLtbWGoZkruy/Io8BnES0r7njIMqxMj8JbvS97f/zyDmHKoz42G/qTv0OqRTCka6WUea
mr+DmB+NP0S1W0HPG9qkDSgZ2LlYbG51KB4lZr3w7ZHQBAkFh8mIgZwRIk0eSZHcXHGZNaL8bFi7
ZRqcHXDwZSI/RL0ZcdzFpvNQEwQrthIm2TMQM/1bpAjnSjuyDQSODHoU63RMqQS4MmV7o67n0in4
oevvlCq0BzHn4aHMh5T49e8ZhHqShn8IW2b+pZi8xMl0umFD5MtVn7fmWmaG2hZYUJQv5jBmLfER
tToekNNBiajE/KwtVxK4QcDdfKiczVLp/xmRemrCC6Y87RFMCiw2y5sh4mHneSDruhRobx/SMvwm
LJAYwQCCo9vF4BXkudw7OLT+684QxMA8QhHWnfwvQAMnR53mSzmsKkOdDCRPWVQevLs/bk+BruBQ
VMRjqb2EPz+vX+D3yrMTnPTR6jjvOQl3KoHlltB+hQtQwFo1tAfUZROKGnsXcEgsTUffV8CuJ/LX
UFHfANHEqaD8IlC6k7B1AC/zj34VpK4XDRbvSXeTLdnDZGBahic3oZ07GTWoOTPy6mn9HcKL1VzH
VGmrf4Gjo5SxNZa9fBmkGauSY0zcSX1Uaw7hdYClqtPtpeAUpP+HfoiAXwoU/y6WFptSGhKgVP7u
lTnFpd3NoYE0Zxui8aMc6RuHemVcAC7/zHrybWhe9VRCo5GAQvOKk5yOOc7TFH6/d43+M3HdBdMS
JPFlyXUzJsSoLAC2c/t9LfOOBfvAeoVVxXyTTjTqmEntgm/ykdmi4YJtvjuEv2ACH6mjLB2d03x9
EJ4HwAPGvkdQQO+vAmGDDzcp4bWXT0l8mHxhuAAt2uBsiFXMykPQG1I8oHCpSXLz6Dm303FFpBYY
8CzwAAjiFGbOIZ/t7acasMhAcw/8Lkp5dssGiD7tUdRPAf9gygHDMzcUiHbNY8pEWcnyFON0O+WV
H9lSp11A2xEKilrzPuNczoCxLRzO/CBSYPfuaZeLaiOWIxQBbEuA1qKrPEWw7z1QTjiJ97jbyg51
qVb6CQGf/JZhysvdSAWK5P8IamjVgV7BBRIWW/zT4DzlNQXerYWpb0La+wPPMxzGCPxyLdAtUZCs
mnSTCCp7O2b1+Ar4uPnM6TEKCjyQNs7KzktRuO0lmpW11yKDO/cGQ5f0tOrvnrZjuIPmkgRgaSY7
HrvzPi1uHEwXyX2MRw71TcOFOmQSUWSYiQo7LX/xptTefLZ3ztreBkvnJPZVeajbzaUy2O8k4m1I
W5mJ3p+qdFNBpZGEUVwrgWvNLqnQYiwVRfaIG5qoPNg34wSZAPlVOk3SBtSIR6XyLbBTAKdOaZtl
cECPfTZDw6gwL+Snqrj99xblhx3Z3WDO+UNdI0d+1LRAdtYhcD7s8TqslWa7hnXjQu9DprU/uFod
hyQSdv9sR9+HdlROnV/8+TLbOPY4JA5mljOluzcQ41hEZuUG/wHCxdDaJxDsTer/eA/cqYno03x6
ZUPwXon/Pb29vDu4Q+CAkih+dzasBcTXmr845g8fsNe+AXwxhA5mDe/s7rlPmrZOblwoinqFrCet
V/d6oSbg9eXurq7TbNf98/CkFvjXTcqxI3iEHmfJ0MGW+n96K/8jRKS6JdWn8M0QXI6J6hcqYZfF
S68qOg8e0R+eAvhOTLZm1XSJkf4IxZmu4zUt14pwNBfhRxu1rXlOD8byTpn/jbJUYxJ96vZ06doU
6eAoSG6476UyEWbBpHQwluc6dTKJyFc8V3/1zNuVjWIDlCR61nhDtJhEilGRqOLqYyd9Kl1flk2b
HSRa0mHwG9NMXnePp1KzVnAylCh64kwYHHMD1MARVnlNHnOM6r1vTOHuXjMJTFrpi+W9wFOykglA
FMsZHEDX4heAKqsYPzzHVKT9whpapfs5AOczaSnZJPSvIWkfI1PU3vbMxX+GWa7dah77Pzd7FJVK
/0c2P5K90+HbkwnFUlwOey6a2HNmV0OCMEo9yfKfH2/eoS8L8Esp0sat/AV4JqVFkHSrW8n6MSPn
I/yo3YybiJO3bkJZEfiyPGHeDXNBPliu6qXYpRLDaEGnBSSQVak2CgTnI6jbKHwh49HERYtHgaJK
BvTshkBCqx9rDLvkRO0bc/ddbGR9vVGRqM4ofkkPFiMPs7Nxwuacy45ph771SCTcakVJY+sbQXHy
LgkKCR+i3oqAyAvo+kGxNGQng6ojW0DypKT+Gfp2mOf4WD6Q4nxnivk0tWpogIyl2M/ZIaor2sW1
Z5njCz9co6fJ30ZKcA+bGKIgSlPEhf+GEmHT5QoDN0LFiCDmeu1x5R4pKKAKwLljF8jSi3FXTvwU
glDwd4NLmeYTAz/l203lWY0/mcA7d4i1rFByLA0amfpyahna7hlLEaNtzMiZa7DAZ2IQDjq0p+Nc
x1wsS6KnOaJZaYfY/uX2aOGxg4pdi7j8HOf9QgZLs30JrpEhFN9IqwucsTBUpv0gpGDGP8wi1X+/
YwH0Y/4Nojg4WhmwQD1JT3Zj7IS6U3nl1aErgX1RfG3P58kLGCtUQZ7JOU29Ju1DSaMIFfOwYOWI
fHpFCyBtn+eSuhlgJORUaYo5K8n2VovO4cfrnBjo1J3+9ctmR5M2OPufQsVt449UlfBgx1gRmgWs
FuST1S93Rus++hq4e5ujvz6yHKsmFJo8+sI+8TVlYltLur16j62xNb+swD2KV6JL1ne1pUXS64Ph
sWxc+egRxAt8tQj1ryZOlHEaOkOxXT7nMleU3aBnQEmlKfiqrXQKy5Z+FFwWS98bQbojzpHJEASV
9YCt7HXLSiqXQY90Sdx8wDnXvchRY3HweJZ1u6N5US2Ynbl690G/LuxNZGn/IDBOjfSrlQr+hHi9
kemQoSLvAdz+Z7l29qEtVOq2hMmPfkLNAST8KNWVHMLOzAHWFBtOKSfSsvZrXrJs6vfzlEiKDrQ0
CMtWFPWYVhsDhVEhEU66UYC0ePvn+aAo85yOH0GkA5nbWEja9DCKvork1SHewDGdDNH9JcL4qWer
1JmHWSAZt+19PFH8qzVxv9CUn6qvGjd2iWyxHg1yZLtnuMjldZr8DUL59nFdzFgcVSKDe0vOQC7q
D+1/UziqVHyIbDYhGsEPh1Rhx0CmJFnupuuduq8/nc6TF/FAZQbiiIzjpvtq4ZIk20NbTrMju7+h
uRpGMdOXdTtw/zopAEtZ02MJKbX5HMcM4kj2N1wj02h5Ul8uy+I19vlrSCGY97ZTA5u8MBfBW0c6
Hd25TIs1AW7hveN6n/HWvsd+OTNSEWHdORgNR1Lfo/3JXfkDgHy6lQaLrkma++MefCYl+rlidqlL
RkXn8zpcSjBG4B0/i+bKdI/ZH45temQKWyPwuNL1UhV4drXnd91kGuE1otVIfX6TO0oWlSKsm1H0
Qs7KQCvXYZEQpJL55530NzuwcMpZJ7+x6pgG4jnSHGN36oSQ38OnvyrCCKo9iMn/czYUCuNxFk1H
33lEYibpFnCkJg/eE9LocMzfP+RJU4jY1Dp237MSuyve9NqTFz9Cb9iIRfyRzh8t+Sim25jMxbJT
KxYoMfC3c1KBaIyrl5sXdKJf5BEn1+DoftAko3nly+VULh+QB4Y74j072gNDTAvtqdm7mwzeKawk
qDI+AqfR9AtUTKQZg2h/HLBlVO6JJFRA8kH2yqVAdksqr0+eeJSn/v/pPMuqHc67aihjB0l1TrDB
PzMGFiCtk8jbK5SiSTTFfGhbRxaDsj1pm7dBtpTqc8NVVA/JLwNCrvxobE7sOTK5f+NnvnwWrYgt
Febj5w8Nhp5vTY0B9pMo+RQBlkhA6uG9D8+TYGppRm1Es6lGFA2BW5NSuvPWN+0M8gistjf8ImwL
/PqaLyG15g4aHPTIzzEN5+MunU6N1AsFykGNib1j9mkLVYg9lVQCxaTO0MBS2NMXROECniufnZVF
lx2YB5ehJBByXvSzVyk7jTyM95OlJ4D5dAkJ3Mw5RQTgsuxtHi/IvRVDfg50UO7dwvoF4TVCRNAA
3NT+RHj5RXZrjs74rdnCByvN6Hs+kbNOV73BOaXxC+Xld75Ru1NKAR68RzLVMrGr0YVZZ1CcfDXo
OY5AXgv1E8p6XRHhMqzayhiHR2eyznr2JwF3RytwtPnj7qDYpggPsWXm9khfEL9g5Jf4i4jNS42a
qrgrfYNEwYQ4WvK7hvV8UC8RC7XA7++YUr8IVs3aiLeIC9XlOikwEwO+hPISwQ+VhLVpZKhIk1+f
4vBgLqifBctLBriezGCsQq4DqVVS44HqNytbUmgHegcaASICAeeR+/TD60jPQ73lVGa8qEu0GXbE
UKCumF4s5TQTfsXbtCikKV8Hn+m5cgFqkL7uB5uD8G73v402FLSQ70Nx5kigrSV8FLl9UOnfiMKc
LxL0V+3gNhZjdk0wntkcFq+ZMyPbPw4WJ1NcxQFY7KjX5BwwsdMWIXmrSobqYewDxAmzGByEjsmU
OyVHOUWEI+74fJUuwaV0+iy0TCRQz593hvsJxC4a8w+CLj8O7my2m3BOIjZ/9zCHSLRVVbSbckFN
Y4x2nxpP50nTvoT6Hk/sP6o+JYcKpA3IUTsEUxKWdgdtT06fzVM0y8hFN0Tvj0V+u2aCguU4Ok20
4Ly/2uicAd6iGDGDVUedGOsUa0l0N1Iryl5NGquQNHmeA4Qu1ejEQIDc0AQdsGEd+8/LJ2E7BvCV
MmK86V+rU7hQj2hOTkZ65frlkwFJ8Jx0KTVNQCED+ww4UsVQ5sUurJNJhkUPmISaKtrq3n1KXXQ1
0ap43duQsFm6SMkmLnyRuB+okswMaVhsgaQx32aXJ3g8RJ+79e3faYK5rWHjpOUbXuJ3cxYY0IgF
vRXl5kOJTb+GNgrTHb3nrwBd4U0bsk07yuDQSADEOY85BNbza6CqW/KRC14DPVrEaLPwM8BCfs14
rqHth8HyK7gKxPqB3DgpWBbVvXWhk4UZFqdww0fERI/OkIU1MU6BHZPWus8drhj2t4z1a7Ng5vWA
uy3PEjrd9TXaTEZJoT3dhbGheNVP26EZ+G7PFwrFPwONhQdZwWze48YyHd4FacGqO82X9lkKmuIo
fMhixGWaEZRyN3tfTkPDYkeMglEsncuWDp0h69YNxrFT9qCFySOlvGdcAtBUX4e7iNj5RDtDk1JE
J0GRKvIkssDK8XV0ZSiN9hh29Wed4Y9vPrf/q9Ptvd+DRYAZDSlF7/8QHNEpFgWssKifG2mETq59
dTFOqel27ioTSjoViphx07PcrQbU57KMM/6ht3B1aVkGsOgPtitgcd9MVXweBRLXpnXmGkTgqTMw
LDNAFB+uS7vvloWEUY2Wy7/8LeeYOkg4kct/l5tYrI74uc/95EHuYMYlWXP0Hwf9gPWRrEjPjRQb
r4CeTVK3JnIVcoR51shdofbwF3KB1e0xe4dylBZqAh/yWbK2Z12K8Y93i4EWHELoI6yqP9KZYCdZ
k/o1nkUIUmF5Biqq+5iajielYn340VgF1EfQQX0TTDoEP57Gviqt+ElzI73y9H4bMDfoVCKcUe9d
Mr+SaTxn2bWKcKN4lrBuIKl/scyJj2C2nL8oJaa2Sodz980oYaDescTSnz7C1gaoLwG0eMBhPlix
/WlpfhdITKatz+jsd5Yl2IFHFMUB5prwzYtYN35lSRvMv67wnn4ZqAiYtjztgGcY/rGhDde4C8Hn
BPMynPXimHu3w0KVcJuwDuOZrnw3M5cBWaWvvgAPHwuoVaIl01CJiNFC8sYKISNeOwGnF6WE2JcB
dQlOEK83OrfXUDdVkZArkZN2ploKxmRA/ezDzdM6aXffGzD8mkQzfpAIrF5fSZtGay5RCOXTPNKo
HnbpyDrPf+qe/rTEbi3SgqeHIYydWpONqpnQjMpY5m3Zd5YGY9AKKcrU0hNOQsWW526+ur2J6c8N
cBlBOTTYmRXqdHPfNSSB8vg0maW7fI6yJKqv0kWzkGoPscA8zhm/PbSeTe0OykjVoSODAUQUbvKA
ZIau9rNm3zQ+/SHWHeOzRHmm9flHu/BH5+pge/3/UBAoqqtqy5CuWGGFlwTDaHrsH3sO3HD7tKZ2
mKEjiyx3mL/sMIv4PcviwNHT/eTaF5hwnzBqKpViGrjO0eb82c39ASRqrNCVxXKZo7H9l3envJUv
vKtEOmOccmcwWYmrMXP/vXMTtlJ6wCgTLLYsW2NE1DWXIzocUCwnkJHTzFgcmWib/oaShFb8x3Ub
QBM+U2rnVVo2oWg96wdMx+NjNKXufVRXJ50LPY5qdsrn3jJ2MRmOR9TbnB3yZanERKgWuzNfwji1
nZbTVXNwov2zEADv0LIqYCgsvAs2E4XHAQapicQ582/5NvrKtaxZQCy8YDUXSEP4vZJ9wnEKysL6
i9q9u54vh0eAxtYUSesJffXilFNwHMnHs/BKxdW/NNhMTPfu+O9bna7zAHea1RCGXwKTpmoyjf60
cSMaS3Jzlh9NUXNvaNsJReEAgUhgdV25aeg6bLbOlM7hE4Exv2lrzBOhGggK7xqbq08JznkrQ+jU
H1Ut+lSWjgqToBPpk4D+69IC+I4j0jSoJX7ImXINttjfPM64TRAjnjXkeSQh6DaBrl1fxtW5EDz2
cOySz6mH58evwWqCoJGFLVEGvocMNv5QaJbSybrP7eH+Er0S9aXoiAEl6CN6o6FFw1fHaEJgv3EY
IfEa5t3IEm38aPqhqiZtW8f1PwmOU88hh3qVFBTkZjxK3DBax5PNjyCkafbAjc/YnZY1p1gtrI6Y
t30nK1+7OojU3FUBXD/nA3EAIZ6XL/Bs+G/IoHoMLOXhFdEHDZSPWYlz+S9iqIhezO8eFLL3zcfG
VkLW+W0ESBeHtzCpv1TLB6zDvc9W1gpcowfJIYtVH+XbkW3v1GDBdQJ5E1MFZXSURhBUOzWm4wZ/
MevOMHUud42fidbHQ0vUIoomMiB5i5fxTTKO0EgpoHRUhIRWHS8yjDEwr9P/f/29G+3beROZ1tzo
2LkdjY+LXBlzuoQHPNCWSsmrmtcqMRk+xOJDx0XHbxVtMQt5ayOB5sWOJa7bD9mq98waQQPpDrED
qnVEhebjsXd5+fVc3qFyBerNJMdhx6OFYaNcKZbIInVtp2xnDApMNn2R4kS9UkNXsu5qoW8k1DPP
tpFbaaooru7DJs4CN73UgGp0X5ZWZJIdezY1Wjs8zGDWvaNylPtxUKhB/xFCDrIuQ5M4vdIH75WK
XVuzr7MwwkTupqMNnkMiHFAmsHM98w20z8VB7L8tMxxIpHBYzYGtqV56m8FNr8fTqwIbVfVyuvwu
u4Sj3T9i4VfcnEeOQ3zS2Yf0tTcE0v01cply/bHvpDKqjfbgYkkfft66HtpDQxy8mdroZmVIg0UK
j3U8GWfvH3WMFXEnYNOch+rTz+g9YEVXk/Yl/xNT4CL9KNd7/cXrxuM6NWNOmU4XCZHmEHk3LR1W
r7JHiD8ytjKSwITt9blXge2+4keGlPSSwFTWvbZ0XLMGJAgqrzX2t0xNtHS/7p5iEJWsZjgqV5BC
VOCyHrMrEw+51D1VKB2tsAxTKEh74Fq/jFgQYmIM8KOFXfCHRmLr889jsu3ax2qhU4D70ojCTcVr
1uwdn0RBqQSE7ZhteoBOT96NuLHXrMRhk3Umr9DI8vYP9TpFRkzXRcXae9M0z/TU5QlxrwE+ZpcF
5CXCUfUHLkMYyBurhg8NCy4QqOg+5l6hodMbOlrIuWpUvYnjDw/LL6viQsdILRf72BDP1J9TbZ5h
dH7dUlJ2UOkzzOVU9UOw255J6P7ypA0E4hGN36W8s+NksWcMQ7mhzbkIiGVmpMjtTv5SoyBIksTY
6YTKAzVwxpnrK9o6j97a5UYs32/EI/ZNa/DMRcoGxeksnmJ90VN8D2nSFBZ1ULxww3OJeibBctGA
+mTvSQNXV1NO5+RHC3NRtFEG4eJmhOmq7ZnmbZ8rBYT/T5LjmeCIuXa/Z3GcbMepHjQ+ptquM3hB
W0WcNBWAYQttp7PFnrHpyd+o7gk5DFzkwx57633pVXcPGD1u8tthkLp8q0Pd9IzKm+ruDDg2GxGr
ZK6eTDB8/3FwKj6OIu1XxP9nj/0Hg+KsUXkHWo+RJN9ZwGEgKrHlM+zQuohc5/ECbkG2fMUdYJ1H
pnRjhLvzauqz8UoFtxVHhm8R2sF+N4aWqofHEMAjYK4OxAunWkI/HccI36QUwDZ72e6pHi/Tr001
fZP7WopQCPN4oN/yh6pbZh6sOglMC+PEQYsE4GT7z8vJjsE1GmPCj8OieT4qk9roIGRktFnncLAy
xUBxnbAHZ1vDgfr/1b6WdiGggKfksLkSA4+hHgMkST3GhHqHt93icpSuq+NEybDaIKU1CH6iOu9Q
qIgPgxt/S43kRuVvHKqDkDWzVeWqJyyxPxIWbeklXWVXQE7pHnP4c1E/BCDkN1GyUAoyR4n/N/lK
8IGAuaxCf7ngJdzwLnzqIco9XZZhBgNWUbiF2FjrBm/OxaZY6jVQjvsNd1tf+rrLqEtiOIZLwYSm
C0JdGPJfBZ1wE2OXbOKZFVaROrQIBGSnhguQ0oaASmCMTn5C2+kRWeq0FTOrQ0gs2rERQr3dtnZL
hagwtszdFoIvaMshhc5QwqEyadEnBmh4BbqbB7Ih6LtmplRmizCPKGK69RXLoUMuwrmxa1wbQtVj
rFODfPlwTNiCnzbqKnNfMAck51QU4wR4E0BbYZe62nA32DbGPGfIhtZGffyHPjSMGSRmZmkKTfMx
jZjQ1L9c+Hyyox3NfMUv4Uwm9VBr/CuWbAtdXb8kPfK53SxHzJBbcccpnhLfNJbOirKcXMClpuB+
yYLGEeP8LDDolG79Mjtg/hHkiSX5pFtYmyYuUIWFN1bgtVQCaY8KPPD0lQvCde+y5VZ6rkcExKk5
2DXqCdRUMv3Jg0yba60EFuev22XVcV8SsWx15fELY7pfZ+mWF8PuVGk7eSWGqj85WONSsLY3Bacj
kzEVf9l8BNkG9FdBVsSw/93qJqKW33yMDECnHZ2xidfoI/XVHPzJuSKYV2u3sZsU9v5LyUdvLqPz
H6m2hm+JPLJlg+LfMNq4A/Ag/UIGq0G0XvjSBUpeZvsWLtWHi3JHRMPeQRYNorMCeuJers8cWvLP
+u4tAkV6+JE4CdXmXD7ZQ7po2teFt8DyjXTxo8y/obCQS/iST9jQe4/vgv335eTb6LycH9UxJkVb
+RaTaTRWAWgPxwaPU9BxYaDNLQUEwFUjduIvQX8HEYUrjIJuiFmtXAfuZkatbJLgB/ykjkCv9yHN
XTerBZj202hPv1V5n930IXA/pU5/DEJqxX9INZjQiLQUsWiAtQ7YYENo5foRMUYvBJeyX8hpid5e
uxdJJIrmTmhnOeMe6OiF9CEtXxv1BgcAZTjnX2aiKGT3usL3TWCCGZr6Ln/MIphrOhQRfdu1Gsqb
jzF9Z6M0mjajsYj8lJJekhmPYo2h+m1z8RTCZ5EHxlm7PS6ceSorYDk4oQo9gFm3CVA11upGutsf
Mw3X1lrV9IHjNrN9JlULZkzARJ5ByFe092GL3MdLBRSke6Jq7fMA9qiXcpVzMsylLPm5tArY7NAh
BKPN60urOfrmUuVb2C56cAhaHiuiJDWP/WH0t/hjhwaBbNDxn8waORXbRXAmhW8ovEHpNiODivIv
OVDjsPaILLikbAJ2Lt1iBmAgbNuu+RGKJMXvC3S6XN+RM9FyYBXGHhXexg2xhspKQTmT/G3O9VaZ
dlINAxjkzaPtdDJx+2qjVnsRYn4Lx3e0IA4i2uCDn82ihnYD5+fETyd4/jNc1EByGeyLsK+PvdVy
QXOjS0paYYe6fGfGxQzG41gDalhvfbVXKpGVeVisNNVZd5ETLSqN287+yp8b5C3lFJjeYK2+E85B
yL/5W9uXjojh4/CHnTyK5wfVZJTGBL6l36Te6oidRVAZNzbodigYhJS8xXY6I9IC5jtrtVR0DA2h
eTO6TI/bHhttzjaJr/UOUBVEqxTdZfuyKN2CfmDgJY7maiN/KWAHTuH7sbpexI3Nfd7H8XDtwoF2
MQzi/VmIJmSSmwVTYRnmF36rBr6l5F9Xq2cZw+wY5TYJltA7MYXJWehrnsRSlbRhgT7q+yyDB7nn
oawIeEp4qoApoyrtTSnUu0EEmw3YV2PFeDVhsqAgLeiqmtLk+0y/FrUV411BBWayN2yghdGsogp4
JZkoKMGM+YnnVl86IJKjlZJepNmCMLNcykSTbqdJ9ICLpwN21KpLEfFqEkObE0MAjJ2E+P3io4GK
kjfnEOCBkF+m6ahsN540pCV4VcFLjnRURfZfhfsV5ONlxCxSB7tpn2uI3M6n7tCCJpbp42XOymsW
mdyP7pzFW4Sa7db/hu/BQtWxE1ShuCVoU+j1UpEc0jdDw+LYv5jHtVme2VdDyKb2VOYkifaQ87uw
YfZ4PRYzX20NoSVNbtL+uoPNbqsO4Bf1sfWIKc6pzxjb6BahlrKxJOVK42o8sNkL5anliaQJ8mBZ
FlXiAxtjflNoAlZ9h70pOxsaNhRN3g1Z8CNg2PuhuH0V7VUTnVmH0Q4GylS13buH06+SZbA/jSWc
BqiZtso8MsKupQeZnE3FDWmbpKVGc7E7eiSxWBsaTEo6dYNyVeysGFsGGnM21ms1kVGJp5Jg0o8H
3mzXthnVct+tyALdJHXtpT5WgZCXv6spbQddiLC2qpc9kwwQ5U2jSMssg2lsximhlf2yjuG+uKFz
mpBAkEpHz0I4RiBJNYQU37oTq+yfr5gMhC7ceBIog30O2I3paqyMiohJZgmHBaUXYxpBDrTT7GAh
mWdl7v8kjHqXQjBtiqBJMpNGgpv7jiJhFyUkRsm/sNG8emXK1vluxcCzpulgeonwEDp7V1qgMSiJ
QWkj4rkbo3rqdWNoS1MwoRDrZAUXRZoCZig9lg9NasI2WRIgSjtgN+RFxdNriv1ewzfa1q0GRFav
HOarhRYOG3lqvJjGbRsFJfI1mN5ePS9HyNbyU+5QoR6cobspV/4zqLZEp8tIquX5WFKDUjIm00Wl
q/hd/O1SrfQ0B9AkK+v9ui9XGAva5aBuIsnAgrm6idRSX7isXYqftbSBYOLaEw3pjsNLZBmLc3Sd
vUgSOL/wsZ/fYzg+Xwb18pNoVRnV5UwvbPMrH8r5n7TJSnhbbwjj44twa0+N2GdHCJtfdevO9svK
bMkhm15bCtAaTekr0F8D43MWNKSmjPrHnVDsgjXKk40yAfeDkJuOLSYePa0aQ6UKBRZpxn31btxd
znL+exwp3Yv/Jqa6gFoL/c+wYKOFLbQOhUIg2hrn3aNgnApbdpfaeGv9G9JMck7E6iSVPSph8a0c
7370E4xa3VzEjJVOPArTHV0ROzusrJFJcwbHwbb1hFwjDZims4pbjXhuPnh8p6ivEshzLuvSgTFn
PC06VWi9+Ug+SjIBwvB1Bc/jKJ2aPsHpHLu1Wj3O21gx+wjQ+Z+OSJ7higO9kv66sFswk3Dijgyd
lXsz8W3pkd/LzxZaYVeGjNLkLMoTXFeI0vABh+P6Lm8yuifdvBj5aY6FOCqeSPdG6L5D+uMwzxAx
5kH9tKuv1wBxRlgFf5arxTZKFSNgMErfiCxJFt9FqgGnBNmUWiqqLR5kYe4qlBZSsFXIxnr/j5Y8
vjT2WwSu/ojSfe7q3IXV7burgJqG9SL2Iyuv+sunSwEacQ1UmXuA+Ef79V5VDcaaRoTla/b0X381
sU5us1RfhTO5eZK5cYLGegdJKNB1tfxHp5CY9fv8elRE5XopYBEF3/8356hkvFUnBNF5/JmwJOnx
ExfgwF3LWFAywUvoznOMOx8NoXtUe9Hc/fVV9NF2chelhAN8WBhOztkT/gCQJVp/+N5Ahg3os1Pn
VWMDAlebzTFsPejhBkbrKH4AEDHhbQdA2i2Bp87DwcUVkGP//wn1GLmp2bb2K/b/uBMp/v6hXZOu
YeHw/G3NBbC7dFuZwOUri0Ox2rtur/+1lu3gDdmSHRZ90fJjLrJvxMHWBEYdq8CrZeg9aMGJe315
9msBQcwZr+JUQ2g2NPfwX+J512rZxmKA2W1AmGPilx9TieJ3PgXBkpJKVDR1F3wDFXxtMwYA9NX5
KBA4nF6fqjXFH7lEs+ZV9rIxWBtpAuffEbaWPI6Soqsc+XA6P9/5PvVsGAg0fJ7EsyXXdzn95Ki4
A+KrkdCbrVpFBTIUiJlkjd9ljpfEahj3mw26DAAXe+xvk8RLEkH84Fdai7wi6KYp5ttfRWflR9fQ
P2JGo9oSoQJvKN6PLwQ9MjnagNovn6mXBA9O4zWsrXjJu+UdGk0wQUBIIQ6ZuPWYVwV7oqYJGgft
Bk12kOFWecftOX0nGZolA1CrSUcDi2KDAV97zycDIb4tG/OImI+Wd3qLlQnR8ywkPZC3FQ+75NzB
EeOahGzmKZmZA7skFkqM3Bf5eM1PABlaXX1RA+IMutnGqYaPlIH7b/EQouBKtmTfdR8eqXCzpwBx
xnln+vZ7IlAYpVagDvKKrYKG8/SrXQ6t0Ieb08SiAPh+bWs5AN02yEH0iT2Tzjhx6lOfPc+a6UXc
at00exOnvikkPFRkM/gGxf++d9sOdSrhYpufZ8frwCHKDOJMbsYfRprudcWbTz9EcdEPqq9R2Mur
0ShGDOuVs4+CZaCU58MaiXY/x7rbnf8VldjZnKyBXbUL3qD/Ay35uuLk8I6z/6eY5ZbHyRgxB2Pp
/UWqtcRXTzXME/yfG6sUA9N+fXScMageXzdiakUvqPz7iBNYO0KwE49hXedGXBzAt2LaklTeGNCu
sygu0/jcf0S3CNF6xfmEEeweZyl0/qdEc9G6FR6rR94/AeBrbL7WWoPTGh/zB3SVGCbIA3n/vNdc
m6md5mm2U3dLM+ysz3YEXOYOkEgGvR+drqzGVbXsyFoGKNrv11DWck6DRqPQq5K7sveJ9gorisIS
ANCyiIHlJI/6X0NSmRs8nxVmiinn0ibSyXbtjH2TptiaWcDyAjpQF6A2KJ7ZqYHkrNAXgYXEGWGJ
uOEgVn4tENEpx+a+horG1bPjWmFVmx7TQH3AE7LN7OgxG3tagH359ikuuMLd7wjw+wKBuHMziQNf
YMtPvVugIKUem/wg23GX4PdcS628GGkvrhy4XiVZNiBuWv+fPTxb3Ba4C2R5XF5YFsv5nGRPM5Ny
b7VDwh+gKoKcQ7stnmdSi0ItUohT9uxRbbxqGt+Kqe0GC0JIH+PjGXzQBZcLqgROe08/mBjCxKB+
ooJYkqHGBvtZQgKbhOR+SqxTkcWH/xhM31Y9f1lYUrZHr5ZkrnSMXSlMUKnusbRb2xAlZHweW46t
A0OalF7eUCkSPnr1NDMEdBWpG9Mv9YAmNa3K0hh07JU+4j54KUWmyT66T68eYi27eS3I87Y9lrV+
G1fMZBAhykz0hQF/yETTTpvfieCKQNGg3GULpEZL40dAKNfCfjK9T4REAyXI46GxJQrdtAp27a5R
y+AJjuhao+aPHq04hSkXdbSQg0/KhvvqoCWYQ+YpCInZED2AisahIPUEe/yRNjG75/UtD0DJqn8o
W0znvl09m3TXDY0IS4fAPPnV2C76kobt7T7ajxZVn/8ZpNmExjGx4zTqYPxJ7GoVUoTD9/NL2uRO
iZWcycAn7/TR8JO+ecBYGFZIuh/jYWuZ1/sSJD/69RmcDciGwBl0zFZZdk3DA+pOW54PeSPZxzQ1
8Uz9xVSFkA4VUuqhDG0KRtRN3lFd2Cyn6lEqP4q76kda1jNZYJeqtz80oYIZgZKH2jS9KNQpYezM
p9WUuI/WrnmqIZtirO68EQY9Uc5VoTxiR54IKgLUSWiDw2UM5ukWn8hMJw3/DC09LJs2Kk0uWip0
dQVQGQfL//eXpeP54xgPUl4+FlOpDj14nkkLmm105jthhHomIaq/hSYTAEkWtTl73jqbGUikMfDk
CIPQgi7z3TqBVFUv0RV4VcEvqPQYkDGoH1knhDpJbh231G+dcR/36l9gIe+w63h4Y60CuTq8HrlF
VJa6w1Nc2uDuUlNjb6y4BK48TVoyM396wYvm8PaZMU48q9NB9GtJ6ggFchBd5BLcWEm7zxqeRPt0
nQNzmgOJHvs3TBG+ox3fo9muY2Cv5ooLjJxH0FfLOVJsLstcU1Jc1ZdCbgSjDUSh7ZFGAIcX5fic
yr/dIcCevSdkDR2rK0ZItLIqIhj1vf4ksUfroHbimJowB0wYVG1trjfqJBQ5I5WphecdwJGuRAaa
US3r9OcNbas2odr1tZmONEyYWX/Hgl4f/SiOsL4ISC2Z0eOw4YVDDhBKYf026rN/JSz5oNUokRY0
yD+u5iLMmt01nfJX41gH3zlod3/bpyQY+yxYQN7Iqeiase4bC6Lblh8SgLHFZ1fdlwdZnhjFuymx
+cUKUoApIB4wM7A4xSwboAWivRW98+pNAzZsFE2+r6IQWw9f3r/3RDPYwRRETsrDa59bdJ66i8jt
UhiRCfKzwaHnTBUVz5wz9aEruqwRCZ3uvXi0GBcfMI7VNoeeMbW7h1Btl+dNl2QeTpCM1NMO0lOa
m827BL4VMX7TWk2qKORvj8cdCSmSzE6gLx1tuEii7weS9nImZwwj25maNJbsRsNQIV0JZXakc8JQ
zpqaL8ZcaU0F/mxVEgyOK491/1B7n7X7Qu9OqAJxeFnjQzT+A8TUo13ReVwbg/qk16pvNcD9o9Bd
kq1cZ/dCtFThAzffEYpE5/LMrKpVmhSnfpd9P5P+v2i9CRDrnK6js2WMv4Uj19SAcktCZ6S1gqpk
6OBRH5bSMZAv3m1AMV/ObjenGI1s9M7meiADeTxC55dpVpgIpLs4LQuyTouhaGw2c9QfPAXw9nZu
ZgVx2VGTx1x3cpPw/DMwhet4CLn3OZYWPLwCK2sdWgy2vLgGJu5kODjL3ttm9ArztPVSTQEqqrRP
9DokvCQJZswO4E6Kq6DevGaiVDrbEK6ORi1ClEPQynfDMz4E65DXrI89IcUbL/2WCZBOTeQFO+d0
HNIqfIcKWbF7XW20XT3+eAYDbdTass54JYEiQZEcK1KKdOxSKZ4GRrAVTu/C8KjZfjXQOSSy6PF3
lxUKDaeMuf534jNHTYItTBlRJiHpypFUitBO93NxJleHqU8U/GCFz7HhR1ryg7IQIniYsznVMhkQ
y8w28jklu9Ydmu811uvOrprpelCEnC4tXwA3V8IsJgWX6HFNYCC6rTvJQDcETtTgSG/09/f4WecD
hJD/Umr9o7VZqWxhBj2oaksNKo6hpi2i2VQ13AJyqHYs6RFsgbBEpfsN8eWwzNpvlFiFqGjc7WdI
fHdDsxd2dZKG116N0V8VPOyi+3wxjPeg/L2/8nExAv/04Z7kTullwKT9HYsSTtb4mTnZkkyTBKVc
vCbVPRsWUsw+/DLbTtdQOg/p4mfMuW+JgnS4nrLTXbi12NeVYeJVKXTPmla0FLre0zv6zyxzolai
XVNkIbhHs3ruok7kxkOksBc89dOWnCohXr4vZjQRZyqkCareNzEuEAGGlymGR2Jb7er2WWUdc17c
PdCV7HpllYW6htz5hlP2AwIJJw5Oe6vMjXWr0gr39dg9A6pX2F9aPA+9OLHnKyTSSYbnHbeTKcBB
7xWXshmsJE60/zxXhyVGQBYb8bCV3FtDAsnK6+KH3cgWgaoMCgO6xQCtICvU55VZDJILsbHxfFsm
C/Wacta293Qcez9sktC4g5ifZRw/qIEu85UzrY/vHg02mZdSLypUKazJ/AYiCHiHDTJiLjpcoKdP
8ZZWEEwP8rVMTwRDbSrPRUOlFKzziTTJH1z2JRUs4L2Q0HAqpPGHWu6QlsC/Cr9WaWorqIFctDVd
3A7Y6y0J0iH/O+R1PIVzHp0eJi2HiX14+7TjcyRm1g6wu3kI/AR4OW0MG2Z2j+MhKXg0C2IWpb9s
GdxV7XURbWLzfWzfKDU5QeUbAsfsgOXu7pyDbQ86jDx/8Sz5daMlb9nklGFoYxmqnTJL2uQ4YSzS
m048BOiJrjxykLOuOa7Sx0mFQ3z63HXu5Bkiao4iKKwWnaInSNmuYwXgyKwS1phSl5TWtq8U+Kiv
+YpgLf7RnBMyuLlqGh7hxrL9iVz9fK13WBNzNfeG64RQNttSuidcuOWXeS3D8dVOL88olM8yzDDQ
Tx3W5lzgUG5x0iLdWW5sFJpKSK2rhcXDICh2eY2qj3L/TXZd35iyWLaxQQdhexx9mmZNjUlIaRiD
A8O1nxMhaCJ0CNpnwwnpy0Tf72Cdvtuk0wDriVW30Oid39tdeImBwXUNnftdZ3dojH1qdNDCjeoY
ZDOZosIdzNY1ynqkHqfofW6vb1vDwRZ5Zimnstuop1yVqFxNmfb9RZKb2Nm+89j4YLOGFjkHa0BO
pdHCi5DepTo1Skcp7iDeKrVpKY/wfHyyu3pb9YJlOLbHQs2XlzrUsvdhGMljveGo5NiniuHHgIZg
YLL5zkPuwTGXLnILml2Eknbe1uTpHecIku7hO9Wo/zdB1hCC0uH5wL2yp5GlsfPC2i0Txl0wj9/K
s8SqxdRFI7y8yg0SfftGykWNverCOWbTP37zsVey+2saAg4TwWGLJ0A7yE2vGygQ89ZDOLwpKuQJ
UkmFdpeLHITFh97FPRur4eiai3Mzi6SOBpKGscCKVHMFmabdTJ3OEdQNc2RspxcOxJf3zR2tPEKf
JnENRvTkDhUcLGyZuyHrObwOSqcsyB83Ag1Jw9HhbktvZS73qYAAalw5FNKDvD1/ceEn4LoLA3Yi
FVkOYiddC7RObFMeeT8boFD2Juj08jsEj7auN6N1eRIvRVh0qkbFj7WSgHtSu1AWvLVMsHQsI2X3
CqSdD/bdZwXM7N94T23cu4qM+dvHoqfWDwjvDTjupKMO4by2PDFRIRcWSABXoXVXG/V7rJ+Axz7P
ou3T8qcf23mp5IaW5bYeZmyRDMh8EiMXJZ5/ymWRxJ1L1qPucYzTqMuwtKXQWf2OhSt+DkwM1N1P
bxSgLQwx2R6Wv2BE6OgP8jiTSG9fcCTRrBTjMtC63A5ipd7TM977EhrQRadp9MJ1RJoganyROw7O
IlGr0K0r8t6i05Wc5RDeFeI/Q6+xfEopqvgaekieDHeOyyw6VJwc2PwZbs4NLEqBwDLkwwOV6ahh
FkTL9Kz6cNEkT8xYRud0/tbbQ4y53tYyO35cuUQ56YqVYPbTNu43mOR3mp8F6iOryp3bdr1fvPW9
BCpQNJd0Wfe5dCVOV6fO9EKWbS2falLp++RlWmMrXQO7sOMRv4HUYeGhA1rX1C1eaWtNgkU1f+jo
6K9sHR7n1J0wfO2SCXlctpHR6d9yECrfgTJkmI+oXQIZLuSKPL+TLotp811jzuenefscFQMGWEya
9gd0rup298sK1Lvn+6q9wPZjYiRhhPcb18SalcBwFmJwPRFqUcgRY/93RcjSDmjj/hLyEr6TLG9M
zj3I1ILxl0d5sz5Rd7JILJ0oTLK4avWNH6bXshQSvenhTuz/KC+cKMVJC1rw72pjvJvFpQpA5BuL
zIa+mwjJhCWDLjSMRGWZMPIx7tVek7ozccczuQ9koa65dAhgmBgig8XXIhAEH7bGrXGLV6IuzZ0R
jmsvlGgiz8Jl9zt0atB+w+15uhAgg5yYyBkQ8R5YSMfF8zJi6frZ24iGA/169a+NRrbta9wIksWZ
qXKgoOU2IJovwh1My7vb2ILusJTksx0MjpadpWtQfXshgi4pLebT/22zVKDl+IvOtCAepf2n/gXP
DuwlRcgRfYNUYuWntR5bIVD0h6/bHlh+6cO7ZwQyrKyH9NoBLOzAsGileauMWkIipvBGY0cgfRkL
VgUntxQMNXRdi9ONLYUhfiamrSxypxfWKMqsGr3JaoCVAOxSlZER2QfHIXNWOMfYJEeZHajfnVLX
iPOrF32ZLJIzFofdF6mFi/dr4Popx0UK+dnyxyXuel+ZIepd0BSAxNMiA3O+oxAwrYHxkqagYQhY
ADI3FMPHpX/AP+34EyYLZ4g6iVX1OU2PEGUB9niND75NTe44xUkS6dgnZP8OyCKA8iRZXg893jq0
OddHEmNpeYENlzdlegI93TgSWqNzzenZYsJjKv123NpX1ERzSxdtel8wosIW30P7jI0I09IU2uHP
oxHTnRV6E05xhrdm07iOIgU498zEjOi4gOlxMGQEwIOFJqFvRtqM9a41KDRsrX23NaHZsGjEMUyf
DDll+sd5lazpJp7b/8X769wm46Zsrh5Fp5cSonjydEVQK9lQTrJFeXKKcbBJZSgR5OdD5tgsKjRg
MH86RibwXJ8PuDresf7RS9Ovh9An/H10O6fSAllUZsSLEuVmm/f/31DDBZIUT11LZraDvBeprke4
emC2Jb8mgBt1deXv6c8p0/9orNEIIl5MVegkCfx8YxncF0PZAPyg8HwGVR+C/lEXQb8zD48s1nIj
Z2dOK7+3xgUr+H1JJbtfsxPmLCNoeu2ag8f42MJ1CkU/jbJjwbXW3Jq87VxSLwOQv25xzzQ88aXs
WEJSKMJ5tAcBsJ2uOLioNPAZLSpgz/iX9V4Nab9I94Zyr8dcWeB7G0SBKES4BC2HUxu54aP9y/sE
V5NM428lgv0BHNN8OGvYjIQyIm11pkxc3JWQtDhJLZXlKNLJMKB7JNKQ+z+LZdAxG3m4fO1JVWXi
YbutxDbM5HdvpicPGtbjvoO6qqJM+XASEV8YLEa+HqWLypG1rVOpFsG63Ae3UC8an01PMqs8X7br
V9l8/HyR3haiiu+aiarceLzdVV/rOs5PFAv82+uyh1DWQctdtlrXsSZ6uubTUStg2RAK3RsKZ7KS
U3z749tOS8bugrNfA/oTOzieNyWA1NBuaAbMkGD0Rm+B7czP83lR0IBrvs0n6Yok/4nzslh3ShUg
Mim0R6qYJZCj7F8Xmt9F6tif8sUG6PJpCIdEWJjFbrpkS9IF4xN8HLVNF8vbcFLPr095epxspWFQ
xm+JCgTAP8Ueez+BuhjjZ/V6POpg0nlzLR0nLaLbVa2oBsQ8hGwYshEu7SYRn3AFJgmT514yRqvB
3N2CUBsjaQa25obtkgKFCC9H9LhukCBxde4RUUrF/t+cm/lWALRcxXPeW+XFVgNOdBu2ILzFKxjo
7u4vDt+uHN5unyJrcnl0D/NGL0OsWu3nT89uLntTSF4gqoNx/hrXwU65ZNNhCbcVBTzzTk+1XfSV
th+UGUb0RplHutDDBApu7SVtzeNd8AYXrU3U3sryLOhABMgM4d3gqFYOdTsgAFevAsPnpliPq9ys
jCIE5pEcsNmwpMB1P/sC16dBP7orA5Nxpt+zVRL9Bu4ncNQHkRJLhT3nbyCtGmPnW7W82joryUKT
Kn4VA+jFk7oAR6/xNcUG9gvGCsCqw9oKlEsv6ur9UE5tyMthlQsdbJDm/I0TTnA27MU4aEqyTRHp
cT47RPoTSmtrXDi+uUZv+7DzZJOU0ze9k5suxOq1tJyRwVPqraYQhYEvzKm14y31plHnPuRLVB+J
hRD93MGaFKw7Z0ytKt7UmMVY9dSeyHa/3ESGcbbdKbzPDScrpcL1SIdHKKCWLXfOkBP2Pm4GhZEK
vpTAptQLHEZUei00kBCgdVM5R1yPvkrFyVTG9yxFeT0MD3mQdmnAWmI0ddgGH1oPlZdS2OTm80hs
orjWVR1WmazScRvx6jWoE3MYoVa02bDFIH0BzEOQTYN8RK2cp7uEnCoS4nCtvj2DUEFDw2W2s6Sw
jQbev6yn8xXCwi/1tdrfuvmtL53q/cFaCXUvXL3oYZq+jZaWuO6wNN1haThgG40IATowkVOFDZLU
gpGnm8JGKF9ExlFsv/TvmYGvowGCGypFWO4oWhUsKJC8zmaPdA0ROo1QegJpapbhjO+c2rE/rSrd
ZzgnYJc/+M8wc5FvpASwtYOi3R6rOPMzte/9pMtUR6eF9Lt1kHlaOav5RavBbe8TkRnGubCbPrPW
hBAQXfpjiNJdvBNN9rLtRL6fHa5y4o7Y+z3Y1qAlsXJC+2NBx/RDEAgBtTkDXZN/px/g9T7uwLFW
3gBO0YENFL7MmpNcxl07mSwn/MHx8AJZRiFB/h4AMv7OIhtO03aTCOhdiANn+EBiuVDYUSWh8vTA
D3H94R+OCDeIV1FnpM5WFB7D6RlrCj5Hd3rmKKI2fU5UhAfgeQ7f+rHA64n5aWXiJfBq8E22UtIt
ZBPkpQ9S0nJWfNQPOX3IRi/OuibfMWpgebMLrjm6RLg+FtPcBa0VdctdbiN4G/1XhR0UfHYuzyIq
kE/PyQ==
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
