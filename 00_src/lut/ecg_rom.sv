module ecg_rom (
    input  wire        i_clk,
    input  wire [9:0] i_addr,
    output reg  [7:0] o_ecg_data
);

    // ROM
    reg [7:0] rom [0:1023];

    // load file hex
    initial begin
        $readmemh(
        "C:/Users/LNV/Documents/Xu_Ly_Tin_Hieu_So_Voi_FPGA/DSP_LAB1/02_dump/ecg.hex",
        rom
        );
    end

    // synchronous read
    always @(posedge i_clk) begin
        o_ecg_data <= rom[i_addr];
    end

endmodule