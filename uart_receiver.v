`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 17.04.2026 22:53:24
// Design Name: 
// Module Name: uart_receiver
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


module uart_receiver(
  input clk, rst, rx, rdy_clr, clk_en,
  output reg rdy,
  output reg [7:0] data_out
);

parameter start_state = 2'b00;
parameter data_state  = 2'b01;
parameter stop_state  = 2'b10;

reg [1:0] state;
reg [3:0] sample;
reg [2:0] index;
reg [7:0] temp_register;

always @(posedge clk or posedge rst) begin
  if (rst) begin
    rdy <= 0;
    data_out <= 0;
    state <= start_state;
    sample <= 0;
    index <= 0;
    temp_register <= 0;
  end else begin

    if (rdy_clr)
      rdy <= 0;

    if (clk_en) begin
      case(state)

        start_state: begin
          if (rx == 0) begin
            sample <= sample + 1;
            if (sample == 4'd8) begin   // منتصف البت
              sample <= 0;
              state <= data_state;
              index <= 0;
            end
          end else begin
            sample <= 0;
          end
        end

        data_state: begin
          sample <= sample + 1;
          if (sample == 4'd8) begin
            temp_register[index] <= rx;
            index <= index + 1;
          end
          if (index == 3'd7 && sample == 4'd15) begin
            state <= stop_state;
            sample <= 0;
          end
        end

        stop_state: begin
          sample <= sample + 1;
          if (sample == 4'd15) begin
            data_out <= temp_register;
            rdy <= 1'b1;
            state <= start_state;
            sample <= 0;
          end
        end

        default: state <= start_state;

      endcase
    end
  end
end

endmodule
