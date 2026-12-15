module ALU_TOP 
#( parameter
    in_data_size = 16,

    arith_out_size = in_data_size * 2, //twice the size for multiplication
    logic_out_size = in_data_size,
    cmp_out_size = 2,
    shift_out_size = in_data_size 
)
(
    input wire signed [in_data_size - 1 : 0] A, B,
    input wire signed               [3 : 0] ALU_FUNC,
    input wire                        CLK, RST,
    
    output wire [arith_out_size - 1 : 0] Arith_OUT,
    output wire [logic_out_size - 1 : 0] Logic_OUT,
    output wire   [cmp_out_size - 1 : 0] CMP_OUT,
    output wire [shift_out_size - 1 : 0] SHIFT_OUT,

    output wire Arith_Flag,
    output wire Logic_Flag,
    output wire CMP_Flag,
    output wire SHIFT_Flag 
);

// internal wires
wire Arith_En, Logic_En, CMP_EN, SHIFT_EN;

Decoder dec
(
    .ALU_FUNC (ALU_FUNC[3 : 2]),
    
    .Arith_En (Arith_En),
    .Logic_En (Logic_En),
    .CMP_EN (CMP_EN),
    .SHIFT_EN (SHIFT_EN)
);

Arith_Unit
#(
    .in_data_size(in_data_size), 
    .arith_out_size(arith_out_size)
)
arith_u
(
    .A(A), .B(B),
    .ALU_FUNC(ALU_FUNC[1:0]),
    .CLK(CLK), .RST(RST),
    .Arith_En(Arith_En),

    .Arith_OUT(Arith_OUT),
    .Arith_Flag(Arith_Flag)
);

Logic_Unit
#(
    .in_data_size(in_data_size), 
    .logic_out_size(logic_out_size)
)
logic_u
(
    .A(A), .B(B),
    .ALU_FUNC(ALU_FUNC[1:0]),
    .CLK(CLK), .RST(RST),
    .Logic_En(Logic_En),

    .Logic_OUT(Logic_OUT),
    .Logic_Flag(Logic_Flag)
);

CMP_Unit
#(
    .in_data_size(in_data_size), 
    .cmp_out_size(cmp_out_size)
)
cmp_u
(
    .A(A), .B(B),
    .ALU_FUNC(ALU_FUNC[1:0]),
    .CLK(CLK), .RST(RST),
    .CMP_EN(CMP_EN),

    .CMP_OUT(CMP_OUT),
    .CMP_Flag(CMP_Flag)
);

Shift_Unit
#(
    .in_data_size(in_data_size), 
    .shift_out_size(shift_out_size)
)
shift_u
(
    .A(A), .B(B),
    .ALU_FUNC(ALU_FUNC[1:0]),
    .CLK(CLK), .RST(RST),
    .SHIFT_EN(SHIFT_EN),

    .SHIFT_OUT(SHIFT_OUT),
    .SHIFT_Flag(SHIFT_Flag)
);

endmodule
