module carry_chain(
  input [5:0] a,
  input [5:0] b,
  input cin,
  output [3:0] c,
);
  assign c[0] = cin;
  wire [2:0] P;
  wire [2:0] G;
  wire P_star;

  LUT6_2 #(
    .INIT(64'h0000E8A000001248)
  ) lut_a1 (
    .I0(b[1]),
    .I1(b[0]),
    .I2(a[1]),
    .I3(a[0]),
    .I4(1'b0),
    .I5(1'b1),
    .O5(P[0]),
    .O6(G[0])
  );

  LUT6_2 #(
    .INIT(64'h0000E8A000001248)
  ) lut_a2 (
    .I0(b[3]),
    .I1(b[2]),
    .I2(a[3]),
    .I3(a[2]),
    .I4(1'b0),
    .I5(1'b1),
    .O5(P[1]),
    .O6(G[1])
  );

  LUT6_2 #(
    .INIT(64'h0000E8A000001248)
  ) lut_a3 (
    .I0(b[5]),
    .I1(b[4]),
    .I2(a[5]),
    .I3(a[4]),
    .I4(1'b0),
    .I5(1'b1),
    .O5(P[2]),
    .O6(G[2])
  );

  LUT6_2 #(
    .INIT(64'h000000000000007F)
  ) lut_b (
    .I0(P[0]),
    .I1(P[1]),
    .I2(P[2]),
    .I3(1'b0),
    .I4(1'b0),
    .I5(1'b0),
    .O5(P_star),
    .O6()
  );

  CARRY4 carry (
    .CI(cin),
    .CYINIT(1'b0),
    .DI({cin, G}),
    .S({P_star, P}),
    .O(),
    .CO(c)
  );
endmodule
