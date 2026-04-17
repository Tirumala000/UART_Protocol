`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 17.04.2026 23:22:25
// Design Name: 
// Module Name: uart_top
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


module uart_top(
  input rst, wr_en, clk, rdy_clr,
  input [7:0] data_in,
  output rdy, busy,
  output [7:0] data_out
);

wire tx_clk_en;
wire rx_clk_en;
wire tx_temp;

// Baud generator (FIXED)
baud_rate_generator BRG (
  .clk(clk),
  .rst(rst),
  .tx_enb(tx_clk_en),
  .rx_enb(rx_clk_en)
);

// Transmitter
uart_transmitter TX (
  .clk(clk),
  .wr_enb(wr_en),
  .rst(rst),
  .enb(tx_clk_en),
  .data_in(data_in),
  .tx(tx_temp),
  .busy(busy)
);

// Receiver (loopback)
uart_receiver RX (
  .clk(clk),
  .rst(rst),
  .rx(tx_temp),
  .rdy_clr(rdy_clr),
  .clk_en(rx_clk_en),
  .rdy(rdy),
  .data_out(data_out)
);

endmodule
