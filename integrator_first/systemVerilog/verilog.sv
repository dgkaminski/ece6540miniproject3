//systemVerilog HDL for "ece6540miniproject3", "integrator" "systemVerilog"


module integrator_first #(
    parameter p_bits = 24
)
(
    input logic in,
    input logic clk,
    input logic reset,
    output logic [p_bits-1:0] out
);

logic [p_bits-1:0] ff_out;

always_ff @(posedge clk) begin
    if (reset)
        ff_out <= '0;
    else
        ff_out <= out;
end

assign out = in ? (ff_out + 1'b1) : (ff_out - 1'b1);

endmodule