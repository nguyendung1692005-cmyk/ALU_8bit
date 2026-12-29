module shift_rotate_unit(

    input  [7:0] A,
    input  [3:0] Sel,

    output reg [7:0] Result,
    output reg Carry

);

always @(*) begin

    // Default values
    Result = 8'd0;
    Carry  = 1'b0;

    case (Sel)

        // Shift Left
        4'b1011: begin
            Carry  = A[7];
            Result = A << 1;
        end

        // Shift Right
        4'b1100: begin
            Carry  = A[0];
            Result = A >> 1;
        end

        // Rotate Left
        4'b1101: begin
            Carry  = A[7];
            Result = {A[6:0], A[7]};
        end

        // Rotate Right
        4'b1110: begin
            Carry  = A[0];
            Result = {A[0], A[7:1]};
        end

        default: begin
            Result = 8'd0;
            Carry  = 1'b0;
        end

    endcase

end

endmodule