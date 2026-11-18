// Copyright 1986-2022 Xilinx, Inc. All Rights Reserved.
// Copyright 2022-2026 Advanced Micro Devices, Inc. All Rights Reserved.
// --------------------------------------------------------------------------------
// Tool Version: Vivado v.2026.1 (win64) Build 6511674 Tue Jun 16 11:02:23 MDT 2026
// Date        : Wed Nov 18 00:05:54 2026
// Host        : NJR running 64-bit major release  (build 9200)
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
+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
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
