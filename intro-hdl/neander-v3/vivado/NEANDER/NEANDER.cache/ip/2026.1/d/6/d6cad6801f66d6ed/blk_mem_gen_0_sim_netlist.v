// Copyright 1986-2022 Xilinx, Inc. All Rights Reserved.
// Copyright 2022-2026 Advanced Micro Devices, Inc. All Rights Reserved.
// --------------------------------------------------------------------------------
// Tool Version: Vivado v.2026.1 (win64) Build 6511674 Tue Jun 16 11:02:23 MDT 2026
// Date        : Tue Nov 17 23:58:42 2026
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
yNpipd5AWAMoYhZ0Pg==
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
