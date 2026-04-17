`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 17.04.2026 23:29:50
// Design Name: 
// Module Name: uart_top_tb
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


module uart_top_tb;

reg clk, rst;
reg [7:0] data_in;
reg wr_en;
reg rdy_clr;

wire rdy;
wire [7:0] dout;
wire busy;

// Correct instantiation
uart_top dut (
  .rst(rst),
  .wr_en(wr_en),
  .clk(clk),
  .rdy_clr(rdy_clr),
  .data_in(data_in),
  .rdy(rdy),
  .busy(busy),
  .data_out(dout)
);

// Initialization
initial begin
  clk = 0;
  rst = 1;
  data_in = 0;
  rdy_clr = 0;
  wr_en = 0;

  #20 rst = 0;
end

// Clock
always #5 clk = ~clk;

// Task: send byte
task send_byte(input [7:0] din);
begin
  @(negedge clk)
  data_in = din;
  wr_en = 1'b1;
  @(negedge clk)
  wr_en = 0;
end
endtask

// Task: clear ready
task clear_ready;
begin
  @(negedge clk)
  rdy_clr = 1'b1;
  @(negedge clk)
  rdy_clr = 1'b0;
end
endtask

// Stimulus
initial begin
  #30;

  send_byte(8'h41);
  wait(busy);
  wait(!busy);
  wait(rdy);
  $display("received data is %h", dout);
  clear_ready;

  send_byte(8'h55);
  wait(busy);
  wait(!busy);
  wait(rdy);
  $display("received data is %h", dout);
  clear_ready;

  #400 $finish;
end

endmodule
