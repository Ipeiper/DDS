`include "Freq_Ctr.sv"
`include "Phase_Accumulator.sv"
`include "sine_lut.sv"

module top (
    input logic     clk,
    input logic     BOOT,
    output logic    _9b,    // DAC D0
    output logic    _6a,    // DAC D1
    output logic    _4a,    // DAC D2
    output logic    _2a,    // DAC D3
    output logic    _0a,    // DAC D4
    output logic    _5a,    // DAC D5
    output logic    _3b,    // DAC D6
    output logic    _49a,   // DAC D7
    output logic    _45a,   // DAC D8
    output logic    _48b,   // DAC D9
    output logic    _38b,   // DAC D10
    output logic    _41a,   // DAC D11
    output logic    _42b,   // DAC D12
    output logic    _43a,   // DAC D13
    output logic    _44b,   // DAC D14
    output logic    _46b    // DAC D15
);
    logic reset = 1'b1;
    logic [31:0] fcw;
    logic [11:0] phase;
    logic [15:0] dac_sample;

    always_ff @(posedge clk) begin
        reset <= 1'b0;
    end

    Freq_Ctr u0 (
        .clk            (clk), 
        .reset          (reset), 
        .BOOT           (BOOT), 
        .fcw            (fcw)
    );

    Phase_Accumulator u1 (
        .clk      (clk),
        .rst      (reset),
        .fcw      (fcw),
        .phase_out(phase)
    );

    sine_lut_r2r u2 (
        .clk     (clk),
        .phase   (phase),
        .r2r_out (dac_sample)
    );

    assign _9b  = dac_sample[0];
    assign _6a  = dac_sample[1];
    assign _4a  = dac_sample[2];
    assign _2a  = dac_sample[3];
    assign _0a  = dac_sample[4];
    assign _5a  = dac_sample[5];
    assign _3b  = dac_sample[6];
    assign _49a = dac_sample[7];
    assign _45a = dac_sample[8];
    assign _48b = dac_sample[9];
    assign _38b = dac_sample[10];
    assign _41a = dac_sample[11];
    assign _42b = dac_sample[12];
    assign _43a = dac_sample[13];
    assign _44b = dac_sample[14];
    assign _46b = dac_sample[15];
endmodule