module Reg_File
(
    input wire [15:0] WrData,
    input wire  [2:0] Address,
    input wire        WrEn,
    input wire        RdEn,
    input wire        CLK,
    input wire        RST,

    output reg [15:0] RdData
);

integer i;

//internal reg file: 8 registers of 16 bit each
reg [15:0] regFile [7:0];

always @(posedge CLK or negedge RST)
    begin
        if(!RST)
            begin
                RdData <= 16'b0;
                for(i=0; i<8; i=i+1)
                    begin
                        regFile[i] <= 16'b0;
                    end
            end
        else if(!WrEn && RdEn)
            begin
                RdData <= regFile[Address];
            end
        else if(WrEn && !RdEn)
            begin
                regFile[Address] <= WrData;
            end
    end

endmodule

