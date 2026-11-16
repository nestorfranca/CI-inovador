// Copyright 1986-2022 Xilinx, Inc. All Rights Reserved.
// Copyright 2022-2026 Advanced Micro Devices, Inc. All Rights Reserved.
// --------------------------------------------------------------------------------
// Tool Version: Vivado v.2026.1 (lin64) Build 6511674 Tue Jun 16 11:01:26 MDT 2026
// Date        : Mon Nov 16 09:51:44 2026
// Host        : lad-09 running 64-bit Rocky Linux release 8.10 (Green Obsidian)
// Command     : write_verilog -mode timesim -nolib -sdf_anno true -force -file
//               /home/aluno/njr/CI-inovador/intro-hdl/neander-v2/vivado/NEANDER/NEANDER.sim/sim_1/synth/timing/xsim/tb_top_level_time_synth.v
// Design      : top_level
// Purpose     : This verilog netlist is a timing simulation representation of the design and should not be modified or
//               synthesized. Please ensure that this netlist is used with the corresponding SDF file.
// Device      : xc7a100tcsg324-1
// --------------------------------------------------------------------------------
`timescale 1 ps / 1 ps
`define XIL_TIMING

module AC
   (AC_out,
    led_OBUF,
    S,
    \data_out_AC_reg[3]_0 ,
    SR,
    E,
    p_0_in,
    clk_IBUF_BUFG,
    Q,
    D);
  output [7:0]AC_out;
  output led_OBUF;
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
  wire led_OBUF;
  wire led_OBUF_inst_i_2_n_0;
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
    led_OBUF_inst_i_1
       (.I0(AC_out[4]),
        .I1(AC_out[5]),
        .I2(AC_out[7]),
        .I3(AC_out[6]),
        .I4(led_OBUF_inst_i_2_n_0),
        .O(led_OBUF));
  LUT4 #(
    .INIT(16'hFFFB)) 
    led_OBUF_inst_i_2
       (.I0(AC_out[0]),
        .I1(AC_out[3]),
        .I2(AC_out[2]),
        .I3(AC_out[1]),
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
  wire NLW_U0_dbiterr_UNCONNECTED;
  wire NLW_U0_rsta_busy_UNCONNECTED;
  wire NLW_U0_rstb_busy_UNCONNECTED;
  wire NLW_U0_s_axi_arready_UNCONNECTED;
  wire NLW_U0_s_axi_awready_UNCONNECTED;
  wire NLW_U0_s_axi_bvalid_UNCONNECTED;
  wire NLW_U0_s_axi_dbiterr_UNCONNECTED;
  wire NLW_U0_s_axi_rlast_UNCONNECTED;
  wire NLW_U0_s_axi_rvalid_UNCONNECTED;
  wire NLW_U0_s_axi_sbiterr_UNCONNECTED;
  wire NLW_U0_s_axi_wready_UNCONNECTED;
  wire NLW_U0_sbiterr_UNCONNECTED;
  wire [7:0]NLW_U0_doutb_UNCONNECTED;
  wire [7:0]NLW_U0_rdaddrecc_UNCONNECTED;
  wire [3:0]NLW_U0_s_axi_bid_UNCONNECTED;
  wire [1:0]NLW_U0_s_axi_bresp_UNCONNECTED;
  wire [7:0]NLW_U0_s_axi_rdaddrecc_UNCONNECTED;
  wire [7:0]NLW_U0_s_axi_rdata_UNCONNECTED;
  wire [3:0]NLW_U0_s_axi_rid_UNCONNECTED;
  wire [1:0]NLW_U0_s_axi_rresp_UNCONNECTED;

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
        .addrb({1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0}),
        .clka(clka),
        .clkb(1'b0),
        .dbiterr(NLW_U0_dbiterr_UNCONNECTED),
        .deepsleep(1'b0),
        .dina(dina),
        .dinb({1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0}),
        .douta(douta),
        .doutb(NLW_U0_doutb_UNCONNECTED[7:0]),
        .eccpipece(1'b0),
        .ena(1'b0),
        .enb(1'b0),
        .injectdbiterr(1'b0),
        .injectsbiterr(1'b0),
        .rdaddrecc(NLW_U0_rdaddrecc_UNCONNECTED[7:0]),
        .regcea(1'b1),
        .regceb(1'b1),
        .rsta(1'b0),
        .rsta_busy(NLW_U0_rsta_busy_UNCONNECTED),
        .rstb(1'b0),
        .rstb_busy(NLW_U0_rstb_busy_UNCONNECTED),
        .s_aclk(1'b0),
        .s_aresetn(1'b0),
        .s_axi_araddr({1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0}),
        .s_axi_arburst({1'b0,1'b0}),
        .s_axi_arid({1'b0,1'b0,1'b0,1'b0}),
        .s_axi_arlen({1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0}),
        .s_axi_arready(NLW_U0_s_axi_arready_UNCONNECTED),
        .s_axi_arsize({1'b0,1'b0,1'b0}),
        .s_axi_arvalid(1'b0),
        .s_axi_awaddr({1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0}),
        .s_axi_awburst({1'b0,1'b0}),
        .s_axi_awid({1'b0,1'b0,1'b0,1'b0}),
        .s_axi_awlen({1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0}),
        .s_axi_awready(NLW_U0_s_axi_awready_UNCONNECTED),
        .s_axi_awsize({1'b0,1'b0,1'b0}),
        .s_axi_awvalid(1'b0),
        .s_axi_bid(NLW_U0_s_axi_bid_UNCONNECTED[3:0]),
        .s_axi_bready(1'b0),
        .s_axi_bresp(NLW_U0_s_axi_bresp_UNCONNECTED[1:0]),
        .s_axi_bvalid(NLW_U0_s_axi_bvalid_UNCONNECTED),
        .s_axi_dbiterr(NLW_U0_s_axi_dbiterr_UNCONNECTED),
        .s_axi_injectdbiterr(1'b0),
        .s_axi_injectsbiterr(1'b0),
        .s_axi_rdaddrecc(NLW_U0_s_axi_rdaddrecc_UNCONNECTED[7:0]),
        .s_axi_rdata(NLW_U0_s_axi_rdata_UNCONNECTED[7:0]),
        .s_axi_rid(NLW_U0_s_axi_rid_UNCONNECTED[3:0]),
        .s_axi_rlast(NLW_U0_s_axi_rlast_UNCONNECTED),
        .s_axi_rready(1'b0),
        .s_axi_rresp(NLW_U0_s_axi_rresp_UNCONNECTED[1:0]),
        .s_axi_rvalid(NLW_U0_s_axi_rvalid_UNCONNECTED),
        .s_axi_sbiterr(NLW_U0_s_axi_sbiterr_UNCONNECTED),
        .s_axi_wdata({1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0}),
        .s_axi_wlast(1'b0),
        .s_axi_wready(NLW_U0_s_axi_wready_UNCONNECTED),
        .s_axi_wstrb(1'b0),
        .s_axi_wvalid(1'b0),
        .sbiterr(NLW_U0_sbiterr_UNCONNECTED),
        .shutdown(1'b0),
        .sleep(1'b0),
        .wea(wea),
        .web(1'b0));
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
    AC_out,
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
  input [7:0]AC_out;
  input [7:0]Q;
  input [7:0]data1;
  input rst_n_IBUF;
  input [7:0]bram_inst;
  input [7:0]bram_inst_0;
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

  (* SOFT_HLUTNM = "soft_lutpair5" *) 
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
  (* SOFT_HLUTNM = "soft_lutpair5" *) 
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
    AC_out,
    read);
  output [7:0]\data_out_AC_reg[7] ;
  input clk_IBUF_BUFG;
  input [0:0]wea;
  input [7:0]addra;
  input [7:0]Q;
  input [7:0]AC_out;
  input read;

  wire [7:0]AC_out;
  wire [7:0]Q;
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
  (* SOFT_HLUTNM = "soft_lutpair10" *) 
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
  (* SOFT_HLUTNM = "soft_lutpair10" *) 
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
    AC_out,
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
  input [7:0]AC_out;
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
  (* SOFT_HLUTNM = "soft_lutpair4" *) 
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
  (* SOFT_HLUTNM = "soft_lutpair4" *) 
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

(* NotValidForBitStream *)
(* \DesignAttr:TELEMETRY_DATA  = "{\n  \"Design Characteristics Data\": {\n    \"Simulation\": {\n      \"Target Simulator\": \"XSim\",\n      \"Run Time\": {\n        \"behavioral \": \"3.870000\",\n        \"post-synthesis timing\": \"11.880000\"\n      }\n    }\n  },\n  \"Design Flow Data\": {\n    \"Design Data\": {\n      \"Design Mode\": \"Project flow\",\n      \"Top Methodology\": \"SystemVerilog\"\n    },\n    \"Synthesis\": {\n      \"Run Time\": \"16.940000 seconds\"\n    }\n  }\n}" *) 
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
  wire AC_inst_n_9;
  wire [7:0]AC_out;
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
  wire [7:0]address_out;
  wire [7:0]address_out_PC_reg;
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
  wire read;
  wire rst;
  wire rst_n;
  wire rst_n_IBUF;
  wire sel;
  wire write;

initial begin
 $sdf_annotate("tb_top_level_time_synth.sdf",,,,"tool_control");
end
  AC AC_inst
       (.AC_out(AC_out),
        .D({controler_inst_n_1,controler_inst_n_2,controler_inst_n_3,controler_inst_n_4,controler_inst_n_5,controler_inst_n_6,controler_inst_n_7}),
        .E(carga_NZ),
        .Q(data_RDM),
        .S({AC_inst_n_9,AC_inst_n_10,AC_inst_n_11,AC_inst_n_12}),
        .SR(rst),
        .clk_IBUF_BUFG(clk_IBUF_BUFG),
        .\data_out_AC_reg[3]_0 ({AC_inst_n_13,AC_inst_n_14,AC_inst_n_15,AC_inst_n_16}),
        .led_OBUF(led_OBUF),
        .p_0_in(p_0_in));
  RDM RDM_inst
       (.AC_out(AC_out),
        .D({RDM_inst_n_12,RDM_inst_n_13,RDM_inst_n_14,RDM_inst_n_15,RDM_inst_n_16,RDM_inst_n_17,RDM_inst_n_18,RDM_inst_n_19}),
        .E(controler_inst_n_24),
        .O(data5[7:4]),
        .Q(data_RDM),
        .\RDM_reg[0]_0 (p_0_in__0),
        .\RDM_reg[7]_0 ({RDM_inst_n_25,RDM_inst_n_26,RDM_inst_n_27,RDM_inst_n_28}),
        .\RDM_reg[7]_1 ({memory_inst_n_0,memory_inst_n_1,memory_inst_n_2,memory_inst_n_3,memory_inst_n_4,memory_inst_n_5,memory_inst_n_6,memory_inst_n_7}),
        .S({RDM_inst_n_21,RDM_inst_n_22,RDM_inst_n_23,RDM_inst_n_24}),
        .SR(rst),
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
       (.D({RDM_inst_n_12,RDM_inst_n_13,RDM_inst_n_14,RDM_inst_n_15,RDM_inst_n_16,RDM_inst_n_17,RDM_inst_n_18,RDM_inst_n_19}),
        .Q(address_out),
        .SR(rst),
        .carga_REM(carga_REM),
        .clk_IBUF_BUFG(clk_IBUF_BUFG));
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
        .SR(rst),
        .Z(Z),
        .Z_i_3(controler_inst_n_0),
        .addra(bram_addr),
        .bram_inst(address_out_PC_reg),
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
       (.AC_out(AC_out),
        .Q(data_RDM),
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
        .\address_out_PC_reg[7]_0 (address_out_PC_reg),
        .carga_PC(carga_PC),
        .clk_IBUF_BUFG(clk_IBUF_BUFG),
        .rst_n_IBUF(rst_n_IBUF));
  IBUF rst_n_IBUF_inst
       (.I(rst_n),
        .O(rst_n_IBUF));
  ula ula_inst
       (.AC_out(AC_out[6:0]),
        .E(carga_NZ),
        .S({AC_inst_n_9,AC_inst_n_10,AC_inst_n_11,AC_inst_n_12}),
        .SR(rst),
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
  wire ULA_out0_carry__0_n_1;
  wire ULA_out0_carry__0_n_2;
  wire ULA_out0_carry__0_n_3;
  wire ULA_out0_carry_n_0;
  wire ULA_out0_carry_n_1;
  wire ULA_out0_carry_n_2;
  wire ULA_out0_carry_n_3;
  wire \ULA_out0_inferred__3/i__carry__0_n_1 ;
  wire \ULA_out0_inferred__3/i__carry__0_n_2 ;
  wire \ULA_out0_inferred__3/i__carry__0_n_3 ;
  wire \ULA_out0_inferred__3/i__carry_n_0 ;
  wire \ULA_out0_inferred__3/i__carry_n_1 ;
  wire \ULA_out0_inferred__3/i__carry_n_2 ;
  wire \ULA_out0_inferred__3/i__carry_n_3 ;
  wire Z;
  wire Z_reg_0;
  wire clk_IBUF_BUFG;
  wire [7:0]data1;
  wire [7:0]data5;
  wire [3:0]\data_out_AC[0]_i_2 ;
  wire [3:0]\data_out_AC[0]_i_3 ;
  wire [3:0]\data_out_AC[4]_i_3 ;
  wire [3:3]NLW_ULA_out0_carry__0_CO_UNCONNECTED;
  wire [3:3]\NLW_ULA_out0_inferred__3/i__carry__0_CO_UNCONNECTED ;

  (* ADDER_THRESHOLD = "35" *) 
  CARRY4 ULA_out0_carry
       (.CI(1'b0),
        .CO({ULA_out0_carry_n_0,ULA_out0_carry_n_1,ULA_out0_carry_n_2,ULA_out0_carry_n_3}),
        .CYINIT(1'b0),
        .DI(AC_out[3:0]),
        .O(data1[3:0]),
        .S(\data_out_AC[0]_i_2 ));
  (* ADDER_THRESHOLD = "35" *) 
  CARRY4 ULA_out0_carry__0
       (.CI(ULA_out0_carry_n_0),
        .CO({NLW_ULA_out0_carry__0_CO_UNCONNECTED[3],ULA_out0_carry__0_n_1,ULA_out0_carry__0_n_2,ULA_out0_carry__0_n_3}),
        .CYINIT(1'b0),
        .DI({1'b0,AC_out[6:4]}),
        .O(data1[7:4]),
        .S(S));
  (* ADDER_THRESHOLD = "35" *) 
  CARRY4 \ULA_out0_inferred__3/i__carry 
       (.CI(1'b0),
        .CO({\ULA_out0_inferred__3/i__carry_n_0 ,\ULA_out0_inferred__3/i__carry_n_1 ,\ULA_out0_inferred__3/i__carry_n_2 ,\ULA_out0_inferred__3/i__carry_n_3 }),
        .CYINIT(1'b1),
        .DI(AC_out[3:0]),
        .O(data5[3:0]),
        .S(\data_out_AC[0]_i_3 ));
  (* ADDER_THRESHOLD = "35" *) 
  CARRY4 \ULA_out0_inferred__3/i__carry__0 
       (.CI(\ULA_out0_inferred__3/i__carry_n_0 ),
        .CO({\NLW_ULA_out0_inferred__3/i__carry__0_CO_UNCONNECTED [3],\ULA_out0_inferred__3/i__carry__0_n_1 ,\ULA_out0_inferred__3/i__carry__0_n_2 ,\ULA_out0_inferred__3/i__carry__0_n_3 }),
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
`pragma protect encoding = (enctype = "BASE64", line_length = 76, bytes = 20688)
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
