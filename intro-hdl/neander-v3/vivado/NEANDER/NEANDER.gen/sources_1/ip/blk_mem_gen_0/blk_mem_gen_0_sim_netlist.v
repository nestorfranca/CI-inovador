// Copyright 1986-2022 Xilinx, Inc. All Rights Reserved.
// Copyright 2022-2026 Advanced Micro Devices, Inc. All Rights Reserved.
// --------------------------------------------------------------------------------
// Tool Version: Vivado v.2026.1 (win64) Build 6511674 Tue Jun 16 11:02:23 MDT 2026
// Date        : Wed Nov 18 00:05:54 2026
// Host        : NJR running 64-bit major release  (build 9200)
// Command     : write_verilog -force -mode funcsim
//               c:/Users/nesto/Documents/CI-inovador/intro-hdl/neander-v3/vivado/NEANDER/NEANDER.gen/sources_1/ip/blk_mem_gen_0/blk_mem_gen_0_sim_netlist.v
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
