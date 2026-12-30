module decoder3to8(
input wire c, b, a,
output [7:0] o
);

decoder2to4 inst1(.en(~c), .a(b), .b(a), .o(o[3:0])); //.a(b)
decoder2to4 inst2(.en(c), .a(b), .b(a), .o(o[7:4]));

endmodule
