module btn_detect (
  input  logic i_clk,
  input  logic i_rst_n,
  input  logic i_press,
  output logic o_pulse
);

  logic prev;

  always_ff @(posedge i_clk or negedge i_rst_n) begin
    if (!i_rst_n) begin
      prev    <= 1'b0;
      o_pulse <= 1'b0;
    end else begin
      o_pulse <= i_press && !prev;
      prev    <= i_press;
    end
  end

endmodule