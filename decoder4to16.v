module decoder4to16(
input en, d, c, b, a,
output [15: 0] o 
);

wire [3:0] local_o;
//upper half
decoder2to4 inst0(.en(en), .a(d), .b(c), .o(local_o[3:0]));

//lower half
decoder2to4 inst1(.en(local_o[0]), .a(b), .b(a), .o(o[3:0]));
decoder2to4 inst2(.en(local_o[1]), .a(b), .b(a), .o(o[7:4]));
decoder2to4 inst3(.en(local_o[2]), .a(b), .b(a), .o(o[11:8]));
decoder2to4 inst4(.en(local_o[3]), .a(b), .b(a), .o(o[15:12]));
endmodule
