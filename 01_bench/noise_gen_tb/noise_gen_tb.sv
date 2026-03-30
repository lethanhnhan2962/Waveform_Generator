`timescale 1ns/1ps

module noise_gen_tb;

  logic        tb_clk;
  logic        tb_rst_n;
  logic [5:0]  tb_noise_data;

  // =======================
  // DUT
  // =======================
  noise_gen dut (
    .i_clk       (tb_clk),
    .i_rst_n     (tb_rst_n),
    .o_noise_data(tb_noise_data)
  );

  // Clock 50 MHz
  always #10 tb_clk = ~tb_clk;

  // ===================================
  // MAIN TEST
  // ===================================
  initial begin
    $dumpfile("noise_gen_tb.vcd");
    $dumpvars(0, noise_gen_tb);
    tb_clk = 0;
    tb_rst_n = 0;

    #100;
    tb_rst_n = 1;
    #1_000_000;

    $display("=== NOISE GEN TEST DONE ===");
    $finish;
  end

endmodule

