// Copyright 1986-2022 Xilinx, Inc. All Rights Reserved.
// Copyright 2022-2026 Advanced Micro Devices, Inc. All Rights Reserved.
// --------------------------------------------------------------------------------
// Tool Version: Vivado v.2026.1 (lin64) Build 6511674 Tue Jun 16 11:01:26 MDT 2026
// Date        : Fri Nov 20 10:43:31 2026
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
0eWt56MoqPojgmyF3g==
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
