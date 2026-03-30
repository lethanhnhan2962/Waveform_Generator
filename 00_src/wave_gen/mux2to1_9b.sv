// 9-bit 2-to-1 MUX
module mux2to1_9b (
  input  logic [8:0] i_d0,
  input  logic [8:0] i_d1,
  input  logic       i_sel,
  output logic [8:0] o_y
);
  always_comb begin
    if (i_sel)
      o_y = i_d1;
    else
      o_y = i_d0;
  end
  
endmodule