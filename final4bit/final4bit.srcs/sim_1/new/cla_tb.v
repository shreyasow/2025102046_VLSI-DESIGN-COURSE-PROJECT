
`timescale 1ns / 1ps

module cla_tb;

reg [3:0] a, b;
reg cin, clk;
wire [3:0] Sum;
wire Cout;

initial begin
    clk = 0;
    forever #5 clk = ~clk;
end

cla test(
    .a(a),
    .b(b),
    .cin(cin),
    .clk(clk),
    .Sum(Sum),
    .Cout(Cout)
);

initial begin
    a = 0; b = 0; cin = 0;

    @(negedge clk);
    a = 4'b0011; b = 4'b0010; cin = 0;

    @(negedge clk);
    a = 4'b0101; b = 4'b0001; cin = 0;

    @(negedge clk);
    a = 4'b1111; b = 4'b0001; cin = 0;

    @(negedge clk);
    a = 4'b1111; b = 4'b1111; cin = 1;

    @(negedge clk);
    a = 4'b0000; b = 4'b0000; cin = 0;

    $finish;
end

endmodule
