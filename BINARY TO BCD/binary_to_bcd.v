module binary_to_bcd(
    input [3:0] binary,
    output reg [3:0] tens,
    output reg [3:0] ones
);

always @(*) begin
    if(binary < 10) begin
        tens = 4'b0000;
        ones = binary;
    end
    else begin
        tens = 4'b0001;
        ones = binary - 4'd10;
    end
end

endmodule