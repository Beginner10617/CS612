`timescale 1ns/1ps

module test_adder;
  reg [5:0] a;
  reg [5:0] b;
  reg cin;

  wire [3:0] c;

  carry_chain dut(
    .a(a),
    .b(b),
    .cin(cin),
    .c(c)
  );

  task test;
    input [5:0] t_a;
    input [5:0] t_b;
    input t_cin;

    reg [3:0] expected_c;
    reg [2:0] tmp;

    begin

      tmp = {1'b0, t_a[1:0]} + {1'b0, t_b[1:0]} + t_cin;
      expected_c[0] = tmp[2];

      tmp = {1'b0, t_a[3:2]} + {1'b0, t_b[3:2]} + expected_c[0];
      expected_c[1] = tmp[2];

      tmp = {1'b0, t_a[5:4]} + {1'b0, t_b[5:4]} + expected_c[1];
      expected_c[2] = tmp[2];
      expected_c[3] = tmp[2];

      // applying inputs
      a = t_a;
      b = t_b;
      cin = t_cin;
      
      #1;

      //check outputs
      if (c !== expected_c) begin
            $display("FAIL");
            $display("a      = %b", t_a);
            $display("b      = %b", t_b);
            $display("cin    = %b", t_cin);
            $display("got    = %b", c);
            $display("expect = %b", expected_c);
        end
        else begin
            $display("PASS");
            $display("a      = %b", t_a);
            $display("b      = %b", t_b);
            $display("cin    = %b", t_cin);
            $display("got    = %b", c);
            $display("expect = %b", expected_c);
        end
    end
endtask

    initial begin
        $dumpfile("carry_chain.vcd");
        $dumpvars(0, test_adder);

        repeat (20) begin
            test(
                $random,
                $random,
                $random
            );
        end

        $display("Tests complete.");
        $finish;
    end



endmodule
