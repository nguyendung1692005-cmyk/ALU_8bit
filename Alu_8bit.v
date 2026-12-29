//==============================================================
// Module Name : Alu_8bit
// Description : Top module of 8-bit ALU
//               - Instantiate all functional units
//               - Select output based on ALU_Sel
//               - Generate status flags
//==============================================================

module Alu_8bit(

    // Inputs
    input  [7:0] A,          // Operand A
    input  [7:0] B,          // Operand B
    input        Cin,        // Carry input (used by ADC/SBC)
    input  [3:0] ALU_Sel,    // ALU Operation Select

    // Outputs
    output reg [7:0] Result, // ALU Result
    output reg Carry,         // Carry Flag
    output Zero,             // Zero Flag
    output Negative,         // Negative Flag
    output reg Overflow      // Overflow Flag

);

    //==========================================================
    // Internal wires
    //==========================================================

    // Arithmetic Unit
    wire [7:0] arithmetic_result;
    wire arithmetic_carry;
    wire arithmetic_overflow;

    // Logic Unit
    wire [7:0] logic_result;

    // Shift / Rotate Unit
    wire [7:0] shift_result;
    wire shift_carry;

    // Compare Unit
    wire [7:0] compare_result;
    wire compare_carry;
    wire compare_overflow;

    //==========================================================
    // Instantiate Arithmetic Unit
    //==========================================================

    arithmetic_unit U1(

        .A(A),
        .B(B),
        .Cin(Cin),
        .Sel(ALU_Sel),

        .Result(arithmetic_result),
        .Carry(arithmetic_carry),
        .Overflow(arithmetic_overflow)

    );

    //==========================================================
    // Instantiate Logic Unit
    //==========================================================

    logic_unit U2(

        .A(A),
        .B(B),
        .Sel(ALU_Sel),

        .Result(logic_result)

    );

    //==========================================================
    // Instantiate Shift / Rotate Unit
    //==========================================================

    shift_rotate_unit U3(

        .A(A),
        .Sel(ALU_Sel),

        .Result(shift_result),
        .Carry(shift_carry)

    );

    //==========================================================
    // Instantiate Compare Unit
    //==========================================================

    compare_unit U4(

        .A(A),
        .B(B),

        .Result(compare_result),
        .Carry(compare_carry),
        .Overflow(compare_overflow)

    );

    //==========================================================
    // Instantiate Flag Generator
    //==========================================================

    flag_generator U5(

        .Result(Result),

        .Zero(Zero),
        .Negative(Negative)

    );

    //==========================================================
    // Multiplexer
    // Select output according to ALU_Sel
    //==========================================================

    always @(*) begin

        // Default values
        Result = 8'd0;
        Carry    = 1'b0;
        Overflow = 1'b0;

        case(ALU_Sel)

            //--------------------------------------------------
            // Arithmetic Operations
            //--------------------------------------------------

            4'b0000,
            4'b0001,
            4'b0010,
            4'b0011:
            begin
                Result   = arithmetic_result;
                Carry    = arithmetic_carry;
                Overflow = arithmetic_overflow;
            end

            //--------------------------------------------------
            // Logic Operations
            //--------------------------------------------------

            4'b0100,
            4'b0101,
            4'b0110,
            4'b0111,
            4'b1000,
            4'b1001,
            4'b1010:
            begin
                Result   = logic_result;
                Carry    = 1'b0;
                Overflow = 1'b0;
            end

            //--------------------------------------------------
            // Shift / Rotate Operations
            //--------------------------------------------------

            4'b1011,
            4'b1100,
            4'b1101,
            4'b1110:
            begin
                Result   = shift_result;
                Carry    = shift_carry;
                Overflow = 1'b0;
            end

            //--------------------------------------------------
            // Compare Operation
            //--------------------------------------------------

            4'b1111:
            begin
                Result   = compare_result;
                Carry    = compare_carry;
                Overflow = compare_overflow;
            end

            //--------------------------------------------------
            // Default
            //--------------------------------------------------

            default:
            begin
                Result   = 8'b00000000;
                Carry    = 1'b0;
                Overflow = 1'b0;
            end

        endcase

    end

endmodule
