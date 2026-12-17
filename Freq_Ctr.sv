module Freq_Ctr (
    input  logic        clk,
    input  logic        reset,
    input  logic        BOOT,
    output logic [31:0] fcw
);
    localparam int DEBOUNCE_CYCLES = 240_000;

    logic [2:0] state;
    logic boot_sync1;
    logic boot_sync2;
    logic boot_state;
    logic [$clog2(DEBOUNCE_CYCLES) - 1:0] debounce_count;

    always_ff @(posedge clk) begin
        if (reset) begin
            state          <= 3'b000;
            boot_sync1     <= 1'b1;
            boot_sync2     <= 1'b1;
            boot_state     <= 1'b1;
            debounce_count <= '0;
        end else begin
            boot_sync1 <= BOOT; // BOOT value on this clock edge
            boot_sync2 <= boot_sync1; // boot_sync1's previous value

            if (boot_sync2 == boot_state) begin
                debounce_count <= '0;
            end else if (debounce_count == DEBOUNCE_CYCLES - 1) begin
                debounce_count <= '0;
                boot_state <= boot_sync2;

                if (boot_state && !boot_sync2)
                    state <= state + 1'b1;
            end else begin
                debounce_count <= debounce_count + 1'b1;
            end
        end
    end

    always_comb begin
        case (count)
            3'b000: fcw = 32'd0; // 0 Hz
            3'b001: fcw = 32'd357914; // 1 kHz
            3'b010: fcw = 32'd1789570; // 5 kHz
            3'b011: fcw = 32'd3579139; // 10 kHz
            3'b100: fcw = 32'd17895697; // 50 kHz
            3'b101: fcw = 32'd35791394; // 100 kHz
            3'b110: fcw = 32'd178956971; // 500 kHz
            3'b111: fcw = 32'd357913941; // 1 MHz
            default: fcw = 32'd0; // 0 Hz
        endcase
    end
endmodule
