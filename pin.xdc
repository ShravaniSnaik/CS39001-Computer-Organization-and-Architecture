## processor_fpga_top.xdc
## Updated for your RISC top module port names (boardclk, rst, sw, led)

# --- 100 MHz clock input ---
# Tell Vivado that rst is NOT a clock
set_property CLOCK_DEDICATED_ROUTE FALSE [get_nets rst_IBUF]
set_property PACKAGE_PIN E3 [get_ports {clk}];
set_property IOSTANDARD LVCMOS33 [get_ports {clk}];
create_clock -period 100.000 -name sys_clk_pin -waveform {0 50} [get_ports {clk}];

# --- Reset button (BTNC) ---
set_property PACKAGE_PIN N17 [get_ports {rst}];
set_property IOSTANDARD LVCMOS33 [get_ports {rst}];

# --- Slide switch 0 (display select) ---
set_property -dict { PACKAGE_PIN J15   IOSTANDARD LVCMOS33 } [get_ports { show[0] }]; #IO_L24N_T3_RS0_15 Sch=sw[0]
set_property -dict { PACKAGE_PIN L16   IOSTANDARD LVCMOS33 } [get_ports { show[1] }]; #IO_L3N_T0_DQS_EMCCLK_14 Sch=sw[1]
set_property -dict { PACKAGE_PIN M13   IOSTANDARD LVCMOS33 } [get_ports { show[2] }]; #IO_L6N_T0_D08_VREF_14 Sch=sw[2]
set_property -dict { PACKAGE_PIN R15   IOSTANDARD LVCMOS33 } [get_ports { show[3] }]; #IO_L13N_T2_MRCC_14 Sch=sw[3]
set_property -dict { PACKAGE_PIN R17   IOSTANDARD LVCMOS33 } [get_ports { sw }]; #IO_L12N_T1_MRCC_14 Sch=sw[4]

# --- 16 Green LEDs ---
set_property PACKAGE_PIN H17 [get_ports {led[0]}];
set_property IOSTANDARD LVCMOS33 [get_ports {led[0]}];

set_property PACKAGE_PIN K15 [get_ports {led[1]}];
set_property IOSTANDARD LVCMOS33 [get_ports {led[1]}];

set_property PACKAGE_PIN J13 [get_ports {led[2]}];
set_property IOSTANDARD LVCMOS33 [get_ports {led[2]}];

set_property PACKAGE_PIN N14 [get_ports {led[3]}];
set_property IOSTANDARD LVCMOS33 [get_ports {led[3]}];

set_property PACKAGE_PIN R18 [get_ports {led[4]}];
set_property IOSTANDARD LVCMOS33 [get_ports {led[4]}];

set_property PACKAGE_PIN V17 [get_ports {led[5]}];
set_property IOSTANDARD LVCMOS33 [get_ports {led[5]}];

set_property PACKAGE_PIN U17 [get_ports {led[6]}];
set_property IOSTANDARD LVCMOS33 [get_ports {led[6]}];

set_property PACKAGE_PIN U16 [get_ports {led[7]}];
set_property IOSTANDARD LVCMOS33 [get_ports {led[7]}];

set_property PACKAGE_PIN V16 [get_ports {led[8]}];
set_property IOSTANDARD LVCMOS33 [get_ports {led[8]}];

set_property PACKAGE_PIN T15 [get_ports {led[9]}];
set_property IOSTANDARD LVCMOS33 [get_ports {led[9]}];

set_property PACKAGE_PIN U14 [get_ports {led[10]}];
set_property IOSTANDARD LVCMOS33 [get_ports {led[10]}];

set_property PACKAGE_PIN T16 [get_ports {led[11]}];
set_property IOSTANDARD LVCMOS33 [get_ports {led[11]}];

set_property PACKAGE_PIN V15 [get_ports {led[12]}];
set_property IOSTANDARD LVCMOS33 [get_ports {led[12]}];

set_property PACKAGE_PIN V14 [get_ports {led[13]}];
set_property IOSTANDARD LVCMOS33 [get_ports {led[13]}];

set_property PACKAGE_PIN V12 [get_ports {led[14]}];
set_property IOSTANDARD LVCMOS33 [get_ports {led[14]}];

set_property PACKAGE_PIN V11 [get_ports {led[15]}];
set_property IOSTANDARD LVCMOS33 [get_ports {led[15]}];

# --- Optional: pull-up on reset if you want (uncomment if required) ---
# set_property PULLUP {TRUE} [get_ports {rst}];
