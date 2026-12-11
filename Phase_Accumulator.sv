//Phase Accumulator module
//this controls the phase of the wave from 0 to 2*pi
//the rate at which it does so can be controlled by the frequency control word

module Phase_Accumulator (
    input logic clk,
    input logic rst,
    input logic [31:0] fcw, // Frequency control word
    output logic [11:0] phase_out
);

logic [31:0] phase;

//main accumulation circuit
always_ff @(posedge clk) begin
    if (rst)
        phase<= 16'd0;
    else
    //automatically wraps around when it overflows
        phase<= phase + fcw;
end

assign phase_out = phase[31:19];
endmodule