module wave_ctrl (
  input  logic       i_clk,
  input  logic       i_rst_n,
  input  logic       i_inc,
  input  logic       i_dec,
  input  logic       i_freq_sel,
  input  logic       i_amp_sel,
  input  logic       i_duty_sel,
  output logic [3:0] o_wave_freq,
  output logic [3:0] o_wave_amp,
  output logic [3:0] o_wave_duty
);
  
  freq_ctrl u_freq_ctrl (
    .i_clk      (i_clk),
    .i_rst_n    (i_rst_n),
    .i_freq_inc (i_inc),
    .i_freq_dec (i_dec),
    .i_freq_sel (i_freq_sel),
    .o_wave_freq(o_wave_freq)
  );
  
  amp_ctrl u_amp_ctrl (
    .i_clk      (i_clk),
    .i_rst_n    (i_rst_n),
    .i_amp_inc  (i_inc),
    .i_amp_dec  (i_dec),
    .i_amp_sel  (i_amp_sel),
    .o_wave_amp (o_wave_amp)
  );
  
  duty_ctrl u_duty_ctrl (
    .i_clk      (i_clk),
    .i_rst_n    (i_rst_n),
    .i_duty_inc (i_inc),
    .i_duty_dec (i_dec),
    .i_duty_sel (i_duty_sel),
    .o_wave_duty(o_wave_duty)
  );
  
endmodule