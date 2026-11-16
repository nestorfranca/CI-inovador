// Copyright 1986-2022 Xilinx, Inc. All Rights Reserved.
// Copyright 2022-2026 Advanced Micro Devices, Inc. All Rights Reserved.
// --------------------------------------------------------------------------------
// Tool Version: Vivado v.2026.1 (lin64) Build 6511674 Tue Jun 16 11:01:26 MDT 2026
// Date        : Mon Nov 16 09:05:16 2026
// Host        : lad-09 running 64-bit Rocky Linux release 8.10 (Green Obsidian)
// Command     : write_verilog -force -mode funcsim -rename_top blk_mem_gen_0 -prefix
//               blk_mem_gen_0_ blk_mem_gen_0_sim_netlist.v
// Design      : blk_mem_gen_0
// Purpose     : This verilog netlist is a functional simulation representation of the design and should not be modified
//               or synthesized. This netlist cannot be used for SDF annotated simulation.
// Device      : xc7a100tcsg324-1
// --------------------------------------------------------------------------------
`timescale 1 ps / 1 ps

(* CHECK_LICENSE_TYPE = "blk_mem_gen_0,blk_mem_gen_v8_4_13,{}" *) (* downgradeipidentifiedwarnings = "yes" *) (* x_core_info = "blk_mem_gen_v8_4_13,Vivado 2026.1" *) 
(* NotValidForBitStream *)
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
`pragma protect encoding = (enctype = "BASE64", line_length = 76, bytes = 20384)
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
