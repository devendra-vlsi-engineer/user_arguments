module tb;
	integer a;
	real b;

	initial begin
		$value$plusargs("A=%0d", a);
		$value$plusargs("B=%0f", b);
		$display("A = %0d", a);
		$display("B = %0f", b);
	end

endmodule



/*
Run File Scripts are mentioned below:

vlog user_args.v
vsim tb +A=100 +B=10.32
add wave -position insertpoint sim:/tb/*
run -all

*/
