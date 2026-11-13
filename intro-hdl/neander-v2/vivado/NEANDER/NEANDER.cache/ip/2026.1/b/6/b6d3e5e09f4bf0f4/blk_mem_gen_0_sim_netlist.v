// Copyright 1986-2022 Xilinx, Inc. All Rights Reserved.
// Copyright 2022-2026 Advanced Micro Devices, Inc. All Rights Reserved.
// --------------------------------------------------------------------------------
// Tool Version: Vivado v.2026.1 (lin64) Build 6511674 Tue Jun 16 11:01:26 MDT 2026
// Date        : Fri Nov 13 13:41:23 2026
// Host        : lad-09 running 64-bit Rocky Linux release 8.10 (Green Obsidian)
// Command     : write_verilog -force -mode funcsim -rename_top decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix -prefix
//               decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_ blk_mem_gen_0_sim_netlist.v
// Design      : blk_mem_gen_0
// Purpose     : This verilog netlist is a functional simulation representation of the design and should not be modified
//               or synthesized. This netlist cannot be used for SDF annotated simulation.
// Device      : xc7vx485tffg1157-1
// --------------------------------------------------------------------------------
`timescale 1 ps / 1 ps

(* CHECK_LICENSE_TYPE = "blk_mem_gen_0,blk_mem_gen_v8_4_13,{}" *) (* downgradeipidentifiedwarnings = "yes" *) (* x_core_info = "blk_mem_gen_v8_4_13,Vivado 2026.1" *) 
(* NotValidForBitStream *)
module decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix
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
  (* C_FAMILY = "virtex7" *) 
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
  (* C_XDEVICEFAMILY = "virtex7" *) 
  (* downgradeipidentifiedwarnings = "yes" *) 
  (* is_du_within_envelope = "true" *) 
  decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_blk_mem_gen_v8_4_13 U0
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
`pragma protect encoding = (enctype = "BASE64", line_length = 76, bytes = 20704)
`pragma protect data_block
LjpnZtAS20QxpPlp/Wvkv6X5jV42OyzbPc5tSdYpnjMED4Ny0dfppwbsNz5X7iZtUnJpeKsEhvsU
24EuMn5N0eyewGt6FFsWtmkIAW+iBJkQyByyCrL1quINVsIGiF75kYywKjfKf2faAJWBiDeGE3gL
MS7Aj8jPA1tTMjKqOp4DgTw81GJmJv1czNAQwWHt8FaNJ2ZFxQi8tUwipeDapB+zjAZ9H/hofJ2s
qfOPDPb0E3BzxdmDd95ZE87I1g9BWIqlt3C3KbZO8sKWKJIw/LY1xBKqYYbew3RCIAgmViX9t5et
uTYPJYqw0Y2Wy+UAxsOnAkRF9Uxi8Ttv1VeJ+eUWpmE7tbJfP/0hGq5FmaUox5hxCCpgb1K2eVBe
R8U0Pphm7V5JpavQh5aKZ2xM6u6Rb4xFPVTI7BZn5AZx3o8dn+SDSRWu/4vUudNKIF2975nwM/UC
snpED6pV4eifcys6NG0e2gGex9uKO2QDR0Okld9m9C2xqU0z896LK/7elK/nSwvoI/V2gvMqySHX
wEetaKHZewR3AQCvw7QfgtSYUd4oSMKXQSbI2hbaQZAajv8TReBvHvLbhkBZ4zacbtlob2kss9nz
CCAP4k63SGOuoWTIYYf5+XDrEJhFNlGxtDgVWNX1jh98PFsg2Fl44WWnYTTONAbXgU8wOYyQFdqH
vS1ay/L7h7QablUoCzsjdQTp1YcReo/7eEC6sX/un15KmAnD5dkPgwNPXD4Ftg9JWdpzD3FUTUbS
oAUYekY3fWHxX6Clj7CA1geQqXTqkCM5loJ8CnyxHZEDQhIFVMxLk0resji8Bz1ENQGiAksBdG+r
96y5g9GWChgFwIS7foJ2iUk3AoBi+sxwIkTBb1p2rHh7hzAJFlx72FuTfjqzCSVyccm+9+cWXaY1
rCXnCe/736vDfs1bh6BjPEbxa/lySdIF0Pb5rYqA189TvM1koY0tyDk0SeXzuAtg3aEsRtFXkygP
4ekN/CyOeIpRXKRfYxZgQ+iiQSdMrwByKD98kl+XKUt+bDRdHyigWAPhf+aOg23kOQKBxnJski+L
RWrZlKnNeIq8V6w6RRmLzNmcswRxEZFFsH6/KUEQnau5+CLjIDitqOXM/B57WBTvdBCFUci7w/j6
icRVGg8c8vZv3326xvlYcKX3jDwdTw5tzOx4PVsQafYPXJL4J2ky7p8bTaKsIBBslbPM6KpOZHwm
TDJXOp4gLTKcCVCgIjZp1oo5YuOPYA1jSG3s9j2xihj1inAdiufF1lfd3ysmyS6PzWV9Rp5dYpYD
87bHmaxtmwl4P0JQW8OnXj0qoQHs6hELOLQRT+dwB5bhtrYYLjOoOQhLfDDcvM0ShnzOpDT8iVz1
CJWDkZlZaxFLkI/HIhLkKFSuoYZR/P1h1BUQgzQONWqaP14y5YaPRhRKOLvd3aIam6UViMEBS1VU
iycy3p1/JwASXRFOiHsPKjf0b4vbClUzr4vWAsM3d+Y9p+kkcAWqHAF1oaGFV/iX0Z6J7LWouIXn
nsfJusNYev3QUuXJAvorprhkfd1w4b3xSYGDpQDhk0uft8h7lV4k+q2Gmzuj9BoCtEgpZ9kM5xHd
ITRdVQCKk2CpQsJk4jsDjE9kLEH4i3xbWQ2TAw6UHjWDCl5Smc/5QCcrCE+vcW6z3I6ZGIoCQgN6
ZhlQXkustcfhPMSvei2KCYz/NEfE6NxPDebjgtwixgznRnccmTRZzjrBT4v7rj3H/tTyJ4HA1Br7
lccqrPviJ/zR0QUyoweo5NooC3L2oe6dtBgbfetVc9BC0TRW2Sa68MT0ZoATzF2WbPM2w5E9vBEq
6KUW6iQdvAv4H8MiyXA2MOa9v2dnFPAzYR+0dGAVkTmu3+rKLP+3Evi02WkFyVonhWdkj0a7CwXV
Ud7MOi7bz9kAKzv3Ajdx2FJ9Mof9Q92eTZffWdr2IDekRzS9hcpuVu4Ax/POYmWQA+JT7WBNVLH+
saTER/sO139SvIEYYZtDqWCA4y1LEFQs4/LGGQgvdbp+OjIeufoUu8gjp86LhSBCweYwYiRx2t9d
rPCS8ZGy4wbNBJlYJnVJ4p9GNjT3vhDdKKBL0AvtikqT+5pfRegDO8BEmbVcsbD/M/y9Z4bRZwbA
gGMsZSt+HE6kBMoTxYF2VHTbEawF6chFB2crC9tuQ9iY+sFnd2uBj8gCNEn6Fokw2i+nQYDLkY7H
zMe/HKXRKMz5XIKPOcxBZ4av2UVIQA5iHOwZJzlvknDEa9FZKOZVaFwX3ymg9r589eebvoPL6TTx
bPJlznZIkIl/B+4Eufjyfpfjf//Ti5kyCVypbVz+YZ6O9Yg7DwRhYs8daBMAlbjaJL2RDxQnUc6K
DmcNTitYrX2FIgt81IDACCftNImis8gGlhfKycSbtvtQhLQ0XN0pHW5vu9YmJwQzlQfP1ZmRyt/r
KAFkpJpH68KJinRFei89XHDdO4CltD788OY9siK/PtUsaiKKRFJmLtstkk5lNG5VocGO1K9OikGh
rFZL805lvqWOxoQlwMiHn+zI6UCD7xoP+w9tdaA3CnlNIxcOvFBXbzC2In+NyQ5mXurYbWhFnOJG
Tn9ToYOGdTS4RkZchhotXR/BzntWFBZG9GSwAWX4YfydigVKFlz/AXB/IT/Sp/25YZDOFmFD5P9Z
UQQaHFG3pwyp0FjLRKSrpJejiZsNsbb0f4wYXj5du/VFIO/9nWoAHzYRHM70YapCTVZ8qbbxWdST
4QauYezkugp68H5T4ijgka+kPLNEJLbXjWMxmyFshV7873W3fiHh1M4oJdleMPBWBHWYCclxjR0F
5HCEmQSHLN/1twZne4k5U+vysA2Uc98mQlVZlKj9tBJQ9D65qW1bGIzf3jOYTxbCaKE+8g2WPQMb
nUEwbxX3nCPvdER6PN8bcItVO36CgGPd/gMKuJYv39+or22PCdg4Qf/dE3Y4ipHWP0LruuoK2xOm
OOwBFdoyYHfN6zZLY1wUzYyPbdzaxTnm5luSsUhH16AANVaVgem3XgOONEteDmncoiJ3oqfEG4IA
TITgfh70/2dO+tGmSNBNbrjEKSDMvX8AFv+P/LTrgoWcjZKkUh0UXMN7EXfvDPKsi0QAWySH1zdk
SuhIfdbevEYx6jEVG9VIEcMAJHxjQfBrzx1wmn+Lvg8k52E1RDhvrK9yTQAneF8XIaXTNcrcMpmu
W7iHclI/tLAFoYhdnu8UF7uamTR+ohzR1j+F3cWBiiGWmmc63DfT2SQaRgNYkPjUDW+Lz5Fa3+DX
X7g8zjCaMAYCh6JDpT4Sb162Ewb+5IFTR5wlFp5qbJQyoXYlfXwCFq23N4Mddy4CFKvIsgvKponS
H7rsI/JycIUdcMoDH5dTXK57iK5YjaykySRaJwwHSi92ffTYU0VSNJXfq5l76iXgeSc7ff1BJg4h
VujC+yLw5v7bJfHqHu8m8j5BPZMzTZ09BXO7PkZRtDeJpsI3lWRtz7o305tSmHEsQPtEvIgBCFPH
pQe/dYq5Tm58vOxwauhUlyz9T6iU7FWfuoJKfJN3jABp6wmvLAasWd+nT/Y57x/PZj6e/MNbu5BT
v9fdCfAeA19J2Xsr6cohX1rVU+G7iUEKYDnqLTcMzg5kbZHHKSflo4R+wtdmUgXx9ANZiTx7FBsI
YaWmfaaWX8DB/6R0blvGQL3MQPqZTslvF0XG5JKZIe5e9I/O/p0w63oi8gCuRVpl3DmZ/Vq9Ra1T
r7QJMZM9T8+srNZCve33hPYzWxqO/g0yob3mtSt3djiI0tRXqgM+FJrrMAqyQrwA9MleumNP1NFH
/JPI//em+VhbTz4R2BIhviL2OTLVRQgHlB+P1OlC0DRkEvgXYhROCK1TP7WcZ/d0jpCuAcsZ7ziE
mxqrNgNzZnh8+aI2xi8gLsBFvCKkMko1JftuT8u3p1z/kfFTtgZMcd0kV1QlQKWXXxPHvIm7IuGJ
rZq+CwPJEYsBiHfOc7dCK42+/nhPfUbgDLOnXLY9NC1Kze9VLmDmFr9vUn4HkR+TVW43kwmT3G31
7K7EfhyDsh2gIvWVEXFquOgIPp9yLg0ye+K3xyVL499DQiNDdsiKSGij1xpoSi79+ogYLM3xa5Ab
Zo/rlM7kqfafezr8AJGW5Mi4s+X3t5jrjNCGLp3bj7ztZ5f5O144286SVPgxwYzKYrwmu6tkCimQ
1WdSJSw5rINf3jrfJ2qkRF2NTnKpppgI0Oh15lTRriMcyI+p52vIoMhyM3xjLFOwJ3QcF9T8YysI
mLpLXLrbpgxBP7QbybZpICITjszyyEHtmUnNKDfhHQuSQ1N2NP8ny7SVseVYS9+Cqeav0eAcVVCs
PwAc6JC45TkZr9Woe5jwPgcmSP5AiDCU2vbhqxHa5YJlToKFOvRwR7ZLgH38YvUd37QWIo4l785A
t4H4RYFqeI7ADJfPpp6ZVyiQxUZLh+Xn5a6sKhcnFjTDO3IYyVHlDkG5j12uWOdHjB6zSNKpAepw
w62XajVNv2PVLPgfnQ7LsVIe/oe9C3lWy3mr9+ej7n1zdgrCUlp42B/DAeRaxWVcUNee0A/L2Nxe
pdf7zAGS1mokXY/+dEfExv+DoBoTqN5f0o9CyUUt2BxLDc/kol3XAKUdOCIa6oGuZjWyxtIb0f8K
NGYWO0ZvVour4cJsD5nzRBnXlg9aBbPnsqJsGPUzYf4VNDALfQB9aB83Nx59DAhiihksekUAe61Z
pw7pMkDWmdMaiOow/zv2IZfOK1/cNvM//YizETIMrzQYlNgly9jAw480OT2XeBX9EM8r6ZaMSYh5
XJmzQvNxqD4DgrfR8CzzdxeSwVxu8MeVUOxyqCn6l5auzAYXL/2ny9Ld6EC6CHV6QuQfons59Met
yf2fu2JYNpXfYTFjI/nuliteRmldQRVCLadqJVT9eOve5J35p/QpxzzOXFlSW4btDoLMj4hDUB7l
p96/5+2HS7T4lNj4iAPxr2I4FYtVM4r86PU/g+UbmWNdrNLjeAzt9PFbmlQPHC+1oGYMMJHz699E
mNMm5iPPkjcsC+DFJKvIk0aL8tWMtr3Ttu77RFm1nRNq/8ekrtQEPcdv/tvqwYUdosVN96yejqFK
ttCWC5d2KZ+VHi2KybOly0ILxoZFh48/dPtNUcSjIkRtFDu+JBOuR9SaWBaTHdTzLvQCrpaqf3zn
MYZsvcoZtudxYeCpsuUqvXP9aW4ADyyDRyimvyBxIKCoY4sPRa3S50lQfrPxC5qqnroaAFa6rc2D
1cW9dPo9RUIgc/J6rnDimBgjhqbZwEBaMcs+mZ+iwW4omiehwnauFEr27GS7Tez4bmSWee4V0cpd
/QCwkSSD3lvmqMOdqvdW7QHYSz8gpy9S5d0njeUClIpKj/ECSi146oAnOHQYxyoaG96pY1yu5GgT
nwnsvlvm58cMEpfmcWKms2DXxAHvd+0fRJgTcsdoGEhfRkPFbdQQEtdqO48+yuA/VpC90ThazRXO
pzQwo+L0cf6pjYerxHUgnhKg+HT2mhNJ7RfPE9qaAh4u7odZiIe1kFRJiToK2SMEOSTmuKIjlA3+
uCKK3YfGT+Ku8qKnFLs4XyhBUDhqXTI204uefZSvrlOZ6CpdTNXTpH0DruqWJb+EsJIZttMjWFbF
9aEOmYB7a7EEV6kDOZL2TKxMRwN5r46UhZSetJSc+6uynAnJ0fvy0kmYK3aYoVSAt1skKTkPG8bG
h9Kw9vLsJlO78+WU33CG9kFlYk1IeQMOT9Qgu+UgrxjaRO7khbYTkBa8EL3ZJrCGMH3oyBL0QFho
z0k+i6VIPCyJQamYPPJa4MHNTkxSZtegulERXxkVa8sz/raydZC1Mh73+FVmh+isiMYyK3Rw6XtC
CYT5NvR7F6js7YZaoFS7xFIzqrdArM2PqFcTLAtd2F29Bbq+WhPpUhtwFgI6e/Z4rGkYa4gwNlAA
yPwU+Mbz4qoVN9106VtZuw8DNWgGwXOLo0AoQroNWQFB8mvw+Bm4W7O8CBMzlxBiomXOCtFC4vC3
IKuW4qlPgiBTnD7ukb1DtI8dJ7sahc/TTKWlCfoRmDW/sZAt4XWDX5Fux2nqMcgaWVo+FMb0T3kX
BcutZhxr581oHylEdg/NeT5f9PxftTPr0LKYSA52qiIWg/0B4QA2DzbfZSvbUjSmlc9F1GmKTDsE
bvzQOdxm7yBK0E92nEju962gx+nwx01TwsjpO4PndhDxlVhQtgqZQG6Tv00C+iQ3lHZdKLyslPyQ
GRuxd0k5RUKRZN6/n3SgQRUmEiCOIdpnhf1CDy1ultw9LXE0/asKd1tGKDdSAc37YdEWfMwRkwVo
SOZdaxXNcaqV1TO8Qg8NAFgicb1vrdWUhFaKDhm+AcZHSVrFn14OjqDrdvJHBKGP+kCoQLhKoPcf
7+hRS3FAPd+soPjXzc2ov5tP14Jk8YAWI17N8QTgE0fsViPW0ZXcr9DifaouXcr79c235OmFk4TS
9TGV0n1drYYzOkNRpzvAhuxI8iIXOaI1c8Z1VqygznPHe8UAjSHq+XR7R0aR2lQ8Deb/SgHMdmQe
ArXvwypZK4uF38xLXkJOPYbJ8OT5Wt8K1NrJgQoU5n6VWlijboocTG20rw5yQK84B7FGFDCezulI
je2b3AjqPWj3ACcxaHql2hjMTgw/N+3u7geX05F9+5ZNJjyqw+fT5T97AE3wr5O2WXY+WHgr020W
2xnzieKuU3tblBFXyT+9in+pnvtvaHwQv336ujSS8b5EK8IVIvdPV4r16+sNjoDvZiF2kl8TJGsC
wefGeMq0HYFPXKOKzEDXKrYJF18IC+qEN7IGrjdMYBolTjNNmxdrPyKqDr+AECurswvsfgJyMSD/
HtF8oPlzFV99eD90ev2N6qj2QAEZPGczc3eMkCfVWpcNFdAfTNz7RjlafJhDJyd4nIXnYpjQS/NG
Hccl2p9lb12C1PloiN0qK2L1apQ1FX4NbY3k38xURD/2AUcx71m6NSob0TNVfZGmXAY77dBuML4W
YYx8WmrYNMZPcXQYnGBhbVu0dE5ukcByIuqos6iTmckdt83bz6Y8du+qohIwWc6ojlxjcfFGJMdJ
WG49brvKD4RRP4eX3g9Bj9f2IX4TnOKCL//bkwCV/ddmmZDwwljo6DOdviT69FGqGyv3HlXNdfgl
ZPflEEh9NVvBketQgtQUZSX9D9ZxLbENCBXLBTdE1MtQ/BhCk8UuNEH/IFCCxsy6QbK4J4f+XVSQ
2EFOiVuwetd3unyp9Lq29RLcf9qKw4C42RKJ2ecv6A3D0hW9cBv5nKZjcXMQKePwF767BkhYzBE1
x+8CDBd5giU1yFaorQAqRqavjH2slHSslTHwVPf5QdPS0Scup5ACPfzTnORRgZ4tx54kdCT88ZpQ
2+fcBKSQOMDzz2Co/H5J55bTltU7LRVCCv3v7+M4S5PcdfoG69Ea2kZ98wRDyVshsUo0tDwuKWXm
WtYXiMXAj7QKb4Nrgk6bhW3dhKDB2FXBWg96yBBvn40lLZcOYjSbFKn3o9036kImMp/InXL1Ia6y
JnuR/BIXursrRcrIhNarj9lBVtNvfGhXGTwCZEAIhohRy9qlQBbeDUKCinyuAm8/hxx1WmKbPeyq
olERx+31HOiShmKqoDo8Qwvsf6W95NKIG6Az0zzH0AXns88KfTkDjt9oUCc4LrdFDhrW/VppUUpd
LQwr1HM6LbPCmf9nZfo/hTAXS/lwauXJp1st8Kd8ZOwFXK5vDu/UR6ZbnMmvFr7ifYGuRPmKH3l+
NvvFNePcq0VMW0Zz306oU5DhvtkI36zuikN0jlKFtjerJ3K0bn1BhbYW8OW2cDm4/Uu4FzAq49qS
Fnrjpc2vWy++K2UG54xkJQNAKzK1stdpMsFt8o4qi8cA6UJJ2yUT0/Qoz8JFcacFRk4EAp9fNupo
yk1hDnAEOt69c+iZLnTe3znp4eRmuRPij54IRcSv+45OVFljT+ky0zCAiRYa16r7munxlpe5S0OQ
0OC8y4CcXj4w7GMnuBvQIkjbDS61ZTjbWFEM65g2+WSbmIDONll1NpRPtj/iGviD5j90OoobHGxX
EFbpyH/WQtVltaONVfpH3eMJ5tPaAtnncRgwRGBki8trSYXIKmHakzv8ZkN1GMN3oVQfoBl1eB98
ctkbkjCKPZ0T5x/bDUs/e3+IT4ySaQ91yPnHee8Tae+KXKQALu3F47GwX4iY31RuOw6TLI2rG3hp
bUXGU53IUVJtiuPQCrpPKpWmyewnl7Kh6uYJIQEpBODAVMZYrFumVtxS+pvM4vgEpu+rpMibhOzu
LwfjzfnRxuKgbZky3AqvO/4HiAbSwBxCRY6HXeDqirMt42opLiFHhNU6WBkjzs212eIRCy88AL1s
DiZjues69+XzHI2iqNwvWuYFV7YkU3BiIjxoU8uoLBKrOFWtg4mbWxWjzY/uae7wJzXhS48tttD2
D+dARQdjA8NMlbfB1g9hJbLTb839OVE3QRqGltNpYWjiJOJlrHvtDVLJBxfclB9jZtkmdaP1P9ru
FooSlX1o810IgbjxVEil9FtQ2XRLCebP3MHnfliU+iBZVzdz54Fc7U68IOruzZ3pWntF1EoWLrkT
IeDUofMKFlpzmSqILefI6C7nnm2o1K2ExRWmJd4c9EwrtygsPPj1VgqjE9U052irigfI9Onngu+3
QQoHoxRXxFX/yFLLFNMb5Od2pNdwspbbEAzm6usieCqDxS67kdGXlVtm1YMecfureKMh76/AKFWm
IhI67ii+SQX9SF7OmSrnU4EhmOwCVCPQyjf+8tNwp1CsgFV9QJqwmZAuqs8zGzjCgQQLxGnX8Zxg
A2OA8iSx1RDTuZTbP2r6AOCqFwDYR7pPmQideJKn3V7CpeheM9ESwDBWrWOt8K30vYTGI0UKO079
aVrYtRYugGDhggun7Evn4V4V0MfEEuwFbeTHsCzAoI5Gs0Fl3Je4+jOYDKpx5p56D73wU9yDJ7PX
38/oZiMt7+Vz2aai2N0U3qj6wLOcGLKSPfHVGrnfxxffYjcslo/4xFuIMciYTyzM/UrbYj8ZL18d
IFsgRCRTet5r5TQhNeM8xxAstOwvM+w0TpclQ6vl4DUdc2D+Rg9Mpx3YngKYeo/LYFPvLB12TFXH
26xNVwuGb8rNrWTUj1uc3pDlDsvJy/u/T26ErtLZtxRiVZ9hs9htc0Ll9UVnU0xfQ3w04wiq88Nr
Tdz5YYsbt/gHQecFcgQxKkUADn1Up2kGNnlJ5CWArxHI1s79oTkpHeVxGccbxRyjTHeZV/e2auGL
/3s0Aa2huALdwZhPZ9qiAsrU7hmR7pgeXwP5mSu+XOEYljKeUrx2MppjV68G2FDBlrAQtttuoNPS
5XCfXqLs7+5dmYkoo0t8AS3Z16u9mHHqiJFFIB/szJrjYlKIiJg0VXUC1PLVkaUWDEafoRU5KKkw
FxkPuRgTXxcY5u7LGHpFseK33Cswp1+FGQD7s+AVGKjhGbrK95OwTeeRSm9NTG97fythWZ2wpgP7
NRUPFr6tNPQfJqE3n9a8cn8xJsvh0Ot631ksCQmRTebwf5Xb3EzYuaAwvMSWPh9B5lPbHGzdZf7b
rjkHF10hKGWfwTc+RaQD3v055B2k+leojSJ/9E8tIAMRYGXfKzXFmIBAZWd//j7lPl153bYVvBWc
z5PYZvU0KDW0OHiyBDmh9m++g5hj+hIh9GEEwNiaK+BPhhLUElE/DFmqcCcATsjEpTISS6cmr1s5
S4OmdjpZKG869QQLwroA5olwJ8VomUM3y9/iW8Ddpukapjn8NF5Jxv1R+rerafB+WxR7C9qvGhFz
ytFeMgbrN14d+P+5E9GGnt9N4n8UX6f7xPQpKwenSmeBSzL9UaElpm4cHpK5kE/5t+W8LbRa+/DR
sd7w1H5zmOLSbC1+3wFCtgK4Ngjm+D99E64NYaRTPTfmYMy4JZmWRHS1tvNkciK2/dfw7r4nSa4E
BG0mRDogSuX7uiDjoiJmEfLTO5WmWWJk4eqE+q2palAH/HRo+x9q7StZ6ttBHlxJSL7VZOeqXeBE
U/D5bwJVBTeton+Mj0P1SUVvRA/xs9i2S9QXZi6BSpvBDCLGzk2vmx7U9A0Aqo4EmIKhseSzpm4p
EHRb05k5jq71t5Gvxf29wpwL9Kv2p5FOpzubRhiVv3F1PC/dwIpMJeC2XbyYcgmlARsqqsG1HWRG
qhV78N5FOqkxqIMcSE3vvBygsET0dOJAbHkKIWCc6PWod+ElciR27CKiE0T8ROSeLBbE9ONZ7bux
z0bObaiZnfjaFh7Jfwm6PpDB9Re+acOLvOp6J6vLwUlznGOEqqfN6gC1rBqKvS8RcIfkfQwo3rqG
0z6ix6/1KCohMLJU83qfgZHq9ja648GfL1feVVSrGqofSvrQSnvE8GDU1yeTqmeOuQW/HRgjm6/Z
qYcku89Qyqxt92ZyQOAVyur52N+oAsmzEQN91u1w+VOTCYx7dGiLM0o1hMmbc16CDKQWfy2RNn5L
phCroUcaVDqur4jXwoKZmG1hK1W0gZXxrVljv8TPnwYw0Efx1YGwihzm8pq3u7QUuKiJFZiyB+Rq
PN62+KTJZFoKVJd5N+wHdJ/1V0uP3hVO71dVfjm56ZWv0cgIbdbkAo8dHcwfaCV4OiEXC+0sbgij
2uJJ4n12ExZ1uJksnaj9iTbPc1vm7uPQFGijZYCawGDjOU3XRDPGjYecmdQkv/4xJpEs0DB3pasL
MgDj8M0tNZkycYADD152SnkTUZ/Ll6H8j84dNPvPFXKF2Ft2C8GDWYToYOp1by2IdJy6BhMOAXuZ
J0rBP6ru9AJRWzJ+x6Zu4qY852Kg1iEPX1TuxeZywcUzTSoQfXfHuiW3apRJT59oDzq0h5N8fpvj
0KzBt03dCTpRdifRLST0lctthB9X3xIANLQuTjN2IoiOrtz8TDn0Drhc+yegLkYMuu2AZzERkliI
jbkgsLy0tUjvXT7GJ26DBtaxDlV+bT0n40wUYGhvxbKteXY+9EeNzQoEbCTka7NUIhqWQw2StXII
aU4SpsrjmKixt+tGdob49k5mXP3RIoUxhtHWFZEZXwYjrA0yxzVBc4+VXhO0Sr6O3uRDRZi6yDgU
+bg6q83xo3advu4Jhyj9/mOBnhG47bu6wZt2Z7/QQSooGaotzS3BPXbm6OTgdKbcFlMLwhRNj2Ek
7BuUAc5YBG88fY6rMVy99Hxq1Qt5LB69HsxWeNj5Wy1aRBMQLTYXZ6LTLIhUDyY9jzRpfKUzaNIR
aP6kf1aNxS/jgADaspMnBYapcAAW4esexm3nSfTYKDJR1riUS8PI22Zk09CuEvzouICZteJQKFs9
l5T101/8ZcIoBr+zfA0Uirn4Ptuu8tgJJ45RlHM7RSWQjv1COQNysWbCYUqvovRenrAmESmT0AY2
tByMYT7TyEKK6F5C+CChA9k3ct8ODclKNbnztAH02Zo1/Ghl8esqcjgPbyGR5h8Sa3qDag3XUrBS
EcIj0Ib31kvEPJjDkvnlziLcqiaPwUKLRMRPVqeX5DoLTQ/xH2HKYxeSNYtMukBfnODLv4aNJQ6I
qzxWMiATlpzfaR41/v2X3WBjddCBPky6PfSawXTsEolUe6UozSHo4Pp2FxTae93NSKZXwXmfA0AG
muJ/+NZFTtMZMk+O5xT/+9ZJxw1oyASH4J5BC279sAwTpep2Bcp9YX8YmgjlWBo81Re7CzFVUv2k
12AOHWkpmb2qyzN1ebsb7cs4ssZckhuHuW8pKykZ90YCkO7E+MqEKhkK1tbbJsBIby3RoH/ORdjZ
WiojJSWmWfuRd57bFOnqd/fcHDsZ3aD89J/qEuj2Lj70hzYM9aFiz0kF8vcfSWqxfdVt7inyjVQt
8OjqJB3U99raLjli7jyLrX79+ZopIxxOUXdcSxIclCxqwUepL2qpytTvxpj83efqrVu+9JbwBrOC
sjqJir8mOW7Cw2D1qnHelgNhMEyBhvDbeYsMz8ro8XldjWL6GvywxN2xlSjRIPeyO/mj2yoGhyp6
IzBqUt1HiyoVEZTHSicLSDjWKBnrdUy5OSJ5GLTUxFXKXQjm+9msg1WyFWqDGMtyGjYpXTCInqSV
ive9e/bcUqfh+WAiRDyYB4iWeLOWOaPsqWSjpJr45WRfO43VfQNyxWQOF4DVElCDlblQcstFrB7t
ZXdIWnmyv7cXmr16ndEnlN9xpXGBKpiVVcUZuXdqZsK+BJe+jWibr0aIP4EXw9QvSR5LcXtXaba6
c6XFCM66qBhgHyK63O8m0SbTkOQ/X5Tp3t0TOd5BsWKSLxNxvaabMrnRRYrsSI6TV5++FQdc/pdv
neEwJUx3m/p5KYwiyYnN2CbPJBr7dxE6Hg4XNElesP0ePjyH0OFgK/uEi3QyRj0EV3pXn1d00qYn
Slm050yZ49zNjj4LEZyPfV1x85xcOHD2gzzZsiN9x5bL9+EOuRNSoZDTaAqQQrADoQo8QFc2OTmf
iOuXl27YngkLAPWaERK1AczXkCtBeVeSWx+7DfcjKndeIQ03xqm1YNUMZVpoJFuPOGzMG4TD7dQg
CqvTBcj2gGKcrV+XJjw7AATykUvSqAbcbdaK8bYfCQldNz74yRQix2WIzT2hwImxZzzsuUaD19oz
AxUhWud6pKJYYAT+qwL4GPlCAWL5rVeascmspFycMKyjK4n4hugI9zB6KapavHUj1ZyQyySbRCKD
8LcnBbugN1L6O2DxEAxbZ38gewgFQsqmI0sbSe7kSkRhzk069I9hyms379EFNLUgyqegst01P7Sv
vN/7dYomkQ8tBrs9tsF1EozG5Q+HP1C++mhK+iN31zPnJOC94jncqKus3M5ol1vhWRwuTzV5M42d
NREwzc/lhZbXDy/dsT2syBIqZgJPa+QGkD2SaF1Fb2rWZhjlZc+6CVladqIAZbQli+fpTkkvegqC
w03C+YDUX+xFvZrhGX5O2h59uYQrW7XAnCUvLk9Mh88Dz/7mcylwj/wtQcJBxds7kWdKTzsmG2YT
e2Hdd/QGNdRh4OZsCI1M7K5TL7WNg0BVDLS62bgF7GwS1oFrTDPJtitX1Zdh/c2VjFSc1ZAiPyrW
9ILkuxjnjD+620LRnIsQ2dEZX6CAHa+PSctbFlb3Mlr1LyxNW46YVoObxiEGkDlXIy/C8ZZ0xPLz
25OYNUsnHInQ4BsHhJ31lhTf8E90xAv7wZNf+oZAEaWbvXqyGXy+Di2c8RmsyPd45+0s8yAerlaW
O5cq0EqMlEvE8JDAq44ooYMDft7+5zBPpAe/okvPV4f6G8ZaYXAqDttuWBOff77NBfcnHYAeaiGS
WH7IIORJG3whBK3fcZ1hvU9l9pd1nLy+KKU6quPMVn7AI+3FcumjsgjQd4LVsS3JgB3TI6B7k9/S
KKhK/P+EWar/ZjEytvoXL/KIZIxU1exx9DJ8uO6F1ogSJQT58CIhgrDHgMZAEMT4Hm36jik8zesH
b9YP4+1BBCxZs3lxuA1qQpv1pWsJtdA/5gm5dv1zTrku7lEMa8xZCiAPZvTKJmHl429pGbckECys
fs90C080fDmp1A30/+95gN9871HluI+e/Nly1XhPu/CpH6qnEuXNv9D0aXMVdrg6VbaZpnmslH8g
yIzfBRknCT5d3cMm46QkgKf2QRqnRDULW1CX+17uoXnyQspDX2+iWrDHg0oCrFOZKCVrEVOMx+rs
KjKMO87/R7jESV96zl2LnkX6glyZUO9Scspv2OoR4ISTNndlCEarihUHEz4kNJNlRHZOuy3prk4x
atTYJ7Wku3pzcXPU+sM9tU36sa230Bcuem6g7sWC3FVDBhYSzcsgZ9xvko5HC66QjPeXXcAJKhmO
6iOOp9+yeaYY2KfPeelNL5yiSbvSKxNPAfL7eO2pnpXRkj8PXIDJKMUZL63yifUZU6yl+ZRt56uz
er2i3XtprPlsDpdbfJlCSgcTNwAfsy66I2L4WwGf+MVq19VoflMKAddlwCbHRarBn/kL3s/NGgUY
CH3tIh0cBtTVaJvWmZEEZ9rQIzIkwh7ALYiE3G4Z1IuV1MAT1bjruTWjjIt3c6vGUv8+wpkWfNZb
vWPf3DKHuHV2hSLS+//6H95mrX/SPQZh1tkduuHLKyB/CmWvaZHyKu1bEkGBD5iBP5hgZ25qfcP4
H27Knnit/b6D+pNv5YXA5uZoc+vO4pxQwhBzAnNgdhdhZPdvzan2vj7+y0KrRwVopxaUzrIUUKF3
2iD8JdzeJjFpMuxoWtJl0pLOcVAZ8BNCLHXaO4PXv9e1LvAqbICsEMs/hWCPsjBOhjGHxx/qbCzw
WICDuSKe8nUgJD65UTcrH2nb6AyJLSnfjwRVio/1xfZo3V7w25Fc36a7nbG64H57sTefXr+Cvv+z
dxk745PGvbqE0Z0agKp7FFHSdNfazVcZmeGLGX0BYz2ReFjGCqDrlPEFzGyz8fpQl6Cj3oam4wsh
4jeYxll56J4J4220MJN2CEAhxtb2MJXWKNFb4k5DbdkFOo15ApoZvA6hSGNNLd/qNFpoJMohDlfz
gTjHSTN6AzGC1dPYLZky0sUNFoU2Dpe3jq9JW7IOukQU6qbcYJUL+oA9VGjgUVzWBCx75ToPYmh5
kV6hGyrJ7iV85g0/fXVdfpynm32Eg8rQKEue46QKWucJPBj3wWSXSnwK4husT4swxRbl5sXuJYgz
L5QdBhOdou8waEV2cn37BX+HbLDAAP8KUppLOkRYTuibyMp47R2NWSQxFJa9rMhJ7nwr3FZM0tVA
gwi0T3Mffdx4fFkfNDqatpiRTCF91/WqrHklAEHx2yTH1skCrFUARaS12VM36nSJ8smj7hwPNZ/B
nV2j21EIBhKePhtkRjoCgJtDLexBHkVVxPtdZhJhHS1nZXxMRqjBbdcH59Nz1SWTsWlRCL19gd6t
JVG/4uLa/22RdguN/EcHqYkFBvwqccSwbZ5Z8pG8SERtFcZNceS0izaX6ZltcwGdiAKsHymvykdN
iLMFf9kHsk6ThbynD5gWbNxoo2CcGZdfmHPVRsPfVvcWj/EiVJQwEdlyqYkRSpV+oPg2udEhtUHX
TO9O5/2W+PX4pJlrJEEmJNDMIu9CwaYlOBI+BfJSWxkodbRMmBweKzqQMXeNZGWXIMFW/VRol9p1
uWGjBL27rSoVSJ0ROEhtk/SrxwQ54dPtN8lQQnRyP9WFKOYoVTdWnx+wbRW4vcwdOR5/MrJbqTl4
Nhc9BD35wwye0SzSK1VLQVFU2Syvs+GGZIK21MlbWzYBXW+Sbwink7OaeW0jBDWq0M6vRiBfMiMD
bxzDe5IgrtTifn8P3jZuk9GvKL3FehyIr4C9KJvKhiAFNGFM+jlg9dPgsBWKlNKtpyMiVrM0Yy28
N9Q2A7ou/8pLZiOL3degy/+WhDOvXnbelQFTY7BblHz486LbwpXwA0p8L7vDSPq2mnHDPtmLY3Jr
uzEaRx9s5p8zofC+os3KopfMzv4bei/TZ9rgCgRLPh3ZhBBU5XkzL7/Z6DATuniP9nGCkF7MKDhG
Iikmv6q12UGhlKjxg05L5T0U32q/xb4a6kURjZDKenmTDfP8v5MMsK3f76hWXzIvPDV+E4jQLLK0
qmgqSzDgaCth52TXfXZsvleSK2B5tasnn/l2urHMYxv8vw/pOVcvawHlFGDyDmD/Xqdu9BMulxYV
f33jXAUU2LzSE/iSgYW5f2m9ikFMUTM1yXu020njHXjl6mZKyTPxvk+NRNDtyPyzqFSF/h/VbggW
woZtHDkMdD3vzcoTf9HCn6PI0+b2equ5ALNOI2gD3yaZ5fX8LmTjHdBS5rXpXrltjf32qw/ePA+Y
0hA2JciHauUWZzLH1B4/kY4yw5lkEkVFdSAIKy0/q/YAPuNH0wlxi9D4Ggz+Swt5sSQXaAv+9ITt
4L5uzLIlSjPwIFr81kRt+EuW6kmlnBGHBCh2a4idcZzZe6i1+Bdv4tVgQKsZa7G9aZabScBkeZ6X
gPqhuu7zq16N22A2B8XPmdxy5hkjsVb9j8eLUEL8vm9TbTMc5RRwsNgvSd+Zwi0WmROgn27taKnp
isxj9RriOBpPu3q9RhzsEWlQyh8tSvYSZIKOe4iJ/aeg4EbjPC6NM/Kz6yjJjxo5x1y03fXcGbNl
gX10fiCEjZqkKe8noodwPg1aaRWWNIfyGac4HB4X5mvGm5kELKTuwXpb5BrZ01V/NvXST+KGjxQd
T73kDrUEI3i7QsK7G5JNfqAurAUbKNZ6ntpIyEij1o1FAJuP+mL6Iojnxoym+lkCxyVwtVnhOm5e
ngl6WtT43HRI3v2UKAXI24S1tZ63MKsMWn8KWsWHc67Ql/i4GePj9qIt+2nwxNTSyEIO90/bb0as
O9KwqQFOhzo3l/cQ4D5POeOllcJUw4la6MJy6K7Jjw2K2eEcnTgUxHsprHWnypxRr8VOmd1+g1y9
BEiKI4sv8lLMsYUAv3elHfG6bdzBgmCVUT5xjhF/bfssndtW4BDaiFRJl3U2arOrgqQqnfqC9O2F
PiPUuntvmE49pLMjJ1hwNXsuA4xkOO+mctE2/M9EiX6WmlFBahqwZEWLWZtL64P26mEtjotWWhdZ
r8b3SbTLKn+j39hQ/w7A6M/TUzavTxJfK4FeCjv8deadBAuNpVDejXod9xcUCrqRVwKXSv8zAbsx
XRqgSMgUBhZxO3hB97jQkq+GDTE1+2tWHCoEwgoo3YIjcIWuZzSe/mKMM+Hky96QGjX7O4bmWiOb
HcTL0WjtBeU9jNJ9PlY6xzWcj+6d4pNcsLoOCDel7zgilDU8PhNsVdeuFhNVXYy0X2wilci9FfiZ
xEl5jN1WWfmCblMvyxibZ2vBaUVUsrLGu7w/sXK9K/aPTOaMphVjqwGDLLxgjJL3xSoiQNcxZ9JB
UslY2bdtwxR4XJ11/NI534Em0kCog13sGINCccclDbyvu5HJ07mXj0XS4dUwd1qRwuOdefWSqcSF
VY5Ozpp71wAVbX8W6tIFQuPnraqWt9bpn7gNRNTtG1MGDI8WWTZSKI56wjytkM1spaP/uWWDxUcm
D613GS59jcTWiWJrQGi8a1CwYnBawZYckDJAECuPf2MrDGfiFCeUgar6lbN2mBW8jU9v+A4nAp1f
vu6rtKgzTvSI6wuFKuiO+jo+K7d81UYIMY8acFA1KqZcaxKeQWEAuEyk9HDnEKQkIChXA/hkOQRs
7dWmxE15j2wS/ZykBfJWYVTr32vwomzT96A2U21wKgiON9tk7VgPTBlEzL+gWcXg7yhucB6QtMjD
kIwmnvGad3i9h3XkuQuHFxwi60oWdy4SnufGxwCgYFD6evFPBOds3ICSsrAXLOtAMQIzjRGfay10
TcoVGWUff/0HtRKzelCv2rjj4zITWaDlst9fG5C41ZeGduGx9uAmoo5fggIjX75Ydr0Tyqv6INrJ
7jm+wNYRBRseq+OlY2fBZqrHHYMp8eNGgYYPTR3c7A43u0s+U4awqjFsPjxSNNHhKgngeOVyDOsb
dnd/3VcFOPjcHRnp5LoawvYOUOlvn0ZZ5BTScNctXOzLsLzNstkhmbYeDj7LIPkd90+Q0fR52JnK
NrDW5B+/cUmZIJF53tgjPyMR6ibON8Cia4VmEJoOEgVRowremB8O5ZC6BJ6YhTC6mQ8K3WtnHKNU
5dlg56TbcrMxvPbPBcy7rzvpC6TK4skE30z4pxnNEkDcvkjUznXbeIpxG8xUrF6wAm9aCyf4CA0w
KYIXvvetOsR4v3AdigWd1vBSQOcmzGiwr1qCIGRFsySs9LzTqu+jBhiA0fMCdpqD9bkjuUtw13BE
hYqVliRG9FGfCTv0e5++DosfaUkbD9uVxlxznMuxTi291DLdm6VlJf1zEesa5UwBB5jqGnLGDlhp
5kTNe+i7fgz4zLr3fzjUy6kyzYa/9BiVmEqQCt218droGo/5Uag5Cd33Ab45MzYpsKR/cplwXEPe
iiev5SQFyKcmF221drDTtdRuSI5DAa5afYauCZh/4Jy/WWBb+a2619IPZHJy0Be1ir2tQBc/hFex
ci59RBnR1bWEIGXjLjSB73YnT81dedt/s8VIBrJN5p+khuLt8sTisyYK+yDYI3z5hMKBgZrIpFBP
0VDMVpUV4XgdKCOaHN1pvoramljnU9LiWiH5myZ+t3A2cAK4LNLlvI/PBtM55QGW+8NknEcyOgDU
rz7nrxKsEk8euDAJqcIUC6k2flQkr42s528luhJshZGvzm9p0aFqXYvz9X8A4WieHRiapX1Rt+Df
W7dpUn4mlhN5Isw6RmiQLU871MTZfmQTMmwBNHNxqh0K8WoKxQxNJQE/Uawn0eLD3fpeOzEEDiss
FKQjq62xf0ATZa2Bz5tmhm0UfNdEx5UpZnG93lFnGRHf9Z7Pbc3lU11dBgyEezTBRnzs2EbWxN5t
7DYnGZ3i5lbiGoq4WpwlqmzYPc/vUzlG2xhEJmoPRNexhfx0Z1LWBJAq2zxrX6+0sBhSL8DKAHc3
c6XQONb7t2N17kPM5WMsqgY0ioo+rOapHm1nNjCe7ljQ7G6bUhHjFd3C/oAFiUMtFCKu2at9E3NO
YzviRhpVktVXGyRH9fz9+d7qKQ3y87Y3LfZTxMFbBJGGe0r2K2UAMEp6Z9RPBB+MupIhT8JEuU6H
krk19PPfH/fELsv/Z8Jun3/EeAFfStY5sLJsGeRPTmGZBw5bwY8ZDZ9FPPWtfIwBjZ8r1eRkG//Z
y1t0f3WV1SloJsepZmSmh05xcsymwjrgLkMClYURWwz+xPtGXsTHbXaMol5OeyoK6KdeoIjOAZI4
xNLiM/9QKoVgDXbn4CWw4ao45h0zT1oADbh52bp3VXyXnVD9ENSQAvyenMopmxXn0duZLGctNeqJ
oyt6y9GuqmJxeOIud5boqf2KbH7XH8JJzb6ZG1Cb4PK+qhyr6vG/i0Y3CS5zsj6q57qpvP8m/IUR
YIUdC5ibMMvB2uE4ShCkh3cqCyOvXegUH0qJuOfPJ8IYZXr0QN1phQoRnDRBAcaPrDba4L78A5Al
3OqMBbBNT/lA83odQfQyvgCteH0nHqa1FzRuxmlFe0uYHJLjuDic9FnUfh+29hfVboKzNko8Pl6k
t0EuafR7h77jd9BfegaNrGG1n2aK2xq7+KZvG6TmwNcdwpRlOjoSzslH68g14ibSnb0dRs2QlK29
5pwNtXX8SikZM+2TcPkqPttgwJ/8GItq6e76MGIJUjkRVLDbfpMcp2KqaVDzAbpd5t/jtnQ96Hkg
UftR5zKV+Ew41xvtwCg/8BrQH9Ymfeq9FYe7FK/LtQM5HRsNVPtxhP+PttCFNuQdD0ShWiC3jc6z
HKYmbBi2lYnWeALJYTZeM6438NtIb0wPvXbfMroVQDzJAHb6CXknIJdHrUDT3oVMJKOoh5vUYXZ+
ibFTmSWrnwNG3u+PqWDVtsQP7e3AdnNIC8eaak9tUbelOKkkJGzwpSD+ALTO2DB6ije4gKMRj4Ej
AUOAGhX1jfQkiHmJ3LpXmnAaLrlQH1H9eGmxVDcI/+ddspTJbTf2P6PC9vea2J+lsEwT9duoniS1
ERAgwE8LLm89KLOeKrMotQzosaj5OfDR/lzuFrq6BK7WvgA2Nj04aN73mBdl5BsIibEohxtGYU/v
aqj1B3NwOdyRZFSgTZ3Ca6qzsO4V4b5fRQjVdfuWImQG4swmnMwVgi1urskMvTdgPsSP38HCVmm1
UJROh2wB22b91FkEpZ/r2wwS1cwCQwRI+FUYSDownTdvUXK/UofMVpjyJKApl8wRj1FSgQ1t6gPh
g/udKqOV7mBxeI0hxarPCTMM/lVLlcEm+op+tKOfIeD09NODx3f01v5RVOEzV3VAc++6FTNeGdj/
MJeMelh1ut38Ethk4ebreopiIk/VeILgci0YUGpSHbkQZKQCRF7mO9fY5Jfto5qHocmsJfgAcxMb
yb8vMxCAwiAe5PstnYH1+GnJXxyMH7ecygzFMbSO0/HZ4E4BNU6tIAnF4Sce22UcI8CY5/StDWIb
ue2f8T/1xEJ/YYwnvxlLjz9SZRt96sb+K9SNfohUedQls5cWbfvPHOzPbA2LYRxTUl8CNp1qmOHY
obGGOT/0sRLLyFNQzUeKl3Jb5spafVpEqMevYJn9bLGkqfagoaXYSYyp1DsR+7cW/VngtDqSEAPb
rGit5KHW1sVrmzaxb0s/H9aWsSLIkCgiEKXrJI4sXV+quZjgxuGao3eQBY9L4scupOrL1DdhH3Nv
wjtqwZejm8nNoEuv6H1MJFM34Vf3q7In6HFm8Q1+VPnCSLsCDbYq4tXTtUA25mRi5qK5zxWyKg3a
ra2j9wet51k03ZPvZ6pWB9oT+0R3kB9AEwFgcHTsVk6J2iNuJcjmQ8eZCzT0K4GY5Hp6288u/4dV
4jcIQvuQbVG7WYmrhnJdAJCLYVRVa+++B+6atdx7Ylp1lMOYaW6+bKzxoIu8GARkqTeiSkbpQXrp
mQapQD+tSMDovO1Jf4udRuGul+7ZaWZobXq8w3QX3gOW+RDBb5e9OtiKqZwCs3v0AsTt7O6ZKvGg
C1WW9raFienjQCucQFZG8yTuNR+o9XPlH+M4ZNVzHj75z1DgK1YCUwyS0hi7LX7zuYLGHdovuzlu
ZZlc2mhgdibK7thLfEgq38OnViPZe/lJRW6gsuwSSWlOfHcNUSW87F3sjfdrPANlo5SwaQLa0AnW
5ZysrHM2sqMPxkEYqSIweTGrEdJSUx0H5/KXBopFWPZPsKYXH3QUhJ15FMAE9NYQZ7UWQd59x1ww
tVNYbrxQCiuRwx7U4dn2ccMMt0iRHmRa24nvaZzLEOyTR0KqkISMhFy06A9IB7xVyM5kH+LsDVE/
rGtKlqeyZ6xv5HKkCbOZRg6UB8yr/XX267YriKGciH1f9RtakKN/0kiLuPYi2nNfVDFLvfR2l5rY
6M5zraUsD4x5n+JbNUdtCfnLFSrqRj9mr3svwKVQv/b2ak/6zhy45iWWZl4n6RWz/mzcoWa++A9h
Z0Bd/mRWYrkziMLKo1eNhxzgN15iKyfcZx5mo9dvfDsn5JML7YuHplv302yIHjC7R0iOfdDUzhoF
AOIUeuz/mHyAA0mY+jBIDjPb1E1HQVssKYj9VHttr7pov8opsQj5XmiQp4ds29zi70RPPD163/Zu
lAMFHl9NS6vIDDtjoDNn37NYNVl1c4maLk2mMJMAOc3U7NMf0t9pKAsm3c/UwmrIM1vaCNUwg6lK
fPTCgfDfVoHD1Nalh9xAtl5Nn2OaZnsrgGOMJYda9Tyb35vTV5Ddhb/77WNHdN7W3P6aVtEP3DjZ
CfGl3WezdBJhs/VD7kgaLNzbhl8IAO0n8cJ2+4Ztj4YKZPf1BFFEUg01ED1VxotOdTqkvZEkLDu5
PKDl7YwpeLpEJ0TW5EoGcK0i1a0QSJnKjGjsNBGd6AWlaZumtM8Jqpac+BSs5Pked9CqeW68Uu9U
ErFEmAmL6ez6fdn9+63sg71NDPpfcr3+Anan1CFcEc3Kxz7XZ4Mutje0SJ9aPXnrfEm3vDKZ7mMR
xqx2XRl3a+/TRkIZz21TisTEI8cHpffCWcw7F/y3gLXFfRvEWJ9SdwUYE4O1Gkl1gS6tOkNOJTfo
ukNamqQ3e1971LMM/U8WYivx02JXrohAReHMGVaTbh32IuEZiDplsKujcNFI9d4k3pzPMyXwcCKB
2Y09IEhhsBpx1lpcNEBau2X/G9zYGUnlHCJ589BpuqsT9pusf8wdtJNbwxyJP+7+Uz7EaeJ6qUal
JDQIIXBbia1IlsaTSTSacGG3RZSNQrS3jNafEx40HtgBOXdbtJ0iMK3Dp4baAixedsRRgA7+f3LY
53TDYC0Tmn6zC/iVHO2wZ8pDlOkBDxp6S2B2PIDiJjSOxjOHcwYDEg+EYaQILCTwkX+B3vtMj29j
jd6ZV/4fWZV09fd7Ylv+Uyo14UuNM05GcsXd+8DQZdmC9J5HakWKJ1TmZLf71sGGVjEFA9Z1IZwZ
arjueGPKTl1wgRTeLtpTNiYiHDE1g7txdcOel6IdRXm1JOcPoV9k7XSwtVRe1fl4nHvAFbJOffVt
eCVVqGaVWIRFsORzfXlu33GJkZQQKrNo9sKXJC63YTp415GovXM061WYTqiE0aCA/yEr43m8adMk
Ue1CCivRqu/P9evzXYGf64QDHnFiI39TNFo/J1ii+o4lZDFzlPRevr4I2PTF2kszGbBg1C6Vc4q7
f3CDTKUg7jlJJaJyBfbVgAUM16t9IGoyebWCju/bNTYFc7A6AnTcJFvRUpg+gkSWYcsHh7iUAkqf
i96XoUxEgsP7XvsowMwXUB7Hr5f6BianhN6CL+v6Cch+GSXNmbDX4dICS0ydn13U+0LH976CWhBp
m4WnY1l70NJhonhMG/cS1qyTDbYdSyNZlO9ITalcwdlHHXGFmc6BbssYNmYaOCEHI+MGm7llmqPv
v62GdAG1F3zZy/9MELB+hZ7AVjAvDq04JaKX3VOsC8f2YJV9iNoN3HRw8+lmpZsmzocdqPAF87u5
zOVeOkOeVf80Bx4rIKijH0bQAwxw84qipyJfdgKwVdYELkkLvyYIXwJSscmlAXzdu3ivgjYnb0W+
uDPpOZ5ZKW3kofPqO1yn0Bf9lyI4gAmE6PgckKsJGnmFwxtqyEv7DNHbSvt8Ou+Gnm0NhlMNmNFp
bIGjwQWWc0NuXlDtwlRGqVM95YXO6w6h0NYV20u1n+5hQ7dT0B4x5rhgCO0cPr18OsLoJdO3u9G9
US81jGOy6WPS9+elSH7OY33he1CfjkoqYV/Nnw5QcyIKLAHnIRXL1ovjrz9SWzg3XBsRXyT++cZf
ukAOWJxN/hKABVb5gD+OpPY36cDkWu/1R+esE4fV0oRnDFWc5yqbkQq0O71pyRb6ml2rMRNPPfOw
DRpeVo+C4kVifthQvuveYJZsz+4TYVcCfgjo6gsbZWYMPWU2O6SeAlJ/rx/EiBU27IhPKg/JS8hz
Wz6TNaoTzGYbmK/L+uGJ6SXQMoVuonM8S+++s3QWRN8zYvn00vHfVYSpvBKpi/4qj3Z5QdKt9RSH
JaRo/Knz5TDVwXUgMUQAN36v0/KZe12YnfVJ01GmBFS4qb5YtHrQjgbHAILeQEe79hlhUFLXCLWe
oNV5HUZiG0Anxi5xq4qcWA1+JI/JGqrEb3WSPhog79KpCI3Dl0oieN7LRJ26Fqv0xbvrLta/dKXq
osCMQ5T8Cjm8SPYvxnUWSq+NMX52QqFmMf6BLzOBNO+y8q5ViP4zPWRqV4Jgf23DuSm3+Kj+6xDW
Aozi039ARkkH1rySxbyio/OFeNk+MkQDozUjeoBBrZRR7ZGboHhR3QH18H/eu3JccoFnY9d9EJwG
3bpo0/wuTWqwlWneMjfD5MoVURoQMwR/7dnjUiyHdaxpexhIRh6iVGpRH0qyNyt8FdQOgnxbKtmB
UsiVcFN2sY6WyTf0iFft51Iixx/RnxPv7bdvGpAtayv+CfL1eNMX3dZLtwF3Lx0ubYGOQHTKcVyr
QA3CkOXV2dT8jwih52D8nqvktIt3mZ0qsg/CgB5ZgCsYOQ3fsWwM9pllwu7xg83f7ESWnpDMrsPx
jaOLx30OEMwev6a9hIYXOhKZoM8uYmDO7BIUbdndMb4qcl0levpYnvLY7QRGU6AOCRaKXh2Uc7Kq
/kc9468ADBPGJmgT96MkZEQ9meP8dSE4kvl0niWGJTXxu5kCsJNUfv+npZkjtINQSFOoiqWhdpDF
c+PdfPTP1BKPV5HqwSa6mbvqS1iRk7JAnPC8WyqdPnVCj2cvX9NSdCdmZWNk8ikecONVJ+E8QwSq
durIXUe4HRGwyJyxQIPMQm1Y9MUa6VClWNm2pnkBkF3dQCcG84IKicoavHqq717eBvY+pVKDfOif
FOv4aQnqbtJ52iwDBd9CXppFmpTCwwcOJpjJ8yiPW1PyHzFF7ViYyCNi+VznguLuUKdPka9lP5KN
HAXmeBjiHAMq5Rf/Skr5bfpw0J2cCmdLqIG6CY+tTNc2sGp5zsBcEuMHb6daLBjoefNVFlRLQDC6
Rgz10rHH01dAWPrdGeE30fKe5nsI8jsqIJJz8wVx032msCP76JJV0MX0vvyDdmxeI+tk9jlylFWp
ESUWXuJi9BIuEomTHojqdrw8RQGoGiqkPLohjMwD/ETjkGbdqkNfm0yi6DbppdPjM6bvhRdNMsLR
I3k5jxAkqAEuFkxqxl4i4y/wooyduI4H7RX9LVUGuqTG21ur5VT/W96YuCI6RPIC7Q7RN+njImxx
UDWJe4EgwGDOcXPGYnjDm8iInH3XjVKKb+UJhH/iwKlulASGnfO/yFi7z37Kkh0lmLc43XqEHkso
atyXa9A24hLTOJ7toa1abhO7hhIpb8+Ptt8cmzyonRPlXa+cpDrLiD4kco2JQkSHZKvtL/SJCTsa
wfyjcwf3s+BVTMqab5IXCgoQnW3uQPO18+k9iGWY7i1xcvPZddVwMl12PhIdjdethPaZCafJ4hhD
XWwS66rm8cPAtnhKy2DS4+KKeWnLQqg2rsw8GnfCcg56zxt2o+WxbdvjbUaqWAumSJinsfBqQp/A
aWNs9+bXiIoNlPWJxT01znAakbRR8HbLurmFNLeIGbay0EfWdZ3CwwH5679qulSgEhOaiG5FPeC9
WIrmRhHBvKpthHO67qOnfRUAHvsqqu2vLizu82QIOZAkEQ4fGUePwtn4X6Jp/xsaJ0vP5IXonlbW
d0CBYWOrVVfLvX6ImBnshwF04V6UDRYtC4ciwAyaqNk6pfBp394BiiMQDe8Bw91H2Aaa8Bhe/KOi
1nn/or1KxmH0h+Gc42tdHKRc65k8ixN0jVEojOn3dbEueDXuVRUuGDYSBLPTAbdGRmeFjxIy5Ndm
ZP2zVAXCBtN0gqmVPRtemXor041umBApjaDe6PRmgLKLgAgBR8qdkpJqR2iU6dMYcHhRaDwIeS41
zcUjYHtLHU2ggC4iAXBYx6hwSv2hj343Y2ybpJpLXRQo74K/b1v6EVfsNdr5di2Uc3PNKeZjS4LA
81nDJVQNA1S03z2GtvE2ZG1BIZn6SK9QzTX52t8/YV4z2od/+jkvfi73p5gD9KQSAySqY1Tz5xPX
gCnrwGfPeHF1OFVwtFJvcvRClhdTG+DcdNfMzswuBYuGsKRz3SIO2gDN5x+6Bbnn+kjuJty6MhU+
5CbibzhbchhPbgKs39BXuxaYr6tbx9x8dzHaaYN9BZtv+0IPt8XE6OaIW/pILU39+ZDuCdwjKD3d
OlPLJBAfoOjhMQlkZgZbRDX2WHqlrF1cnu1iYkXDw4E9Qn3vYsrB8j09YXFauQuY2iREYl6gQzqD
KNa1HM5BlOIF5y3iNeQV0T1/wtTe1S28Vf7tag6JwqOclQz4LETjiB+NG2S5Bpe3EUgFCWcUSXky
ST8L2Z5nzc9PZ2yVDA2i41KH0u96OGxbgtl7bkLHAUqXanT2/COO0DcfFUqaXmM1rjKUEQt5mn1f
R4MRSloXf9opK2mGA7E6gmUngVSo9ibykHSYGzky4gr4Hh5CWT1DK55VvO6HIEwCE86jaD+/09KD
TnaQb5L/PEa6kxlzugwqE3r81RAu0Xwn7QEFuWGiG12vWDGy11HDtIhaKQvV9mkHtPhiB44glzCw
UjsHe0PYKV0KSvLlBuGMWjacbVN2IUXI4CEPmDfR7Uw2qbv+PJSqFqSDYOc+/hk6BKxHBmvFHPEt
95Tgsr80AWXc4Qzs0P5csPi6JjjFH+K5Uy3GFSH/tjBbxLmdIcOGyF0j4XMgtCDGMPhcgJI17HWD
rQ+BCf8bpda9xa6MDAlhCtwg2iHj/RgnG92TvcyHSWDeSF9NEhB7uXHhyis2rQPWrcv8SxT4krx6
5s7v/LoaNcCDmUegJZLT04sN/v9vIdtxgnacBjJ3elcs3vySGuFOwRfwbkiDzwkLGs9yOqsb6iGG
XjDAXPwLf35Msp7oSueCTUiYnsTdq7+DGteGjwjD84bMcpBYUwDRoAhnUIYP/iYqhAVZsGGeiM9S
WQCkkkt+5cklz/TkvxqsoccZ2WVkjh7S8owSbgMeMD3iQEato0EOL5Ij4oSb2Hp+/dUJKSLavknG
ILSwtYmC0ndKhSOd1FU0TLxgAhLd2JvlVdwIa/YbxgTEIQdVsMKs3CP8+KXqLR5VkWsfg60FqY0r
9JXxwNinA1z7g5GYA8p0/e2SCpL3h0y5UZuYw/ws9o/L3Dl1yvGdxEVidcH6wnsJrgn7/PDVqGzC
+eXMbNwrIhfJ+/AGUdxwkxDFeZirVV6d/MdsGsfgFGDJ5zHtH6B9C3wIh8fWxWnp9gLMSmJRlvpg
TWFOwK5iEaFDM7F9USFcSvicl5tMlv1hnlz820RK3ewGGkU7tkvQMvcMKLe7BiLtxh4NkmMLZzFX
Wfga24f/6E3AcRIdM/JWq0KIvTN9j2kx2I5NKHkfyIwRr7SxEFjzUJG8sm5R/U1pL7a1rFZH10wv
u1fTSRsTuw53/uMMxPIHpqyzCm9/3ga2SylHhr+5IpxppEZI1cQpOy+3+IEyci0bWeheSt6QEIM8
jhm0rDd4UI+EIqtmA/yPLgcU9LiQy5GtbC9TGIKbb3Hd+rabBpA/a3qNFxePJkReVLVrobngVpZs
E83WiafI6BNxjInYRje+Fn8piOzGdv3jStsnvIsJueY+U87bIhgoP6r1keXyJjVw2kSfet1JgGFm
w0P9CitAAvJBwCUgAhumZzb1DGv/+9E3tRL4SJ4sz3zVXwJ9WaCVZI87s/ILzPXc3qNqOBGqw0aK
P9nrGS8GlrOHAyOs3rhPRDQXHb/skn54FYPMQKr0OUKqdRDY84NdE335gl1J4g1CsMUW6gXFMW//
Wi1qcutQAQE0jo67qfMn7Vf4/nvGAuoCnYYFv0wgY4TCHP0J7z4Wb0BDTOpm/zWh5VQPdAA3DOdb
QOvY0w4N0+kpod1XHw9yD0PB3L9ij5MZ7Da9VfAmgWcIOPCxfz1ZO7H5yJ5eYzWFSryxfAGQTXdl
T8dxbXyv0ql2+a1efP/206P4wkatCaK8BuN98VGqKVtWuG7USg7ULalYamDMLUBT8PzmUNROEzaQ
GaAA5CuFHeojHIzIUilBNXnE7+ZKWlYyRMi6n5kZJ6FdoR0Vy0tBCiXvMQqzY6tLR2N/m+dlC6pN
yCJG70ZUQ0owuK34EyogM4b0al16L37LHH3Xbq0LaCY8QIJdT6/Jjkqbn6x/gC/W1JAm2uu54ErW
bq9JdP3K7WhuzNOktUOTUGRpKNFZC5dUtXn+jGNd1ZG8R9o0HdieLc8ToWMtbCGTdZ0mqP8NwgSD
PCUD3D36hzTpaSm2gIMpw90i3OtilpMeMbT7pWeix6DJ19i+Ju1G3vJd25RZj94mPZJeHhlqydGz
aeVnpEYSbfGKGjbFD5wMM8Urjy2WJ8uc9Y7/cWI1R3HAOeheYZRGsyFVo2Gh17nYczO/wQusB7gF
Z4xNn66hsDdZjbdEQUPgu9PGVd3rYWViOBFj/rloUMNpe/X8SBKGl2s6BJ/htI4XvBsO3w4YxOWe
Tqkd/RaVtuH3dTlH8O/3zQFBjG7kf2Rat+0QDqNINefyImHBta+9+U+41X7X1OOA6yA/3jOFb9Ly
ByqtNn2s0OaX8YO6ww==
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
