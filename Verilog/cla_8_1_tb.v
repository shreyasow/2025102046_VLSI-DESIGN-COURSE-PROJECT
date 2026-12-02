`timescale 1ns / 1ps

module cla_8_1_tb;

reg [7:0] a, b;
reg cin, clk, SIMD_MODE;
wire [7:0] Sum;
wire Cout;

initial begin
    clk = 0;
    forever #5 clk = ~clk;
end

cla_8_1 test(
    .a(a),
    .b(b),
    .cin(cin),
    .clk(clk),
    .Sum(Sum),
    .Cout(Cout),
    .SIMD_MODE(SIMD_MODE)
);

initial begin
    a = 0; b = 0; cin = 0; SIMD_MODE = 0;
    #20; a = 8'b00000011; b = 8'b00000010; cin = 0; SIMD_MODE = 0;
    #20; a = 8'b00000101; b = 8'b00000001; cin = 0; SIMD_MODE = 0;
    #20; a = 8'b00001111; b = 8'b00000001; cin = 0; SIMD_MODE = 0;
    #20; a = 8'b11111111; b = 8'b00000001; cin = 0; SIMD_MODE = 0;
    #20; a = 8'b00001111; b = 8'b00000001; cin = 0; SIMD_MODE = 1;
    #20; a = 8'b11110000; b = 8'b00010000; cin = 0; SIMD_MODE = 1;
    #20; a = 8'b00000000; b = 8'b00000000; cin = 0; SIMD_MODE = 0;
    #20; $finish;
end

endmodule


