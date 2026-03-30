`timescale 1ns/1ps

module lut_tb;
  logic        tb_clk;
  logic        tb_rst_n;
  logic [ 7:0] tb_duty_threshold;
  logic [31:0] tb_phase_step;
  logic [ 7:0] tb_sine_data;
  logic [ 7:0] tb_square_data;
  logic [ 7:0] tb_triangle_data;
  logic [ 7:0] tb_sawtooth_data;
  logic [ 7:0] tb_ecg_data;

  initial begin
    tb_clk = 0;
    forever #10 tb_clk = ~tb_clk;   // 50 MHz
  end
  
  logic [31:0] phase;

  // DUT
  phase_acc phase_acc_dut (
    .i_clk       (tb_clk),
    .i_rst_n     (tb_rst_n),
    .i_phase_step(tb_phase_step),
    .o_phase     (phase)
  );

  lut lut_dut (
    .i_clk           (tb_clk),
    .i_duty_threshold(tb_duty_threshold),
    .i_phase         (phase),
    .o_sine_data     (tb_sine_data),
    .o_square_data   (tb_square_data),
    .o_triangle_data (tb_triangle_data),
    .o_sawtooth_data (tb_sawtooth_data),
    .o_ecg_data      (tb_ecg_data)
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

  // Localparams: duty cycle
  localparam logic [7:0] DUTY_10  = 8'd25;   // 10%
  localparam logic [7:0] DUTY_20  = 8'd50;   // 20%
  localparam logic [7:0] DUTY_30  = 8'd76;   // 30%
  localparam logic [7:0] DUTY_40  = 8'd101;  // 40%
  localparam logic [7:0] DUTY_50  = 8'd127;  // 50%
  localparam logic [7:0] DUTY_60  = 8'd153;  // 60%
  localparam logic [7:0] DUTY_70  = 8'd178;  // 70%
  localparam logic [7:0] DUTY_80  = 8'd204;  // 80%
  localparam logic [7:0] DUTY_90  = 8'd229;  // 90%

  // Task
  task run_case(input logic [31:0] phase_step_val, input logic [7:0] duty_val, input string name);
    integer i;
    begin
      $display("--- Running case: %s ---", name);
      tb_duty_threshold = duty_val;
      tb_phase_step     = phase_step_val;
    end
  endtask

  // Stimulus
  initial begin
    $dumpfile("lut_tb.vcd");
    $dumpvars(0, lut_tb);
    
    tb_rst_n = 0;
    run_case(STEP_1KHZ , DUTY_50,  "1 KHz, duty=50%");
    #1000;

    tb_rst_n = 1;
    run_case(STEP_1KHZ , DUTY_50,  "1 KHz, duty=50%");
    #10_000_000


    $display("--- Simulation finished ---");
    $finish;
  end

endmodule

