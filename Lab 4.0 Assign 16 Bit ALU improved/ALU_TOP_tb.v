`timescale 1us / 1ns

module ALU_TOP_tb;

localparam IN_WIDTH    = 16;
localparam ARITH_WIDTH = IN_WIDTH * 2;
localparam LOGIC_WIDTH = IN_WIDTH;
localparam CMP_WIDTH   = 2;
localparam SHIFT_WIDTH = IN_WIDTH;

// 100 kHz clock => Period = 10 us (40% low = 4 us, 60% high = 6 us)
localparam CLK_PERIOD  = 10;
localparam LOW_TIME    = 4;
localparam HIGH_TIME   = 6;

reg  signed [IN_WIDTH - 1 : 0]    A_TB, B_TB;
reg         [3 : 0]               ALU_FUNC_TB;
reg                               CLK_TB, RST_TB;

wire signed [ARITH_WIDTH - 1 : 0] Arith_OUT_TB;
wire        [LOGIC_WIDTH - 1 : 0] Logic_OUT_TB;
wire        [CMP_WIDTH - 1 : 0]   CMP_OUT_TB;
wire        [SHIFT_WIDTH - 1 : 0] SHIFT_OUT_TB;

wire                              Arith_Flag_TB;
wire                              Logic_Flag_TB;
wire                              CMP_Flag_TB;
wire                              SHIFT_Flag_TB;

wire [3:0] Flags = {Arith_Flag_TB, Logic_Flag_TB, CMP_Flag_TB, SHIFT_Flag_TB};

integer passed_count = 0;
integer failed_count = 0;

ALU_TOP #(
    .in_data_size   (IN_WIDTH),
    .arith_out_size (ARITH_WIDTH),
    .logic_out_size (LOGIC_WIDTH),
    .cmp_out_size   (CMP_WIDTH),
    .shift_out_size (SHIFT_WIDTH)
) DUT (
    .A          (A_TB),
    .B          (B_TB),
    .ALU_FUNC   (ALU_FUNC_TB),
    .CLK        (CLK_TB),
    .RST        (RST_TB),
    .Arith_OUT  (Arith_OUT_TB),
    .Logic_OUT  (Logic_OUT_TB),
    .CMP_OUT    (CMP_OUT_TB),
    .SHIFT_OUT  (SHIFT_OUT_TB),
    .Arith_Flag (Arith_Flag_TB),
    .Logic_Flag (Logic_Flag_TB),
    .CMP_Flag   (CMP_Flag_TB),
    .SHIFT_Flag (SHIFT_Flag_TB)
);

// 100 kHz Clock Generator (40% Low, 60% High)
always begin
    CLK_TB = 1'b0;
    #(LOW_TIME);
    CLK_TB = 1'b1;
    #(HIGH_TIME);
end

// Helper task for Arithmetic tests
task check_arith;
    input integer test_num;
    input [3:0]   func;
    input signed [IN_WIDTH-1:0]    a_val, b_val;
    input signed [ARITH_WIDTH-1:0] expected;
    begin
        A_TB        = a_val;
        B_TB        = b_val;
        ALU_FUNC_TB = func;
        #(CLK_PERIOD);
        if (Arith_OUT_TB === expected && Flags === 4'b1000) begin
            $display("TEST %0d PASSED | FUNC=%b A=%0d B=%0d => Arith_OUT=%0d Flags=%b",
                     test_num, func, A_TB, B_TB, Arith_OUT_TB, Flags);
            passed_count = passed_count + 1;
        end else begin
            $display("TEST %0d FAILED | FUNC=%b A=%0d B=%0d => Got=%0d (Exp=%0d), Flags=%b (Exp=1000)",
                     test_num, func, A_TB, B_TB, Arith_OUT_TB, expected, Flags);
            failed_count = failed_count + 1;
        end
    end
endtask

// Helper task for Logic tests
task check_logic;
    input integer test_num;
    input [3:0]   func;
    input [IN_WIDTH-1:0]    a_val, b_val;
    input [LOGIC_WIDTH-1:0] expected;
    begin
        A_TB        = a_val;
        B_TB        = b_val;
        ALU_FUNC_TB = func;
        #(CLK_PERIOD);
        if (Logic_OUT_TB === expected && Flags === 4'b0100) begin
            $display("TEST %0d PASSED | FUNC=%b A=%h B=%h => Logic_OUT=%h Flags=%b",
                     test_num, func, A_TB, B_TB, Logic_OUT_TB, Flags);
            passed_count = passed_count + 1;
        end else begin
            $display("TEST %0d FAILED | FUNC=%b A=%h B=%h => Got=%h (Exp=%h), Flags=%b (Exp=0100)",
                     test_num, func, A_TB, B_TB, Logic_OUT_TB, expected, Flags);
            failed_count = failed_count + 1;
        end
    end
endtask

// Helper task for Compare / NOP tests
task check_cmp;
    input integer test_num;
    input [3:0]   func;
    input signed [IN_WIDTH-1:0] a_val, b_val;
    input [CMP_WIDTH-1:0]       expected;
    begin
        A_TB        = a_val;
        B_TB        = b_val;
        ALU_FUNC_TB = func;
        #(CLK_PERIOD);
        if (CMP_OUT_TB === expected && Flags === 4'b0010) begin
            $display("TEST %0d PASSED | FUNC=%b A=%0d B=%0d => CMP_OUT=%0d Flags=%b",
                     test_num, func, A_TB, B_TB, CMP_OUT_TB, Flags);
            passed_count = passed_count + 1;
        end else begin
            $display("TEST %0d FAILED | FUNC=%b A=%0d B=%0d => Got=%0d (Exp=%0d), Flags=%b (Exp=0010)",
                     test_num, func, A_TB, B_TB, CMP_OUT_TB, expected, Flags);
            failed_count = failed_count + 1;
        end
    end
endtask

// Helper task for Shift tests
task check_shift;
    input integer test_num;
    input [3:0]   func;
    input [IN_WIDTH-1:0]    a_val, b_val;
    input [SHIFT_WIDTH-1:0] expected;
    begin
        A_TB        = a_val;
        B_TB        = b_val;
        ALU_FUNC_TB = func;
        #(CLK_PERIOD);
        if (SHIFT_OUT_TB === expected && Flags === 4'b0001) begin
            $display("TEST %0d PASSED | FUNC=%b A=%h B=%h => SHIFT_OUT=%h Flags=%b",
                     test_num, func, A_TB, B_TB, SHIFT_OUT_TB, Flags);
            passed_count = passed_count + 1;
        end else begin
            $display("TEST %0d FAILED | FUNC=%b A=%h B=%h => Got=%h (Exp=%h), Flags=%b (Exp=0001)",
                     test_num, func, A_TB, B_TB, SHIFT_OUT_TB, expected, Flags);
            failed_count = failed_count + 1;
        end
    end
endtask

initial begin
    // Initialize and apply asynchronous active-low reset
    A_TB        = 16'sd0;
    B_TB        = 16'sd0;
    ALU_FUNC_TB = 4'b0000;
    RST_TB      = 1'b0;
    #(CLK_PERIOD);      // Align stimulus changes with negedge CLK (t = 10 us)
    RST_TB      = 1'b1;

    // --- Signed Addition (Tests 1-4) ---
    check_arith( 1, 4'b0000, -16'sd4,  -16'sd10, -32'sd14); // NEG + NEG
    check_arith( 2, 4'b0000,  16'sd15, -16'sd6,   32'sd9);  // POS + NEG
    check_arith( 3, 4'b0000, -16'sd20,  16'sd8,  -32'sd12); // NEG + POS
    check_arith( 4, 4'b0000,  16'sd12,  16'sd25,  32'sd37); // POS + POS

    // --- Signed Subtraction (Tests 5-8) ---
    check_arith( 5, 4'b0001, -16'sd4,  -16'sd10,  32'sd6);  // NEG - NEG
    check_arith( 6, 4'b0001,  16'sd15, -16'sd6,   32'sd21); // POS - NEG
    check_arith( 7, 4'b0001, -16'sd20,  16'sd8,  -32'sd28); // NEG - POS
    check_arith( 8, 4'b0001,  16'sd12,  16'sd25, -32'sd13); // POS - POS

    // --- Signed Multiplication (Tests 9-12) ---
    check_arith( 9, 4'b0010, -16'sd4,  -16'sd10,  32'sd40);  // NEG * NEG
    check_arith(10, 4'b0010,  16'sd15, -16'sd6,  -32'sd90);  // POS * NEG
    check_arith(11, 4'b0010, -16'sd20,  16'sd8,  -32'sd160); // NEG * POS
    check_arith(12, 4'b0010,  16'sd12,  16'sd25,  32'sd300); // POS * POS

    // --- Signed Division (Tests 13-16) ---
    check_arith(13, 4'b0011, -16'sd20, -16'sd5,   32'sd4);  // NEG / NEG
    check_arith(14, 4'b0011,  16'sd30, -16'sd6,  -32'sd5);  // POS / NEG
    check_arith(15, 4'b0011, -16'sd24,  16'sd8,  -32'sd3);  // NEG / POS
    check_arith(16, 4'b0011,  16'sd45,  16'sd9,   32'sd5);  // POS / POS

    // --- Logical Operations (Tests 17-20) ---
    check_logic(17, 4'b0100, 16'h0F0F, 16'h00FF, 16'h000F); // AND
    check_logic(18, 4'b0101, 16'h0F0F, 16'h00FF, 16'h0FFF); // OR
    check_logic(19, 4'b0110, 16'h0F0F, 16'h00FF, 16'hFFF0); // NAND
    check_logic(20, 4'b0111, 16'h0F0F, 16'h00FF, 16'hF000); // NOR

    // --- Compare Operations (Tests 21-23) ---
    check_cmp  (21, 4'b1001,  16'sd10,  16'sd10, 2'd1); // A == B
    check_cmp  (22, 4'b1010,  16'sd10, -16'sd5,  2'd2); // A > B
    check_cmp  (23, 4'b1011, -16'sd10,  16'sd5,  2'd3); // A < B

    // --- Shift Operations (Tests 24-27) ---
    check_shift(24, 4'b1100, 16'h00AA, 16'h0055, 16'h0055); // A >> 1
    check_shift(25, 4'b1101, 16'h00AA, 16'h0055, 16'h0154); // A << 1
    check_shift(26, 4'b1110, 16'h00AA, 16'h0055, 16'h002A); // B >> 1
    check_shift(27, 4'b1111, 16'h00AA, 16'h0055, 16'h00AA); // B << 1

    // --- NOP (Test 28) ---
    check_cmp  (28, 4'b1000,  16'sd10,  16'sd20, 2'd0); // NOP

    $display("=============================================");
    $display("SIMULATION FINISHED: %0d PASSED, %0d FAILED", passed_count, failed_count);
    $display("=============================================");
    $stop;
end

endmodule
