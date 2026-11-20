// Copyright 1986-2022 Xilinx, Inc. All Rights Reserved.
// Copyright 2022-2026 Advanced Micro Devices, Inc. All Rights Reserved.
// --------------------------------------------------------------------------------
// Tool Version: Vivado v.2026.1 (lin64) Build 6511674 Tue Jun 16 11:01:26 MDT 2026
// Date        : Fri Nov 20 13:24:00 2026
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
f/tmR3Q8B6kDYvyIbw==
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
