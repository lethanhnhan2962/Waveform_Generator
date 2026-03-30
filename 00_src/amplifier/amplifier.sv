module amplifier (
  input  logic signed [ 8:0] i_wave_data,
  input  logic signed [ 4:0] i_wave_amp,
  output logic signed [13:0] o_gained_wave_data
);
  
  booth_mul #(
    .A_WIDTH(9),
    .B_WIDTH(5)
  ) u_booth_mul (
    .i_a (i_wave_data),
    .i_b (i_wave_amp),
    .o_p (o_gained_wave_data)
  );
  
endmodule