module lfsr (
  input  logic        i_clk,
  input  logic        i_rst_n,
  output logic [15:0] o_q
);
  
  logic [15:0] lfsr_reg;
  logic        feedback;
  
  assign feedback = lfsr_reg[15] ^ lfsr_reg[13] ^ lfsr_reg[12] ^ lfsr_reg[10];
  
  always @(posedge i_clk or negedge i_rst_n) begin
    if (!i_rst_n) begin
      lfsr_reg <= 16'hFFFF;
    end else begin
      lfsr_reg <= {lfsr_reg[14:0], feedback};
    end
  end
  
  assign o_q = lfsr_reg;
  
endmodule