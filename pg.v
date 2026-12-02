`timescale 1ns / 1ps

module pg(
    input [3:0] A,B,
    output [3:0] P,G
);

assign P = A^B;
assign G = A&B;

endmodule