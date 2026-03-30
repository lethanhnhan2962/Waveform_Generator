module freq_ctrl (
  input  logic        i_clk,
  input  logic        i_rst_n,
  input  logic        i_freq_inc,
  input  logic        i_freq_dec,
  input  logic        i_freq_sel,
  output logic [ 3:0] o_wave_freq
);

  logic [3:0] freq_reg;

  always_ff @(posedge i_clk or negedge i_rst_n) begin
    if (!i_rst_n) begin
      freq_reg <= 4'd1; // start at 1 kHz
    end else if (i_freq_sel) begin
      if (i_freq_inc && freq_reg < 4'd10) begin
        freq_reg <= freq_reg + 1'd1;
      end
      if (i_freq_dec && freq_reg > 4'd1) begin
        freq_reg <= freq_reg - 1'd1;
      end
    end
  end

  assign o_wave_freq = freq_reg;
		  
endmodule
