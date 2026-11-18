// Copyright 1986-2022 Xilinx, Inc. All Rights Reserved.
// Copyright 2022-2026 Advanced Micro Devices, Inc. All Rights Reserved.
// --------------------------------------------------------------------------------
// Tool Version: Vivado v.2026.1 (lin64) Build 6511674 Tue Jun 16 11:01:26 MDT 2026
// Date        : Wed Nov 18 09:26:34 2026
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
(* \DesignAttr:TELEMETRY_DATA  = "{\n  \"Design Characteristics Data\": {\n    \"Power Summary\": {\n      \"Dynamic Power\": {\n        \"Value\": \"0.004\"\n      },\n      \"Static Power\": {\n        \"Value\": \"0.084\"\n      },\n      \"Total Power\": {\n        \"Value\": \"0.088\"\n      }\n    },\n    \"Simulation\": {\n      \"Target Simulator\": \"XSim\",\n      \"Run Time\": {\n        \"behavioral \": \"6.270000\",\n        \"post-implementation timing\": \"4.340000\"\n      }\n    },\n    \"Timing Summary\": {\n      \"Status\": \"All user specified timing constraints are met.\",\n      \"Timing requirement\": \"5.000000\",\n      \"Total Hold Slack (THS)\": \"0.000000\",\n      \"Total Negative Slack (TNS)\": \"0.000000\",\n      \"Worst Hold Slack (WHS)\": \"0.187637\",\n      \"Worst Negative Slack (WNS)\": \"1.388176\"\n    },\n    \"Utilization Report\": {\n      \"BRAM\": {\n        \"Available\": \"135\",\n        \"Utilization\": \"0\"\n      },\n      \"BUFGCTRL\": {\n        \"Available\": \"32\",\n        \"Utilization\": \"1\"\n      },\n      \"DSP\": {\n        \"Available\": \"240\",\n        \"Utilization\": \"0\"\n      },\n      \"F7MUX\": {\n        \"Available\": \"31700\",\n        \"Utilization\": \"8\"\n      },\n      \"F8MUX\": {\n        \"Available\": \"15850\",\n        \"Utilization\": \"0\"\n      },\n      \"LUT\": {\n        \"Available\": \"63400\",\n        \"Utilization\": \"75\"\n      },\n      \"LUTAsLogic\": {\n        \"Available\": \"63400\",\n        \"Utilization\": \"75\"\n      },\n      \"LUTAsMem\": {\n        \"Available\": \"19000\",\n        \"Utilization\": \"0\"\n      },\n      \"MMCM\": {\n        \"Available\": \"6\",\n        \"Utilization\": \"0\"\n      },\n      \"PLL\": {\n        \"Available\": \"6\",\n        \"Utilization\": \"0\"\n      },\n      \"REG\": {\n        \"Available\": \"126800\",\n        \"Utilization\": \"46\"\n      }\n    }\n  },\n  \"Design Flow Data\": {\n    \"Design Data\": {\n      \"Design Mode\": \"Project flow\",\n      \"Top Methodology\": \"SystemVerilog\"\n    },\n    \"Implementation\": {\n      \"Opt Design\": {\n        \"Run Time\": \"5 seconds\"\n      },\n      \"Place Design\": {\n        \"Run Time\": \"1.180000 seconds\"\n      },\n      \"Route Design\": {\n        \"Run Time\": \"13.910000 seconds\"\n      }\n    },\n    \"Synthesis\": {\n      \"Run Time\": \"47.294998 seconds\"\n    }\n  }\n}" *) 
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
