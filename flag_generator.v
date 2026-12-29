module flag_generator(

    input  [7:0] Result,

    output Zero,
    output Negative

);

    // Zero Flag
    assign Zero = (Result == 8'd0);

    // Negative Flag (MSB of Result)
    assign Negative = Result[7];

endmodule