// Copyright 1986-2022 Xilinx, Inc. All Rights Reserved.
// Copyright 2022-2026 Advanced Micro Devices, Inc. All Rights Reserved.
// --------------------------------------------------------------------------------
// Tool Version: Vivado v.2026.1 (win64) Build 6511674 Tue Jun 16 11:02:23 MDT 2026
// Date        : Tue Nov 17 23:07:39 2026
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
uBXk8Jg+WYNz3msofg==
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
