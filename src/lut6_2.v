module LUT6_2(I0, I1, I2, I3, I4, I5, O5, O6);
input I0, I1, I2, I3, I4, I5;
output O5, O6;
parameter [63:0] INIT = 64'h0000000000000000;
wire [5:0] address;
assign address = {I5, I4, I3, I2, I1, I0};
assign O5 = INIT[address[4:0]];
assign O6 = INIT[address];
endmodule
