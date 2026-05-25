module full_adder(
    input A,
    input B,
    input c0,
    output Sum,
    output Cout
);

assign Sum=A^B^c0;
assign Cout=A&B|c0&(A^B);

endmodule   

module carry_adder4bit(
    input [3:0] A,
    input [3:0]B,
    input c0,
    output [3:0]Sum,
    output Cout
);
wire c1,c2,c3;
full_adder FA0(
    .A(A[0]),
    .B(B[0]),
    .c0(c0),
    .Sum(Sum[0]),
    .Cout(c1)
);
full_adder FA1(
    .A(A[1]),
    .B(B[1]),
    .c0(c1),
    .Sum(Sum[1]),
    .Cout(c2)
);
full_adder FA2(
    .A(A[2]),
    .B(B[2]),
    .c0(c2),
    .Sum(Sum[2]),
    .Cout(c3)
);
full_adder FA3(
    .A(A[3]),
    .B(B[3]),
    .c0(c3),
    .Sum(Sum[3]),
    .Cout(Cout)
);
endmodule   