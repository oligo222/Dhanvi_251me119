module compare_1bit(
input a,
input b,
input gt_in,
input lt_in,
input eq_in,
output gt_out,
output lt_out,
output eq_out
);
assign gt_out = gt_in | (eq_in & a & ~b);
assign lt_out = lt_in | (eq_in & ~a & b);
assign eq_out = eq_in & (a == b);


endmodule
