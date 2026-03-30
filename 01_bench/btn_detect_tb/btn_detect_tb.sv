`timescale 1ns/1ps

module btn_detect_tb;

  logic tb_clk;
  logic tb_rst_n;
  logic tb_press;
  logic tb_pulse;

  // ============ CLOCK 50MHz ============
  initial begin
    tb_clk = 0;
    forever #10 tb_clk = ~tb_clk; // 20ns ? 50MHz
  end

  // ============ DUT ============
  btn_detect dut (
    .i_clk   (tb_clk),
    .i_rst_n (tb_rst_n),
    .i_press (tb_press),
    .o_pulse (tb_pulse)
  );

  // ============ TEST ============
  initial begin
    // init
    tb_rst_n = 0;
    tb_press = 0;

    // reset
    #100;
    tb_rst_n = 1;

    // press and release
    tb_press = 1;
    #100;
    tb_press = 0;
    #100;

    $finish;
  end

endmodule
