`timescale 1ns/1ps

module lut6_2_tb;

    reg I0, I1, I2, I3, I4, I5;
    wire O5, O6;

    integer i;
    integer errors;

    LUT6_2 #(
        .INIT(64'hAAAAAAAAAAAAAAAA)
    ) dut (
        .I0(I0),
        .I1(I1),
        .I2(I2),
        .I3(I3),
        .I4(I4),
        .I5(I5),
        .O5(O5),
        .O6(O6)
    );

    initial begin
        $dumpfile("lut6_2.vcd");
        $dumpvars(0, lut6_2_tb);

        errors = 0;

        // Test all 64 possible input combinations
        for (i = 0; i < 64; i = i + 1) begin
            {I5, I4, I3, I2, I1, I0} = i;
            #1;

            if (O5 !== I0) begin
                $display(
                    "ERROR O5: inputs=%b%b%b%b%b%b O5=%b expected=%b",
                    I5, I4, I3, I2, I1, I0,
                    O5, I0
                );
                errors = errors + 1;
            end

            if (O6 !== I0) begin
                $display(
                    "ERROR O6: inputs=%b%b%b%b%b%b O6=%b expected=%b",
                    I5, I4, I3, I2, I1, I0,
                    O6, I0
                );
                errors = errors + 1;
            end

            $display(
                "I=%b%b%b%b%b%b  O5=%b O6=%b",
                I5, I4, I3, I2, I1, I0,
                O5, O6
            );
        end

        if (errors == 0)
            $display("\nTEST PASSED!");
        else
            $display("\nTEST FAILED: %0d errors", errors);

        $finish;
    end

endmodule
