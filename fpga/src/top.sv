
module top (
  // DDR 
  inout  [14:0] DDR_addr           ,
  inout  [2:0]  DDR_ba             ,
  inout         DDR_cas_n          ,
  inout         DDR_ck_n           ,
  inout         DDR_ck_p           ,
  inout         DDR_cke            ,
  inout         DDR_cs_n           ,
  inout  [3:0]  DDR_dm             ,
  inout  [31:0] DDR_dq             ,
  inout  [3:0]  DDR_dqs_n          ,
  inout  [3:0]  DDR_dqs_p          ,
  inout         DDR_odt            ,
  inout         DDR_ras_n          ,
  inout         DDR_reset_n        ,
  inout         DDR_we_n           ,
  
  // FIXED IO
  inout         FIXED_IO_ddr_vrn   ,
  inout         FIXED_IO_ddr_vrp   ,
  inout  [53:0] FIXED_IO_mio       ,
  inout         FIXED_IO_ps_clk    ,
  inout         FIXED_IO_ps_porb   ,
  inout         FIXED_IO_ps_srstb  ,
  
  // Reduced MII
  input         RMII_PHY_M_0_crs_dv, 
  input         RMII_PHY_M_0_rx_er ,
  input  [1:0]  RMII_PHY_M_0_rxd   ,
  output        RMII_PHY_M_0_tx_en ,
  output [1:0]  RMII_PHY_M_0_txd   ,
  output        clk_50m            ,
  output        resetn             ,
  
  // MDIO
  inout         mdio_external_0_io ,
  output        mdio_external_0_mdc
);

  logic pkt_clk;
  
  logic [7:0] rx_packet_axis_tdata ;
  logic       rx_packet_axis_tlast ;
  logic       rx_packet_axis_tready;
  logic       rx_packet_axis_tuser ;
  logic       rx_packet_axis_tvalid;
  
  logic [7:0] tx_packet_axis_tdata ;
  logic       tx_packet_axis_tlast ;
  logic       tx_packet_axis_tready;
  logic       tx_packet_axis_tvalid;  
  
  zynq_ps_eth u_ps_eth
  (
    .DDR_addr               (DDR_addr             ),
    .DDR_ba                 (DDR_ba               ),
    .DDR_cas_n              (DDR_cas_n            ),
    .DDR_ck_n               (DDR_ck_n             ),
    .DDR_ck_p               (DDR_ck_p             ),
    .DDR_cke                (DDR_cke              ),
    .DDR_cs_n               (DDR_cs_n             ),
    .DDR_dm                 (DDR_dm               ),
    .DDR_dq                 (DDR_dq               ),
    .DDR_dqs_n              (DDR_dqs_n            ),
    .DDR_dqs_p              (DDR_dqs_p            ),
    .DDR_odt                (DDR_odt              ),
    .DDR_ras_n              (DDR_ras_n            ),
    .DDR_reset_n            (DDR_reset_n          ),
    .DDR_we_n               (DDR_we_n             ),

    .FIXED_IO_ddr_vrn       (FIXED_IO_ddr_vrn     ),
    .FIXED_IO_ddr_vrp       (FIXED_IO_ddr_vrp     ),
    .FIXED_IO_mio           (FIXED_IO_mio         ),
    .FIXED_IO_ps_clk        (FIXED_IO_ps_clk      ),
    .FIXED_IO_ps_porb       (FIXED_IO_ps_porb     ),
    .FIXED_IO_ps_srstb      (FIXED_IO_ps_srstb    ),
    
    .RMII_PHY_M_0_crs_dv    (RMII_PHY_M_0_crs_dv  ),
    .RMII_PHY_M_0_rx_er     (RMII_PHY_M_0_rx_er   ),
    .RMII_PHY_M_0_rxd       (RMII_PHY_M_0_rxd     ),
    .RMII_PHY_M_0_tx_en     (RMII_PHY_M_0_tx_en   ),
    .RMII_PHY_M_0_txd       (RMII_PHY_M_0_txd     ),
    
    .mdio_external_0_io     (mdio_external_0_io   ),
    .mdio_external_0_mdc    (mdio_external_0_mdc  ),

    .pkt_clk                (pkt_clk              ),    
    .FCLK_CLK0_0            (clk_50m              ),
    .FCLK_RESET0_N_0        (resetn               ),

    .rx_packet_axis_tdata   (rx_packet_axis_tdata ),
    .rx_packet_axis_tlast   (rx_packet_axis_tlast ),
    .rx_packet_axis_tready  (rx_packet_axis_tready),
    .rx_packet_axis_tuser   (rx_packet_axis_tuser ),
    .rx_packet_axis_tvalid  (rx_packet_axis_tvalid),
    
    .tx_packet_axis_tdata   (tx_packet_axis_tdata ),
    .tx_packet_axis_tlast   (tx_packet_axis_tlast ),
    .tx_packet_axis_tready  (tx_packet_axis_tready),
    .tx_packet_axis_tvalid  (tx_packet_axis_tvalid)
  );
  
  eth_address_swap u_address_swap
  (
    .axi_tclk             (pkt_clk              ),
    .axi_tresetn          (resetn               ),
    
    .enable_address_swap  (1'b1                 ),
    
    .rx_axis_fifo_tdata   (rx_packet_axis_tdata ),
    .rx_axis_fifo_tvalid  (rx_packet_axis_tvalid),
    .rx_axis_fifo_tlast   (rx_packet_axis_tlast ),
    .rx_axis_fifo_tready  (rx_packet_axis_tready),
    
    .tx_axis_fifo_tdata   (tx_packet_axis_tdata ),
    .tx_axis_fifo_tvalid  (tx_packet_axis_tvalid),
    .tx_axis_fifo_tlast   (tx_packet_axis_tlast ),
    .tx_axis_fifo_tready  (tx_packet_axis_tready)
  );  
  


endmodule