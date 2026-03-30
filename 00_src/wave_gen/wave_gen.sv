module wave_gen (
  input  logic               i_clk,
  input  logic               i_rst_n,
  input  logic        [ 2:0] i_wave_sel,
  input  logic               i_inc_btn,
  input  logic               i_dec_btn,
  input  logic        [ 1:0] i_wave_ctrl,
  input  logic               i_noise_en,
  output logic signed [15:0] o_wave_data
);

  logic        inc, dec;
  logic        freq_sel, amp_sel, duty_sel;
  logic [ 3:0] wave_freq, wave_amp, wave_duty;
  logic [ 7:0] duty_threshold;
  logic [31:0] phase_step, phase;
  logic [ 7:0] sine_data, square_data, triangle_data, sawtooth_data, ecg_data;
  logic [ 7:0] mux_data;
  logic [ 8:0] ext_mux_data;
  logic [15:0] noise_data;
  logic [ 8:0] ext_noise_data;
  logic [ 8:0] mixed_data;
  logic [ 8:0] wave_data;
  logic [ 4:0] ext_wave_amp;
  logic [13:0] gained_wave_data;
  
  //================Wave Control===================
  // Instance of button detect increase
  btn_detect u_btn_detect_inc (
    .i_clk   (i_clk),
    .i_rst_n (i_rst_n),
    .i_press (i_inc_btn),
    .o_pulse (inc)
  );

  // Instance of button detect decrease
  btn_detect u_btn_detect_dec (
    .i_clk   (i_clk),
    .i_rst_n (i_rst_n),
    .i_press (i_dec_btn),
    .o_pulse (dec)
  );
  
  // Wave control select decoder
  always_comb begin
    freq_sel       = 1'b0;
	 duty_sel       = 1'b0;
	 amp_sel        = 1'b0;
    case (i_wave_ctrl)
	   2'b01: begin
		  freq_sel = 1'b1;
		end
		
		2'b10: begin
		  amp_sel  = 1'b1;
		end
		
		2'b11: begin
		  duty_sel = 1'b1;
		end
		
		default: begin
        freq_sel       = 1'b0;
	     duty_sel       = 1'b0;
	     amp_sel        = 1'b0;
		end
    endcase
  end
  
  // Instance of wave_ctrl
  wave_ctrl wave_ctrl_inst (
    .i_clk       (i_clk),
    .i_rst_n     (i_rst_n),
    .i_inc       (inc),
    .i_dec       (dec),
    .i_freq_sel  (freq_sel),
    .i_amp_sel   (amp_sel),
    .i_duty_sel  (duty_sel),
    .o_wave_freq (wave_freq),
    .o_wave_amp  (wave_amp),
    .o_wave_duty (wave_duty)
  );
  
  // Duty cycle threshold decoder
  always_comb begin
    case (wave_duty)
	   4'd1:    duty_threshold = 8'h1A;  // 10%
      4'd2:    duty_threshold = 8'h33;  // 20%
      4'd3:    duty_threshold = 8'h4D;  // 30%
      4'd4:    duty_threshold = 8'h66;  // 40%
      4'd5:    duty_threshold = 8'h80;  // 50%
      4'd6:    duty_threshold = 8'h9A;  // 60%
      4'd7:    duty_threshold = 8'hB3;  // 70%
      4'd8:    duty_threshold = 8'hCD;  // 80%
      4'd9:    duty_threshold = 8'hE6;  // 90%
      default: duty_threshold = 8'h80;  // 50%
    endcase
  end
  
  // Phase step decoder
  always_comb begin
    case (wave_freq)
	   4'd1:    phase_step = 32'h0001_4F8B;  //  1kHz
      4'd2:    phase_step = 32'h0002_9F17;  //  2kHz
      4'd3:    phase_step = 32'h0003_EEA2;  //  3kHz
      4'd4:    phase_step = 32'h0005_3E2D;  //  4kHz
      4'd5:    phase_step = 32'h0006_8DB9;  //  5kHz
      4'd6:    phase_step = 32'h0007_DD44;  //  6kHz
      4'd7:    phase_step = 32'h0009_2CCF;  //  7kHz
      4'd8:    phase_step = 32'h000A_7C5B;  //  8kHz
      4'd9:    phase_step = 32'h000B_CBE6;  //  9kHz
		4'd10:   phase_step = 32'h000D_1B71;  // 10kHz
      default: phase_step = 32'h0001_4F8B;  //  1kHz
    endcase
  end
  //===============================================
  
  //================Wave Generator=================
  // Instance of phase_acc
  phase_acc u_phase_acc (
    .i_clk        (i_clk),
    .i_rst_n      (i_rst_n),
    .i_phase_step (phase_step),
    .o_phase      (phase)
  );

  // Instance of lut
  lut lut_inst (
    .i_clk            (i_clk),
    .i_duty_threshold (duty_threshold),
    .i_phase          (phase),
    .o_sine_data      (sine_data),
    .o_square_data    (square_data),
    .o_triangle_data  (triangle_data),
    .o_sawtooth_data  (sawtooth_data),
    .o_ecg_data       (ecg_data)
  );
  
  // 6-to-1 MUX to select waveform
  mux6to1_8b mux6to1_8b_inst (
    .i_d0  (8'b0),
    .i_d1  (sine_data),
    .i_d2  (square_data),
    .i_d3  (triangle_data),
    .i_d4  (sawtooth_data),
    .i_d5  (ecg_data), 
    .i_sel (i_wave_sel),
    .o_y   (mux_data)
  );
    
  // Instance of noise_wave
  noise_gen noise_gen_inst (
    .i_clk            (i_clk),
    .i_rst_n          (i_rst_n),
    .o_noise_data     (noise_data)
  );

  assign ext_mux_data    = {mux_data[7], mux_data};
  assign ext_noise_data  = {{3{noise_data[15]}}, noise_data[15:10]};
  assign mixed_data      = ext_mux_data + ext_noise_data;

  // Instance of 9b 2-to-1 MUX
  mux2to1_9b mux2to1_9b_inst (
    .i_d0 (ext_mux_data),
    .i_d1 (mixed_data),
    .i_sel(i_noise_en),
    .o_y  (wave_data)
  );
  
  assign ext_wave_amp = {1'b0, wave_amp};
  
  // Amplifier
  amplifier amplifier_inst (
    .i_wave_data       (wave_data),
    .i_wave_amp        (ext_wave_amp),
    .o_gained_wave_data(gained_wave_data)
  );

  assign o_wave_data  = {{2{gained_wave_data[13]}}, gained_wave_data};
  
endmodule
