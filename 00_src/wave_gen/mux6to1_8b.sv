// 8-bit 6-to-1 MUX
module mux6to1_8b (
  input  logic [7:0] i_d0,
  input  logic [7:0] i_d1,
  input  logic [7:0] i_d2,
  input  logic [7:0] i_d3,
  input  logic [7:0] i_d4,
  input  logic [7:0] i_d5,
  input  logic [2:0] i_sel,
  output logic [7:0] o_y
);
  always_comb begin
    case (i_sel)
      3'd0:    o_y = i_d0;
      3'd1:    o_y = i_d1;
      3'd2:    o_y = i_d2;
      3'd3:    o_y = i_d3;
      3'd4:    o_y = i_d4;
      3'd5:    o_y = i_d5;
      default: o_y = 8'b0;
    endcase
  end
endmodule