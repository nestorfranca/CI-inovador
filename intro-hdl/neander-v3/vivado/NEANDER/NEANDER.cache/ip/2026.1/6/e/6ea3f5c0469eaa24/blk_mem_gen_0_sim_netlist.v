// Copyright 1986-2022 Xilinx, Inc. All Rights Reserved.
// Copyright 2022-2026 Advanced Micro Devices, Inc. All Rights Reserved.
// --------------------------------------------------------------------------------
// Tool Version: Vivado v.2026.1 (win64) Build 6511674 Tue Jun 16 11:02:23 MDT 2026
// Date        : Wed Nov 18 00:05:54 2026
// Host        : NJR running 64-bit major release  (build 9200)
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
WubH2Wm6ZBaisAxoJw==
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
