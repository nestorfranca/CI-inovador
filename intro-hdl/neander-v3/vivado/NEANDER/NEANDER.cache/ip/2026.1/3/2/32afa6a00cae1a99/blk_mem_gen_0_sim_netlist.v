// Copyright 1986-2022 Xilinx, Inc. All Rights Reserved.
// Copyright 2022-2026 Advanced Micro Devices, Inc. All Rights Reserved.
// --------------------------------------------------------------------------------
// Tool Version: Vivado v.2026.1 (lin64) Build 6511674 Tue Jun 16 11:01:26 MDT 2026
// Date        : Fri Nov 20 10:38:27 2026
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
l1DzkNpaZ7vv0OUdRQ==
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
