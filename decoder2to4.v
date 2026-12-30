module decoder2to4(
input a, b, en,
output [3:0] o
);

assign o[0] = en & ~a & ~b;
assign o[1] = en & ~a & b;
assign o[2] = en & a & b; //~b
assign o[3] = en & a & b;

endmodule 