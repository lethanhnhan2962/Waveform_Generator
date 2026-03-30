`timescale 1ns/1ps

module wave_ctrl_tb;

  logic tb_clk;
  logic tb_rst_n;
  logic tb_inc;
  logic tb_dec;
  logic tb_freq_sel;
  logic tb_amp_sel;
  logic tb_duty_sel;
  logic [3:0] tb_wave_freq;
  logic [3:0] tb_wave_amp;
  logic [3:0] tb_wave_duty;

  // ================= DUT =================
  wave_ctrl dut (
    .i_clk       (tb_clk),
    .i_rst_n     (tb_rst_n),
    .i_inc       (tb_inc),
    .i_dec       (tb_dec),
    .i_freq_sel  (tb_freq_sel),
    .i_amp_sel   (tb_amp_sel),
    .i_duty_sel  (tb_duty_sel),
    .o_wave_freq (tb_wave_freq),
    .o_wave_amp  (tb_wave_amp),
    .o_wave_duty (tb_wave_duty)
  );

  // ================= CLOCK GENERATION =================
  initial tb_clk = 0;
  always #10 tb_clk = ~tb_clk; // T = 20 ns (f = 50MHz)

  // ================= TASKS =================

  // Press increment button once
  task press_inc();
    tb_inc = 1;
    #20;
    tb_inc = 0;
    #20;
  endtask

  // Press decrement button once
  task press_dec();
    tb_dec = 1;
    #20;
    tb_dec = 0;
    #20;
  endtask

  // Press increment N times
  task press_inc_n(input int n);
    repeat (n) press_inc();
  endtask

  // Press decrement N times
  task press_dec_n(input int n);
    repeat (n) press_dec();
  endtask

  // ================= TEST SEQUENCE =================
  initial begin
    // Dump waveform
    $dumpfile("wave_ctrl_tb.vcd");
    $dumpvars(0, wave_ctrl_tb);

    // Initial values
    tb_clk      = 0;
    tb_rst_n    = 1;
    tb_inc      = 0;
    tb_dec      = 0;
    tb_freq_sel = 0;
    tb_amp_sel  = 0;
    tb_duty_sel = 0;

    // Reset sequence
    tb_rst_n = 0;
    #100;
    tb_rst_n = 1;

    // =============================================
    // TEST FREQUENCY CONTROL
    // =============================================
    tb_freq_sel = 1;
    press_inc_n(20);
    press_dec_n(20);
    tb_freq_sel = 0;

    // =============================================
    // TEST AMPLITUDE CONTROL
    // =============================================
    tb_amp_sel = 1;
    press_inc_n(20);
    press_dec_n(20);
    tb_amp_sel = 0;

    // =============================================
    // TEST DUTY CONTROL
    // =============================================
    tb_duty_sel = 1;
    press_inc_n(20);
    press_dec_n(20);
    tb_duty_sel = 0;

    // =============================================
    // END SIMULATION
    // =============================================
    #100;
    $display("\n=== TEST DONE ===");
    $finish;
  end

endmodule
