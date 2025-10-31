`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 10/03/2025 05:57:10 PM
// Design Name: 
// Module Name: axi_ad9361_tb
// Project Name: 
// Target Devices: 
// Tool Versions: 
// Description: 
// 
// Dependencies: 
// 
// Revision:
// Revision 0.01 - File Created
// Additional Comments:
// 
//////////////////////////////////////////////////////////////////////////////////

import axi_vip_pkg::*;
import sim_all_axi_vip_0_0_pkg::*;


module axi_ad9361_tb;

  wire [15:0]adc_data_i0;
  wire [15:0]adc_data_i1;
  wire [15:0]adc_data_q0;
  wire [15:0]adc_data_q1;
  reg  adc_dovf;
  wire adc_enable_i0;
  wire adc_enable_i1;
  wire adc_enable_q0;
  wire adc_enable_q1;
  wire adc_r1_mode;
  wire adc_valid_i0;
  wire adc_valid_i1;
  wire adc_valid_q0;
  wire adc_valid_q1;
  reg  clk;
  wire [15:0]dac_data_i0;
  wire [15:0]dac_data_i1;
  wire [15:0]dac_data_q0;
  wire [15:0]dac_data_q1;
  reg  dac_dunf;
  wire dac_enable_i0;
  wire dac_enable_i1;
  wire dac_enable_q0;
  wire dac_enable_q1;
  wire dac_r1_mode;
  reg dac_sync_in;
  wire dac_sync_out;
  wire dac_valid_i0;
  wire dac_valid_i1;
  wire dac_valid_q0;
  wire dac_valid_q1;
  wire delay_clk;
  wire enable;
  reg gps_pps;
  wire gps_pps_irq;
  wire l_clk;
  wire rst;
  wire rx_clk_in_n;
  reg  rx_clk_in_p;
  wire [5:0]rx_data_in_n;
  reg  [5:0]rx_data_in_p;
  reg  rx_frame_in_n;
  reg  rx_frame_in_p;
  wire s_axi_aclk;
  wire s_axi_aresetn;
  reg  tdd_sync;
  wire tdd_sync_cntr;
  wire tx_clk_out_n;
  wire tx_clk_out_p;
  wire [5:0]tx_data_out_n;
  wire [5:0]tx_data_out_p;
  wire tx_frame_out_n;
  wire tx_frame_out_p;
  wire txnrx;
  reg  [31:0]up_adc_gpio_in;
  wire [31:0]up_adc_gpio_out;
  reg  [31:0]up_dac_gpio_in;
  wire [31:0]up_dac_gpio_out;
  reg  up_enable;
  reg  up_txnrx;


  sim_all_wrapper U_axi_ad9361_wrapper (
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
    .clk(l_clk),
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
    .up_txnrx(up_txnrx)
  );


  initial begin
    clk = 0;
  end
  
  always begin
    #10;
    clk = ~clk;
  end

      
    localparam int LP_CLK_PERI = 100;
    localparam int LP_RST_PERI = 777;
    localparam int LP_RX_CLK_PERI = 100;
    
    // DUT instance
    logic aresetn, aclk;

    reg[3:0] rx_frame_state;
    
    always@ (posedge rx_clk_in_p or negedge aresetn)
        if (aresetn == '0)
            rx_frame_state <= 4'd0;
        else
            rx_frame_state = rx_frame_state + 4'd1;
            
            
    assign rx_frame_in_p = rx_frame_state[1];
    assign rx_frame_in_n = ~rx_frame_in_p;
    
    reg[11:0] rx_data_in_i;
    reg[11:0] rx_data_in_q;
    always @ (posedge rx_clk_in_p or negedge aresetn)
        if (aresetn == '0) begin
          rx_data_in_i = 12'h000;
          rx_data_in_q = 12'h000;
        end
        else
          if (rx_frame_state[1:0] == 2'b11)
            begin
              rx_data_in_i <= rx_data_in_i + 12'h001;
              rx_data_in_q <= rx_data_in_q - 12'h001;
            end
        
    
    always @( rx_frame_state or rx_data_in_i or rx_data_in_q) begin
      case (rx_frame_state[1:0])
        2'b00 : rx_data_in_p = rx_data_in_i[11:6];
        2'b01 : rx_data_in_p = rx_data_in_q[11:6];
        2'b10 : rx_data_in_p = rx_data_in_i[ 5:0];
        2'b11 : rx_data_in_p = rx_data_in_q[ 5:0];
      endcase        
    end
    
    
    assign dac_data_i0 = 16'hfff0;
    assign dac_data_i1 = 16'hfff0;
    assign dac_data_q0 = 16'hfff0;
    assign dac_data_q1 = 16'hfff0;
    
    assign rx_data_in_n = ~rx_data_in_p;
            

    task rst_gen();
        aresetn = '0;
        #(LP_RST_PERI);
        aresetn = '1;
    endtask

    task clk_gen();
        aclk = '0;
        forever #(LP_CLK_PERI/2) aclk = ~aclk;
    endtask
    
    task rx_clk_gen();
        rx_clk_in_p = '0;
        forever #(LP_RX_CLK_PERI/2) rx_clk_in_p = ~rx_clk_in_p;
    endtask
    
    assign rx_clk_in_n = ~rx_clk_in_p;

    task clk_dly(int n);
        repeat(n) @(posedge aclk);
    endtask

    assign s_axi_aclk = aclk;
    assign s_axi_aresetn = aresetn;

    assign #10 delay_clk = aclk;

    // VIP decreation
//    sim_all_axi_vip_0_0_mst_t   agent;
    sim_all_axi_vip_0_0_mst_t   vip_agent;
    axi_transaction wr_transaction, rd_transaction;

/*
    task init_agent();
        agent = new("master vip agent", U_axi_ad9361_wrapper.sim_all_i.axi_vip_0.inst.IF);
        agent.start_master();
    endtask

    // Transaction method
    task wr_tran();
        axi_transaction  wr_transaction;
        wr_transaction   = agent.wr_driver.create_transaction( "write transaction with randomization");
        WR_TRANSACTION_FAIL: assert(wr_transaction.randomize());
        agent.wr_driver.send(wr_transaction);
    endtask

    task rd_tran();
        axi_transaction  rd_transaction;
        rd_transaction   = agent.rd_driver.create_transaction("read transaction with randomization");
        RD_TRANSACTION_FAIL_1a:assert(rd_transaction.randomize());
        agent.rd_driver.send(rd_transaction);
    endtask
*/

    // Testscenario
    initial begin

        fork
//           init_agent();
            clk_gen();
            rx_clk_gen();
            rst_gen();
        join_none
        
        // Init AXI agent
        vip_agent = new("master vip agent", U_axi_ad9361_wrapper.sim_all_i.axi_vip_0.inst.IF);
        vip_agent.start_master();
        
        //---------------
        // Write Transactions
        //---------------
        // Create a write transaction
        wr_transaction = vip_agent.wr_driver.create_transaction("write transaction");
        
        //
        wr_transaction.set_write_cmd(32'h44a0_0040, XIL_AXI_BURST_TYPE_INCR, 0, 0, xil_axi_size_t'(xil_clog2((32)/8)));
        wr_transaction.set_data_block(32'hffff_ffff);
        vip_agent.wr_driver.send(wr_transaction);
        
        wr_transaction.set_write_cmd(32'h44a0_4040, XIL_AXI_BURST_TYPE_INCR, 0, 0, xil_axi_size_t'(xil_clog2((32)/8)));
        wr_transaction.set_data_block(32'hffff_ffff);
        vip_agent.wr_driver.send(wr_transaction);
        
        wr_transaction.set_write_cmd(32'h44a0_404c, XIL_AXI_BURST_TYPE_INCR, 0, 0, xil_axi_size_t'(xil_clog2((32)/8)));
        wr_transaction.set_data_block(32'haaaa_aaaa);
        vip_agent.wr_driver.send(wr_transaction);
               
/*
        clk_dly(100);

        wr_tran();

        clk_dly(100);

        rd_tran();
*/
        clk_dly(100);
        $finish(2);
    end  

  
  endmodule
