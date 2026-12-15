module Decoder
(
    input wire [1:0] ALU_FUNC,

    output wire Arith_En,
    output wire Logic_En,
    output wire CMP_EN,
    output wire SHIFT_EN
);

assign Arith_En = ALU_FUNC == 2'b00;
assign Logic_En = ALU_FUNC == 2'b01;
assign CMP_EN = ALU_FUNC == 2'b10;
assign SHIFT_EN = ALU_FUNC == 2'b11;

endmodule
