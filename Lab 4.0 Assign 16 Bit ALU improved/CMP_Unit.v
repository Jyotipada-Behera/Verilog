module CMP_Unit
#( parameter
    in_data_size = 16,
    cmp_out_size = 2
)
(
    input wire signed [in_data_size - 1 : 0] A, B,
    input wire                       [1 : 0] ALU_FUNC,
    input wire                               CLK, RST,
    input wire                               CMP_EN,

    output reg [cmp_out_size - 1 : 0] CMP_OUT,
    output reg                        CMP_Flag
);
reg [cmp_out_size - 1 : 0] CMP_OUT_Comb;
reg                        CMP_Flag_Comb;

always @(posedge CLK or negedge RST)
    begin
        if(!RST) // !0 = 1 (true)
            begin
                CMP_OUT <= 'b0;
                CMP_Flag <= 1'b0;
            end
        else
            begin
                CMP_OUT <= CMP_OUT_Comb;
                CMP_Flag <= CMP_Flag_Comb;
            end
    end

always @(*)
    begin
        CMP_OUT_Comb = 'b0;
        CMP_Flag_Comb = 1'b0;
        if(CMP_EN)
            begin
                CMP_Flag_Comb = 1'b1;
                case (ALU_FUNC)
                    2'b00: CMP_OUT_Comb = 'b0; //NOP
                    2'b01: CMP_OUT_Comb = A == B ? 'd1 : 'b0;
                    2'b10: CMP_OUT_Comb = A > B ? 'd2 : 'b0;
                    2'b11: CMP_OUT_Comb = A < B ? 'd3 : 'b0;
                    default: CMP_OUT_Comb = 'b0; // for X and Z values
                endcase
            end
        else
            begin
                CMP_OUT_Comb = 'b0;
                CMP_Flag_Comb = 1'b0;
            end
    end

endmodule




