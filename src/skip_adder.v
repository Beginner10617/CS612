module skip_adder(a, b, cin, sum, cout);
parameter width = 258;
  input [width-1:0] a, b;
  input cin;
  output [width-1:0] sum;
  output cout;

  wire [(width/6)*4-1:0] ctemp;
  assign cout = ctemp[(width/6)*4-1];
  
  carry_chain carry_init(
    .a(a[5:0]),
    .b(b[5:0]),
    .cin(cin),
    .c(ctemp[3:0])
  );

  genvar i;

  generate for(i = 6; i < width; i = i + 6) begin;
    carry_chain carry_gen(
      .a(a[i+5:i]),
      .b(b[i+5:i]),
      .cin(ctemp[(i/6)*4-1]),
      .c(ctemp[(i/6)*4+3:(i/6)*4])
    );
  end
  endgenerate

  genvar j;

  generate for(j = 0; j < width; j = j + 6) begin
    adder adder_block(
      .a(a[j+5:j]),
      .b(b[j+5:j]),
      .c(ctemp[(j/6)*4+2:(j/6)*4]),
      .s(sum[j+5:j])
    );
  end
  endgenerate

endmodule
