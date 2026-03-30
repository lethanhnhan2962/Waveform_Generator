`timescale 1ns/1ps

module wave_gen_tb;

  logic        tb_clk;
  logic        tb_rst_n;
  logic [ 2:0] tb_wave_sel;
  logic        tb_inc_btn;
  logic        tb_dec_btn;
  logic [ 1:0] tb_wave_ctrl;
  logic        tb_noise_en;
  logic [15:0] tb_wave_data;

  // ================= CLOCK 50 MHz =================
  initial begin
    tb_clk = 0;
    forever #10 tb_clk = ~tb_clk; // 20ns period ? 50MHz
  end

  // ================= DUT =================
  wave_gen dut (
    .i_clk       (tb_clk),
    .i_rst_n     (tb_rst_n),
    .i_wave_sel  (tb_wave_sel),
    .i_inc_btn   (tb_inc_btn),
    .i_dec_btn   (tb_dec_btn),
    .i_wave_ctrl (tb_wave_ctrl),
    .i_noise_en  (tb_noise_en),
    .o_wave_data (tb_wave_data)
  );

  // ================= TASK =================
  task pulse_inc();
    begin
      tb_inc_btn = 1;
      #1_000;
      tb_inc_btn = 0;
      #1_000;
    end
  endtask

  task pulse_dec();
    begin
      tb_dec_btn = 1;
      #1_000;
      tb_dec_btn = 0;
      #1_000;
    end
  endtask

  // ================= TEST =================
  initial begin
    // Init
    tb_rst_n     = 0;
    tb_wave_sel  = 3'd0;
    tb_wave_ctrl = 2'd0;
    tb_inc_btn   = 0;
    tb_dec_btn   = 0;
    tb_noise_en  = 0;

    // TESTCASE 1: Reset
    #100;   // reset 100ns
    tb_rst_n = 1;

    /* TESTCASE 2: Generate sine wave
    tb_wave_sel  = 3'd1;
    #10_000_000; // display 10ms
    */

    /* TESTCASE 3: Generate square wave
    tb_wave_sel  = 3'd2;
    #10_000_000; // display 10ms
    */

    /* TESTCASE 4: Generate triangle wave
    tb_wave_sel  = 3'd3;
    #10_000_000; // display 10ms
    */

    /* TESTCASE 5: Generate sawtooth wave
    tb_wave_sel  = 3'd4;
    #10_000_000; // display 10ms
    */

    /*TESTCASE 6: Generate ecg wave
    tb_wave_sel  = 3'd5;
    #10_000_000; // display 10ms
    */

    /* TESTCASE 7: Sweep frequency 1-10 kHz 
    tb_wave_sel  = 3'd1;   // sine
    tb_wave_ctrl = 2'b01;  // freq control
    for (int f = 1; f <= 10; f++) begin
      repeat (20)   pulse_inc();
      repeat (10-f) pulse_dec();
      #1_000_000;  // 1ms
    end
    */

    /* TESTCASE 8: Sweep amplitude coefficient 1-10 
    tb_wave_sel  = 3'd1;   // sine
    tb_wave_ctrl = 2'b10;  // amplitude control
    for (int a = 1; a <= 10; a++) begin
      repeat (20)   pulse_inc();
      repeat (10-a) pulse_dec();
      #1_000_000;  // 1ms
    end
    */

    /* TESTCASE 9: Sweep duty cycle 10-90% 
    tb_wave_sel  = 3'd2;   // square
    tb_wave_ctrl = 2'b11;  // duty cycle control
    for (int d = 1; d <= 9; d++) begin
      repeat (20)  pulse_inc();
      repeat (9-d) pulse_dec();
      #2_000_000;  // 2ms
    end
    */

    // TESTCASE 10: Noise + display 5 waveforms
    tb_noise_en  = 1;      // noise enable

    // sine
    tb_wave_sel = 3'd1;
    #2_000_000;

    // square
    tb_wave_sel = 3'd2;
    #2_000_000;

    // triangle
    tb_wave_sel = 3'd3;
    #2_000_000;

    // sawtooth
    tb_wave_sel = 3'd4;
    #2_000_000;

    // ecg
    tb_wave_sel = 3'd5;
    #2_000_000;

    $finish;
  end

endmodule
