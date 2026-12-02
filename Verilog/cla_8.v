module cla_8(
    input [7:0] a,b,
    input cin,clk,SIMD_MODE,
    output [7:0] Sum,
    output Cout
);

wire C1,C2;

cla cla1(
    .a(a[3:0]),
    .b(b[3:0]),
    .cin(cin),
    .clk(clk),
    .Sum(Sum[3:0]),
    .Cout(C1)
);

assign C2 = C1 & (~SIMD_MODE);

cla cla2(
    .a(a[7:4]),
    .b(b[7:4]),
    .cin(C2),
    .clk(clk),
    .Sum(Sum[7:4]),
    .Cout(Cout)
);

endmodule