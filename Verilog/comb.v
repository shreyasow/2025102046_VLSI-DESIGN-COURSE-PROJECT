`timescale 1ns / 1ps

module cla(
    input [3:0] A,B,
    input Cin,
    output [3:0] S,
    output Cout
);

wire [3:0] P,G;

assign P = A^B;
assign G = A&B;

wire C1,C2,C3;

assign C1 = G[0]|(P[0]&Cin);
assign C2 = G[1]|(P[1]&G[0])|(P[1]&P[0]&Cin); 
assign C3 = G[2]|(P[2]&G[1])|(P[2]&P[1]&G[0])|(P[2]&P[1]&P[0]&Cin);
assign Cout = G[3]|(P[3]&G[2])|(P[3]&P[2]&G[1])|(P[3]&P[2]&P[1]&G[0])|(P[3]&P[2]&P[1]&P[0]&Cin);

assign S = P^{C3,C2,C1,Cin};

endmodule