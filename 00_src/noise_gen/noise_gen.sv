module noise_gen (
  input  logic        i_clk,
  input  logic        i_rst_n,
  output logic [15:0] o_noise_data
);

  logic        clk_1mhz;
  logic        clk_48khz;
  logic [15:0] noise_data;

  // Instance of clk_div
  clk_div u_clk_div (
    .i_clk       (i_clk),
    .i_rst_n     (i_rst_n),
    .o_clk_1mhz  (clk_1mhz),
    .o_clk_48khz (clk_48khz)
  );

  // Instance of lfsr
  lfsr u_lfsr (
    .i_clk   (clk_1mhz),
    .i_rst_n (i_rst_n),
    .o_q     (noise_data)
  );

  assign o_noise_data = noise_data;

endmodule