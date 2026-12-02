`timescale 1ns / 1ps

module sum(
    input [3:0] P,
    input C1,C2,C3,Cin,
    output [3:0] S
);

assign S = P^{C3,C2,C1,Cin};

endmodule