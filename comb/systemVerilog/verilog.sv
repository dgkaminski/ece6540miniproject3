//systemVerilog HDL for "ece6540miniproject3", "comb" "systemVerilog"


module comb #(
 parameter p_bits = 32
) 
(
   input logic [p_bits-1:0] in,
	input logic clk,
	input logic reset ,
	output logic [p_bits-1:0] out
);

logic [p_bits-1:0] ff_out;

always_ff @(posedge clk) begin
	if (reset)
		ff_out <= '0;
   else
	   ff_out <= in;
end

assign out = in-ff_out;

endmodule