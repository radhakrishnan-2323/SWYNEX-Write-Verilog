`timescale 1ns/1ns
// Synthesizable combinational controller (active-high reset has priority)
module controller (
    input  wire reset,
    input  wire enable,
    input  wire input_a,
    input  wire input_b,
    output reg  out
);
    always @(*) begin
        if (reset)
            out = 1'b0;
        else
            out = enable & input_a & input_b;
    end
endmodule
