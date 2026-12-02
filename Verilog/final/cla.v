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

module register(
    input [3:0] d,
    input clk,
    output reg [3:0] q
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

module cla(
    input [3:0] a,b,
    input cin,clk,
    output [3:0] Sum,
    output Cout
);

wire [3:0] A,B,P,G,S;
wire Cin,C1,C2,C3,C4;

register r1(.d(a),.clk(clk),.q(A));
register r2(.d(b),.clk(clk),.q(B));
flipflop f1(.d(cin),.clk(clk),.q(Cin));

pg pg1(.A(A),.B(B),.P(P),.G(G));
carry carry1(.P(P),.G(G),.Cin(Cin),.C1(C1),.C2(C2),.C3(C3),.C4(C4));
sum sum1(.P(P),.C1(C1),.C2(C2),.C3(C3),.Cin(Cin),.S(S));

register r3(.d(S),.clk(clk),.q(Sum));
flipflop f4(.d(C4),.clk(clk),.q(Cout));

endmodule
