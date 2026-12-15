module Logic_Unit
#( parameter
    in_data_size = 16,
    logic_out_size = in_data_size
)
(
    input wire signed [in_data_size - 1 : 0] A, B,
    input wire                       [1 : 0] ALU_FUNC,
    input wire                               CLK, RST,
    input wire                               Logic_En,

    output reg [logic_out_size - 1 : 0] Logic_OUT,
    output reg                          Logic_Flag
);

reg [logic_out_size - 1 : 0] Logic_OUT_Comb;
reg                          Logic_Flag_Comb;

always @(posedge CLK or negedge RST)
    begin
        if(!RST) // !0 = 1 (true)
            begin
                Logic_OUT <= 'b0;
                Logic_Flag <= 1'b0;
            end
        else
            begin
                Logic_OUT <= Logic_OUT_Comb;
                Logic_Flag <= Logic_Flag_Comb;
            end
    end

always @(*)
    begin
        Logic_OUT_Comb ='b0;
        Logic_Flag_Comb = 1'b0;
        if(Logic_En)
            begin
                Logic_Flag_Comb = 1'b1;
                case (ALU_FUNC)
                    2'b00: Logic_OUT_Comb = A & B;
                    2'b01: Logic_OUT_Comb = A | B;
                    2'b10: Logic_OUT_Comb = ~(A & B);
                    2'b11: Logic_OUT_Comb = ~(A | B);
                    default: Logic_OUT_Comb = 'b0; // for X and Z values
                endcase
            end
        else
            begin
                Logic_OUT_Comb = 'b0;
                Logic_Flag_Comb = 1'b0;
            end
    end

endmodule


