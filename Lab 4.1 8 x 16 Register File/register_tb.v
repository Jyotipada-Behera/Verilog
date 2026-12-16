`timescale 1ns/1ns

module register_tb();

reg [15:0] WrData_tb;
reg  [2:0] Address_tb;
reg        WrEn_tb;
reg        RdEn_tb;
reg        CLK_tb;
reg        RST_tb;

wire [15:0] RdData_tb;

// 100 MHz
always #5 CLK_tb = ~CLK_tb;

Reg_File DUT
(
    .WrData(WrData_tb),
    .Address(Address_tb),
    .WrEn(WrEn_tb),
    .RdEn(RdEn_tb),
    .CLK(CLK_tb),
    .RST(RST_tb),
    
    .RdData(RdData_tb)
);

initial begin
    WrData_tb = 16'b0;
    Address_tb = 3'b0;
    WrEn_tb = 1'b0;
    RdEn_tb = 1'b0;
    CLK_tb = 1'b0;
    
    RST_tb = 1'b0;
    #10 RST_tb = 1'b1;

    WrData_tb = 16'b1111; // wr to reg addr 0
    WrEn_tb = 1'b1;

    #10
    Address_tb = 3'b1;
    WrData_tb = 16'b1010; // wr to reg addr 1

    #10
    WrEn_tb = 1'b0;
    RdEn_tb = 1'b1;
    Address_tb = 3'b0;
    #10
    if(RdData_tb == 16'b1111)
        $display("Test 1 PASSED");
    else
        $display("Test 1 FAILED");

    Address_tb = 3'b1;
    #10
    if(RdData_tb == 16'b1010)
        $display("Test 2 PASSED");
    else
        $display("Test 2 FAILED");

    #10 $stop;
end



endmodule
