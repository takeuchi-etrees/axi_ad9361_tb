//Copyright 1986-2021 Xilinx, Inc. All Rights Reserved.
//--------------------------------------------------------------------------------
//Tool Version: Vivado v.2021.1 (lin64) Build 3247384 Thu Jun 10 19:36:07 MDT 2021
//Date        : Fri Oct  3 18:08:29 2025
//Host        : ytakeuch-Latitude-5410 running 64-bit Ubuntu 20.04.6 LTS
//Command     : generate_target sim_all_wrapper.bd
//Design      : sim_all_wrapper
//Purpose     : IP block netlist
//--------------------------------------------------------------------------------
`timescale 1 ps / 1 ps

module sim_all_wrapper
   (adc_data_i0,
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
  input clk;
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
  input delay_clk;
  output enable;
  input gps_pps;
  output gps_pps_irq;
  output l_clk;
  output rst;
  input rx_clk_in_n;
  input rx_clk_in_p;
  input [5:0]rx_data_in_n;
  input [5:0]rx_data_in_p;
  input rx_frame_in_n;
  input rx_frame_in_p;
  input s_axi_aclk;
  input s_axi_aresetn;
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

  wire [15:0]adc_data_i0;
  wire [15:0]adc_data_i1;
  wire [15:0]adc_data_q0;
  wire [15:0]adc_data_q1;
  wire adc_dovf;
  wire adc_enable_i0;
  wire adc_enable_i1;
  wire adc_enable_q0;
  wire adc_enable_q1;
  wire adc_r1_mode;
  wire adc_valid_i0;
  wire adc_valid_i1;
  wire adc_valid_q0;
  wire adc_valid_q1;
  wire clk;
  wire [15:0]dac_data_i0;
  wire [15:0]dac_data_i1;
  wire [15:0]dac_data_q0;
  wire [15:0]dac_data_q1;
  wire dac_dunf;
  wire dac_enable_i0;
  wire dac_enable_i1;
  wire dac_enable_q0;
  wire dac_enable_q1;
  wire dac_r1_mode;
  wire dac_sync_in;
  wire dac_sync_out;
  wire dac_valid_i0;
  wire dac_valid_i1;
  wire dac_valid_q0;
  wire dac_valid_q1;
  wire delay_clk;
  wire enable;
  wire gps_pps;
  wire gps_pps_irq;
  wire l_clk;
  wire rst;
  wire rx_clk_in_n;
  wire rx_clk_in_p;
  wire [5:0]rx_data_in_n;
  wire [5:0]rx_data_in_p;
  wire rx_frame_in_n;
  wire rx_frame_in_p;
  wire s_axi_aclk;
  wire s_axi_aresetn;
  wire tdd_sync;
  wire tdd_sync_cntr;
  wire tx_clk_out_n;
  wire tx_clk_out_p;
  wire [5:0]tx_data_out_n;
  wire [5:0]tx_data_out_p;
  wire tx_frame_out_n;
  wire tx_frame_out_p;
  wire txnrx;
  wire [31:0]up_adc_gpio_in;
  wire [31:0]up_adc_gpio_out;
  wire [31:0]up_dac_gpio_in;
  wire [31:0]up_dac_gpio_out;
  wire up_enable;
  wire up_txnrx;

  sim_all sim_all_i
       (.aclk_0(s_axi_aclk),
        .adc_data_i0(adc_data_i0),
        .adc_data_i1(adc_data_i1),
        .adc_data_q0(adc_data_q0),
        .adc_data_q1(adc_data_q1),
        .adc_dovf(adc_dovf),
        .adc_enable_i0(adc_enable_i0),
        .adc_enable_i1(adc_enable_i1),
        .adc_enable_q0(adc_enable_q0),
        .adc_enable_q1(adc_enable_q1),
        .adc_r1_mode(adc_r1_mode),
        .adc_valid_i0(adc_valid_i0),
        .adc_valid_i1(adc_valid_i1),
        .adc_valid_q0(adc_valid_q0),
        .adc_valid_q1(adc_valid_q1),
        .aresetn_0(s_axi_aresetn),
        .clk(clk),
        .dac_data_i0(dac_data_i0),
        .dac_data_i1(dac_data_i1),
        .dac_data_q0(dac_data_q0),
        .dac_data_q1(dac_data_q1),
        .dac_dunf(dac_dunf),
        .dac_enable_i0(dac_enable_i0),
        .dac_enable_i1(dac_enable_i1),
        .dac_enable_q0(dac_enable_q0),
        .dac_enable_q1(dac_enable_q1),
        .dac_r1_mode(dac_r1_mode),
        .dac_sync_in(dac_sync_in),
        .dac_sync_out(dac_sync_out),
        .dac_valid_i0(dac_valid_i0),
        .dac_valid_i1(dac_valid_i1),
        .dac_valid_q0(dac_valid_q0),
        .dac_valid_q1(dac_valid_q1),
        .delay_clk(delay_clk),
        .enable(enable),
        .gps_pps(gps_pps),
        .gps_pps_irq(gps_pps_irq),
        .l_clk(l_clk),
        .rst(rst),
        .rx_clk_in_n(rx_clk_in_n),
        .rx_clk_in_p(rx_clk_in_p),
        .rx_data_in_n(rx_data_in_n),
        .rx_data_in_p(rx_data_in_p),
        .rx_frame_in_n(rx_frame_in_n),
        .rx_frame_in_p(rx_frame_in_p),
        .s_axi_aclk(s_axi_aclk),
        .s_axi_aresetn(s_axi_aresetn),
        .tdd_sync(tdd_sync),
        .tdd_sync_cntr(tdd_sync_cntr),
        .tx_clk_out_n(tx_clk_out_n),
        .tx_clk_out_p(tx_clk_out_p),
        .tx_data_out_n(tx_data_out_n),
        .tx_data_out_p(tx_data_out_p),
        .tx_frame_out_n(tx_frame_out_n),
        .tx_frame_out_p(tx_frame_out_p),
        .txnrx(txnrx),
        .up_adc_gpio_in(up_adc_gpio_in),
        .up_adc_gpio_out(up_adc_gpio_out),
        .up_dac_gpio_in(up_dac_gpio_in),
        .up_dac_gpio_out(up_dac_gpio_out),
        .up_enable(up_enable),
        .up_txnrx(up_txnrx));
endmodule
