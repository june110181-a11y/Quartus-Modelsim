`timescale 10ns/1ps

module tb_BASIC_AND2();

reg A, B;
wire F;

initial begin
	A = 0; B = 0;
	#10 A = 0; B = 1;
	#10 A = 1; B = 0;
	#10 A = 1; B = 1;
	#10; $stop();
	
	
end

BASIC_AND2 AND
(
	.A	(A),
	.B	(B),
	.F	(F)
);

always @(A, B, F) $display("%0t ps A=%b B=%b F=%b", $realtime, A, B, F);


endmodule