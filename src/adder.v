module adder(
  input [5:0] a,
  input [5:0] b,
  input [2:0] c,
  output [5:0] s
);

  LUT6_2 #(
    .INIT(64'hA596965ACC3333CC)
  ) lut_c1 (
    .I0(b[1]),
    .I1(b[0]),
    .I2(a[1]),
    .I3(a[0]),
    .I4(c[0]),
    .I5(1'b1),
    .O5(s[0]),
    .O6(s[1])
  );

  LUT6_2 #(
    .INIT(64'hA596965ACC3333CC)
  ) lut_c2 (
    .I0(b[3]),
    .I1(b[2]),
    .I2(a[3]),
    .I3(a[2]),
    .I4(c[1]),
    .I5(1'b1),
    .O5(s[2]),
    .O6(s[3])
  );

  LUT6_2 #(
    .INIT(64'hA596965ACC3333CC)
  ) lut_c1 (
    .I0(b[5]),
    .I1(b[4]),
    .I2(a[5]),
    .I3(a[4]),
    .I4(c[2]),
    .I5(1'b1),
    .O5(s[4]),
    .O6(s[5])
  );

endmodule
