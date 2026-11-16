// Copyright 1986-2022 Xilinx, Inc. All Rights Reserved.
// Copyright 2022-2026 Advanced Micro Devices, Inc. All Rights Reserved.
// --------------------------------------------------------------------------------
// Tool Version: Vivado v.2026.1 (lin64) Build 6511674 Tue Jun 16 11:01:26 MDT 2026
// Date        : Mon Nov 16 09:05:16 2026
// Host        : lad-09 running 64-bit Rocky Linux release 8.10 (Green Obsidian)
// Command     : write_verilog -force -mode funcsim -rename_top decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix -prefix
//               decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_ blk_mem_gen_0_sim_netlist.v
// Design      : blk_mem_gen_0
// Purpose     : This verilog netlist is a functional simulation representation of the design and should not be modified
//               or synthesized. This netlist cannot be used for SDF annotated simulation.
// Device      : xc7a100tcsg324-1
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
O/c0JNsHAdnSNuCGUw==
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
