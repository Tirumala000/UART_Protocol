`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 17.04.2026 22:11:13
// Design Name: 
// Module Name: baud_rate_generator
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


module baud_rate_generator(
  input clk,
  input rst,
  output tx_enb,
  output rx_enb
);

parameter clk_freq = 100_000_000;
parameter baud_rate = 9600;

localparam TX_MAX = clk_freq / baud_rate;   // ~10416
localparam RX_MAX = TX_MAX / 16;            // ~651

reg [13:0] tx_counter;
reg [9:0]  rx_counter;

always @(posedge clk or posedge rst) begin
  if (rst)
    tx_counter <= 0;
  else if (tx_counter == TX_MAX)
    tx_counter <= 0;
  else
    tx_counter <= tx_counter + 1;
end

always @(posedge clk or posedge rst) begin
  if (rst)
    rx_counter <= 0;
  else if (rx_counter == RX_MAX)
    rx_counter <= 0;
  else
    rx_counter <= rx_counter + 1;
end

assign tx_enb = (tx_counter == 0);
assign rx_enb = (rx_counter == 0);

endmodule