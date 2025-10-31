-makelib xcelium_lib/xilinx_vip -sv \
  "/tools/Xilinx/Vivado/2021.1/data/xilinx_vip/hdl/axi4stream_vip_axi4streampc.sv" \
  "/tools/Xilinx/Vivado/2021.1/data/xilinx_vip/hdl/axi_vip_axi4pc.sv" \
  "/tools/Xilinx/Vivado/2021.1/data/xilinx_vip/hdl/xil_common_vip_pkg.sv" \
  "/tools/Xilinx/Vivado/2021.1/data/xilinx_vip/hdl/axi4stream_vip_pkg.sv" \
  "/tools/Xilinx/Vivado/2021.1/data/xilinx_vip/hdl/axi_vip_pkg.sv" \
  "/tools/Xilinx/Vivado/2021.1/data/xilinx_vip/hdl/axi4stream_vip_if.sv" \
  "/tools/Xilinx/Vivado/2021.1/data/xilinx_vip/hdl/axi_vip_if.sv" \
  "/tools/Xilinx/Vivado/2021.1/data/xilinx_vip/hdl/clk_vip_if.sv" \
  "/tools/Xilinx/Vivado/2021.1/data/xilinx_vip/hdl/rst_vip_if.sv" \
-endlib
-makelib xcelium_lib/xil_defaultlib \
  "../../../bd/sim_all/ipshared/common/ad_addsub.v" \
  "../../../bd/sim_all/ipshared/xilinx/common/ad_data_clk.v" \
  "../../../bd/sim_all/ipshared/xilinx/common/ad_data_in.v" \
  "../../../bd/sim_all/ipshared/xilinx/common/ad_data_out.v" \
  "../../../bd/sim_all/ipshared/common/ad_datafmt.v" \
  "../../../bd/sim_all/ipshared/xilinx/common/ad_dcfilter.v" \
  "../../../bd/sim_all/ipshared/common/ad_dds.v" \
  "../../../bd/sim_all/ipshared/common/ad_dds_1.v" \
  "../../../bd/sim_all/ipshared/common/ad_dds_2.v" \
  "../../../bd/sim_all/ipshared/common/ad_dds_cordic_pipe.v" \
  "../../../bd/sim_all/ipshared/common/ad_dds_sine.v" \
  "../../../bd/sim_all/ipshared/common/ad_dds_sine_cordic.v" \
  "../../../bd/sim_all/ipshared/common/ad_iqcor.v" \
  "../../../bd/sim_all/ipshared/xilinx/common/ad_mul.v" \
  "../../../bd/sim_all/ipshared/common/ad_pnmon.v" \
  "../../../bd/sim_all/ipshared/common/ad_pps_receiver.v" \
  "../../../bd/sim_all/ipshared/common/ad_rst.v" \
  "../../../bd/sim_all/ipshared/common/ad_tdd_control.v" \
  "../../../bd/sim_all/ipshared/b553/xilinx/axi_ad9361_cmos_if.v" \
  "../../../bd/sim_all/ipshared/b553/xilinx/axi_ad9361_lvds_if.v" \
  "../../../bd/sim_all/ipshared/b553/axi_ad9361_rx.v" \
  "../../../bd/sim_all/ipshared/b553/axi_ad9361_rx_channel.v" \
  "../../../bd/sim_all/ipshared/b553/axi_ad9361_rx_pnmon.v" \
  "../../../bd/sim_all/ipshared/b553/axi_ad9361_tdd.v" \
  "../../../bd/sim_all/ipshared/b553/axi_ad9361_tdd_if.v" \
  "../../../bd/sim_all/ipshared/b553/axi_ad9361_tx.v" \
  "../../../bd/sim_all/ipshared/b553/axi_ad9361_tx_channel.v" \
  "../../../bd/sim_all/ipshared/common/up_adc_channel.v" \
  "../../../bd/sim_all/ipshared/common/up_adc_common.v" \
  "../../../bd/sim_all/ipshared/common/up_axi.v" \
  "../../../bd/sim_all/ipshared/common/up_clock_mon.v" \
  "../../../bd/sim_all/ipshared/common/up_dac_channel.v" \
  "../../../bd/sim_all/ipshared/common/up_dac_common.v" \
  "../../../bd/sim_all/ipshared/common/up_delay_cntrl.v" \
  "../../../bd/sim_all/ipshared/common/up_tdd_cntrl.v" \
  "../../../bd/sim_all/ipshared/common/up_xfer_cntrl.v" \
  "../../../bd/sim_all/ipshared/common/up_xfer_status.v" \
  "../../../bd/sim_all/ipshared/b553/axi_ad9361.v" \
  "../../../bd/sim_all/ip/sim_all_axi_ad9361_0_0/sim/sim_all_axi_ad9361_0_0.v" \
-endlib
-makelib xcelium_lib/axi_infrastructure_v1_1_0 \
  "../../../../axi_ad9361_tb.gen/sim_1/bd/sim_all/ipshared/ec67/hdl/axi_infrastructure_v1_1_vl_rfs.v" \
-endlib
-makelib xcelium_lib/xil_defaultlib -sv \
  "../../../bd/sim_all/ip/sim_all_axi_vip_0_0/sim/sim_all_axi_vip_0_0_pkg.sv" \
-endlib
-makelib xcelium_lib/axi_vip_v1_1_10 -sv \
  "../../../../axi_ad9361_tb.gen/sim_1/bd/sim_all/ipshared/0980/hdl/axi_vip_v1_1_vl_rfs.sv" \
-endlib
-makelib xcelium_lib/xil_defaultlib -sv \
  "../../../bd/sim_all/ip/sim_all_axi_vip_0_0/sim/sim_all_axi_vip_0_0.sv" \
-endlib
-makelib xcelium_lib/xil_defaultlib \
  "../../../bd/sim_all/sim/sim_all.v" \
-endlib
-makelib xcelium_lib/xil_defaultlib \
  glbl.v
-endlib

