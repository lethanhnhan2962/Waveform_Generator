`timescale 1ns/1ps

module amplifier_tb;

  logic        tb_clk;
  logic        tb_rst_n;
  logic [31:0] tb_phase_step;
  logic [ 3:0] tb_wave_amp;
  logic [ 7:0] tb_wave_data;
  logic [13:0] tb_gained_wave;

  localparam logic [31:0] STEP_1KHZ  = 32'd85899;

  // Clock 50 MHz
  initial begin
    tb_clk = 0;
    forever #10 tb_clk = ~tb_clk;
  end

  logic [31:0] phase;

  // --- DUT: phase_acc ---
  phase_acc phase_acc_dut (
    .i_clk        (tb_clk),
    .i_rst_n      (tb_rst_n),
    .i_phase_step (tb_phase_step),
    .o_phase      (phase)
  );

  assign tb_wave_data = phase[31:24];

  // --- DUT: amplifier ---
  amplifier amplifier_dut (
    .i_wave_data        ({1'b0, tb_wave_data}),
    .i_wave_amp         ({1'b0, tb_wave_amp}),
    .o_gained_wave_data (tb_gained_wave)
  );

  // --- TASK test ---
  task run_amp_case(input int amp);
    begin
      tb_wave_amp = amp[3:0];
      $display(">>> TEST: AMP = %0d --- RUN 1 cycle (1ms)", amp);
      #1_000_000;
    end
  endtask

  // --- MAIN TB ---
  initial begin
    $dumpfile("amplifier_tb.vcd");
    $dumpvars(0, amplifier_tb);

    tb_rst_n      = 0;
    tb_phase_step = STEP_1KHZ;
    #20

    tb_rst_n = 1;
    for (integer amp_val = 0; amp_val <= 10; amp_val++) begin
      run_amp_case(amp_val);
    end

    $display("=== Simulation finished ===");
    $finish;
  end

endmodule