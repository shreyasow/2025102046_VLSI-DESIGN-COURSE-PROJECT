
# =========================================
# 8-BIT SIMD CLA - BOOLEAN BOARD
# FPGA: XC7S50-CSGA324-1
# Top module: cla8_2
# =========================================

# CLOCK - 100 MHz
set_property PACKAGE_PIN F14 [get_ports clk]
set_property IOSTANDARD LVCMOS33 [get_ports clk]
create_clock -period 10.000 [get_ports clk]

# INPUT A[7:0] - SWITCHES SW0 TO SW7
set_property PACKAGE_PIN V2 [get_ports {a[0]}]
set_property PACKAGE_PIN U2 [get_ports {a[1]}]
set_property PACKAGE_PIN U1 [get_ports {a[2]}]
set_property PACKAGE_PIN T2 [get_ports {a[3]}]
set_property PACKAGE_PIN T1 [get_ports {a[4]}]
set_property PACKAGE_PIN R2 [get_ports {a[5]}]
set_property PACKAGE_PIN R1 [get_ports {a[6]}]
set_property PACKAGE_PIN P2 [get_ports {a[7]}]

# INPUT B[7:0] - SWITCHES SW8 TO SW15
set_property PACKAGE_PIN P1 [get_ports {b[0]}]
set_property PACKAGE_PIN N2 [get_ports {b[1]}]
set_property PACKAGE_PIN N1 [get_ports {b[2]}]
set_property PACKAGE_PIN M2 [get_ports {b[3]}]
set_property PACKAGE_PIN M1 [get_ports {b[4]}]
set_property PACKAGE_PIN L1 [get_ports {b[5]}]
set_property PACKAGE_PIN K2 [get_ports {b[6]}]
set_property PACKAGE_PIN K1 [get_ports {b[7]}]

# CARRY INPUT - PUSHBUTTON BTN0
set_property PACKAGE_PIN J2 [get_ports cin]

# SIMD MODE - PUSHBUTTON BTN1
set_property PACKAGE_PIN J5 [get_ports SIMD_MODE]

# SUM OUTPUT - LED0 TO LED7
set_property PACKAGE_PIN G1 [get_ports {Sum[0]}]
set_property PACKAGE_PIN G2 [get_ports {Sum[1]}]
set_property PACKAGE_PIN F1 [get_ports {Sum[2]}]
set_property PACKAGE_PIN F2 [get_ports {Sum[3]}]
set_property PACKAGE_PIN E1 [get_ports {Sum[4]}]
set_property PACKAGE_PIN E2 [get_ports {Sum[5]}]
set_property PACKAGE_PIN E3 [get_ports {Sum[6]}]
set_property PACKAGE_PIN E5 [get_ports {Sum[7]}]

# CARRY OUTPUT - LED8 AND LED9
set_property PACKAGE_PIN E6 [get_ports {Cout[0]}]
set_property PACKAGE_PIN C3 [get_ports {Cout[1]}]

# IO STANDARD
set_property IOSTANDARD LVCMOS33 [get_ports {a[*]}]
set_property IOSTANDARD LVCMOS33 [get_ports {b[*]}]
set_property IOSTANDARD LVCMOS33 [get_ports cin]
set_property IOSTANDARD LVCMOS33 [get_ports SIMD_MODE]
set_property IOSTANDARD LVCMOS33 [get_ports {Sum[*]}]
set_property IOSTANDARD LVCMOS33 [get_ports {Cout[*]}]
