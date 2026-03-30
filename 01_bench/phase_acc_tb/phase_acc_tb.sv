`timescale 1ns/1ps

module phase_acc_tb;
  logic        tb_clk;
  logic        tb_rst_n;
  logic [31:0] tb_phase_step;
  logic [31:0] tb_phase;

  initial begin
    tb_clk = 0;
    forever #10 tb_clk = ~tb_clk;   // 50MHz
  end

  // Instantiate DUT
  phase_acc dut (
    .i_clk       (tb_clk),
    .i_rst_n     (tb_rst_n),
    .i_phase_step(tb_phase_step),
    .o_phase     (tb_phase)
  );

  // Localparams for step values
  localparam logic [31:0] STEP_1KHZ  = 32'd85899;   //  1KHz
  localparam logic [31:0] STEP_2KHZ  = 32'd171799;  //  2KHz
  localparam logic [31:0] STEP_3KHZ  = 32'd257698;  //  3KHz
  localparam logic [31:0] STEP_4KHZ  = 32'd343597;  //  4KHz
  localparam logic [31:0] STEP_5KHZ  = 32'd429497;  //  5KHz
  localparam logic [31:0] STEP_6KHZ  = 32'd515396;  //  6KHz
  localparam logic [31:0] STEP_7KHZ  = 32'd601295;  //  7KHz
  localparam logic [31:0] STEP_8KHZ  = 32'd687195;  //  8KHz
  localparam logic [31:0] STEP_9KHZ  = 32'd773094;  //  9KHz
  localparam logic [31:0] STEP_10KHZ = 32'd858993;  // 10Khz

  initial begin
    $dumpfile("phase_acc_tb.vcd");
    $dumpvars(0, phase_acc_tb);

    // Reset
    $display("---Testcase 1: Reset enable---");
    tb_rst_n = 0;
    tb_phase_step = STEP_1KHZ;
    #1000;

    // 1 kHz
    $display("---Testcase 2: phase step = 1KHz ---");
    tb_rst_n = 1;
    tb_phase_step = STEP_1KHZ;
    #1_000_000;

    // 2 kHz
    $display("---Testcase 3: phase step = 2KHz ---");
    tb_phase_step = STEP_2KHZ;
    #1_000_000;

    // 3 kHz
    $display("---Testcase 4: phase step = 3KHz ---");
    tb_phase_step = STEP_3KHZ;
    #1_000_000;

    // 4 kHz
    $display("---Testcase 5: phase step = 4KHz ---");
    tb_phase_step = STEP_4KHZ;
    #1_000_000;

    // 5 kHz
    $display("---Testcase 6: phase step = 5KHz ---");
    tb_phase_step = STEP_5KHZ;
    #1_000_000;

    // 6 kHz
    $display("---Testcase 7: phase step = 6KHz ---");
    tb_phase_step = STEP_6KHZ;
    #1_000_000;

    // 7 kHz
    $display("---Testcase 8: phase step = 7KHz ---");
    tb_phase_step = STEP_7KHZ;
    #1_000_000;

    // 8 kHz
    $display("---Testcase 9: phase step = 8KHz ---");
    tb_phase_step = STEP_8KHZ;
    #1_000_000;

    // 9 kHz
    $display("---Testcase 10: phase step = 9KHz ---");
    tb_phase_step = STEP_9KHZ;
    #1_000_000;

    // 10 kHz
    $display("---Testcase 11: phase step = 10KHz ---");
    tb_phase_step = STEP_10KHZ;
    #1_000_000;

    $display("---Simulation Finished---");
    $finish;
  end

endmodule

