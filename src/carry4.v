module CARRY4(
  input CI, 
  input CYINIT, 
  input [3:0] DI, 
  input [3:0] S,
  output [3:0] O, 
  output [3:0] CO
);

  wire [4:0] carry;
  assign carry[0] = CI | CYINIT;

  genvar i;
  generate
    for (i = 0; i < 4; i = i + 1) begin
      // XOR OUTPUT
      assign O[i] = S[i] ^ carry[i];

      // MUX OUTPUT
      assign CO[i] = S[i] ? carry[i] : DI[i];

      // next carry
      assign carry[i+1] = CO[i];
    end
  endgenerate
endmodule
