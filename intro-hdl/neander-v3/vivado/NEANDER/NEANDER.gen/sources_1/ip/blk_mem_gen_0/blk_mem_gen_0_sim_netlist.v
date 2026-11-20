// Copyright 1986-2022 Xilinx, Inc. All Rights Reserved.
// Copyright 2022-2026 Advanced Micro Devices, Inc. All Rights Reserved.
// --------------------------------------------------------------------------------
// Tool Version: Vivado v.2026.1 (lin64) Build 6511674 Tue Jun 16 11:01:26 MDT 2026
// Date        : Fri Nov 20 13:24:00 2026
// Host        : lad-09 running 64-bit Rocky Linux release 8.10 (Green Obsidian)
// Command     : write_verilog -force -mode funcsim
//               /home/aluno/njr/CI-inovador/intro-hdl/neander-v3/vivado/NEANDER/NEANDER.gen/sources_1/ip/blk_mem_gen_0/blk_mem_gen_0_sim_netlist.v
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
