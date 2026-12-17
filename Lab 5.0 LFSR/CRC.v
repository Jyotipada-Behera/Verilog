module CRC 
#( parameter
    SEED = 8'hD8
)
(
    input wire DATA,
    input wire ACTIVE,
    input wire CLK,
    input wire RST,

    output reg CRC,
    output reg Valid
);

// internal LFSR storage
reg [7:0] LFSR;
wire      Feedback;
reg       enable;
reg [2:0] iteration;

always @(posedge CLK or negedge RST)
    begin
        if(!RST)
            begin
                LFSR <= SEED;
                CRC <= 1'b0;
                Valid <= 1'b0;
                enable <= 1'b0;
                iteration <= 3'b0;
            end
        else if(ACTIVE)
            begin
                LFSR[7] <= Feedback;
                LFSR[6] <= LFSR[7] ^ Feedback;
                LFSR[5] <= LFSR[6];
                LFSR[4] <= LFSR[5];
                LFSR[3] <= LFSR[4];
                LFSR[2] <= LFSR[3] ^ Feedback;
                LFSR[1] <= LFSR[2];
                LFSR[0] <= LFSR[1];

                CRC <= 1'b0;
                Valid <= 1'b0;
                enable <= 1'b1; //enable shiftiing
                iteration <= 3'b0;
            end
        else if(enable)
            begin
                CRC <= LFSR[0];
                Valid <= 1'b1;
                
                if(iteration == 3'd7)
                    begin
                        LFSR <= SEED;
                        enable <= 1'b0;
                        iteration <= 3'b0;
                    end
                else
                    begin
                        LFSR <= {1'b0, LFSR[7:1]};
                        iteration <= iteration + 3'b1;
                    end
            end
        else
            begin
                CRC <= 1'b0;
                Valid <= 1'b0;
            end
    end

assign Feedback = DATA ^ LFSR[0];

endmodule


