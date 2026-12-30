module decoder4to16_tb;
reg en, a, b, c, d;
wire [15:0] o;
reg [15:0] check_o;
integer i;
integer errors;



decoder4to16 uut(.en(en), .d(d), .c(c), .b(b), .a(a), .o(o));

initial begin
errors = 0; 
check_o = 0;
end

initial begin	
	for(i = 0; i < 31; i = i + 1) begin
		{en,d, c, b, a} = i[4:0];
		check_o = 16'b0;
		
		if(en) begin
			case({d,c,b,a})
				4'b0000: check_o[0] = 1; 
				4'b0001: check_o[1] = 1; 
				4'b0010: check_o[2] = 1; 
				4'b0011: check_o[3] = 1; 
				4'b0100: check_o[4] = 1; 
				4'b0101: check_o[5] = 1; 
				4'b0110: check_o[6] = 1;
				4'b0111: check_o[7] = 1;
				4'b1000: check_o[8] = 1;
				4'b1001: check_o[9] = 1;
				4'b1010: check_o[10] = 1;
				4'b1011: check_o[11] = 1;
				4'b1100: check_o[12] = 1;
				4'b1101: check_o[13] = 1;
				4'b1110: check_o[14] = 1;
				4'b1111: check_o[15] = 1;
			default: check_o = 16'b0;
			endcase
		end

		#2;
		assert(o === check_o)
		else begin
			$error("fail: output = %b, expected = %b",o, check_o);
			errors = errors + 1;
		end	

	end
	if(errors == 0)
			$display("All test Passed");
		else
			$display("%d errors fail",errors);
end
endmodule
