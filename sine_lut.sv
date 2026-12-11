module sine_lut_r2r #(
    parameter int PHASE_W = 12,
    parameter int DATA_W  = 16
) (
    input  logic                 clk,
    input  logic [PHASE_W - 1:0] phase,
    output logic [DATA_W - 1:0]  r2r_out
);

    localparam int LUT_DEPTH = 1 << (PHASE_W - 2); // how many values are stored
    localparam int ADDR_W = PHASE_W - 2; // max number of hex digits each value takes

    logic [DATA_W - 2:0] quarter_rom [0:LUT_DEPTH - 1];
    logic [1:0]          quad;
    logic [ADDR_W - 1:0] raw_idx;
    logic [ADDR_W - 1:0] addr;
    logic [DATA_W - 1:0] mag;
    logic [DATA_W - 1:0] mid_scale;

    initial begin
        $readmemh("sine_quarter.mem", quarter_rom);
    end

    assign quad = phase[PHASE_W - 1:PHASE_W - 2];
    assign raw_idx = phase[PHASE_W-3 : 0];
    assign addr = quad[0] ? ~raw_idx : raw_idx;
    assign mag = {1'b0, quarter_rom[addr]};
    assign mid_scale = DATA_W'(1) << (DATA_W - 1);

    always_ff @(posedge clk) begin
        r2r_out <= quad[1] ? mid_scale - mag : mid_scale + mag;
    end
endmodule