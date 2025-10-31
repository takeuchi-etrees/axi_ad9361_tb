
################################################################
# This is a generated script based on design: sim_all
#
# Though there are limitations about the generated script,
# the main purpose of this utility is to make learning
# IP Integrator Tcl commands easier.
################################################################

namespace eval _tcl {
proc get_script_folder {} {
   set script_path [file normalize [info script]]
   set script_folder [file dirname $script_path]
   return $script_folder
}
}
variable script_folder
set script_folder [_tcl::get_script_folder]

################################################################
# Check if script is running in correct Vivado version.
################################################################
set scripts_vivado_version 2021.1
set current_vivado_version [version -short]

if { [string first $scripts_vivado_version $current_vivado_version] == -1 } {
   puts ""
   catch {common::send_gid_msg -ssname BD::TCL -id 2041 -severity "ERROR" "This script was generated using Vivado <$scripts_vivado_version> and is being run in <$current_vivado_version> of Vivado. Please run the script in Vivado <$scripts_vivado_version> then open the design in Vivado <$current_vivado_version>. Upgrade the design by running \"Tools => Report => Report IP Status...\", then run write_bd_tcl to create an updated script."}

   return 1
}

################################################################
# START
################################################################

# To test this script, run the following commands from Vivado Tcl console:
# source sim_all_script.tcl

# If there is no project opened, this script will create a
# project, but make sure you do not have an existing project
# <./myproj/project_1.xpr> in the current working folder.

set list_projs [get_projects -quiet]
if { $list_projs eq "" } {
   create_project project_1 myproj -part xc7z020clg484-1
}


# CHANGE DESIGN NAME HERE
variable design_name
set design_name sim_all

# If you do not already have an existing IP Integrator design open,
# you can create a design using the following command:
#    create_bd_design $design_name

# Creating design if needed
set errMsg ""
set nRet 0

set cur_design [current_bd_design -quiet]
set list_cells [get_bd_cells -quiet]

if { ${design_name} eq "" } {
   # USE CASES:
   #    1) Design_name not set

   set errMsg "Please set the variable <design_name> to a non-empty value."
   set nRet 1

} elseif { ${cur_design} ne "" && ${list_cells} eq "" } {
   # USE CASES:
   #    2): Current design opened AND is empty AND names same.
   #    3): Current design opened AND is empty AND names diff; design_name NOT in project.
   #    4): Current design opened AND is empty AND names diff; design_name exists in project.

   if { $cur_design ne $design_name } {
      common::send_gid_msg -ssname BD::TCL -id 2001 -severity "INFO" "Changing value of <design_name> from <$design_name> to <$cur_design> since current design is empty."
      set design_name [get_property NAME $cur_design]
   }
   common::send_gid_msg -ssname BD::TCL -id 2002 -severity "INFO" "Constructing design in IPI design <$cur_design>..."

} elseif { ${cur_design} ne "" && $list_cells ne "" && $cur_design eq $design_name } {
   # USE CASES:
   #    5) Current design opened AND has components AND same names.

   set errMsg "Design <$design_name> already exists in your project, please set the variable <design_name> to another value."
   set nRet 1
} elseif { [get_files -quiet ${design_name}.bd] ne "" } {
   # USE CASES: 
   #    6) Current opened design, has components, but diff names, design_name exists in project.
   #    7) No opened design, design_name exists in project.

   set errMsg "Design <$design_name> already exists in your project, please set the variable <design_name> to another value."
   set nRet 2

} else {
   # USE CASES:
   #    8) No opened design, design_name not in project.
   #    9) Current opened design, has components, but diff names, design_name not in project.

   common::send_gid_msg -ssname BD::TCL -id 2003 -severity "INFO" "Currently there is no design <$design_name> in project, so creating one..."

   create_bd_design $design_name

   common::send_gid_msg -ssname BD::TCL -id 2004 -severity "INFO" "Making design <$design_name> as current_bd_design."
   current_bd_design $design_name

}

common::send_gid_msg -ssname BD::TCL -id 2005 -severity "INFO" "Currently the variable <design_name> is equal to \"$design_name\"."

if { $nRet != 0 } {
   catch {common::send_gid_msg -ssname BD::TCL -id 2006 -severity "ERROR" $errMsg}
   return $nRet
}

##################################################################
# DESIGN PROCs
##################################################################



# Procedure to create entire design; Provide argument to make
# procedure reusable. If parentCell is "", will use root.
proc create_root_design { parentCell } {

  variable script_folder
  variable design_name

  if { $parentCell eq "" } {
     set parentCell [get_bd_cells /]
  }

  # Get object for parentCell
  set parentObj [get_bd_cells $parentCell]
  if { $parentObj == "" } {
     catch {common::send_gid_msg -ssname BD::TCL -id 2090 -severity "ERROR" "Unable to find parent cell <$parentCell>!"}
     return
  }

  # Make sure parentObj is hier blk
  set parentType [get_property TYPE $parentObj]
  if { $parentType ne "hier" } {
     catch {common::send_gid_msg -ssname BD::TCL -id 2091 -severity "ERROR" "Parent <$parentObj> has TYPE = <$parentType>. Expected to be <hier>."}
     return
  }

  # Save current instance; Restore later
  set oldCurInst [current_bd_instance .]

  # Set parent object as current
  current_bd_instance $parentObj


  # Create interface ports

  # Create ports
  set aclk_0 [ create_bd_port -dir I -type clk aclk_0 ]
  set adc_data_i0 [ create_bd_port -dir O -from 15 -to 0 adc_data_i0 ]
  set adc_data_i1 [ create_bd_port -dir O -from 15 -to 0 adc_data_i1 ]
  set adc_data_q0 [ create_bd_port -dir O -from 15 -to 0 adc_data_q0 ]
  set adc_data_q1 [ create_bd_port -dir O -from 15 -to 0 adc_data_q1 ]
  set adc_dovf [ create_bd_port -dir I adc_dovf ]
  set adc_enable_i0 [ create_bd_port -dir O adc_enable_i0 ]
  set adc_enable_i1 [ create_bd_port -dir O adc_enable_i1 ]
  set adc_enable_q0 [ create_bd_port -dir O adc_enable_q0 ]
  set adc_enable_q1 [ create_bd_port -dir O adc_enable_q1 ]
  set adc_r1_mode [ create_bd_port -dir O adc_r1_mode ]
  set adc_valid_i0 [ create_bd_port -dir O adc_valid_i0 ]
  set adc_valid_i1 [ create_bd_port -dir O adc_valid_i1 ]
  set adc_valid_q0 [ create_bd_port -dir O adc_valid_q0 ]
  set adc_valid_q1 [ create_bd_port -dir O adc_valid_q1 ]
  set aresetn_0 [ create_bd_port -dir I -type rst aresetn_0 ]
  set clk [ create_bd_port -dir I -type clk -freq_hz 100000000 clk ]
  set dac_data_i0 [ create_bd_port -dir I -from 15 -to 0 dac_data_i0 ]
  set dac_data_i1 [ create_bd_port -dir I -from 15 -to 0 dac_data_i1 ]
  set dac_data_q0 [ create_bd_port -dir I -from 15 -to 0 dac_data_q0 ]
  set dac_data_q1 [ create_bd_port -dir I -from 15 -to 0 dac_data_q1 ]
  set dac_dunf [ create_bd_port -dir I dac_dunf ]
  set dac_enable_i0 [ create_bd_port -dir O dac_enable_i0 ]
  set dac_enable_i1 [ create_bd_port -dir O dac_enable_i1 ]
  set dac_enable_q0 [ create_bd_port -dir O dac_enable_q0 ]
  set dac_enable_q1 [ create_bd_port -dir O dac_enable_q1 ]
  set dac_r1_mode [ create_bd_port -dir O dac_r1_mode ]
  set dac_sync_in [ create_bd_port -dir I dac_sync_in ]
  set dac_sync_out [ create_bd_port -dir O dac_sync_out ]
  set dac_valid_i0 [ create_bd_port -dir O dac_valid_i0 ]
  set dac_valid_i1 [ create_bd_port -dir O dac_valid_i1 ]
  set dac_valid_q0 [ create_bd_port -dir O dac_valid_q0 ]
  set dac_valid_q1 [ create_bd_port -dir O dac_valid_q1 ]
  set delay_clk [ create_bd_port -dir I -type clk -freq_hz 100000000 delay_clk ]
  set enable [ create_bd_port -dir O enable ]
  set gps_pps [ create_bd_port -dir I gps_pps ]
  set gps_pps_irq [ create_bd_port -dir O -type intr gps_pps_irq ]
  set l_clk [ create_bd_port -dir O -type clk l_clk ]
  set rst [ create_bd_port -dir O -type rst rst ]
  set rx_clk_in_n [ create_bd_port -dir I rx_clk_in_n ]
  set rx_clk_in_p [ create_bd_port -dir I rx_clk_in_p ]
  set rx_data_in_n [ create_bd_port -dir I -from 5 -to 0 rx_data_in_n ]
  set rx_data_in_p [ create_bd_port -dir I -from 5 -to 0 rx_data_in_p ]
  set rx_frame_in_n [ create_bd_port -dir I rx_frame_in_n ]
  set rx_frame_in_p [ create_bd_port -dir I rx_frame_in_p ]
  set s_axi_aclk [ create_bd_port -dir I -type clk -freq_hz 100000000 s_axi_aclk ]
  set s_axi_aresetn [ create_bd_port -dir I -type rst s_axi_aresetn ]
  set tdd_sync [ create_bd_port -dir I tdd_sync ]
  set tdd_sync_cntr [ create_bd_port -dir O tdd_sync_cntr ]
  set tx_clk_out_n [ create_bd_port -dir O tx_clk_out_n ]
  set tx_clk_out_p [ create_bd_port -dir O tx_clk_out_p ]
  set tx_data_out_n [ create_bd_port -dir O -from 5 -to 0 tx_data_out_n ]
  set tx_data_out_p [ create_bd_port -dir O -from 5 -to 0 tx_data_out_p ]
  set tx_frame_out_n [ create_bd_port -dir O tx_frame_out_n ]
  set tx_frame_out_p [ create_bd_port -dir O tx_frame_out_p ]
  set txnrx [ create_bd_port -dir O txnrx ]
  set up_adc_gpio_in [ create_bd_port -dir I -from 31 -to 0 up_adc_gpio_in ]
  set up_adc_gpio_out [ create_bd_port -dir O -from 31 -to 0 up_adc_gpio_out ]
  set up_dac_gpio_in [ create_bd_port -dir I -from 31 -to 0 up_dac_gpio_in ]
  set up_dac_gpio_out [ create_bd_port -dir O -from 31 -to 0 up_dac_gpio_out ]
  set up_enable [ create_bd_port -dir I up_enable ]
  set up_txnrx [ create_bd_port -dir I up_txnrx ]

  # Create instance: axi_ad9361_0, and set properties
  set axi_ad9361_0 [ create_bd_cell -type ip -vlnv analog.com:user:axi_ad9361:1.0 axi_ad9361_0 ]

  # Create instance: axi_vip_0, and set properties
  set axi_vip_0 [ create_bd_cell -type ip -vlnv xilinx.com:ip:axi_vip:1.1 axi_vip_0 ]
  set_property -dict [ list \
   CONFIG.ADDR_WIDTH {32} \
   CONFIG.ARUSER_WIDTH {0} \
   CONFIG.AWUSER_WIDTH {0} \
   CONFIG.BUSER_WIDTH {0} \
   CONFIG.DATA_WIDTH {32} \
   CONFIG.HAS_BRESP {1} \
   CONFIG.HAS_BURST {0} \
   CONFIG.HAS_CACHE {0} \
   CONFIG.HAS_LOCK {0} \
   CONFIG.HAS_PROT {1} \
   CONFIG.HAS_QOS {0} \
   CONFIG.HAS_REGION {0} \
   CONFIG.HAS_RRESP {1} \
   CONFIG.HAS_WSTRB {1} \
   CONFIG.ID_WIDTH {0} \
   CONFIG.INTERFACE_MODE {MASTER} \
   CONFIG.PROTOCOL {AXI4LITE} \
   CONFIG.READ_WRITE_MODE {READ_WRITE} \
   CONFIG.RUSER_BITS_PER_BYTE {0} \
   CONFIG.RUSER_WIDTH {0} \
   CONFIG.SUPPORTS_NARROW {0} \
   CONFIG.WUSER_BITS_PER_BYTE {0} \
   CONFIG.WUSER_WIDTH {0} \
 ] $axi_vip_0

  # Create interface connections
  connect_bd_intf_net -intf_net axi_vip_0_M_AXI [get_bd_intf_pins axi_ad9361_0/s_axi] [get_bd_intf_pins axi_vip_0/M_AXI]

  # Create port connections
  connect_bd_net -net aclk_0_1 [get_bd_ports aclk_0] [get_bd_pins axi_ad9361_0/s_axi_aclk] [get_bd_pins axi_vip_0/aclk]
  connect_bd_net -net adc_dovf_1 [get_bd_ports adc_dovf] [get_bd_pins axi_ad9361_0/adc_dovf]
  connect_bd_net -net aresetn_0_1 [get_bd_ports aresetn_0] [get_bd_pins axi_ad9361_0/s_axi_aresetn] [get_bd_pins axi_vip_0/aresetn]
  connect_bd_net -net axi_ad9361_0_adc_data_i0 [get_bd_ports adc_data_i0] [get_bd_pins axi_ad9361_0/adc_data_i0]
  connect_bd_net -net axi_ad9361_0_adc_data_i1 [get_bd_ports adc_data_i1] [get_bd_pins axi_ad9361_0/adc_data_i1]
  connect_bd_net -net axi_ad9361_0_adc_data_q0 [get_bd_ports adc_data_q0] [get_bd_pins axi_ad9361_0/adc_data_q0]
  connect_bd_net -net axi_ad9361_0_adc_data_q1 [get_bd_ports adc_data_q1] [get_bd_pins axi_ad9361_0/adc_data_q1]
  connect_bd_net -net axi_ad9361_0_adc_enable_i0 [get_bd_ports adc_enable_i0] [get_bd_pins axi_ad9361_0/adc_enable_i0]
  connect_bd_net -net axi_ad9361_0_adc_enable_i1 [get_bd_ports adc_enable_i1] [get_bd_pins axi_ad9361_0/adc_enable_i1]
  connect_bd_net -net axi_ad9361_0_adc_enable_q0 [get_bd_ports adc_enable_q0] [get_bd_pins axi_ad9361_0/adc_enable_q0]
  connect_bd_net -net axi_ad9361_0_adc_enable_q1 [get_bd_ports adc_enable_q1] [get_bd_pins axi_ad9361_0/adc_enable_q1]
  connect_bd_net -net axi_ad9361_0_adc_r1_mode [get_bd_ports adc_r1_mode] [get_bd_pins axi_ad9361_0/adc_r1_mode]
  connect_bd_net -net axi_ad9361_0_adc_valid_i0 [get_bd_ports adc_valid_i0] [get_bd_pins axi_ad9361_0/adc_valid_i0]
  connect_bd_net -net axi_ad9361_0_adc_valid_i1 [get_bd_ports adc_valid_i1] [get_bd_pins axi_ad9361_0/adc_valid_i1]
  connect_bd_net -net axi_ad9361_0_adc_valid_q0 [get_bd_ports adc_valid_q0] [get_bd_pins axi_ad9361_0/adc_valid_q0]
  connect_bd_net -net axi_ad9361_0_adc_valid_q1 [get_bd_ports adc_valid_q1] [get_bd_pins axi_ad9361_0/adc_valid_q1]
  connect_bd_net -net axi_ad9361_0_dac_enable_i0 [get_bd_ports dac_enable_i0] [get_bd_pins axi_ad9361_0/dac_enable_i0]
  connect_bd_net -net axi_ad9361_0_dac_enable_i1 [get_bd_ports dac_enable_i1] [get_bd_pins axi_ad9361_0/dac_enable_i1]
  connect_bd_net -net axi_ad9361_0_dac_enable_q0 [get_bd_ports dac_enable_q0] [get_bd_pins axi_ad9361_0/dac_enable_q0]
  connect_bd_net -net axi_ad9361_0_dac_enable_q1 [get_bd_ports dac_enable_q1] [get_bd_pins axi_ad9361_0/dac_enable_q1]
  connect_bd_net -net axi_ad9361_0_dac_r1_mode [get_bd_ports dac_r1_mode] [get_bd_pins axi_ad9361_0/dac_r1_mode]
  connect_bd_net -net axi_ad9361_0_dac_sync_out [get_bd_ports dac_sync_out] [get_bd_pins axi_ad9361_0/dac_sync_out]
  connect_bd_net -net axi_ad9361_0_dac_valid_i0 [get_bd_ports dac_valid_i0] [get_bd_pins axi_ad9361_0/dac_valid_i0]
  connect_bd_net -net axi_ad9361_0_dac_valid_i1 [get_bd_ports dac_valid_i1] [get_bd_pins axi_ad9361_0/dac_valid_i1]
  connect_bd_net -net axi_ad9361_0_dac_valid_q0 [get_bd_ports dac_valid_q0] [get_bd_pins axi_ad9361_0/dac_valid_q0]
  connect_bd_net -net axi_ad9361_0_dac_valid_q1 [get_bd_ports dac_valid_q1] [get_bd_pins axi_ad9361_0/dac_valid_q1]
  connect_bd_net -net axi_ad9361_0_enable [get_bd_ports enable] [get_bd_pins axi_ad9361_0/enable]
  connect_bd_net -net axi_ad9361_0_gps_pps_irq [get_bd_ports gps_pps_irq] [get_bd_pins axi_ad9361_0/gps_pps_irq]
  connect_bd_net -net axi_ad9361_0_l_clk [get_bd_ports l_clk] [get_bd_pins axi_ad9361_0/l_clk]
  connect_bd_net -net axi_ad9361_0_rst [get_bd_ports rst] [get_bd_pins axi_ad9361_0/rst]
  connect_bd_net -net axi_ad9361_0_tdd_sync_cntr [get_bd_ports tdd_sync_cntr] [get_bd_pins axi_ad9361_0/tdd_sync_cntr]
  connect_bd_net -net axi_ad9361_0_tx_clk_out_n [get_bd_ports tx_clk_out_n] [get_bd_pins axi_ad9361_0/tx_clk_out_n]
  connect_bd_net -net axi_ad9361_0_tx_clk_out_p [get_bd_ports tx_clk_out_p] [get_bd_pins axi_ad9361_0/tx_clk_out_p]
  connect_bd_net -net axi_ad9361_0_tx_data_out_n [get_bd_ports tx_data_out_n] [get_bd_pins axi_ad9361_0/tx_data_out_n]
  connect_bd_net -net axi_ad9361_0_tx_data_out_p [get_bd_ports tx_data_out_p] [get_bd_pins axi_ad9361_0/tx_data_out_p]
  connect_bd_net -net axi_ad9361_0_tx_frame_out_n [get_bd_ports tx_frame_out_n] [get_bd_pins axi_ad9361_0/tx_frame_out_n]
  connect_bd_net -net axi_ad9361_0_tx_frame_out_p [get_bd_ports tx_frame_out_p] [get_bd_pins axi_ad9361_0/tx_frame_out_p]
  connect_bd_net -net axi_ad9361_0_txnrx [get_bd_ports txnrx] [get_bd_pins axi_ad9361_0/txnrx]
  connect_bd_net -net axi_ad9361_0_up_adc_gpio_out [get_bd_ports up_adc_gpio_out] [get_bd_pins axi_ad9361_0/up_adc_gpio_out]
  connect_bd_net -net axi_ad9361_0_up_dac_gpio_out [get_bd_ports up_dac_gpio_out] [get_bd_pins axi_ad9361_0/up_dac_gpio_out]
  connect_bd_net -net clk_1 [get_bd_ports clk] [get_bd_pins axi_ad9361_0/clk]
  connect_bd_net -net dac_data_i0_1 [get_bd_ports dac_data_i0] [get_bd_pins axi_ad9361_0/dac_data_i0]
  connect_bd_net -net dac_data_i1_1 [get_bd_ports dac_data_i1] [get_bd_pins axi_ad9361_0/dac_data_i1]
  connect_bd_net -net dac_data_q0_1 [get_bd_ports dac_data_q0] [get_bd_pins axi_ad9361_0/dac_data_q0]
  connect_bd_net -net dac_data_q1_1 [get_bd_ports dac_data_q1] [get_bd_pins axi_ad9361_0/dac_data_q1]
  connect_bd_net -net dac_dunf_1 [get_bd_ports dac_dunf] [get_bd_pins axi_ad9361_0/dac_dunf]
  connect_bd_net -net dac_sync_in_1 [get_bd_ports dac_sync_in] [get_bd_pins axi_ad9361_0/dac_sync_in]
  connect_bd_net -net delay_clk_1 [get_bd_ports delay_clk] [get_bd_pins axi_ad9361_0/delay_clk]
  connect_bd_net -net gps_pps_1 [get_bd_ports gps_pps] [get_bd_pins axi_ad9361_0/gps_pps]
  connect_bd_net -net rx_clk_in_n_1 [get_bd_ports rx_clk_in_n] [get_bd_pins axi_ad9361_0/rx_clk_in_n]
  connect_bd_net -net rx_clk_in_p_1 [get_bd_ports rx_clk_in_p] [get_bd_pins axi_ad9361_0/rx_clk_in_p]
  connect_bd_net -net rx_data_in_n_1 [get_bd_ports rx_data_in_n] [get_bd_pins axi_ad9361_0/rx_data_in_n]
  connect_bd_net -net rx_data_in_p_1 [get_bd_ports rx_data_in_p] [get_bd_pins axi_ad9361_0/rx_data_in_p]
  connect_bd_net -net rx_frame_in_n_1 [get_bd_ports rx_frame_in_n] [get_bd_pins axi_ad9361_0/rx_frame_in_n]
  connect_bd_net -net rx_frame_in_p_1 [get_bd_ports rx_frame_in_p] [get_bd_pins axi_ad9361_0/rx_frame_in_p]
  connect_bd_net -net tdd_sync_1 [get_bd_ports tdd_sync] [get_bd_pins axi_ad9361_0/tdd_sync]
  connect_bd_net -net up_adc_gpio_in_1 [get_bd_ports up_adc_gpio_in] [get_bd_pins axi_ad9361_0/up_adc_gpio_in]
  connect_bd_net -net up_dac_gpio_in_1 [get_bd_ports up_dac_gpio_in] [get_bd_pins axi_ad9361_0/up_dac_gpio_in]
  connect_bd_net -net up_enable_1 [get_bd_ports up_enable] [get_bd_pins axi_ad9361_0/up_enable]
  connect_bd_net -net up_txnrx_1 [get_bd_ports up_txnrx] [get_bd_pins axi_ad9361_0/up_txnrx]

  # Create address segments
  assign_bd_address -offset 0x44A00000 -range 0x00010000 -target_address_space [get_bd_addr_spaces axi_vip_0/Master_AXI] [get_bd_addr_segs axi_ad9361_0/s_axi/axi_lite] -force


  # Restore current instance
  current_bd_instance $oldCurInst

  validate_bd_design
  save_bd_design
}
# End of create_root_design()


##################################################################
# MAIN FLOW
##################################################################

create_root_design ""


