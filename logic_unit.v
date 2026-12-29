module logic_unit(

    input  [7:0] A,
    input  [7:0] B,
    input  [3:0] Sel,

    output reg [7:0] Result

);

always @(*) begin

    // Default value
    Result = 8'd0;

    case (Sel)

        4'b0100: Result = A & B;      // AND
        4'b0101: Result = A | B;      // OR
        4'b0110: Result = A ^ B;      // XOR
        4'b0111: Result = ~A;         // NOT
        4'b1000: Result = ~(A & B);   // NAND
        4'b1001: Result = ~(A | B);   // NOR
        4'b1010: Result = ~(A ^ B);   // XNOR

        default: Result = 8'd0;

    endcase

end

endmodule