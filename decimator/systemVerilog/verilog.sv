module decimator #(
    parameter dec_fac = 4
)
(
    input  logic clkin,
    output logic clkout,
    input  logic reset,
    input  logic in,
    output logic out
);

localparam counter_width = $clog2(dec_fac);

logic [counter_width-1:0] counter;

always @(posedge clkin or posedge reset) begin
    if (reset) begin
        clkout  <= 1'b0;
        counter <= 0;
        out     <= 1'b0;
    end
    else if (counter == dec_fac-1) begin
        counter <= 0;
        clkout  <= 1'b0;
    end
    else if (counter == dec_fac/2-1) begin
        counter <= counter + 1'b1;
        clkout  <= 1'b1;
        out     <= in;
    end
    else begin
        counter <= counter + 1'b1;
    end
end

endmodule