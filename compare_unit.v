module compare_unit(

    input  [7:0] A,
    input  [7:0] B,

    output reg [7:0] Result,
    output reg Carry,
    output reg Overflow

);

reg [8:0] temp;

always @(*) begin

    // Default values
    Result   = 8'd0;
    Carry    = 1'b0;
    Overflow = 1'b0;
    temp      = 9'd0;

    // Compare (A - B)
    temp      = A - B;
    Result    = temp[7:0];
    Carry     = temp[8];
    Overflow  = (A[7] ^ B[7]) & (A[7] ^ Result[7]);

end

endmodule