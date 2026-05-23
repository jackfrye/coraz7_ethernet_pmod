################### PMOD CONSTRAINTS ###########################
# JB Header
## RXD1 - Header Pin 1 - Net JB1_P - Pin W14
set_property PACKAGE_PIN W14 [get_ports RMII_PHY_M_0_rxd[1]]
set_property IOSTANDARD LVCMOS33 [get_ports RMII_PHY_M_0_rxd[1]]

## RXD1 - Header Pin 2 - Net JB1_N - Pin Y14
set_property PACKAGE_PIN Y14 [get_ports RMII_PHY_M_0_rxd[0]]
set_property IOSTANDARD LVCMOS33 [get_ports RMII_PHY_M_0_rxd[0]]

## CRS_DV - Header Pin 3 - Net JB2_P - Pin T11
set_property PACKAGE_PIN T11 [get_ports RMII_PHY_M_0_crs_dv]
set_property IOSTANDARD LVCMOS33 [get_ports RMII_PHY_M_0_crs_dv]

## TXD0 - Header Pin 4 - Net JB2_P - Pin T11
set_property PACKAGE_PIN T10 [get_ports RMII_PHY_M_0_txd[0]]
set_property IOSTANDARD LVCMOS33 [get_ports RMII_PHY_M_0_txd[0]]

## CLKIN - Header Pin 7 - Net JB3_P - Pin V16
set_property PACKAGE_PIN V16 [get_ports clk_50m]
set_property IOSTANDARD LVCMOS33 [get_ports clk_50m]

## RSTn - Header Pin 8 - Net JB3_N - Pin W16
set_property PACKAGE_PIN W16 [get_ports resetn]
set_property IOSTANDARD LVCMOS33 [get_ports resetn]

## TXEN - Header Pin 9 - Net JB4_P - Pin V12
set_property PACKAGE_PIN V12 [get_ports RMII_PHY_M_0_tx_en]
set_property IOSTANDARD LVCMOS33 [get_ports RMII_PHY_M_0_tx_en]

## TXD1 - Header Pin 10 - Net JB4_N - Pin W13
set_property PACKAGE_PIN W13 [get_ports RMII_PHY_M_0_txd[1]]
set_property IOSTANDARD LVCMOS33 [get_ports RMII_PHY_M_0_txd[1]]
