//Copyright 1986-2021 Xilinx, Inc. All Rights Reserved.
//--------------------------------------------------------------------------------
//Tool Version: Vivado v.2021.1 (lin64) Build 3247384 Thu Jun 10 19:36:07 MDT 2021
//Date        : Fri Oct  3 18:08:29 2025
//Host        : ytakeuch-Latitude-5410 running 64-bit Ubuntu 20.04.6 LTS
//Command     : generate_target sim_all.bd
//Design      : sim_all
//Purpose     : IP block netlist
//--------------------------------------------------------------------------------
`timescale 1 ps / 1 ps

(* CORE_GENERATION_INFO = "sim_all,IP_Integrator,{x_ipVendor=xilinx.com,x_ipLibrary=BlockDiagram,x_ipName=sim_all,x_ipVersion=1.00.a,x_ipLanguage=VERILOG,numBlks=2,numReposBlks=2,numNonXlnxBlks=1,numHierBlks=0,maxHierDepth=0,numSysgenBlks=0,numHlsBlks=0,numHdlrefBlks=0,numPkgbdBlks=0,bdsource=USER,synth_mode=OOC_per_IP}" *) (* HW_HANDOFF = "sim_all.hwdef" *) 
module sim_all
   (aclk_0,
    adc_data_i0,
    adc_data_i1,
    adc_data_q0,
    adc_data_q1,
    adc_dovf,
    adc_enable_i0,
    adc_enable_i1,
    adc_enable_q0,
    adc_enable_q1,
    adc_r1_mode,
    adc_valid_i0,
    adc_valid_i1,
    adc_valid_q0,
    adc_valid_q1,
    aresetn_0,
    clk,
    dac_data_i0,
    dac_data_i1,
    dac_data_q0,
    dac_data_q1,
    dac_dunf,
    dac_enable_i0,
    dac_enable_i1,
    dac_enable_q0,
    dac_enable_q1,
    dac_r1_mode,
    dac_sync_in,
    dac_sync_out,
    dac_valid_i0,
    dac_valid_i1,
    dac_valid_q0,
    dac_valid_q1,
    delay_clk,
    enable,
    gps_pps,
    gps_pps_irq,
    l_clk,
    rst,
    rx_clk_in_n,
    rx_clk_in_p,
    rx_data_in_n,
    rx_data_in_p,
    rx_frame_in_n,
    rx_frame_in_p,
    s_axi_aclk,
    s_axi_aresetn,
    tdd_sync,
    tdd_sync_cntr,
    tx_clk_out_n,
    tx_clk_out_p,
    tx_data_out_n,
    tx_data_out_p,
    tx_frame_out_n,
    tx_frame_out_p,
    txnrx,
    up_adc_gpio_in,
    up_adc_gpio_out,
    up_dac_gpio_in,
    up_dac_gpio_out,
    up_enable,
    up_txnrx);
  (* X_INTERFACE_INFO = "xilinx.com:signal:clock:1.0 CLK.ACLK_0 CLK" *) (* X_INTERFACE_PARAMETER = "XIL_INTERFACENAME CLK.ACLK_0, ASSOCIATED_RESET aresetn_0, CLK_DOMAIN sim_all_aclk_0, FREQ_HZ 100000000, FREQ_TOLERANCE_HZ 0, INSERT_VIP 0, PHASE 0.0" *) input aclk_0;
  output [15:0]adc_data_i0;
  output [15:0]adc_data_i1;
  output [15:0]adc_data_q0;
  output [15:0]adc_data_q1;
  input adc_dovf;
  output adc_enable_i0;
  output adc_enable_i1;
  output adc_enable_q0;
  output adc_enable_q1;
  output adc_r1_mode;
  output adc_valid_i0;
  output adc_valid_i1;
  output adc_valid_q0;
  output adc_valid_q1;
  (* X_INTERFACE_INFO = "xilinx.com:signal:reset:1.0 RST.ARESETN_0 RST" *) (* X_INTERFACE_PARAMETER = "XIL_INTERFACENAME RST.ARESETN_0, INSERT_VIP 0, POLARITY ACTIVE_LOW" *) input aresetn_0;
  (* X_INTERFACE_INFO = "xilinx.com:signal:clock:1.0 CLK.CLK CLK" *) (* X_INTERFACE_PARAMETER = "XIL_INTERFACENAME CLK.CLK, CLK_DOMAIN sim_all_clk, FREQ_HZ 100000000, FREQ_TOLERANCE_HZ 0, INSERT_VIP 0, PHASE 0.0" *) input clk;
  input [15:0]dac_data_i0;
  input [15:0]dac_data_i1;
  input [15:0]dac_data_q0;
  input [15:0]dac_data_q1;
  input dac_dunf;
  output dac_enable_i0;
  output dac_enable_i1;
  output dac_enable_q0;
  output dac_enable_q1;
  output dac_r1_mode;
  input dac_sync_in;
  output dac_sync_out;
  output dac_valid_i0;
  output dac_valid_i1;
  output dac_valid_q0;
  output dac_valid_q1;
  (* X_INTERFACE_INFO = "xilinx.com:signal:clock:1.0 CLK.DELAY_CLK CLK" *) (* X_INTERFACE_PARAMETER = "XIL_INTERFACENAME CLK.DELAY_CLK, CLK_DOMAIN sim_all_delay_clk, FREQ_HZ 100000000, FREQ_TOLERANCE_HZ 0, INSERT_VIP 0, PHASE 0.0" *) input delay_clk;
  output enable;
  input gps_pps;
  (* X_INTERFACE_INFO = "xilinx.com:signal:interrupt:1.0 INTR.GPS_PPS_IRQ INTERRUPT" *) (* X_INTERFACE_PARAMETER = "XIL_INTERFACENAME INTR.GPS_PPS_IRQ, PortWidth 1, SENSITIVITY LEVEL_HIGH" *) output gps_pps_irq;
  (* X_INTERFACE_INFO = "xilinx.com:signal:clock:1.0 CLK.L_CLK CLK" *) (* X_INTERFACE_PARAMETER = "XIL_INTERFACENAME CLK.L_CLK, CLK_DOMAIN sim_all_axi_ad9361_0_0_l_clk, FREQ_HZ 100000000, FREQ_TOLERANCE_HZ 0, INSERT_VIP 0, PHASE 0.0" *) output l_clk;
  (* X_INTERFACE_INFO = "xilinx.com:signal:reset:1.0 RST.RST RST" *) (* X_INTERFACE_PARAMETER = "XIL_INTERFACENAME RST.RST, INSERT_VIP 0, POLARITY ACTIVE_HIGH" *) output rst;
  input rx_clk_in_n;
  input rx_clk_in_p;
  input [5:0]rx_data_in_n;
  input [5:0]rx_data_in_p;
  input rx_frame_in_n;
  input rx_frame_in_p;
  (* X_INTERFACE_INFO = "xilinx.com:signal:clock:1.0 CLK.S_AXI_ACLK CLK" *) (* X_INTERFACE_PARAMETER = "XIL_INTERFACENAME CLK.S_AXI_ACLK, CLK_DOMAIN sim_all_s_axi_aclk, FREQ_HZ 100000000, FREQ_TOLERANCE_HZ 0, INSERT_VIP 0, PHASE 0.0" *) input s_axi_aclk;
  (* X_INTERFACE_INFO = "xilinx.com:signal:reset:1.0 RST.S_AXI_ARESETN RST" *) (* X_INTERFACE_PARAMETER = "XIL_INTERFACENAME RST.S_AXI_ARESETN, INSERT_VIP 0, POLARITY ACTIVE_LOW" *) input s_axi_aresetn;
  input tdd_sync;
  output tdd_sync_cntr;
  output tx_clk_out_n;
  output tx_clk_out_p;
  output [5:0]tx_data_out_n;
  output [5:0]tx_data_out_p;
  output tx_frame_out_n;
  output tx_frame_out_p;
  output txnrx;
  input [31:0]up_adc_gpio_in;
  output [31:0]up_adc_gpio_out;
  input [31:0]up_dac_gpio_in;
  output [31:0]up_dac_gpio_out;
  input up_enable;
  input up_txnrx;

  wire aclk_0_1;
  wire adc_dovf_1;
  wire aresetn_0_1;
  wire [15:0]axi_ad9361_0_adc_data_i0;
  wire [15:0]axi_ad9361_0_adc_data_i1;
  wire [15:0]axi_ad9361_0_adc_data_q0;
  wire [15:0]axi_ad9361_0_adc_data_q1;
  wire axi_ad9361_0_adc_enable_i0;
  wire axi_ad9361_0_adc_enable_i1;
  wire axi_ad9361_0_adc_enable_q0;
  wire axi_ad9361_0_adc_enable_q1;
  wire axi_ad9361_0_adc_r1_mode;
  wire axi_ad9361_0_adc_valid_i0;
  wire axi_ad9361_0_adc_valid_i1;
  wire axi_ad9361_0_adc_valid_q0;
  wire axi_ad9361_0_adc_valid_q1;
  wire axi_ad9361_0_dac_enable_i0;
  wire axi_ad9361_0_dac_enable_i1;
  wire axi_ad9361_0_dac_enable_q0;
  wire axi_ad9361_0_dac_enable_q1;
  wire axi_ad9361_0_dac_r1_mode;
  wire axi_ad9361_0_dac_sync_out;
  wire axi_ad9361_0_dac_valid_i0;
  wire axi_ad9361_0_dac_valid_i1;
  wire axi_ad9361_0_dac_valid_q0;
  wire axi_ad9361_0_dac_valid_q1;
  wire axi_ad9361_0_enable;
  wire axi_ad9361_0_gps_pps_irq;
  wire axi_ad9361_0_l_clk;
  wire axi_ad9361_0_rst;
  wire axi_ad9361_0_tdd_sync_cntr;
  wire axi_ad9361_0_tx_clk_out_n;
  wire axi_ad9361_0_tx_clk_out_p;
  wire [5:0]axi_ad9361_0_tx_data_out_n;
  wire [5:0]axi_ad9361_0_tx_data_out_p;
  wire axi_ad9361_0_tx_frame_out_n;
  wire axi_ad9361_0_tx_frame_out_p;
  wire axi_ad9361_0_txnrx;
  wire [31:0]axi_ad9361_0_up_adc_gpio_out;
  wire [31:0]axi_ad9361_0_up_dac_gpio_out;
  wire [31:0]axi_vip_0_M_AXI_ARADDR;
  wire [2:0]axi_vip_0_M_AXI_ARPROT;
  wire axi_vip_0_M_AXI_ARREADY;
  wire axi_vip_0_M_AXI_ARVALID;
  wire [31:0]axi_vip_0_M_AXI_AWADDR;
  wire [2:0]axi_vip_0_M_AXI_AWPROT;
  wire axi_vip_0_M_AXI_AWREADY;
  wire axi_vip_0_M_AXI_AWVALID;
  wire axi_vip_0_M_AXI_BREADY;
  wire [1:0]axi_vip_0_M_AXI_BRESP;
  wire axi_vip_0_M_AXI_BVALID;
  wire [31:0]axi_vip_0_M_AXI_RDATA;
  wire axi_vip_0_M_AXI_RREADY;
  wire [1:0]axi_vip_0_M_AXI_RRESP;
  wire axi_vip_0_M_AXI_RVALID;
  wire [31:0]axi_vip_0_M_AXI_WDATA;
  wire axi_vip_0_M_AXI_WREADY;
  wire [3:0]axi_vip_0_M_AXI_WSTRB;
  wire axi_vip_0_M_AXI_WVALID;
  wire clk_1;
  wire [15:0]dac_data_i0_1;
  wire [15:0]dac_data_i1_1;
  wire [15:0]dac_data_q0_1;
  wire [15:0]dac_data_q1_1;
  wire dac_dunf_1;
  wire dac_sync_in_1;
  wire delay_clk_1;
  wire gps_pps_1;
  wire rx_clk_in_n_1;
  wire rx_clk_in_p_1;
  wire [5:0]rx_data_in_n_1;
  wire [5:0]rx_data_in_p_1;
  wire rx_frame_in_n_1;
  wire rx_frame_in_p_1;
  wire tdd_sync_1;
  wire [31:0]up_adc_gpio_in_1;
  wire [31:0]up_dac_gpio_in_1;
  wire up_enable_1;
  wire up_txnrx_1;

  assign aclk_0_1 = aclk_0;
  assign adc_data_i0[15:0] = axi_ad9361_0_adc_data_i0;
  assign adc_data_i1[15:0] = axi_ad9361_0_adc_data_i1;
  assign adc_data_q0[15:0] = axi_ad9361_0_adc_data_q0;
  assign adc_data_q1[15:0] = axi_ad9361_0_adc_data_q1;
  assign adc_dovf_1 = adc_dovf;
  assign adc_enable_i0 = axi_ad9361_0_adc_enable_i0;
  assign adc_enable_i1 = axi_ad9361_0_adc_enable_i1;
  assign adc_enable_q0 = axi_ad9361_0_adc_enable_q0;
  assign adc_enable_q1 = axi_ad9361_0_adc_enable_q1;
  assign adc_r1_mode = axi_ad9361_0_adc_r1_mode;
  assign adc_valid_i0 = axi_ad9361_0_adc_valid_i0;
  assign adc_valid_i1 = axi_ad9361_0_adc_valid_i1;
  assign adc_valid_q0 = axi_ad9361_0_adc_valid_q0;
  assign adc_valid_q1 = axi_ad9361_0_adc_valid_q1;
  assign aresetn_0_1 = aresetn_0;
  assign clk_1 = clk;
  assign dac_data_i0_1 = dac_data_i0[15:0];
  assign dac_data_i1_1 = dac_data_i1[15:0];
  assign dac_data_q0_1 = dac_data_q0[15:0];
  assign dac_data_q1_1 = dac_data_q1[15:0];
  assign dac_dunf_1 = dac_dunf;
  assign dac_enable_i0 = axi_ad9361_0_dac_enable_i0;
  assign dac_enable_i1 = axi_ad9361_0_dac_enable_i1;
  assign dac_enable_q0 = axi_ad9361_0_dac_enable_q0;
  assign dac_enable_q1 = axi_ad9361_0_dac_enable_q1;
  assign dac_r1_mode = axi_ad9361_0_dac_r1_mode;
  assign dac_sync_in_1 = dac_sync_in;
  assign dac_sync_out = axi_ad9361_0_dac_sync_out;
  assign dac_valid_i0 = axi_ad9361_0_dac_valid_i0;
  assign dac_valid_i1 = axi_ad9361_0_dac_valid_i1;
  assign dac_valid_q0 = axi_ad9361_0_dac_valid_q0;
  assign dac_valid_q1 = axi_ad9361_0_dac_valid_q1;
  assign delay_clk_1 = delay_clk;
  assign enable = axi_ad9361_0_enable;
  assign gps_pps_1 = gps_pps;
  assign gps_pps_irq = axi_ad9361_0_gps_pps_irq;
  assign l_clk = axi_ad9361_0_l_clk;
  assign rst = axi_ad9361_0_rst;
  assign rx_clk_in_n_1 = rx_clk_in_n;
  assign rx_clk_in_p_1 = rx_clk_in_p;
  assign rx_data_in_n_1 = rx_data_in_n[5:0];
  assign rx_data_in_p_1 = rx_data_in_p[5:0];
  assign rx_frame_in_n_1 = rx_frame_in_n;
  assign rx_frame_in_p_1 = rx_frame_in_p;
  assign tdd_sync_1 = tdd_sync;
  assign tdd_sync_cntr = axi_ad9361_0_tdd_sync_cntr;
  assign tx_clk_out_n = axi_ad9361_0_tx_clk_out_n;
  assign tx_clk_out_p = axi_ad9361_0_tx_clk_out_p;
  assign tx_data_out_n[5:0] = axi_ad9361_0_tx_data_out_n;
  assign tx_data_out_p[5:0] = axi_ad9361_0_tx_data_out_p;
  assign tx_frame_out_n = axi_ad9361_0_tx_frame_out_n;
  assign tx_frame_out_p = axi_ad9361_0_tx_frame_out_p;
  assign txnrx = axi_ad9361_0_txnrx;
  assign up_adc_gpio_in_1 = up_adc_gpio_in[31:0];
  assign up_adc_gpio_out[31:0] = axi_ad9361_0_up_adc_gpio_out;
  assign up_dac_gpio_in_1 = up_dac_gpio_in[31:0];
  assign up_dac_gpio_out[31:0] = axi_ad9361_0_up_dac_gpio_out;
  assign up_enable_1 = up_enable;
  assign up_txnrx_1 = up_txnrx;
  sim_all_axi_ad9361_0_0 axi_ad9361_0
       (.adc_data_i0(axi_ad9361_0_adc_data_i0),
        .adc_data_i1(axi_ad9361_0_adc_data_i1),
        .adc_data_q0(axi_ad9361_0_adc_data_q0),
        .adc_data_q1(axi_ad9361_0_adc_data_q1),
        .adc_dovf(adc_dovf_1),
        .adc_enable_i0(axi_ad9361_0_adc_enable_i0),
        .adc_enable_i1(axi_ad9361_0_adc_enable_i1),
        .adc_enable_q0(axi_ad9361_0_adc_enable_q0),
        .adc_enable_q1(axi_ad9361_0_adc_enable_q1),
        .adc_r1_mode(axi_ad9361_0_adc_r1_mode),
        .adc_valid_i0(axi_ad9361_0_adc_valid_i0),
        .adc_valid_i1(axi_ad9361_0_adc_valid_i1),
        .adc_valid_q0(axi_ad9361_0_adc_valid_q0),
        .adc_valid_q1(axi_ad9361_0_adc_valid_q1),
        .clk(clk_1),
        .dac_data_i0(dac_data_i0_1),
        .dac_data_i1(dac_data_i1_1),
        .dac_data_q0(dac_data_q0_1),
        .dac_data_q1(dac_data_q1_1),
        .dac_dunf(dac_dunf_1),
        .dac_enable_i0(axi_ad9361_0_dac_enable_i0),
        .dac_enable_i1(axi_ad9361_0_dac_enable_i1),
        .dac_enable_q0(axi_ad9361_0_dac_enable_q0),
        .dac_enable_q1(axi_ad9361_0_dac_enable_q1),
        .dac_r1_mode(axi_ad9361_0_dac_r1_mode),
        .dac_sync_in(dac_sync_in_1),
        .dac_sync_out(axi_ad9361_0_dac_sync_out),
        .dac_valid_i0(axi_ad9361_0_dac_valid_i0),
        .dac_valid_i1(axi_ad9361_0_dac_valid_i1),
        .dac_valid_q0(axi_ad9361_0_dac_valid_q0),
        .dac_valid_q1(axi_ad9361_0_dac_valid_q1),
        .delay_clk(delay_clk_1),
        .enable(axi_ad9361_0_enable),
        .gps_pps(gps_pps_1),
        .gps_pps_irq(axi_ad9361_0_gps_pps_irq),
        .l_clk(axi_ad9361_0_l_clk),
        .rst(axi_ad9361_0_rst),
        .rx_clk_in_n(rx_clk_in_n_1),
        .rx_clk_in_p(rx_clk_in_p_1),
        .rx_data_in_n(rx_data_in_n_1),
        .rx_data_in_p(rx_data_in_p_1),
        .rx_frame_in_n(rx_frame_in_n_1),
        .rx_frame_in_p(rx_frame_in_p_1),
        .s_axi_aclk(aclk_0_1),
        .s_axi_araddr(axi_vip_0_M_AXI_ARADDR[15:0]),
        .s_axi_aresetn(aresetn_0_1),
        .s_axi_arprot(axi_vip_0_M_AXI_ARPROT),
        .s_axi_arready(axi_vip_0_M_AXI_ARREADY),
        .s_axi_arvalid(axi_vip_0_M_AXI_ARVALID),
        .s_axi_awaddr(axi_vip_0_M_AXI_AWADDR[15:0]),
        .s_axi_awprot(axi_vip_0_M_AXI_AWPROT),
        .s_axi_awready(axi_vip_0_M_AXI_AWREADY),
        .s_axi_awvalid(axi_vip_0_M_AXI_AWVALID),
        .s_axi_bready(axi_vip_0_M_AXI_BREADY),
        .s_axi_bresp(axi_vip_0_M_AXI_BRESP),
        .s_axi_bvalid(axi_vip_0_M_AXI_BVALID),
        .s_axi_rdata(axi_vip_0_M_AXI_RDATA),
        .s_axi_rready(axi_vip_0_M_AXI_RREADY),
        .s_axi_rresp(axi_vip_0_M_AXI_RRESP),
        .s_axi_rvalid(axi_vip_0_M_AXI_RVALID),
        .s_axi_wdata(axi_vip_0_M_AXI_WDATA),
        .s_axi_wready(axi_vip_0_M_AXI_WREADY),
        .s_axi_wstrb(axi_vip_0_M_AXI_WSTRB),
        .s_axi_wvalid(axi_vip_0_M_AXI_WVALID),
        .tdd_sync(tdd_sync_1),
        .tdd_sync_cntr(axi_ad9361_0_tdd_sync_cntr),
        .tx_clk_out_n(axi_ad9361_0_tx_clk_out_n),
        .tx_clk_out_p(axi_ad9361_0_tx_clk_out_p),
        .tx_data_out_n(axi_ad9361_0_tx_data_out_n),
        .tx_data_out_p(axi_ad9361_0_tx_data_out_p),
        .tx_frame_out_n(axi_ad9361_0_tx_frame_out_n),
        .tx_frame_out_p(axi_ad9361_0_tx_frame_out_p),
        .txnrx(axi_ad9361_0_txnrx),
        .up_adc_gpio_in(up_adc_gpio_in_1),
        .up_adc_gpio_out(axi_ad9361_0_up_adc_gpio_out),
        .up_dac_gpio_in(up_dac_gpio_in_1),
        .up_dac_gpio_out(axi_ad9361_0_up_dac_gpio_out),
        .up_enable(up_enable_1),
        .up_txnrx(up_txnrx_1));
  sim_all_axi_vip_0_0 axi_vip_0
       (.aclk(aclk_0_1),
        .aresetn(aresetn_0_1),
        .m_axi_araddr(axi_vip_0_M_AXI_ARADDR),
        .m_axi_arprot(axi_vip_0_M_AXI_ARPROT),
        .m_axi_arready(axi_vip_0_M_AXI_ARREADY),
        .m_axi_arvalid(axi_vip_0_M_AXI_ARVALID),
        .m_axi_awaddr(axi_vip_0_M_AXI_AWADDR),
        .m_axi_awprot(axi_vip_0_M_AXI_AWPROT),
        .m_axi_awready(axi_vip_0_M_AXI_AWREADY),
        .m_axi_awvalid(axi_vip_0_M_AXI_AWVALID),
        .m_axi_bready(axi_vip_0_M_AXI_BREADY),
        .m_axi_bresp(axi_vip_0_M_AXI_BRESP),
        .m_axi_bvalid(axi_vip_0_M_AXI_BVALID),
        .m_axi_rdata(axi_vip_0_M_AXI_RDATA),
        .m_axi_rready(axi_vip_0_M_AXI_RREADY),
        .m_axi_rresp(axi_vip_0_M_AXI_RRESP),
        .m_axi_rvalid(axi_vip_0_M_AXI_RVALID),
        .m_axi_wdata(axi_vip_0_M_AXI_WDATA),
        .m_axi_wready(axi_vip_0_M_AXI_WREADY),
        .m_axi_wstrb(axi_vip_0_M_AXI_WSTRB),
        .m_axi_wvalid(axi_vip_0_M_AXI_WVALID));
endmodule
