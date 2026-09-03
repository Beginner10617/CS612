`timescale 1ns/1ps

module test_skip_adder;
  reg [257:0] a;
  reg [257:0] b;
  reg cin;

  wire [257:0] sum;
  wire cout;

  skip_adder dut(
    .a(a),
    .b(b),
    .cin(cin),
    .sum(sum),
    .cout(cout)
  );

  task test;
    input [257:0] t_a;
    input [257:0] t_b;
    input t_cin;

    reg [257:0] expected_sum;
    reg expected_cout;
    reg [258:0] expected;

    begin
      expected = {1'b0, t_a} + {1'b0, t_b} + t_cin;
      expected_sum  = expected[257:0];
      expected_cout = expected[258];

      // applying inputs
      a = t_a;
      b = t_b;
      cin = t_cin;
      
      #1;

      //check outputs
      if (sum !== expected_sum || cout !== expected_cout) begin
            $display("FAIL");
            $display("a      = %h", t_a);
            $display("b      = %h", t_b);
            $display("cin    = %b", t_cin);
            $display("got    = %h, %b", sum, cout);
            $display("expect = %h, %b", expected_sum, expected_cout);
        end
        else begin
            $display("PASS");
            $display("a      = %h", t_a);
            $display("b      = %h", t_b);
            $display("cin    = %b", t_cin);
            $display("got    = %h, %b", sum, cout);
            $display("expect = %h, %b", expected_sum, expected_cout);
        end
    end
endtask

    initial begin
        $dumpfile("skip_adder.vcd");
        $dumpvars(0, test_skip_adder);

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
