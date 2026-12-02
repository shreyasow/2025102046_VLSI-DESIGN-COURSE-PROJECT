`timescale 1ns / 1ps

module adder(
    input [3:0] A,B,
    input Cin,
    output [3:0] S,
    output C4
);

wire [3:0] P,G;

assign P = A^B;
assign G = A&B;

wire C1,C2,C3;

assign C1 = G[0]|(P[0]&Cin);
assign C2 = G[1]|(P[1]&G[0])|(P[1]&P[0]&Cin); 
assign C3 = G[2]|(P[2]&G[1])|(P[2]&P[1]&G[0])|(P[2]&P[1]&P[0]&Cin);
assign C4 = G[3]|(P[3]&G[2])|(P[3]&P[2]&G[1])|(P[3]&P[2]&P[1]&G[0])|(P[3]&P[2]&P[1]&P[0]&Cin);

assign S = P^{C3,C2,C1,Cin};

endmodule

module cla(
    input [3:0] a,b,
    input cin,clk,
    output reg [3:0] sum,
    output reg cout
);

reg [3:0] q1,q2;
wire [3:0] s;
wire c;

always @(posedge clk)
begin
    q1 <= a;
    q2 <= b;
end

adder adder1(.A(q1),.B(q2),.Cin(cin),.S(s),.C4(c));

always @(posedge clk)
begin
    sum <= s;
    cout <= c;
end

endmodule
