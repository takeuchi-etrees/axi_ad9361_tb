vlib work
vlib activehdl

vlib activehdl/xilinx_vip
vlib activehdl/xil_defaultlib
vlib activehdl/axi_infrastructure_v1_1_0
vlib activehdl/axi_vip_v1_1_10

vmap xilinx_vip activehdl/xilinx_vip
vmap xil_defaultlib activehdl/xil_defaultlib
vmap axi_infrastructure_v1_1_0 activehdl/axi_infrastructure_v1_1_0
vmap axi_vip_v1_1_10 activehdl/axi_vip_v1_1_10

vlog -work xilinx_vip  -sv2k12 "+incdir+/tools/Xilinx/Vivado/2021.1/data/xilinx_vip/include" \
"/tools/Xilinx/Vivado/2021.1/data/xilinx_vip/hdl/axi4stream_vip_axi4streampc.sv" \
"/tools/Xilinx/Vivado/2021.1/data/xilinx_vip/hdl/axi_vip_axi4pc.sv" \
"/tools/Xilinx/Vivado/2021.1/data/xilinx_vip/hdl/xil_common_vip_pkg.sv" \
"/tools/Xilinx/Vivado/2021.1/data/xilinx_vip/hdl/axi4stream_vip_pkg.sv" \
"/tools/Xilinx/Vivado/2021.1/data/xilinx_vip/hdl/axi_vip_pkg.sv" \
"/tools/Xilinx/Vivado/2021.1/data/xilinx_vip/hdl/axi4stream_vip_if.sv" \
"/tools/Xilinx/Vivado/2021.1/data/xilinx_vip/hdl/axi_vip_if.sv" \
"/tools/Xilinx/Vivado/2021.1/data/xilinx_vip/hdl/clk_vip_if.sv" \
"/tools/Xilinx/Vivado/2021.1/data/xilinx_vip/hdl/rst_vip_if.sv" \

vlog -work xil_defaultlib  -v2k5 "+incdir+../../../../axi_ad9361_tb.gen/sim_1/bd/sim_all/ipshared/ec67/hdl" "+incdir+/tools/Xilinx/Vivado/2021.1/data/xilinx_vip/include" \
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

vlog -work axi_infrastructure_v1_1_0  -v2k5 "+incdir+../../../../axi_ad9361_tb.gen/sim_1/bd/sim_all/ipshared/ec67/hdl" "+incdir+/tools/Xilinx/Vivado/2021.1/data/xilinx_vip/include" \
"../../../../axi_ad9361_tb.gen/sim_1/bd/sim_all/ipshared/ec67/hdl/axi_infrastructure_v1_1_vl_rfs.v" \

vlog -work xil_defaultlib  -sv2k12 "+incdir+../../../../axi_ad9361_tb.gen/sim_1/bd/sim_all/ipshared/ec67/hdl" "+incdir+/tools/Xilinx/Vivado/2021.1/data/xilinx_vip/include" \
"../../../bd/sim_all/ip/sim_all_axi_vip_0_0/sim/sim_all_axi_vip_0_0_pkg.sv" \

vlog -work axi_vip_v1_1_10  -sv2k12 "+incdir+../../../../axi_ad9361_tb.gen/sim_1/bd/sim_all/ipshared/ec67/hdl" "+incdir+/tools/Xilinx/Vivado/2021.1/data/xilinx_vip/include" \
"../../../../axi_ad9361_tb.gen/sim_1/bd/sim_all/ipshared/0980/hdl/axi_vip_v1_1_vl_rfs.sv" \

vlog -work xil_defaultlib  -sv2k12 "+incdir+../../../../axi_ad9361_tb.gen/sim_1/bd/sim_all/ipshared/ec67/hdl" "+incdir+/tools/Xilinx/Vivado/2021.1/data/xilinx_vip/include" \
"../../../bd/sim_all/ip/sim_all_axi_vip_0_0/sim/sim_all_axi_vip_0_0.sv" \

vlog -work xil_defaultlib  -v2k5 "+incdir+../../../../axi_ad9361_tb.gen/sim_1/bd/sim_all/ipshared/ec67/hdl" "+incdir+/tools/Xilinx/Vivado/2021.1/data/xilinx_vip/include" \
"../../../bd/sim_all/sim/sim_all.v" \

vlog -work xil_defaultlib \
"glbl.v"

