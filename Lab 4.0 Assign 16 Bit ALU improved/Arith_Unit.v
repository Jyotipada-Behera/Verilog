module Arith_Unit
#( parameter
    in_data_size = 16,
    arith_out_size = in_data_size * 2
)
(
    input wire signed [in_data_size - 1 : 0] A, B,
    input wire                       [1 : 0] ALU_FUNC,
    input wire                               CLK, RST,
    input wire                               Arith_En,

    output reg signed [arith_out_size - 1 : 0] Arith_OUT,
    output reg                          Arith_Flag
);
reg signed [arith_out_size - 1 : 0] Arith_OUT_Comb;
reg                                 Arith_Flag_Comb;

always @(posedge CLK or negedge RST)
    begin
        if(!RST) // !0 = 1 (true)
            begin
                Arith_OUT <= 'b0;
                Arith_Flag <= 1'b0;
            end
        else
            begin
                Arith_OUT <= Arith_OUT_Comb;
                Arith_Flag <= Arith_Flag_Comb;
            end
    end

always @(*)
    begin
        Arith_OUT_Comb = 'b0;
        Arith_Flag_Comb = 1'b0;
        if(Arith_En)
            begin
                Arith_Flag_Comb = 1'b1;
                case (ALU_FUNC)
                    2'b00: Arith_OUT_Comb = A + B;
                    2'b01: Arith_OUT_Comb = A - B;
                    2'b10: Arith_OUT_Comb = A * B;
                    2'b11: Arith_OUT_Comb = (B != 0) ? (A / B) : 'sd0;
                    default: Arith_OUT_Comb = 'b0; // for X and Z values
                endcase
            end
        else
            begin
                Arith_OUT_Comb = 'b0;
                Arith_Flag_Comb = 1'b0;
            end
    end

endmodule


