`timescale 1ns/1ps

module CRC_tb;

    localparam CLK_PERIOD = 100; // 10 MHz clock -> 100 ns period
    localparam NUM_CASES  = 10;

    reg        DATA_tb;
    reg        ACTIVE_tb;
    reg        CLK_tb;
    reg        RST_tb;
    wire       CRC_tb;
    wire       Valid_tb;

    reg [7:0]  test_data [0:NUM_CASES-1];
    reg [7:0]  expec_out [0:NUM_CASES-1];

    integer    i;
    integer    pass_cnt;
    integer    fail_cnt;

    // Instantiate DUT
    CRC #(
        .SEED(8'hD8)
    ) dut (
        .DATA   (DATA_tb),
        .ACTIVE (ACTIVE_tb),
        .CLK    (CLK_tb),
        .RST    (RST_tb),
        .CRC    (CRC_tb),
        .Valid  (Valid_tb)
    );

    // 10 MHz clock generation
    initial CLK_tb = 1'b0;
    always #(CLK_PERIOD/2) CLK_tb = ~CLK_tb;

    // Initialize testbench signals
    task initialize;
    begin
        DATA_tb   = 1'b0;
        ACTIVE_tb = 1'b0;
        RST_tb    = 1'b1;
        pass_cnt  = 0;
        fail_cnt  = 0;
    end
    endtask

    // Asynchronous active-low reset
    task reset;
    begin
        RST_tb    = 1'b1;
        ACTIVE_tb = 1'b0;
        DATA_tb   = 1'b0;
        #(CLK_PERIOD);
        RST_tb    = 1'b0;
        #(CLK_PERIOD);
        RST_tb    = 1'b1;
    end
    endtask

    // Shift 1 byte serially into the LFSR (LSB first)
    task send_data;
        input [7:0] in_byte;
        integer b;
    begin
        reset();
        @(negedge CLK_tb);
        ACTIVE_tb = 1'b1;
        for (b = 0; b < 8; b = b + 1) begin
            DATA_tb = in_byte[b];
            @(negedge CLK_tb);
        end
        ACTIVE_tb = 1'b0;
        DATA_tb   = 1'b0;
    end
    endtask

    // Capture 8 serial CRC bits while Valid is high and verify
    task check_out;
        input [7:0]   expected;
        input integer tc_num;
        reg   [7:0]   captured_crc;
        integer b;
    begin
        captured_crc = 8'h00;

        @(posedge Valid_tb);
        for (b = 0; b < 8; b = b + 1) begin
            @(negedge CLK_tb);
            if (Valid_tb !== 1'b1) begin
                $display("ERROR [TC %2d]: Valid dropped early at bit %0d", tc_num, b);
            end
            captured_crc[b] = CRC_tb; // R0 (LSB) shifted out first
        end

        // Confirm Valid goes low right after the 8th bit
        @(negedge CLK_tb);
        if (Valid_tb !== 1'b0) begin
            $display("ERROR [TC %2d]: Valid remained high after 8 cycles", tc_num);
        end

        if (captured_crc === expected) begin
            $display("Test Case %2d PASSED | DATA = 0x%02h | CRC = 0x%02h (Expected 0x%02h)",
                     tc_num, test_data[tc_num-1], captured_crc, expected);
            pass_cnt = pass_cnt + 1;
        end
        else begin
            $display("Test Case %2d FAILED | DATA = 0x%02h | CRC = 0x%02h (Expected 0x%02h)",
                     tc_num, test_data[tc_num-1], captured_crc, expected);
            fail_cnt = fail_cnt + 1;
        end
    end
    endtask

    // Main simulation flow
    initial begin
        $dumpfile("crc_sim.vcd");
        $dumpvars(0, CRC_tb);

        $readmemh("DATA_h.txt",      test_data);
        $readmemh("Expec_Out_h.txt", expec_out);

        initialize();

        for (i = 0; i < NUM_CASES; i = i + 1) begin
            send_data(test_data[i]);
            check_out(expec_out[i], i + 1);
        end

        $display("============================================================");
        $display("RESULTS: %0d/%0d PASSED, %0d FAILED", pass_cnt, NUM_CASES, fail_cnt);
        $display("============================================================");

        #(2 * CLK_PERIOD);
        $finish;
    end

endmodule


