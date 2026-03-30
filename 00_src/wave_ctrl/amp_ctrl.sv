module amp_ctrl (
  input  logic       i_clk,
  input  logic       i_rst_n,
  input  logic       i_amp_inc,
  input  logic       i_amp_dec,
  input  logic       i_amp_sel,
  output logic [3:0] o_wave_amp
);

  logic [3:0] amp_reg;

  always_ff @(posedge i_clk or negedge i_rst_n) begin
    if (!i_rst_n) begin
      amp_reg <= 4'd1;
    end else if (i_amp_sel) begin
      if (i_amp_inc && amp_reg < 4'd10) begin
		  amp_reg <= amp_reg + 4'd1;
      end 
		if (i_amp_dec && amp_reg > 4'd1) begin
        amp_reg <= amp_reg - 4'd1;
      end
    end
  end

  assign o_wave_amp = amp_reg;

endmodule
