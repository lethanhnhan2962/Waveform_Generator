module lut (
  input  logic        i_clk,
  input  logic [ 7:0] i_duty_threshold,
  input  logic [31:0] i_phase,
  output logic [ 7:0] o_sine_data,
  output logic [ 7:0] o_square_data,
  output logic [ 7:0] o_triangle_data,
  output logic [ 7:0] o_sawtooth_data,
  output logic [ 7:0] o_ecg_data
);

  logic [9:0] addr;
  logic [7:0] sine_data;
  logic [7:0] sawtooth_data;
  logic [7:0] ecg_data;
  logic [8:0] sub_result;
  
  assign addr = i_phase[31:22];
  
  sine_rom u_sine_rom (
    .i_clk      (i_clk),
    .i_addr     (addr),
    .o_sine_data(sine_data)
  );
  
  ecg_rom u_ecg_rom (
    .i_clk     (i_clk),
    .i_addr    (addr),
    .o_ecg_data(ecg_data)
  );
  
  assign o_sine_data     = sine_data;
  assign sub_result      = {1'b0, i_phase[31:24]} - {1'b0, i_duty_threshold};
  assign o_square_data   = (sub_result[8]) ? 8'h7F : 8'h80;
  assign o_triangle_data = (i_phase[31]) ? {i_phase[30], ~i_phase[29:24], 1'b0} : {~i_phase[30], i_phase[29:24], 1'b0};
  assign o_sawtooth_data = {~i_phase[31], i_phase[30:24]};
  assign o_ecg_data      = ecg_data;

endmodule