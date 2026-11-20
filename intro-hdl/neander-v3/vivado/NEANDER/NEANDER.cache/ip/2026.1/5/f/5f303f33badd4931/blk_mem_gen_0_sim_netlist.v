// Copyright 1986-2022 Xilinx, Inc. All Rights Reserved.
// Copyright 2022-2026 Advanced Micro Devices, Inc. All Rights Reserved.
// --------------------------------------------------------------------------------
// Tool Version: Vivado v.2026.1 (lin64) Build 6511674 Tue Jun 16 11:01:26 MDT 2026
// Date        : Fri Nov 20 11:49:21 2026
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
VAg3/Ya33sALWgMcPA==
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
