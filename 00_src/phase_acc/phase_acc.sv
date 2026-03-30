module phase_acc (
  input  logic        i_clk,
  input  logic        i_rst_n,
  input  logic [31:0] i_phase_step,
  output logic [31:0] o_phase
);
  
  logic [31:0] phase_reg;
  logic [31:0] phase_next;
  
  assign phase_next = phase_reg + i_phase_step;
  
  always_ff @(posedge i_clk or negedge i_rst_n) begin
    if (!i_rst_n) begin
	   phase_reg <= 32'b0;
    end else begin
	   phase_reg <= phase_next;
	 end
  end

  assign o_phase = phase_reg;
  
endmodule