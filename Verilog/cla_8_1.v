`timescale 1ns / 1ps

module pg(
    input [3:0] A,B,
    output [3:0] P,G
);

assign P = A^B;
assign G = A&B;

endmodule

module carry(
    input [3:0] P,G,
    input Cin,
    output C1,C2,C3,C4
);

assign C1 = G[0]|(P[0]&Cin);
assign C2 = G[1]|(P[1]&G[0])|(P[1]&P[0]&Cin); 
assign C3 = G[2]|(P[2]&G[1])|(P[2]&P[1]&G[0])|(P[2]&P[1]&P[0]&Cin);
assign C4 = G[3]|(P[3]&G[2])|(P[3]&P[2]&G[1])|(P[3]&P[2]&P[1]&G[0])|(P[3]&P[2]&P[1]&P[0]&Cin);

endmodule

module sum(
    input [3:0] P,
    input C1,C2,C3,Cin,
    output [3:0] S
);

assign S = P^{C3,C2,C1,Cin};

endmodule

module cla_comb(
    input [3:0] A,B,
    input Cin,
    output [3:0] S,
    output Cout
);

wire [3:0] P,G;
wire C1,C2,C3,C4;

pg pg1(.A(A),.B(B),.P(P),.G(G));
carry carry1(.P(P),.G(G),.Cin(Cin),.C1(C1),.C2(C2),.C3(C3),.C4(C4));
sum sum1(.P(P),.C1(C1),.C2(C2),.C3(C3),.Cin(Cin),.S(S));

assign Cout = C4;

endmodule

module register(
    input [7:0] d,
    input clk,
    output reg [7:0] q
);

always @(posedge clk)
begin
    q <= d;
end

endmodule

module flipflop(
    input d,
    input clk,
    output reg q
);

always @(posedge clk)
begin
    q <= d;
end

endmodule

module cla8_1(
    input [7:0] a,b,
    input cin,clk,SIMD_MODE,
    output [7:0] Sum,
    output Cout
);

wire [7:0] A,B;
wire [3:0] S0,S1;
wire C0,C1,C2;

register r1(.d(a),.clk(clk),.q(A));
register r2(.d(b),.clk(clk),.q(B));

cla_comb cla1(.A(A[3:0]),.B(B[3:0]),.Cin(cin),.S(S0),.Cout(C0));

assign C1 = C0 & ~(SIMD_MODE);

cla_comb cla2(.A(A[7:4]),.B(B[7:4]),.Cin(C1),.S(S1),.Cout(C2));   

register r3(.d({S1,S0}),.clk(clk),.q(Sum));
flipflop f1(.d(C2),.clk(clk),.q(Cout));

endmodule

