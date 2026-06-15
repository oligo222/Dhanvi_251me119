`timescale 1ns/1ps

module tb_compare_4bit;
reg [3:0] A;
reg [3:0] B;
wire A_gt_B;
wire A_lt_B;
wire A_eq_B;

compare_4bit uut(
.A(A),
.B(B),
.A_gt_B(A_gt_B),
.A_lt_B(A_lt_B),
.A_eq_B(A_eq_B)
);

initial begin

$dumpfile("waveforms/comp_wave.vcd");
$dumpvars(0,tb_compare_4bit);
A=4'b1010; B=4'b0101;
#10;
A=4'b0100; B=4'b1100;
#10;
A=4'b1111; B=4'b1111;
#10;
$finish;
end
endmodule
