module duty_ctrl (
  input  logic       i_clk,
  input  logic       i_rst_n,
  input  logic       i_duty_inc,
  input  logic       i_duty_dec,
  input  logic       i_duty_sel,
  output logic [3:0] o_wave_duty
);

  logic [3:0] duty_reg;

  always_ff @(posedge i_clk or negedge i_rst_n) begin
    if (!i_rst_n) begin
      duty_reg <= 4'd5;  // start 50%
    end else if (i_duty_sel) begin
      if (i_duty_inc && duty_reg < 4'd9) begin
        duty_reg <= duty_reg + 4'd1;
      end
		if (i_duty_dec && duty_reg > 4'd1) begin
        duty_reg <= duty_reg - 4'd1;
      end
    end
  end

  assign o_wave_duty = duty_reg;

endmodule
