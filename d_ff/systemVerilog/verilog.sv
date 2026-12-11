//systemVerilog HDL for "ece6540miniproject3", "d_ff" "systemVerilog"


module d_ff #(
    parameter p_bits = 32
)
(
    input  logic [p_bits-1:0] in,
    input  logic clk,
    input  logic reset,
    output logic [p_bits-1:0] out
);

always_ff @(posedge clk) begin
    if (reset)
        out <= '0;
    else
        out <= in;
end

endmodule
