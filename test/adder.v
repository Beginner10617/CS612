`timescale 1ns/1ps

module test_adder;
  reg [5:0] a;
  reg [5:0] b;
  reg [2:0] c;

  wire [5:0] s;

  adder dut(
    .a(a),
    .b(b),
    .c(c),
    .s(s)
  );

  task test;
    input [5:0] t_a;
    input [5:0] t_b;
    input [2:0] t_c;

    reg [5:0] expected_sum;

    begin
      expected_sum[1:0] = t_a[1:0] + t_b[1:0] + t_c[0];
      expected_sum[3:2] = t_a[3:2] + t_b[3:2] + t_c[1];
      expected_sum[5:4] = t_a[5:4] + t_b[5:4] + t_c[2];

      // applying inputs
      a = t_a;
      b = t_b;
      c = t_c;
      
      #1;

      //check outputs
      if (s !== expected_sum) begin
            $display("FAIL");
            $display("a      = %b", t_a);
            $display("b      = %b", t_b);
            $display("c      = %b", t_c);
            $display("got    = %b", s);
            $display("expect = %b", expected_sum);
        end
        else begin
            $display("PASS");
            $display("a      = %b", t_a);
            $display("b      = %b", t_b);
            $display("c      = %b", t_c);
            $display("got    = %b", s);
            $display("expect = %b", expected_sum);
        end
    end
endtask

    initial begin
        $dumpfile("adder.vcd");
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
