`timescale 1ns/1ps

module garage_door_tb;

    localparam CLK_PERIOD = 20; // 50 MHz -> 20 ns period

    reg  UP_Max_tb;
    reg  Activate_tb;
    reg  DN_Max_tb;
    reg  CLK_tb;
    reg  RST_tb;
    wire UP_M_tb;
    wire DN_M_tb;

    integer pass_cnt;
    integer fail_cnt;

    // DUT instantiation
    garage_door dut (
        .UP_Max   (UP_Max_tb),
        .Activate (Activate_tb),
        .DN_Max   (DN_Max_tb),
        .CLK      (CLK_tb),
        .RST      (RST_tb),
        .UP_M     (UP_M_tb),
        .DN_M     (DN_M_tb)
    );

    // 50 MHz clock generator
    initial CLK_tb = 1'b0;
    always #(CLK_PERIOD/2) CLK_tb = ~CLK_tb;

    // Check expected motor outputs
    task check_motors;
        input         exp_up;
        input         exp_dn;
        input integer tc_num;
    begin
        if ({UP_M_tb, DN_M_tb} === {exp_up, exp_dn}) begin
            $display("TC %0d PASSED | UP_M=%b DN_M=%b (Expected %b%b) @ %0t ns",
                     tc_num, UP_M_tb, DN_M_tb, exp_up, exp_dn, $time);
            pass_cnt = pass_cnt + 1;
        end
        else begin
            $display("TC %0d FAILED | UP_M=%b DN_M=%b (Expected %b%b) @ %0t ns",
                     tc_num, UP_M_tb, DN_M_tb, exp_up, exp_dn, $time);
            fail_cnt = fail_cnt + 1;
        end
    end
    endtask

    // Drive inputs cleanly on negedge and sample on the following negedge
    task apply_and_check;
        input         act;
        input         up_max;
        input         dn_max;
        input         exp_up;
        input         exp_dn;
        input integer tc_num;
    begin
        @(negedge CLK_tb);
        Activate_tb = act;
        UP_Max_tb   = up_max;
        DN_Max_tb   = dn_max;
        @(negedge CLK_tb);
        check_motors(exp_up, exp_dn, tc_num);
    end
    endtask

    initial begin
        $dumpfile("garage_door.vcd");
        $dumpvars(0, garage_door_tb);

        UP_Max_tb   = 1'b0;
        Activate_tb = 1'b0;
        DN_Max_tb   = 1'b1; // Start with door fully closed
        RST_tb      = 1'b1;
        pass_cnt    = 0;
        fail_cnt    = 0;

        // TC 1: Asynchronous active-low reset into IDLE
        #5 RST_tb = 1'b0;
        #5 check_motors(1'b0, 1'b0, 1);
        @(negedge CLK_tb);
        RST_tb = 1'b1;

        // TC 2: Stay IDLE while Activate = 0
        apply_and_check(1'b0, 1'b0, 1'b1, 1'b0, 1'b0, 2);

        // TC 3: Door closed (DN_Max=1) + Activate=1 -> Mv_Up (UP_M=1)
        apply_and_check(1'b1, 1'b0, 1'b1, 1'b1, 1'b0, 3);

        // TC 4: Door in transit (both sensors 0, Activate=0) -> remain Mv_Up
        apply_and_check(1'b0, 1'b0, 1'b0, 1'b1, 1'b0, 4);

        // TC 5: Door reaches top (UP_Max=1) -> return to IDLE
        apply_and_check(1'b0, 1'b1, 1'b0, 1'b0, 1'b0, 5);

        // TC 6: Door open (UP_Max=1) + Activate=1 -> Mv_Dn (DN_M=1)
        apply_and_check(1'b1, 1'b1, 1'b0, 1'b0, 1'b1, 6);

        // TC 7: Door in transit (both sensors 0) + extra Activate=1 -> remain Mv_Dn
        apply_and_check(1'b1, 1'b0, 1'b0, 1'b0, 1'b1, 7);

        // TC 8: Door reaches bottom (DN_Max=1) -> return to IDLE
        apply_and_check(1'b0, 1'b0, 1'b1, 1'b0, 1'b0, 8);

        // TC 9: Invalid sensor state (UP_Max=1, DN_Max=1) + Activate=1 -> stay IDLE
        apply_and_check(1'b1, 1'b1, 1'b1, 1'b0, 1'b0, 9);

        // TC 10: Async reset mid-movement immediately stops motor
        apply_and_check(1'b1, 1'b0, 1'b1, 1'b1, 1'b0, 10); // Enter Mv_Up
        #3 RST_tb = 1'b0; // Assert reset asynchronously between clock edges
        #2 check_motors(1'b0, 1'b0, 11);

        $display("================================================");
        $display("RESULTS: %0d/11 PASSED, %0d FAILED", pass_cnt, fail_cnt);
        $display("================================================");

        #(2 * CLK_PERIOD);
        $finish;
    end

endmodule


