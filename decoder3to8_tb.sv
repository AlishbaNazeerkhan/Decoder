module decoder3to8_tb;
reg a, b, c;
wire [7:0] o;

integer i;
reg [7:0] c_o = 0;
integer errors = 0;

decoder3to8 uut(.a(a), .b(b), .c(c), .o(o));

initial begin
	for(i = 0; i < 8; i = i + 1) begin
		{c, b, a} = i[2:0];
		c_o = 3'b000; 

	case(i[2:0])
	    3'b000: c_o[0] = 1'b1;
	    3'b001: c_o[1] = 1'b1;
	    3'b010: c_o[2] = 1'b1;
	    3'b011: c_o[3] = 1'b1;
 	    3'b100: c_o[4] = 1'b1;
	    3'b101: c_o[5] = 1'b1;
	    3'b110: c_o[6] = 1'b1;
	    3'b111: c_o[7] = 1'b1;
	    default: c_o = 1'b0;
	    endcase 
	
		#2;
		assert(o === c_o)
		//$display("Pass: output=%b expected=%b",o,c_o);
                else begin
			$error("Failed: output = %b , expected = %b", o, c_o);
		errors = errors + 1; 
		end
	end
	if(errors ==0)
		$display("All test passed");
	else
		$display("%d errors failed", errors);
end
endmodule
