`timescale 1 ps / 1 ps
module clock_pll (
  input wire refclk, // refclk.clk
  input wire rst, // reset.reset
  output wire outclk_0 // outclk0.clk
);

  clock_pll_0002 clock_pll_inst (
    .refclk (refclk), // refclk.clk
    .rst (rst), // reset.reset
    .outclk_0 (outclk_0) // outclk0.clk
  );
  
endmodule