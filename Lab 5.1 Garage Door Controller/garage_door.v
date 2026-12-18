module garage_door
(
    input wire UP_Max,
               Activate,
               DN_Max,
               CLK,
               RST,

    output reg UP_M,
               DN_M
);

localparam IDLE = 2'b00,
           Mv_Dn = 2'b01,
           Mv_Up = 2'b10;

// internal states
reg [1:0] current_state, next_state;

always @ (posedge CLK or negedge RST)
    begin
        if(!RST)
            current_state <= IDLE;
        else
            current_state <= next_state;
    end

always @ (*)
    begin
        case (current_state)
            IDLE: begin
                      if(Activate)
                          begin
                              if(!DN_Max && UP_Max)
                                  begin
                                      next_state = Mv_Dn;
                                  end
                              else if(DN_Max && !UP_Max)
                                  begin
                                      next_state = Mv_Up;
                                  end
                              else
                                  begin
                                      next_state = IDLE;
                                  end
                          end
                      else
                          begin
                              next_state = IDLE;
                          end
                  end
            Mv_Dn: begin
                       if(DN_Max)
                           next_state = IDLE;
                       else
                           next_state = Mv_Dn;
                   end
            Mv_Up: begin
                       if(UP_Max)
                           next_state = IDLE;
                       else
                           next_state = Mv_Up;
                   end
            default: begin
                         next_state = IDLE;
                     end
        endcase
    end

always @ (*)
    begin
        case (current_state)
            IDLE: {UP_M, DN_M} = 2'b00;
            Mv_Dn: {UP_M, DN_M} = 2'b01;
            Mv_Up: {UP_M, DN_M} = 2'b10;
            default: {UP_M, DN_M} = 2'b00;
        endcase
    end

endmodule
