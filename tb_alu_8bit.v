`timescale 1ns/1ps

module tb_alu_8bit;

    // Inputs
    reg [7:0] A;
    reg [7:0] B;
    reg       Cin;
    reg [3:0] ALU_Sel;

    // Outputs
    wire [7:0] Result;
    wire Carry;
    wire Zero;
    wire Negative;
    wire Overflow;

    // Biến đếm tổng quan
    integer pass_count = 0;
    integer fail_count = 0;
    integer test_num   = 0;

    // Instantiate DUT 
    Alu_8bit uut (
        .A(A),
        .B(B),
        .Cin(Cin),
        .ALU_Sel(ALU_Sel),
        .Result(Result),
        .Carry(Carry),
        .Zero(Zero),
        .Negative(Negative),
        .Overflow(Overflow)
    );

	//initial begin
   	  //  $sdf_annotate("Alu_8bit.nom_tt_025C_1v80.sdf", uut);
	//end

    // =========================================================================
    // TASK KIỂM TRA TỰ ĐỘNG (CHECK TASK)
    // =========================================================================
    task check_test;
    input [7:0] exp_res;
    input exp_C, exp_Z, exp_N, exp_V;
    input [8*12:1] op_name;

    begin
        #1;
        test_num = test_num + 1;

        if (Result === exp_res &&
            Carry === exp_C &&
            Zero === exp_Z &&
            Negative === exp_N &&
            Overflow === exp_V) begin

            // Arithmetic Operations
            if (ALU_Sel <= 4'b0011)
                $display("TC%02d %-8s | Sel=%b | A=%3d | B=%3d | Cin=%b | Result=%3d | C=%b Z=%b N=%b V=%b | PASS",
                         test_num, op_name, ALU_Sel,
                         A, B, Cin, Result,
                         Carry, Zero, Negative, Overflow);

            // Logic / Shift / Compare
            else
                $display("TC%02d %-8s | Sel=%b | A=%02h | B=%02h | Cin=%b | Result=%02h | C=%b Z=%b N=%b V=%b | PASS",
                         test_num, op_name, ALU_Sel,
                         A, B, Cin, Result,
                         Carry, Zero, Negative, Overflow);

            pass_count = pass_count + 1;

        end
        else begin

            // Arithmetic Operations
            if (ALU_Sel <= 4'b0011)
                $display("TC%02d %-8s | Sel=%b | A=%3d | B=%3d | Cin=%b | Result=%3d (Exp=%3d) | C=%b Z=%b N=%b V=%b | FAIL",
                         test_num, op_name, ALU_Sel,
                         A, B, Cin, Result, exp_res,
                         Carry, Zero, Negative, Overflow);

            // Logic / Shift / Compare
            else
                $display("TC%02d %-8s | Sel=%b | A=%02h | B=%02h | Cin=%b | Result=%02h (Exp=%02h) | C=%b Z=%b N=%b V=%b | FAIL",
                         test_num, op_name, ALU_Sel,
                         A, B, Cin, Result, exp_res,
                         Carry, Zero, Negative, Overflow);

            $display("Expected Flags: C=%b Z=%b N=%b V=%b",
                     exp_C, exp_Z, exp_N, exp_V);

            fail_count = fail_count + 1;

        end
    end
endtask

    // =========================================================================
    // MAIN TEST PROCESS
    // =========================================================================
    initial begin
        $dumpfile("dump.vcd");
        $dumpvars(0, tb_alu_8bit);

        $display("\n=========================================================================================");
        $display("                                 START ALU 8-BIT SIMULATION");
        $display("=========================================================================================\n");

        //==========================================================
        // Arithmetic Operations
        //==========================================================

        // TC1 : ADD (20 + 15 = 35)
        A = 8'd20;  B = 8'd15;  Cin = 0; ALU_Sel = 4'b0000;
        check_test(8'd35, 0, 0, 0, 0, "ADD"); #9;

        // TC2 : ADC (20 + 15 + 1 = 36)
        A = 8'd20;  B = 8'd15;  Cin = 1; ALU_Sel = 4'b0001;
        check_test(8'd36, 0, 0, 0, 0, "ADC"); #9;

        // TC3 : SUB (20 - 15 = 5)
        A = 8'd20;  B = 8'd15;  Cin = 0; ALU_Sel = 4'b0010;
        check_test(8'd5, 0, 0, 0, 0, "SUB"); #9;

        // TC4 : SBC (20 - 15 - 1 = 4)
        A = 8'd20;  B = 8'd15;  Cin = 1; ALU_Sel = 4'b0011;
        check_test(8'd4, 0, 0, 0, 0, "SBC"); #9;

        //==========================================================
        // Logic Operations
        //==========================================================

        // TC5 : AND (F0 & 0F = 00)
        A = 8'hF0;  B = 8'h0F;  Cin = 0; ALU_Sel = 4'b0100;
        check_test(8'h00, 0, 1, 0, 0, "AND"); #9;

        // TC6 : OR (F0 | 0F = FF)
        A = 8'hF0;  B = 8'h0F;  Cin = 0; ALU_Sel = 4'b0101;
        check_test(8'hFF, 0, 0, 1, 0, "OR"); #9;

        // TC7 : XOR (AA ^ 55 = FF)
        A = 8'hAA;  B = 8'h55;  Cin = 0; ALU_Sel = 4'b0110;
        check_test(8'hFF, 0, 0, 1, 0, "XOR"); #9;

        // TC8 : NOT (~0F = F0)
        A = 8'h0F;  B = 8'h00;  Cin = 0; ALU_Sel = 4'b0111;
        check_test(8'hF0, 0, 0, 1, 0, "NOT"); #9;

        // TC9 : NAND (~(F0 & 0F) = FF)
        A = 8'hF0;  B = 8'h0F;  Cin = 0; ALU_Sel = 4'b1000;
        check_test(8'hFF, 0, 0, 1, 0, "NAND"); #9;

        // TC10 : NOR (~(F0 | 0F) = 00)
        A = 8'hF0;  B = 8'h0F;  Cin = 0; ALU_Sel = 4'b1001;
        check_test(8'h00, 0, 1, 0, 0, "NOR"); #9;

        // TC11 : XNOR (~(AA ^ 55) = 00)
        A = 8'hAA;  B = 8'h55;  Cin = 0; ALU_Sel = 4'b1010;
        check_test(8'h00, 0, 1, 0, 0, "XNOR"); #9;

        //==========================================================
        // Shift / Rotate Operations
        //==========================================================

        // TC12 : Shift Left (81 << 1 = 02, Carry=1)
        A = 8'h81;  B = 8'h00;  Cin = 0; ALU_Sel = 4'b1011;
        check_test(8'h02, 1, 0, 0, 0, "SHL"); #9;

        // TC13 : Shift Right (81 >> 1 = 40, Carry=1)
        A = 8'h81;  B = 8'h00;  Cin = 0; ALU_Sel = 4'b1100;
        check_test(8'h40, 1, 0, 0, 0, "SHR"); #9;

        // TC14 : Rotate Left (ROL 81 = 03)
        A = 8'h81;  B = 8'h00;  Cin = 0; ALU_Sel = 4'b1101;
        check_test(8'h03, 1, 0, 0, 0, "ROL"); #9;

        // TC15 : Rotate Right (ROR 81 = C0)
        A = 8'h81;  B = 8'h00;  Cin = 0; ALU_Sel = 4'b1110;
        check_test(8'hC0, 1, 0, 1, 0, "ROR"); #9;

        //==========================================================
        // Compare Operations
        //==========================================================

        // TC16 : CMP (A = B) -> 20 - 20 = 0 (Zero=1)
        A = 8'd20;  B = 8'd20;  Cin = 0; ALU_Sel = 4'b1111;
        check_test(8'd0, 0, 1, 0, 0, "CMP_EQ"); #9;

        // TC17 : CMP (A < B) -> 20 - 25 = -5 (Negative=1, Carry/Borrow=1)
        A = 8'd20;  B = 8'd25;  Cin = 0; ALU_Sel = 4'b1111;
        check_test(8'd251, 1, 0, 1, 0, "CMP_LT"); #9;

        // TC18 : CMP (A > B) -> 25 - 20 = 5
        A = 8'd25;  B = 8'd20;  Cin = 0; ALU_Sel = 4'b1111;
        check_test(8'd5, 0, 0, 0, 0, "CMP_GT"); #9;

        //==========================================================
        // Flag Verification
        //==========================================================

        // TC19 : Carry Flag (255 + 1 = 0, Carry=1, Zero=1)
        A = 8'd255; B = 8'd1;   Cin = 0; ALU_Sel = 4'b0000;
        check_test(8'd0, 1, 1, 0, 0, "FLAG_C"); #9;

        // TC20 : Zero Flag (15 - 15 = 0, Zero=1)
        A = 8'd15;  B = 8'd15;  Cin = 0; ALU_Sel = 4'b0010;
        check_test(8'd0, 0, 1, 0, 0, "FLAG_Z"); #9;

        // TC21 : Negative Flag (5 - 20 = -15 = 241, Negative=1)
        A = 8'd5;   B = 8'd20;  Cin = 0; ALU_Sel = 4'b0010; 
        check_test(8'd241, 1, 0, 1, 0, "FLAG_N"); #9;

        // TC22 : Overflow Flag (127 + 1 = 128 / -128, Overflow=1, Negative=1)
        A = 8'd127; B = 8'd1;   Cin = 0; ALU_Sel = 4'b0000;
        check_test(8'd128, 0, 0, 1, 1, "FLAG_V"); #9;

        //==========================================================
        // TỔNG KẾT BÁO CÁO MÔ PHỎNG
        //==========================================================
        #10;
         $display("==============================================================");
		   $display("                 SIMULATION SUMMARY");
			$display("==============================================================");
			$display("Total Test Cases : %0d", test_num);
			$display("PASS             : %0d", pass_count);
			$display("FAIL             : %0d", fail_count);

			if (fail_count == 0)
				$display("ALL TESTS PASSED");
			else
				$display("SOME TESTS FAILED");

			$display("==============================================================");

			$finish;
    end

endmodule