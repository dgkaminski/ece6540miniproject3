//systemVerilog HDL for "ece6540miniproject3", "fir" "systemVerilog"


module fir
(
	input  logic						   clk,
	input  logic						   reset,
	input  logic signed [24-1:0]  data_in,
	output logic signed [24-1:0]  data_out
);

	localparam int BIT_WIDTH = 24;
	localparam int NUM_TAPS = 53;

	localparam signed [BIT_WIDTH-1:0] COEFFS [NUM_TAPS] = '{
       2982,     7000,   -11204,
     -65948,   -98387,   -34969,
      52642,    20092,   -66486,
     -14403,    86670,     1181,
    -114323,    22955,   147143,
     -64128,  -182956,   130899,
     218976,  -238448,  -251944,
     423499,   278525,  -820115,
    -295808,  2646230,  4496109,
    2646230,  -295808,  -820115,
     278525,   423499,  -251944,
    -238448,   218976,   130899,
    -182956,   -64128,   147143,
      22955,  -114323,     1181,
      86670,   -14403,   -66486,
      20092,    52642,   -34969,
     -98387,   -65948,   -11204,
       7000,     2982
	};

	localparam ACCUMULATOR_WIDTH = 2*BIT_WIDTH + $clog2(NUM_TAPS);
	localparam PRODUCT_WIDTH = 2*BIT_WIDTH;

	logic signed [BIT_WIDTH-1:0] delay_line [NUM_TAPS-1];

	always_ff @(posedge clk or posedge reset) begin
		if (reset) begin
			for (int i = 0; i < NUM_TAPS-1; i++) begin
				delay_line[i] <= '0;
			end
		end
		else begin
			delay_line[0] <= data_in;
			for (int i = 0; i < NUM_TAPS-2; i++) begin
				delay_line[i+1] <= delay_line[i];
			end
		end
	end

	logic signed [PRODUCT_WIDTH-1:0] products [NUM_TAPS];
	logic signed [ACCUMULATOR_WIDTH-1:0] output_full;

	always_comb begin
		output_full = '0;
		products[0] = data_in * COEFFS[0];
		output_full = output_full + products[0];
		for (int i = 0; i < NUM_TAPS-1; i++) begin
			products[i+1] = delay_line[i] * COEFFS[i+1];
			output_full = output_full + products[i+1];
		end
	end

	always_ff @(posedge clk or posedge reset) begin
		if (reset) 
			data_out <= '0;
		else
			data_out <=output_full >>> (BIT_WIDTH-1); 
	end

endmodule
