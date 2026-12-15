module Shift_Unit
#( parameter
    in_data_size = 16,
    shift_out_size = in_data_size
)
(
    input wire signed [in_data_size - 1 : 0] A, B,
    input wire                       [1 : 0] ALU_FUNC,
    input wire                               CLK, RST,
    input wire                               SHIFT_EN,

    output reg [shift_out_size - 1 : 0] SHIFT_OUT,
    output reg                        SHIFT_Flag
);
reg [shift_out_size - 1 : 0] SHIFT_OUT_Comb;
reg                          SHIFT_Flag_Comb;

always @(posedge CLK or negedge RST)
    begin
        if(!RST) // !0 = 1 (true)
            begin
                SHIFT_OUT <= 'b0;
                SHIFT_Flag <= 1'b0;
            end
        else
            begin
                SHIFT_OUT <= SHIFT_OUT_Comb;
                SHIFT_Flag <= SHIFT_Flag_Comb;
            end
    end

always @(*)
    begin
        SHIFT_OUT_Comb = 'b0;
        SHIFT_Flag_Comb = 1'b0;
        if(SHIFT_EN)
            begin
                SHIFT_Flag_Comb = 1'b1;
                case (ALU_FUNC)
                    2'b00: SHIFT_OUT_Comb = A >> 1;
                    2'b01: SHIFT_OUT_Comb = A << 1;
                    2'b10: SHIFT_OUT_Comb = B >> 1;
                    2'b11: SHIFT_OUT_Comb = B << 1;
                    default: SHIFT_OUT_Comb = 'b0; // for X and Z values
                endcase
            end
        else
            begin
                SHIFT_OUT_Comb = 'b0;
                SHIFT_Flag_Comb = 1'b0;
            end
    end

endmodule






