//systemVerilog HDL for "ece6540miniproject3", "comb" "systemVerilog"


module comb2_gain #(
    parameter p_bits = 24
)
(
    input  logic [p_bits-1:0] in,
    input  logic clk,
    input  logic reset,
    output logic [p_bits-1:0] out
);

logic [p_bits-1:0] ff_out;

always_ff @(posedge clk) begin
    if (reset) begin
        ff_out <= '0;
        out <= '0;
    end
    else begin
        ff_out <= in;
        out <= (in - ff_out) <<< 7;
    end
end

endmodule