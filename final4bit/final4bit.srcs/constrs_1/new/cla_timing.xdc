
# =========================================
# 4-BIT CLA - BOOLEAN BOARD
# FPGA: XC7S50-CSGA324-1
# =========================================

# CLOCK - 100 MHz
set_property PACKAGE_PIN F14 [get_ports clk]
set_property IOSTANDARD LVCMOS33 [get_ports clk]
create_clock -period 10.000 [get_ports clk]

# INPUT A - SWITCHES 0 TO 3
set_property PACKAGE_PIN V2 [get_ports {a[0]}]
set_property PACKAGE_PIN U2 [get_ports {a[1]}]
set_property PACKAGE_PIN U1 [get_ports {a[2]}]
set_property PACKAGE_PIN T2 [get_ports {a[3]}]

# INPUT B - SWITCHES 4 TO 7
set_property PACKAGE_PIN T1 [get_ports {b[0]}]
set_property PACKAGE_PIN R2 [get_ports {b[1]}]
set_property PACKAGE_PIN R1 [get_ports {b[2]}]
set_property PACKAGE_PIN P2 [get_ports {b[3]}]

# CARRY INPUT - SWITCH 8
set_property PACKAGE_PIN P1 [get_ports cin]

# SUM OUTPUT - LEDS 0 TO 3
set_property PACKAGE_PIN G1 [get_ports {Sum[0]}]
set_property PACKAGE_PIN G2 [get_ports {Sum[1]}]
set_property PACKAGE_PIN F1 [get_ports {Sum[2]}]
set_property PACKAGE_PIN F2 [get_ports {Sum[3]}]

# CARRY OUTPUT - LED 4
set_property PACKAGE_PIN E1 [get_ports Cout]

# IO STANDARD
set_property IOSTANDARD LVCMOS33 [get_ports {a[*]}]
set_property IOSTANDARD LVCMOS33 [get_ports {b[*]}]
set_property IOSTANDARD LVCMOS33 [get_ports cin]
set_property IOSTANDARD LVCMOS33 [get_ports {Sum[*]}]
set_property IOSTANDARD LVCMOS33 [get_ports Cout]
