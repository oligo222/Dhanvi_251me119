module compare_4bit(
input [3:0] A,
input [3:0] B,
output A_gt_B,
output A_lt_B,
output A_eq_B
);
wire g3, l3, e3;
wire g2, l2, e2;
wire g1, l1, e1;

compare_1bit stage3(.a(A[3]), .b(B[3]), .gt_in(1'b0), .lt_in(1'b0), .eq_in(1'b1), .gt_out(g3), .lt_out(l3), .eq_out(e3));
compare_1bit stage2(.a(A[2]), .b(B[2]), .gt_in(g3), .lt_in(l3), .eq_in(e3), .gt_out(g2), .lt_out(l2), .eq_out(e2));
compare_1bit stage1(.a(A[1]), .b(B[1]), .gt_in(g2), .lt_in(l2), .eq_in(e2), .gt_out(g1), .lt_out(l1), .eq_out(e1));
compare_1bit stage0(.a(A[0]), .b(B[0]), .gt_in(g1), .lt_in(l1), .eq_in(e1), .gt_out(A_gt_B), .lt_out(A_lt_B), .eq_out(A_eq_B));
endmodule
