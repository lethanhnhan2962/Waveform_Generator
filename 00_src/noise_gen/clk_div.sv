module clk_div (
  input  logic i_clk,
  input  logic i_rst_n,
  output logic o_clk_1mhz,
  output logic o_clk_48khz
);

  // ============================
  // 1MHz
  // ============================
  logic [7:0] cnt_1m;

  always_ff @(posedge i_clk or negedge i_rst_n) begin
    if (!i_rst_n) begin
      cnt_1m      <= 0;
      o_clk_1mhz  <= 0;
    end else begin
      if (cnt_1m == 24) begin
        cnt_1m     <= 0;
        o_clk_1mhz <= ~o_clk_1mhz;
      end else begin
        cnt_1m <= cnt_1m + 1;
      end
    end
  end

  // ============================
  // ~48 kHz
  // ============================
  logic [9:0] cnt_48k;

  always_ff @(posedge i_clk or negedge i_rst_n) begin
    if (!i_rst_n) begin
      cnt_48k     <= 0;
      o_clk_48khz <= 0;
    end else begin
      if (cnt_48k == 520) begin
        cnt_48k     <= 0;
        o_clk_48khz <= ~o_clk_48khz;
      end else begin
        cnt_48k <= cnt_48k + 1;
      end
    end
  end

endmodule