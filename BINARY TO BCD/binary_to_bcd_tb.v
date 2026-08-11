`timescale 1ns/1ps

module binary_to_bcd_tb;

reg [3:0] binary;
wire [3:0] tens;
wire [3:0] ones;

binary_to_bcd uut(
    .binary(binary),
    .tens(tens),
    .ones(ones)
);

initial begin

$display("Binary\tDecimal\tTens\tOnes");

binary=0; #10;
binary=1; #10;
binary=2; #10;
binary=3; #10;
binary=4; #10;
binary=5; #10;
binary=6; #10;
binary=7; #10;
binary=8; #10;
binary=9; #10;
binary=10; #10;
binary=11; #10;
binary=12; #10;
binary=13; #10;
binary=14; #10;
binary=15; #10;

$finish;

end

initial begin
$monitor("%b\t%d\t%b\t%b",binary,binary,tens,ones);
end

endmodule