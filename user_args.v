module tb;
	integer a;
	real b;
	reg [8*17-1:0]str;

	initial begin
		$value$plusargs("A=%0d", a);
		$value$plusargs("B=%0f", b);
		$value$plusargs("String=%0s", str);
		$display("A = %0d", a);
		$display("B = %0f", b);
		$display("String = %0s", str);
	end

endmodule



/*

Run File Scripts are mentioned below:

vlog user_args.v
vsim tb +A=100 +B=10.32 String=This is Devendra
add wave -position insertpoint sim:/tb/*
run -all

*/

