module decoder2to4_tb;

reg a, b, en;
wire [3:0] o;

integer k = 0;
reg [3:0] e_o = 0;
integer errors = 0;

decoder2to4 uut(.a(a), .b(b), .en(en), .o(o));

initial begin
for(k = 0; k < 8; k = k + 1) begin
    {en, a, b} = k[2:0];
	e_o = 4'b0000;
    //reference model logic
    if(en == 1'b0)begin
	    e_o = 1'b0;
    end else begin
	    case(k[1:0])
	    2'b00: e_o[0] = 1'b1;
	    2'b01: e_o[1] = 1'b1;
	    2'b10: e_o[2] = 1'b1;
	    2'b11: e_o[3] = 1'b1;
	    default: e_o = 1'b0;
	    endcase 
    end
    #1;
    assert(o === e_o)
        $display("Pass: en=%b, a=%b, b=%b  output=%b exp=%b",en,a,b,o,e_o);
    else begin
        $error("Fail: en=%b, a=%b, b=%b  output=%b exp=%b",en,a,b,o,e_o);
        errors = errors + 1;
    end
end
     if(errors == 0)
	$display("All test passed");
	else
	$display("%b errors in the code", errors);
	$finish;
end
endmodule
