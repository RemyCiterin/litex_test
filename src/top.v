module mkTop(
  input clk100mhz,
  input reset,

  input eth_int_b,
  output eth_mdc,
  input eth_mdio,
  //eth_pme_b,
  output eth_rst_b,
  input eth_rxck,
  input eth_rxctl,
  input [3:0]eth_rxd,
  output eth_txck,
  output eth_txctl,
  output [3:0]eth_txd,

  //output [14:0] ddram_a,
  //output [2:0] ddram_ba,
  //inout [15:0] ddram_dq,
  //output ddram_ras_n,
  //output ddram_cas_n,
  //output ddram_we_n,
  //output ddram_cs_n,
  //output [1:0] ddram_dm,
  //inout [1:0] ddram_dqs_p,
  //inout [1:0] ddram_dqs_n,
  //output ddram_clk_p,
  //output ddram_clk_n,
  //output ddram_cke,
  //output ddram_odt,
  //output ddram_reset_n,

  output tx
);

  wire RST;
  wire clk50mhz;
  wire [14:0] ddram_a;
  wire [2:0] ddram_ba;
  wire [15:0] ddram_dq;
  wire ddram_ras_n;
  wire ddram_cas_n;
  wire ddram_we_n;
  wire ddram_cs_n;
  wire [1:0] ddram_dm;
  wire [1:0] ddram_dqs_p;
  wire [1:0] ddram_dqs_n;
  wire ddram_clk_p;
  wire ddram_clk_n;
  wire ddram_cke;
  wire ddram_odt;
  wire ddram_reset_n;

  litedram_core dram(
    .clk(clk100mhz),
    .rst(reset),
    .pll_locked(),
    .ddram_a(ddram_a),
    .ddram_ba(ddram_ba),
    .ddram_ras_n(ddram_ras_n),
    .ddram_cas_n(ddram_cas_n),
    .ddram_we_n(ddram_we_n),
    .ddram_cs_n(ddram_cs_n),
    .ddram_dm(ddram_dm),
    .ddram_dq(ddram_dq),
    .ddram_dqs_p(ddram_dqs_p),
    .ddram_dqs_n(ddram_dqs_n),
    .ddram_clk_p(ddram_clk_p),
    .ddram_clk_n(ddram_clk_n),
    .ddram_cke(ddram_cke),
    .ddram_odt(ddram_odt),
    .ddram_reset_n(ddram_reset_n),

    .init_done(),
    .init_error(),
    .wb_ctrl_adr(),
    .wb_ctrl_dat_w(),
    .wb_ctrl_dat_r(),
    .wb_ctrl_sel(),
    .wb_ctrl_cyc(1'b1),
    .wb_ctrl_stb(1'b0),
    .wb_ctrl_ack(),
    .wb_ctrl_we(),
    .wb_ctrl_cti(),
    .wb_ctrl_bte(),
    .wb_ctrl_err(),

    .user_clk(clk50mhz),
    .user_rst(RST),

    .user_port_wishbone_0_adr(),
    .user_port_wishbone_0_dat_w(),
    .user_port_wishbone_0_dat_r(),
    .user_port_wishbone_0_sel(),
    .user_port_wishbone_0_cyc(1'b1),
    .user_port_wishbone_0_stb(1'b0),
    .user_port_wishbone_0_ack(),
    .user_port_wishbone_0_we(),
    .user_port_wishbone_0_err()
  );

  wire [7:0] udp_data;
  wire udp_ready;
  wire udp_valid;
  wire udp_error;
  wire udp_last;

  wire [7:0] debug;
  assign debug = 0;

  wire RST_N;
  assign RST_N = !RST;

  mkSoc soc(
    .CLK(clk50mhz),
    .RST_N(RST_N),
    .transmit(tx),
    .udp_ready(udp_ready),
    .udp_valid(udp_valid),
    .udp_error(udp_error),
    .udp_data(udp_data),
    .udp_last(udp_last),
    .debug(debug)

  );

  liteeth_core eth(
    .sys_clock(clk50mhz),
    .sys_reset(RST),
    .rgmii_clocks_tx(eth_txck),
    .rgmii_clocks_rx(eth_rxck),
    .rgmii_rst_n(eth_rst_b),
    .rgmii_int_n(eth_int_b),
    .rgmii_mdio(eth_mdio),
    .rgmii_mdc(eth_mdc),
    .rgmii_rx_ctl(eth_rxctl),
    .rgmii_rx_data(eth_rxd),
    .rgmii_tx_ctl(eth_txctl),
    .rgmii_tx_data(eth_txd),
    .udp0_sink_valid(1'b0),
    .udp0_sink_ready(),
    .udp0_sink_data(),
    .udp0_sink_last(),

    .udp0_source_valid(udp_valid),
    .udp0_source_ready(udp_ready),
    .udp0_source_error(udp_error),
    .udp0_source_data(udp_data),
    .udp0_source_last(udp_last)
  );

endmodule
