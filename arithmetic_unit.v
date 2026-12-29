module arithmetic_unit(
    input  [7:0] A,
    input  [7:0] B,
    input        Cin,
    input  [3:0] Sel,

    output reg [7:0] Result,
    output reg Carry,
    output reg Overflow
);

reg [8:0] temp;

always @(*) begin

    Result   = 8'd0;
    Carry    = 1'b0;
    Overflow = 1'b0;
    temp     = 9'd0;

    case(Sel)

        // ADD
        4'b0000: begin
            temp     = A + B;
            Result   = temp[7:0];
            Carry    = temp[8];
            Overflow = (~(A[7]^B[7])) & (A[7]^Result[7]);
        end

        // ADC
        4'b0001: begin
            temp     = A + B + Cin;
            Result   = temp[7:0];
            Carry    = temp[8];
            Overflow = (~(A[7]^B[7])) & (A[7]^Result[7]);
        end

        // SUB
        4'b0010: begin
            temp     = A - B;
            Result   = temp[7:0];
            Carry    = temp[8];
            Overflow = (A[7]^B[7]) & (A[7]^Result[7]);
        end

        // SBC
        4'b0011: begin
            temp     = A - B - Cin;
            Result   = temp[7:0];
            Carry    = temp[8];
            Overflow = (A[7]^B[7]) & (A[7]^Result[7]);
        end

        default: begin
            Result   = 8'd0;
            Carry    = 1'b0;
            Overflow = 1'b0;
        end

    endcase

end

endmodule