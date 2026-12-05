`timescale 1ns/1ps
module tb_comparator8Bit;
    reg  [7:0] A, B;
    wire GT, EQ, LT;
    integer i, j, checked;
    integer err_s, err_u;        // errors vs signed / unsigned reference
    integer n_gt, n_eq, n_lt;
    reg sGT, sEQ, sLT;           // signed expected
    reg uGT, uEQ, uLT;           // unsigned expected

    comparator8Bit dut (
        .GT(GT), .EQ(EQ), .LT(LT),
        .A7(A[7]), .A6(A[6]), .A5(A[5]), .A4(A[4]),
        .A3(A[3]), .A2(A[2]), .A1(A[1]), .A0(A[0]),
        .B7(B[7]), .B6(B[6]), .B5(B[5]), .B4(B[4]),
        .B3(B[3]), .B2(B[2]), .B1(B[1]), .B0(B[0])
    );

    initial begin
        $dumpfile("tb_comparator8Bit.vcd");
        $dumpvars(1, tb_comparator8Bit);

        checked = 0; err_s = 0; err_u = 0;
        n_gt = 0; n_eq = 0; n_lt = 0;

        for (i = 0; i < 256; i = i + 1) begin
            for (j = 0; j < 256; j = j + 1) begin
                A = i[7:0];
                B = j[7:0];
                #10;

                sGT = ($signed(A) >  $signed(B));
                sEQ = (A == B);
                sLT = ($signed(A) <  $signed(B));
                uGT = (A > B);
                uEQ = (A == B);
                uLT = (A < B);

                if (GT === 1'b1) n_gt = n_gt + 1;
                if (EQ === 1'b1) n_eq = n_eq + 1;
                if (LT === 1'b1) n_lt = n_lt + 1;

                // Signed check (the design goal): print first 20 failures
                if ({GT, EQ, LT} !== {sGT, sEQ, sLT}) begin
                    err_s = err_s + 1;
                    if (err_s <= 20)
                        $display("SIGNED FAIL: A=%4d (%b)  B=%4d (%b)  got GT=%b EQ=%b LT=%b  expected GT=%b EQ=%b LT=%b",
                                 $signed(A), A, $signed(B), B,
                                 GT, EQ, LT, sGT, sEQ, sLT);
                end

                // Unsigned check (diagnostic only, not printed)
                if ({GT, EQ, LT} !== {uGT, uEQ, uLT})
                    err_u = err_u + 1;

                checked = checked + 1;
            end
        end

        $display("============================================");
        $display("Checked %0d vectors", checked);
        $display("Output counts: GT=%0d  EQ=%0d  LT=%0d  (expected 32640 / 256 / 32640)",
                 n_gt, n_eq, n_lt);
        $display("Errors vs SIGNED   reference: %0d", err_s);
        $display("Errors vs UNSIGNED reference: %0d", err_u);
        $display("--------------------------------------------");
        if (err_s == 0)
            $display("PASS: design is a correct SIGNED comparator");
        else if (err_u == 0)
            $display("FAIL (signed): design is a correct UNSIGNED comparator - sign bit handling missing");
        else
            $display("FAIL: design matches neither signed nor unsigned");
        $finish;
    end
endmodule