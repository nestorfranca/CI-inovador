// Copyright 1986-2022 Xilinx, Inc. All Rights Reserved.
// Copyright 2022-2026 Advanced Micro Devices, Inc. All Rights Reserved.
// --------------------------------------------------------------------------------
// Tool Version: Vivado v.2026.1 (lin64) Build 6511674 Tue Jun 16 11:01:26 MDT 2026
// Date        : Fri Nov 13 14:06:28 2026
// Host        : lad-09 running 64-bit Rocky Linux release 8.10 (Green Obsidian)
// Command     : write_verilog -force -mode funcsim -rename_top blk_mem_gen_0 -prefix
//               blk_mem_gen_0_ blk_mem_gen_0_sim_netlist.v
// Design      : blk_mem_gen_0
// Purpose     : This verilog netlist is a functional simulation representation of the design and should not be modified
//               or synthesized. This netlist cannot be used for SDF annotated simulation.
// Device      : xc7vx485tffg1157-1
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
`pragma protect encoding = (enctype = "BASE64", line_length = 76, bytes = 20400)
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
