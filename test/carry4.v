`timescale 1ns/1ps

module test_carry4;

    reg        CI;
    reg        CYINIT;
    reg  [3:0] DI;
    reg  [3:0] S;

    wire [3:0] O;
    wire [3:0] CO;

    CARRY4 dut (
        .CI(CI),
        .CYINIT(CYINIT),
        .DI(DI),
        .S(S),
        .O(O),
        .CO(CO)
    );

    task test;
        input        t_ci;
        input        t_cyinit;
        input [3:0]  t_di;
        input [3:0]  t_s;

        reg [4:0] expected_co;
        reg [3:0] expected_o;
        integer i;

        begin
            CI     = t_ci;
            CYINIT = t_cyinit;
            DI     = t_di;
            S      = t_s;

            #1;

            expected_co[0] = CI | CYINIT;

            for (i = 0; i < 4; i = i + 1) begin
                expected_o[i] = S[i] ^ expected_co[i];

                if (S[i])
                    expected_co[i+1] = expected_co[i];
                else
                    expected_co[i+1] = DI[i];
            end

            if (O !== expected_o || CO !== expected_co[4:1]) begin
                $display("FAIL: CI=%b CYINIT=%b DI=%b S=%b",
                         CI, CYINIT, DI, S);
                $display("      Expected O=%b CO=%b",
                         expected_o, expected_co[4:1]);
                $display("      Got      O=%b CO=%b",
                         O, CO);
            end
            else begin
                $display("PASS: CI=%b CYINIT=%b DI=%b S=%b -> O=%b CO=%b",
                         CI, CYINIT, DI, S, O, CO);
            end
        end
    endtask

    initial begin
        $dumpfile("carry4.vcd");
        $dumpvars(0, test_carry4);

        // No initial carry
        test(0, 0, 4'b0000, 4'b0000);

        // Generate carry at bit 0
        test(0, 0, 4'b0001, 4'b0000);

        // Propagate carry through all four bits
        test(1, 0, 4'b0000, 4'b1111);

        // Carry generated at bit 0 and propagated
        test(0, 0, 4'b0001, 4'b1110);

        // Mixed propagation/generation
        test(1, 0, 4'b1010, 4'b0101);

        // CYINIT as initial carry
        test(0, 1, 4'b0000, 4'b1111);

        // CI and CYINIT both asserted
        test(1, 1, 4'b0000, 4'b1111);

        // Random tests
        repeat (20) begin
            test(
                $random,
                $random,
                $random,
                $random
            );
        end

        $display("Tests complete.");
        $finish;
    end

endmodule
