// Copyright 1986-2022 Xilinx, Inc. All Rights Reserved.
// Copyright 2022-2026 Advanced Micro Devices, Inc. All Rights Reserved.
// --------------------------------------------------------------------------------
// Tool Version: Vivado v.2026.1 (lin64) Build 6511674 Tue Jun 16 11:01:26 MDT 2026
// Date        : Fri Nov 13 14:06:28 2026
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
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
y9koQT/exJlAua9T+w==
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
